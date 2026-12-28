package io.github.cherwing.mixspacepp;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.ContextWrapper;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.view.Gravity;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.io.File;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.atomic.AtomicBoolean;

/**
 * HyperOS 3 file manager (com.android.fileexplorer 8.2.0.4) hardcodes the
 * dual-app space to user 999. Extra clones (998..991) therefore have no
 * entry. This adds one volume per readable extra clone, keeps the category
 * entry visible when only extra clones exist, and turns the entry tap into
 * a space picker.
 *
 * Real tap route on OS3.0.306 (verified against the ROM APK): the
 * "应用双开" category tile is handled by the anonymous
 * HomeFileFragment$4.onClickEntry(FileCategoryEntity), which puts
 * StorageUtil.getXSpaceStorageInfo().getPath() (999) into the bundle and
 * Navigator.navigate()s to PadFileDetailFragment directly. It never calls
 * PageRouter.routeToXspace (that is only reached via PageRouter.route
 * case 12), so hooking routeToXspace alone cannot intercept the tile.
 * The picker therefore hooks onClickEntry itself and replays the same
 * navigation with the chosen space's path.
 * Class/method names are unobfuscated in the OS3.0.306 build; every hook
 * is reflective, staged independently, and degrades to a log line.
 */
final class FileExplorerHooks {
    private static ClassLoader loader;
    // Both the tile route and the PageRouter route can fire for one tap;
    // never stack two pickers.
    private static final AtomicBoolean PICKER_SHOWING = new AtomicBoolean(false);

    private interface Opener { void open(String path); }

    static void install(ClassLoader classLoader) {
        loader = classLoader;
        Hooks.log(ProfileHook.TAG + ": OS3 file-explorer install start loader=" + classLoader);
        stage("volumes", () -> HookReflect.findAndHookMethod(
                "com.android.fileexplorer.model.StorageUtil", loader,
                "listAvailableStorage", new HookCallback() {
                    @Override protected void afterHookedMethod(Param m) throws Throwable {
                        if (m.hasThrowable() || !(m.getResult() instanceof List)) return;
                        @SuppressWarnings("unchecked")
                        List<Object> volumes = (List<Object>) m.getResult();
                        for (int id : extraSpaces()) {
                            File dir = storageDir(id, false);
                            if (dir == null) continue;
                            String path = dir.getAbsolutePath();
                            boolean present = false;
                            for (Object v : volumes)
                                if (path.equals(Reflect.call(v, "getPath"))) { present = true; break; }
                            if (present) continue;
                            Object info = HookReflect.newInstance(
                                    HookReflect.findClass(
                                            "com.android.fileexplorer.model.StorageInfo", loader),
                                    path, "双开应用 " + (1001 - id) + "（" + id + "）", "mounted");
                            Reflect.call(info, "setVisible", true);
                            Reflect.call(info, "setPrimary", true);
                            Reflect.call(info, "setXspace", true);
                            volumes.add(info);
                            Hooks.log(ProfileHook.TAG
                                    + ": OS3 file-explorer volume added user=" + id + " path=" + path);
                        }
                    }
                }));
        stage("entry-gate", () -> HookReflect.findAndHookMethod(
                "com.android.fileexplorer.model.StorageHelper", loader,
                "isXSpaceEnable", new HookCallback() {
                    @Override protected void afterHookedMethod(Param m) throws Throwable {
                        if (Boolean.TRUE.equals(m.getResult())) return;
                        for (int id : extraSpaces())
                            if (storageDir(id, false) != null) { m.setResult(true); return; }
                    }
                }));
        // The actual category-tile tap route (see class doc).
        stage("category-click", () -> {
            // OS3: $4 is the click listener. OS4: $4 exists but is a
            // ViewOutlineProvider, the listener moved to $3; findClass alone
            // cannot tell, so try hooking and fall back on failure.
            try {
                hookCategoryClick(
                    "com.android.fileexplorer.fragment.file.home.HomeFileFragment$4");
            } catch (Throwable os4) {
                Hooks.log(ProfileHook.TAG + ": OS3 file-explorer $4 click hook"
                        + " failed (" + os4 + "), trying $3");
                hookCategoryClick(
                    "com.android.fileexplorer.fragment.file.home.HomeFileFragment$3");
            }
        });
        // Generic route: every category tile (home, more-list, NAS) goes
        // through CategoryEntryClickListener.onClick(View) with the entity
        // in the view tag. OS4 home tile click did not reach $3.onClickEntry
        // on device, so intercept here too and log the route name.
        stage("category-click-generic", () -> HookReflect.findAndHookMethod(
                "com.android.fileexplorer.model.category.CategoryEntryClickListener",
                loader, "onClick", View.class, new HookCallback() {
                    @Override protected void beforeHookedMethod(Param m) throws Throwable {
                        View view = (View) m.args[0];
                        if (view == null) return;
                        Class<?> rId = HookReflect.findClass(
                                "com.android.fileexplorer.R$id", loader);
                        int tagId = rId.getField("category_item").getInt(null);
                        Object entity = view.getTag(tagId);
                        if (entity == null) return;
                        Object index = Reflect.call(entity, "getIndex");
                        Hooks.log(ProfileHook.TAG + ": file-explorer route=generic"
                                + " category click index=" + index);
                        if (!"xspace".equals(index)) return;
                        List<Integer> ids = new ArrayList<>();
                        List<String> paths = new ArrayList<>();
                        collectSpaces(ids, paths);
                        Hooks.log(ProfileHook.TAG + ": file-explorer route=generic"
                                + " xspace click spaces=" + ids);
                        if (ids.size() <= 1) return;
                        Activity activity = activityOf(view.getContext());
                        if (activity == null) return;
                        m.setResult(null);
                        picker(activity, ids, paths, path -> open(activity, path));
                    }
                }));
        // OS4 browse page "来源" list: HomeSourceAdapter row click goes to
        // HomeFileFragment.lambda$initSourceListView$4(entity), which
        // navigates straight to the 999 path for index=xspace.
        stage("source-click", () -> HookReflect.findAndHookMethod(
                "com.android.fileexplorer.fragment.file.home.HomeFileFragment",
                loader, "lambda$initSourceListView$4",
                HookReflect.findClass(
                    "com.android.fileexplorer.model.category.FileCategoryEntity", loader),
                new HookCallback() {
                    @Override protected void beforeHookedMethod(Param m) throws Throwable {
                        Object entity = m.args[0];
                        if (entity == null) return;
                        Object index = Reflect.call(entity, "getIndex");
                        Hooks.log(ProfileHook.TAG + ": file-explorer route=source"
                                + " click index=" + index);
                        if (!"xspace".equals(index)) return;
                        List<Integer> ids = new ArrayList<>();
                        List<String> paths = new ArrayList<>();
                        collectSpaces(ids, paths);
                        if (ids.size() <= 1) return;
                        Object act = Reflect.call(m.thisObject, "getActivity");
                        if (!(act instanceof Activity)) return;
                        Activity activity = (Activity) act;
                        m.setResult(null);
                        picker(activity, ids, paths, path -> open(activity, path));
                    }
                }));
        stage("volume-click", () -> HookReflect.findAndHookMethod(
                "com.android.fileexplorer.adapter.recycle.viewholder.VHStorageVolumeView$1",
                loader, "onClick", View.class, new HookCallback() {
                    @Override protected void beforeHookedMethod(Param m) throws Throwable {
                        try {
                        View view = (View) m.args[0];
                        Object holder = HookReflect.getObjectField(m.thisObject, "this$0");
                        Object data = HookReflect.getObjectField(holder, "mData");
                        Object info = data == null ? null
                                : HookReflect.getObjectField(data, "storageInfo");
                        Object pathObj = info == null ? null : Reflect.call(info, "getPath");
                        String path = pathObj == null ? "" : String.valueOf(pathObj);
                        Hooks.log(ProfileHook.TAG + ": file-explorer route=volume"
                                + " click path=" + path);
                        String norm = path.endsWith("/") && path.length() > 1
                                ? path.substring(0, path.length() - 1) : path;
                        if (!norm.endsWith("/999")) return;
                        List<Integer> ids = new ArrayList<>();
                        List<String> paths = new ArrayList<>();
                        collectSpaces(ids, paths);
                        Hooks.log(ProfileHook.TAG + ": file-explorer route=volume"
                                + " xspace click spaces=" + ids);
                        if (ids.size() <= 1 || view == null) return;
                        Activity activity = activityOf(view.getContext());
                        if (activity == null) return;
                        // SAF / DocumentsUI pickers already list clone volumes
                        // separately; only intercept in the file manager's own
                        // browsing UI.
                        String actName = activity.getClass().getName();
                        String action = activity.getIntent() == null ? null
                                : activity.getIntent().getAction();
                        boolean pickerScene = actName.contains("Documents")
                                || actName.contains("Picker")
                                || (action != null && (action.contains("OPEN_DOCUMENT")
                                || action.contains("GET_CONTENT")
                                || action.contains("PICK")));
                        Hooks.log(ProfileHook.TAG + ": file-explorer route=volume"
                                + " scene activity=" + actName + " action=" + action
                                + " pickerScene=" + pickerScene);
                        if (pickerScene) return;
                        m.setResult(null);
                        picker(activity, ids, paths, p -> open(activity, p));
                        } catch (Throwable e) {
                            Hooks.log(ProfileHook.TAG + ": file-explorer route=volume"
                                    + " failed: " + e);
                            Hooks.log(e);
                        }
                    }
                }));
        installAggregate();
    }

    private static void hookCategoryClick(String clickClass) throws Throwable {
            HookReflect.findAndHookMethod(
                clickClass, loader,
                "onClickEntry",
                HookReflect.findClass(
                        "com.android.fileexplorer.model.category.FileCategoryEntity", loader),
                new HookCallback() {
                    @Override protected void beforeHookedMethod(Param m) throws Throwable {
                        Object entity = m.args[0];
                        if (entity == null) return;
                        Object index = Reflect.call(entity, "getIndex");
                        Hooks.log(ProfileHook.TAG
                                + ": OS3 file-explorer category click index=" + index);
                        if (!"xspace".equals(index)) return;
                        List<Integer> ids = new ArrayList<>();
                        List<String> paths = new ArrayList<>();
                        collectSpaces(ids, paths);
                        Hooks.log(ProfileHook.TAG
                                + ": OS3 file-explorer xspace tile click spaces=" + ids);
                        if (ids.size() <= 1) {
                            Hooks.log(ProfileHook.TAG + ": OS3 file-explorer tile click"
                                    + " not intercepted, spaces=" + ids);
                            return; // stock single-space route
                        }
                        Object fragment = null;
                        try { fragment = HookReflect.getObjectField(m.thisObject, "this$0"); }
                        catch (Throwable missing) { fragment = HookReflect.getObjectField(m.thisObject, "a"); }
                        final Object fragmentRef = fragment;
                        Object activity = Reflect.call(fragment, "getActivity");
                        if (!(activity instanceof Activity)) return; // let stock try
                        m.setResult(null);
                        picker((Activity) activity, ids, paths,
                                path -> navigate(fragmentRef, path));
                    }
                });
    }

    private static void installAggregate() {
        // Category aggregation: append clone-space media files to the
        // stock MediaStore category query (which only sees user 0).
        stage("category-aggregate", () -> HookReflect.findAndHookMethod(
                "com.android.fileexplorer.controller.BaseFileCategoryQuery", loader,
                "query",
                HookReflect.findClass(
                        "com.android.fileexplorer.controller.FileCategoryHelper$FileCategory", loader),
                HookReflect.findClass(
                        "com.android.fileexplorer.model.FileSortHelper$SortMethod", loader),
                Bundle.class, int.class, int.class, boolean.class,
                new HookCallback() {
                    @Override protected void afterHookedMethod(Param m) throws Throwable {
                        if (m.hasThrowable() || m.getResult() == null) return;
                        String category = String.valueOf(m.args[0]);
                        java.util.Set<String> exts = categoryExts(category);
                        if (exts == null) return;
                        Object result = m.getResult();
                        Object filesObj = HookReflect.getObjectField(result, "files");
                        if (!(filesObj instanceof List)) return;
                        @SuppressWarnings("unchecked")
                        List<Object> files = (List<Object>) filesObj;
                        java.util.Set<String> seen = new java.util.HashSet<>();
                        for (Object f : files) {
                            Object path = HookReflect.getObjectField(f, "filePath");
                            if (path != null) seen.add(String.valueOf(path));
                        }
                        Class<?> fileInfoCls = HookReflect.findClass(
                                "com.android.fileexplorer.model.FileInfo", loader);
                        int added = 0;
                        for (int id = 999; id >= 991 && added < 500; id--) {
                            File root = storageDir(id, false);
                            if (root == null) continue;
                            for (String sub : new String[]{"DCIM", "Pictures", "Movies",
                                    "Download", "Documents", "Music"}) {
                                added += scanCategory(new File(root, sub), exts, seen,
                                        files, fileInfoCls, 500 - added, 0);
                                if (added >= 500) break;
                            }
                        }
                        if (added > 0) {
                            HookReflect.setObjectField(result, "count",
                                    (long) files.size());
                            Hooks.log(ProfileHook.TAG + ": OS3 file-explorer category "
                                    + category + " aggregated +" + added + " clone files");
                        }
                    }
                }));
        // Secondary route (PageRouter.route case 12 / widgets).
        stage("route", () -> HookReflect.findAndHookMethod(
                "com.android.fileexplorer.util.PageRouter", loader,
                "routeToXspace", Context.class, new HookCallback() {
                    @Override protected void beforeHookedMethod(Param m) throws Throwable {
                        List<Integer> ids = new ArrayList<>();
                        List<String> paths = new ArrayList<>();
                        collectSpaces(ids, paths);
                        Hooks.log(ProfileHook.TAG
                                + ": OS3 file-explorer routeToXspace spaces=" + ids);
                        if (ids.isEmpty()) {
                            // Stock code NPEs here when 999 is unreadable.
                            m.setResult(null);
                            return;
                        }
                        Activity activity = activityOf((Context) m.args[0]);
                        if (activity == null) return; // let stock try
                        m.setResult(null);
                        if (ids.size() == 1) { open(activity, paths.get(0)); return; }
                        picker(activity, ids, paths, path -> open(activity, path));
                    }
                }));
        stage("path-check", () -> HookReflect.findAndHookMethod(
                "com.android.fileexplorer.util.ScopeStorageUtils", loader,
                "isXSpacePath", String.class, new HookCallback() {
                    @Override protected void afterHookedMethod(Param m) throws Throwable {
                        if (Boolean.TRUE.equals(m.getResult()) || !(m.args[0] instanceof String))
                            return;
                        String path = (String) m.args[0];
                        for (int id : extraSpaces()) {
                            String root = "/storage/emulated/" + id;
                            if (path.equals(root) || path.startsWith(root + "/")) {
                                m.setResult(true);
                                return;
                            }
                        }
                    }
                }));
        Hooks.log(ProfileHook.TAG + ": OS3 file explorer hooks ready");
    }

    private interface Stage { void run() throws Throwable; }

    private static void stage(String name, Stage stage) {
        try {
            stage.run();
            Hooks.log(ProfileHook.TAG + ": OS3 file-explorer stage=" + name + " ok");
        } catch (Throwable e) {
            Hooks.log(ProfileHook.TAG + ": OS3 file-explorer stage=" + name + " failed: " + e);
            Hooks.log(e);
        }
    }

    /**
     * Stock 999 first, then extra clone spaces. Extra ids come from the
     * system backend RPC (authoritative); a space is included even if its
     * storage dir is not stat-able from this process (scoped-storage
     * permission quirks must not silently drop it from the picker).
     * Dir existence/readability is logged for diagnosis only.
     */
    private static void collectSpaces(List<Integer> ids, List<String> paths) {
        int[] extra = extraSpaces();
        File stock = storageDir(999, false);
        if (stock != null) { ids.add(999); paths.add(stock.getAbsolutePath()); }
        else if (extra.length > 0) {
            // Tile is visible, so stock space should exist; dir stat may
            // be lying. Keep 999 selectable rather than hiding it.
            Hooks.log(ProfileHook.TAG + ": OS3 file-explorer 999 dir not stat-able,"
                    + " including anyway");
            ids.add(999); paths.add("/storage/emulated/999");
        }
        for (int id : extra) {
            File dir = storageDir(id, false);
            ids.add(id);
            paths.add(dir != null ? dir.getAbsolutePath() : "/storage/emulated/" + id);
        }
        Hooks.log(ProfileHook.TAG + ": OS3 file-explorer collectSpaces ids=" + ids
                + " paths=" + paths);
    }

    private static void picker(Activity activity, List<Integer> ids,
                               List<String> paths, Opener opener) {
        if (!PICKER_SHOWING.compareAndSet(false, true)) {
            Hooks.log(ProfileHook.TAG
                    + ": OS3 file-explorer space picker suppressed (already showing) spaces=" + ids);
            return;
        }
        Hooks.log(ProfileHook.TAG + ": OS3 file-explorer space picker shown spaces=" + ids);
        float density = activity.getResources().getDisplayMetrics().density;
        boolean dark = (activity.getResources().getConfiguration().uiMode
                & android.content.res.Configuration.UI_MODE_NIGHT_MASK)
                == android.content.res.Configuration.UI_MODE_NIGHT_YES;
        int surface = Color.parseColor(dark ? "#272727" : "#FFFFFF");
        int ink = Color.parseColor(dark ? "#F5F5F5" : "#172132");
        int muted = Color.parseColor(dark ? "#B8BDC7" : "#5D687A");
        int border = Color.parseColor(dark ? "#404040" : "#E2E7F0");
        LinearLayout box = new LinearLayout(activity);
        box.setOrientation(LinearLayout.VERTICAL);
        int pad = Math.round(20 * density);
        box.setPadding(pad, Math.round(16 * density), pad, Math.round(8 * density));
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(surface);
        bg.setCornerRadius(20 * density);
        bg.setStroke(Math.max(1, Math.round(density)), border);
        box.setBackground(bg);
        TextView title = new TextView(activity);
        title.setText("选择要进入的双开空间");
        title.setTextSize(18);
        title.setTextColor(ink);
        title.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        title.setPadding(0, 0, 0, Math.round(4 * density));
        box.addView(title);
        TextView subtitle = new TextView(activity);
        subtitle.setText("共 " + ids.size() + " 个双开空间，点按进入对应空间的文件");
        subtitle.setTextSize(13);
        subtitle.setTextColor(muted);
        subtitle.setPadding(0, 0, 0, Math.round(10 * density));
        box.addView(subtitle);
        ScrollView scroll = new ScrollView(activity);
        LinearLayout rows = new LinearLayout(activity);
        rows.setOrientation(LinearLayout.VERTICAL);
        scroll.addView(rows);
        int scrollHeight = Math.min(Math.round(420 * density),
                Math.max(1, ids.size()) * Math.round(66 * density));
        box.addView(scroll, new LinearLayout.LayoutParams(-1, scrollHeight));
        // No AlertDialog button panel: on MIUI themes it renders as a
        // second detached card under the custom view (stacked-layer look).
        // Cancel is a row inside the card instead, and the window itself
        // is transparent so only the card is visible.
        AlertDialog dialog = new AlertDialog.Builder(activity)
                .setView(box)
                .create();
        if (dialog.getWindow() != null)
            dialog.getWindow().setBackgroundDrawable(
                    new android.graphics.drawable.ColorDrawable(Color.TRANSPARENT));
        dialog.setOnDismissListener(d -> PICKER_SHOWING.set(false));
        for (int i = 0; i < ids.size(); i++) {
            int id = ids.get(i);
            String path = paths.get(i);
            LinearLayout row = new LinearLayout(activity);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setPadding(Math.round(4 * density), Math.round(11 * density),
                    Math.round(4 * density), Math.round(11 * density));
            LinearLayout texts = new LinearLayout(activity);
            texts.setOrientation(LinearLayout.VERTICAL);
            TextView name = new TextView(activity);
            name.setText(id == 999 ? "系统双开" : "分身 " + (1001 - id));
            name.setTextSize(16);
            name.setTextColor(ink);
            texts.addView(name);
            TextView sub = new TextView(activity);
            sub.setText("用户ID " + id + " · " + path);
            sub.setTextSize(12);
            sub.setTextColor(muted);
            sub.setPadding(0, Math.round(2 * density), 0, 0);
            texts.addView(sub);
            row.addView(texts, new LinearLayout.LayoutParams(0, -2, 1f));
            TextView chevron = new TextView(activity);
            chevron.setText("›");
            chevron.setTextSize(22);
            chevron.setTextColor(muted);
            row.addView(chevron);
            row.setOnClickListener(v -> { dialog.dismiss(); opener.open(path); });
            rows.addView(row, new LinearLayout.LayoutParams(-1, -2));
            if (i + 1 < ids.size()) {
                android.view.View divider = new android.view.View(activity);
                divider.setBackgroundColor(border);
                rows.addView(divider, new LinearLayout.LayoutParams(-1,
                        Math.max(1, Math.round(density))));
            }
        }
        android.view.View cancelDivider = new android.view.View(activity);
        cancelDivider.setBackgroundColor(border);
        box.addView(cancelDivider, new LinearLayout.LayoutParams(-1,
                Math.max(1, Math.round(density))));
        TextView cancel = new TextView(activity);
        cancel.setText("取消");
        cancel.setTextSize(15);
        cancel.setTextColor(muted);
        cancel.setGravity(Gravity.CENTER);
        cancel.setPadding(Math.round(4 * density), Math.round(13 * density),
                Math.round(4 * density), Math.round(10 * density));
        cancel.setOnClickListener(v -> dialog.dismiss());
        box.addView(cancel, new LinearLayout.LayoutParams(-1, -2));
        try {
            dialog.show();
        } catch (Throwable e) {
            PICKER_SHOWING.set(false);
            Hooks.log(ProfileHook.TAG + ": OS3 file-explorer picker show failed: " + e);
            Hooks.log(e);
        }
    }

    /** Replay the stock tile navigation with the chosen space's path. */
    private static void navigate(Object fragment, String path) {
        try {
            Bundle bundle = new Bundle();
            bundle.putBoolean("bundle_key_istobackstack", true);
            bundle.putString("current_directory", path);
            Class<?> detail = HookReflect.findClass(
                    "com.android.fileexplorer.pad.fragment.PadFileDetailFragment", loader);
            Object info;
            try {
                info = HookReflect.newInstance(
                        HookReflect.findClass(
                                "com.android.fileexplorer.fragment.NavInfo.FragmentMethodAddNavInfo",
                                loader),
                        20992, detail, bundle);
            } catch (Throwable os4) {
                Bundle b = new Bundle();
                b.putBoolean("bundle_key_page_is_navigator", true);
                b.putInt("bundle_key_page_navigator_id", 20992);
                b.putString("current_directory", path);
                info = HookReflect.newInstance(
                        HookReflect.findClass(
                                "com.android.fileexplorer.fragment.NavInfo.HomeCategoryFragmentNavInfo",
                                loader),
                        20992, fragment, detail, b);
            }
            Class<?> navigatorClass = HookReflect.findClass("miuix.navigator.Navigator", loader);
            Object navigator = HookReflect.callStaticMethod(navigatorClass, "get", fragment);
            Reflect.call(navigator, "navigate", info);
            Hooks.log(ProfileHook.TAG + ": OS3 file-explorer navigated path=" + path);
        } catch (Throwable e) {
            Hooks.log(ProfileHook.TAG
                    + ": file explorer navigate failed path=" + path + " err=" + e);
            Hooks.log(e);
        }
    }

    /**
     * Extra clone user ids from the system backend (readonly RPC).
     * Falls back to probing storage dirs when the RPC returns nothing,
     * so a backend hiccup cannot hide existing clone spaces.
     */
    private static int[] extraSpaces() {
        try {
            int[] ids = ProfileRpc.call("spaces", null, -1).getIntArray("ids");
            Hooks.log(ProfileHook.TAG + ": OS3 file-explorer spaces RPC ids="
                    + java.util.Arrays.toString(ids));
            if (ids != null && ids.length > 0) return ids;
        } catch (Throwable e) {
            Hooks.log(ProfileHook.TAG + ": file explorer spaces RPC failed: " + e);
            Hooks.log(e);
        }
        List<Integer> found = new ArrayList<>();
        for (int id = 998; id >= 991; id--) {
            File dir = new File("/storage/emulated/" + id);
            boolean exists = dir.exists();
            Hooks.log(ProfileHook.TAG + ": OS3 file-explorer probe user=" + id
                    + " exists=" + exists + " readable=" + dir.canRead());
            if (exists) found.add(id);
        }
        int[] ids = new int[found.size()];
        for (int i = 0; i < ids.length; i++) ids[i] = found.get(i);
        Hooks.log(ProfileHook.TAG + ": OS3 file-explorer spaces fallback ids="
                + java.util.Arrays.toString(ids));
        return ids;
    }

    /**
     * Storage root for a user, else null. With requireReadable the dir must
     * also be readable from this process (volume list, stock behaviour);
     * for the picker an existing dir is enough and readability is logged,
     * so a permission quirk cannot silently hide a clone space.
     */
    private static File storageDir(int id, boolean requireReadable) {
        File file = null;
        try {
            Class<?> helper = HookReflect.findClass(
                    "com.android.fileexplorer.model.StorageHelper", loader);
            Object dir = HookReflect.callStaticMethod(helper, "getExternalStorageDirectory", id);
            if (dir instanceof File) file = (File) dir;
        } catch (Throwable ignored) { }
        if (file == null || !file.exists()) file = new File("/storage/emulated/" + id);
        if (!file.exists()) {
            Hooks.log(ProfileHook.TAG + ": OS3 file-explorer space user=" + id
                    + " dir missing path=" + file.getAbsolutePath());
            return null;
        }
        if (!file.canRead()) {
            Hooks.log(ProfileHook.TAG + ": OS3 file-explorer space user=" + id
                    + " dir not readable path=" + file.getAbsolutePath());
            if (requireReadable) return null;
        }
        return file;
    }

    private static Activity activityOf(Context context) {
        while (context instanceof ContextWrapper) {
            if (context instanceof Activity) return (Activity) context;
            context = ((ContextWrapper) context).getBaseContext();
        }
        return null;
    }

    private static void open(Activity activity, String path) {
        try {
            Class<?> util = HookReflect.findClass("com.android.fileexplorer.model.Util", loader);
            HookReflect.callStaticMethod(util, "scrollToSdcardTab", activity, path);
        } catch (Throwable e) {
            Hooks.log(ProfileHook.TAG + ": file explorer open failed path=" + path + " err=" + e);
            Hooks.log(e);
        }
    }

    private static java.util.Set<String> categoryExts(String category) {
        switch (category) {
            case "Picture": case "Image": case "Photo":
                return extSet("jpg jpeg png gif webp bmp heic heif");
            case "Video": case "Movie":
                return extSet("mp4 mkv mov avi webm 3gp");
            case "Music": case "Audio":
                return extSet("mp3 flac wav aac ogg m4a");
            case "Doc": case "Document":
                return extSet("pdf doc docx xls xlsx ppt pptx txt md");
            case "Apk":
                return extSet("apk");
            case "Zip":
                return extSet("zip rar 7z tar gz");
            default:
                return null;
        }
    }

    private static java.util.Set<String> extSet(String list) {
        return new java.util.HashSet<>(java.util.Arrays.asList(list.split(" ")));
    }

    private static int scanCategory(File dir, java.util.Set<String> exts,
            java.util.Set<String> seen, List<Object> files, Class<?> fileInfoCls,
            int limit, int depth) {
        if (limit <= 0 || depth > 4 || !dir.isDirectory()) return 0;
        File[] children = dir.listFiles();
        if (children == null) return 0;
        int added = 0;
        for (File f : children) {
            if (added >= limit) break;
            if (f.isDirectory()) {
                if (!f.getName().startsWith("."))
                    added += scanCategory(f, exts, seen, files, fileInfoCls,
                            limit - added, depth + 1);
                continue;
            }
            String name = f.getName();
            int dot = name.lastIndexOf('.');
            if (dot < 0) continue;
            if (!exts.contains(name.substring(dot + 1).toLowerCase())) continue;
            if (!seen.add(f.getAbsolutePath())) continue;
            try {
                Object info = fileInfoCls.getDeclaredConstructor().newInstance();
                HookReflect.setObjectField(info, "fileName", name);
                HookReflect.setObjectField(info, "filePath", f.getAbsolutePath());
                HookReflect.setObjectField(info, "fileSize", f.length());
                HookReflect.setObjectField(info, "modifiedDate", f.lastModified() / 1000);
                HookReflect.setObjectField(info, "isDirectory", false);
                HookReflect.setObjectField(info, "canRead", true);
                HookReflect.setObjectField(info, "suffix",
                        name.substring(dot + 1).toLowerCase());
                files.add(info);
                added++;
            } catch (Throwable t) {
                Hooks.log(ProfileHook.TAG + ": OS3 file-explorer aggregate skip " + t);
                break;
            }
        }
        return added;
    }

}
