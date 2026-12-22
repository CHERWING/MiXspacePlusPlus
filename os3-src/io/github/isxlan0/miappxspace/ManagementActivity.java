package io.github.cherwing.mixspacepp;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.View;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.Button;
import android.widget.EditText;
import android.widget.ListView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;

/**
 * Module-app clone management page, styled like MainActivity.
 * ProfileRpc management operations only trust SecurityCore/root callers,
 * so this page drives the module's own bin/miapp CLI through su
 * (KernelSU grant for this app required). 999 creation goes through the
 * CLI stock path; 999 deletion is left to the system dual-app settings
 * (stock service requires a signature permission). Only user apps are
 * listed as clones; system packages present in a space are hidden.
 */
public final class ManagementActivity extends Activity {
    private static final String CLI = "/data/adb/modules/mi_xspace_pp/bin/miapp";
    private LinearLayout content;
    private TextView statusView;
    private int background, surface, ink, muted, accent, border;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final Map<Integer, Set<String>> slotApps = new HashMap<>();
    private final Set<Integer> spaces = new HashSet<>();
    private boolean busy;
    private Activity host;
    private Activity ctx() { return host != null ? host : this; }

    @Override public void onCreate(Bundle state) {
        super.onCreate(state);
        setContentView(buildContent());
    }

    /** Embed management UI inside MainActivity tab (no separate page). */
    public android.view.View embed(Activity host) {
        this.host = host;
        attachBaseContext(host);
        return buildContent();
    }

    private android.view.View buildContent() {
        boolean dark = (getResources().getConfiguration().uiMode
                & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
        background = Color.parseColor(dark ? "#161616" : "#F7F7F7");
        surface = Color.parseColor(dark ? "#262626" : "#FFFFFF");
        ink = Color.parseColor(dark ? "#F5F5F5" : "#1A1A1A");
        muted = Color.parseColor(dark ? "#9A9A9A" : "#8A8A8A");
        accent = Color.parseColor(dark ? "#5B9BFF" : "#3482FF");
        border = Color.parseColor(dark ? "#333333" : "#EFEFEF");
        LinearLayout root = column();
        root.setBackgroundColor(background);
        root.setOnApplyWindowInsetsListener((view, insets) -> {
            view.setPadding(insets.getSystemWindowInsetLeft(), insets.getSystemWindowInsetTop(),
                    insets.getSystemWindowInsetRight(), insets.getSystemWindowInsetBottom());
            return insets.consumeSystemWindowInsets();
        });
        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        content = column();
        content.setPadding(dp(16), dp(56), dp(16), dp(110));
        scroll.addView(content, new ScrollView.LayoutParams(-1, -2));
        root.addView(scroll, new LinearLayout.LayoutParams(-1, -1));
        root.requestApplyInsets();
        if (getWindow() != null) {
            getWindow().getDecorView().setSystemUiVisibility(dark ? 0
                    : View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR | View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR);
        }
        text(content, "分身管理", 30, ink, true);
        text(content, "九个分身槽位 · 点槽位选应用创建", 14, muted, false);
        LinearLayout status = card("运行状态");
        statusView = text(status, "正在读取分身状态…（需要给本应用授予 KernelSU 超级用户权限）",
                14, muted, false);
        statusView.setTextIsSelectable(true);
        refresh();
        return root;
    }

    private int dp(int n) { return Math.round(n * getResources().getDisplayMetrics().density); }

    private LinearLayout column() {
        LinearLayout layout = new LinearLayout(this);
        layout.setOrientation(LinearLayout.VERTICAL);
        return layout;
    }

    private GradientDrawable panel(int color) {
        GradientDrawable shape = new GradientDrawable();
        shape.setColor(color);
        shape.setCornerRadius(dp(16));
        shape.setStroke(dp(1), border);
        return shape;
    }

    private TextView text(LinearLayout parent, String copy, int size, int color, boolean bold) {
        TextView view = new TextView(this);
        view.setText(copy);
        view.setTextSize(size);
        view.setTextColor(color);
        view.setTypeface(Typeface.DEFAULT, bold ? Typeface.BOLD : Typeface.NORMAL);
        view.setLineSpacing(dp(4), 1f);
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(-1, -2);
        params.bottomMargin = dp(8);
        parent.addView(view, params);
        return view;
    }

    private LinearLayout card(String heading) {
        LinearLayout card = column();
        card.setPadding(dp(20), dp(20), dp(20), dp(16));
        card.setBackground(panel(surface));
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(-1, -2);
        params.bottomMargin = dp(16);
        content.addView(card, params);
        if (heading != null) text(card, heading, 18, ink, true);
        return card;
    }

    private Button actionButton(LinearLayout parent, String title) {
        Button button = new Button(this);
        button.setText(title);
        button.setTextSize(14);
        button.setAllCaps(false);
        button.setTextColor(accent);
        button.setBackgroundTintList(ColorStateList.valueOf(surface));
        button.setMinHeight(dp(48));
        button.setPadding(dp(12), dp(8), dp(12), dp(8));
        parent.addView(button, new LinearLayout.LayoutParams(-1, -2));
        return button;
    }

    private interface Done { void run(String out, int code); }

    private void su(String command, Done done) {
        new Thread(() -> {
            String out; int code;
            try {
                Process p = new ProcessBuilder("su", "-c", command)
                        .redirectErrorStream(true).start();
                ByteArrayOutputStream buf = new ByteArrayOutputStream();
                InputStream in = p.getInputStream();
                byte[] b = new byte[8192]; int n;
                while ((n = in.read(b)) != -1) buf.write(b, 0, n);
                code = p.waitFor();
                out = new String(buf.toByteArray(), StandardCharsets.UTF_8).trim();
            } catch (Exception e) {
                out = String.valueOf(e); code = -1;
            }
            String result = out; int exit = code;
            main.post(() -> done.run(result, exit));
        }, "MiApp-manage").start();
    }

    private boolean isUserApp(String pkg) {
        try {
            ApplicationInfo info = getPackageManager().getApplicationInfo(pkg, 0);
            return (info.flags & ApplicationInfo.FLAG_SYSTEM) == 0
                    && (info.flags & ApplicationInfo.FLAG_UPDATED_SYSTEM_APP) == 0;
        } catch (Exception e) {
            return false;
        }
    }

    /** Parsed refresh output; pure logic so it can be host-tested. */
    static final class RefreshData {
        final Map<Integer, Set<String>> slotApps = new HashMap<>();
        final Set<Integer> spaces = new HashSet<>();
        String status = "";
    }

    static RefreshData parseRefresh(String out, java.util.function.Predicate<String> isUserApp) {
        RefreshData data = new RefreshData();
        String section = "list";
        StringBuilder status = new StringBuilder();
        int statusLines = 0;
        for (String raw : out.split("\n")) {
            String line = raw.trim();
            if (line.equals("---999---")) { section = "999"; continue; }
            if (line.equals("---STATUS---")) { section = "status"; continue; }
            if (section.equals("list")) {
                int eq = line.indexOf('=');
                if (eq < 0) continue;
                String key = line.substring(0, eq);
                if (key.startsWith("space.")) {
                    try { data.spaces.add(Integer.parseInt(key.substring(6))); }
                    catch (NumberFormatException ignored) { }
                } else if (key.startsWith("app.")) {
                    String rest = key.substring(4);
                    int dot = rest.indexOf('.');
                    if (dot > 0) try {
                        int id = Integer.parseInt(rest.substring(0, dot));
                        String pkg = rest.substring(dot + 1);
                        if (isUserApp.test(pkg))
                            data.slotApps.computeIfAbsent(id, k -> new HashSet<>()).add(pkg);
                    } catch (NumberFormatException ignored) { }
                }
            } else if (section.equals("999")) {
                if (line.startsWith("package:")) {
                    String pkg = line.substring(8).trim();
                    if (isUserApp.test(pkg))
                        data.slotApps.computeIfAbsent(999, k -> new HashSet<>()).add(pkg);
                }
            } else {
                // Full status carries the user list ("1: id=999, ..."),
                // which is the ground truth for which spaces exist --
                // 999 is a stock space and never appears in the registry.
                int at = line.indexOf("id=");
                if (at >= 0) {
                    int end = at + 3;
                    while (end < line.length() && Character.isDigit(line.charAt(end))) end++;
                    if (end > at + 3) try {
                        data.spaces.add(Integer.parseInt(line.substring(at + 3, end)));
                    } catch (NumberFormatException ignored) { }
                }
                if (statusLines < 3 && !line.isEmpty()) {
                    if (status.length() > 0) status.append('\n');
                    status.append(line);
                    statusLines++;
                }
            }
        }
        data.status = status.toString();
        return data;
    }

    public void refreshFromTab() { if (content != null) refresh(); }

    private void refresh() {
        if (busy) return;
        busy = true;
        String cmd = CLI + " list; echo ---999---; cmd package list packages --user 999 2>/dev/null;"
                + " echo ---STATUS---; " + CLI + " status 2>&1";
        su(cmd, (out, code) -> {
            busy = false;
            RefreshData data = parseRefresh(out, this::isUserApp);
            slotApps.clear(); slotApps.putAll(data.slotApps);
            spaces.clear(); spaces.addAll(data.spaces);
            if (code != 0 && slotApps.isEmpty() && spaces.isEmpty()) {
                statusView.setText("读取失败（exit=" + code + "）：\n" + out
                        + "\n请在 KernelSU 管理器中给 MiApp XSpace 授予超级用户权限后重进本页。");
            } else {
                statusView.setText(data.status.isEmpty() ? "状态未知" : data.status);
            }
            render();
        });
    }

    private String label(String pkg) {
        try {
            PackageManager pm = getPackageManager();
            return pm.getApplicationLabel(pm.getApplicationInfo(pkg, 0)).toString();
        } catch (Exception e) { return pkg; }
    }

    private void render() {
        while (content.getChildCount() > 3) content.removeViewAt(3);
        LinearLayout slots = card("分身槽位");
        for (int id = 999; id >= 991; id--) {
            final int slot = id;
            Set<String> apps = slotApps.getOrDefault(id, Collections.emptySet());
            boolean exists = spaces.contains(id) || !apps.isEmpty();
            LinearLayout row = new LinearLayout(this);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setPadding(dp(4), dp(10), dp(4), dp(10));
            LinearLayout texts = column();
            TextView name = new TextView(this);
            name.setText(CloneSlots.description(id));
            name.setTextSize(16);
            name.setTextColor(ink);
            name.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
            texts.addView(name);
            TextView desc = new TextView(this);
            desc.setText("用户ID " + id + " · " + (exists ? "已创建空间" : "未创建空间")
                    + " · " + apps.size() + " 个应用分身");
            desc.setTextSize(13);
            desc.setTextColor(muted);
            texts.addView(desc);
            row.addView(texts, new LinearLayout.LayoutParams(0, -2, 1f));
            TextView chevron = new TextView(this);
            chevron.setText("›");
            chevron.setTextSize(22);
            chevron.setTextColor(muted);
            row.addView(chevron);
            row.setOnClickListener(v -> pickApp(slot));
            if (exists && slot != 999)
                row.setOnLongClickListener(v -> { confirmRemoveSpace(slot); return true; });
            slots.addView(row, new LinearLayout.LayoutParams(-1, -2));
            if (id > 991) {
                View divider = new View(this);
                divider.setBackgroundColor(border);
                slots.addView(divider, new LinearLayout.LayoutParams(-1, dp(1)));
            }
        }
        LinearLayout clonesCard = card("已有分身");
        Map<String, Integer> clones = new TreeMap<>();
        for (Map.Entry<Integer, Set<String>> e : slotApps.entrySet())
            for (String pkg : e.getValue()) clones.put(label(pkg) + "@" + e.getKey(), e.getKey());
        if (clones.isEmpty()) text(clonesCard, "暂无分身应用", 14, muted, false);
        for (Map.Entry<String, Integer> e : clones.entrySet()) {
            int slot = e.getValue();
            String pkg = null;
            for (String candidate : slotApps.getOrDefault(slot, Collections.emptySet()))
                if ((label(candidate) + "@" + slot).equals(e.getKey())) { pkg = candidate; break; }
            if (pkg == null) continue;
            final String target = pkg;
            LinearLayout row = new LinearLayout(this);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setPadding(dp(4), dp(8), dp(4), dp(8));
            ImageView icon = new ImageView(this);
            try { icon.setImageDrawable(getPackageManager().getApplicationIcon(pkg)); }
            catch (Exception ignored) { }
            row.addView(icon, new LinearLayout.LayoutParams(dp(40), dp(40)));
            LinearLayout texts = column();
            texts.setPadding(dp(12), 0, dp(8), 0);
            TextView name = new TextView(this);
            name.setText(label(pkg) + " · " + CloneSlots.description(slot));
            name.setTextSize(16);
            name.setTextColor(ink);
            texts.addView(name);
            TextView desc = new TextView(this);
            desc.setText(pkg + " · 用户ID " + slot);
            desc.setTextSize(12);
            desc.setTextColor(muted);
            texts.addView(desc);
            row.addView(texts, new LinearLayout.LayoutParams(0, -2, 1f));
            if (slot == 999) {
                TextView note = new TextView(this);
                note.setText("系统分身\n双开设置删除");
                note.setTextSize(12);
                note.setTextColor(muted);
                note.setGravity(Gravity.END);
                row.addView(note);
            } else {
                Button del = new Button(this);
                del.setText("删除");
                del.setTextSize(14);
                del.setAllCaps(false);
                del.setTextColor(Color.rgb(190, 65, 55));
                del.setBackgroundTintList(ColorStateList.valueOf(surface));
                del.setOnClickListener(v -> confirmDelete(target, slot));
                row.addView(del);
            }
            row.setOnClickListener(v -> cloneActions(target, slot));
            clonesCard.addView(row, new LinearLayout.LayoutParams(-1, -2));
        }
        actionButton(clonesCard, "刷新").setOnClickListener(v -> refresh());
        text(content, "MiApp XSpace · 开源项目", 12, muted, false).setGravity(Gravity.CENTER);
    }

    private void pickApp(int slot) {
        PackageManager pm = getPackageManager();
        List<ApplicationInfo> apps = new ArrayList<>();
        Set<String> inSlot = slotApps.getOrDefault(slot, Collections.emptySet());
        for (ApplicationInfo app : pm.getInstalledApplications(0)) {
            if ((app.flags & ApplicationInfo.FLAG_SYSTEM) != 0) continue;
            if ((app.flags & ApplicationInfo.FLAG_UPDATED_SYSTEM_APP) != 0) continue;
            if (inSlot.contains(app.packageName)) continue;
            if (pm.getLaunchIntentForPackage(app.packageName) == null) continue;
            apps.add(app);
        }
        Collections.sort(apps, (a, b) -> label(a.packageName).compareTo(label(b.packageName)));
        List<ApplicationInfo> shown = new ArrayList<>(apps);

        LinearLayout box = column();
        box.setPadding(dp(20), dp(16), dp(20), dp(8));
        box.setBackground(panel(surface));
        TextView title = text(box, "在" + CloneSlots.description(slot) + "（" + slot + "）创建分身",
                18, ink, true);
        title.setPadding(0, 0, 0, dp(4));
        EditText search = new EditText(this);
        search.setHint("搜索应用");
        search.setSingleLine(true);
        search.setTextSize(15);
        search.setTextColor(ink);
        search.setHintTextColor(muted);
        GradientDrawable searchBg = new GradientDrawable();
        searchBg.setColor(background);
        searchBg.setCornerRadius(dp(12));
        searchBg.setStroke(dp(1), border);
        search.setBackground(searchBg);
        search.setPadding(dp(14), dp(10), dp(14), dp(10));
        LinearLayout.LayoutParams searchParams = new LinearLayout.LayoutParams(-1, -2);
        searchParams.bottomMargin = dp(8);
        box.addView(search, searchParams);
        ListView list = new ListView(this);
        list.setDividerHeight(0);
        list.setSelector(android.R.color.transparent);
        BaseAdapter adapter = new BaseAdapter() {
            @Override public int getCount() { return shown.size(); }
            @Override public Object getItem(int i) { return shown.get(i); }
            @Override public long getItemId(int i) { return i; }
            @Override public View getView(int i, View convert, ViewGroup parent) {
                ApplicationInfo app = shown.get(i);
                LinearLayout row = new LinearLayout(ManagementActivity.this);
                row.setOrientation(LinearLayout.HORIZONTAL);
                row.setGravity(Gravity.CENTER_VERTICAL);
                row.setPadding(dp(4), dp(8), dp(4), dp(8));
                ImageView icon = new ImageView(ManagementActivity.this);
                try { icon.setImageDrawable(app.loadIcon(pm)); } catch (Throwable ignored) { }
                row.addView(icon, new LinearLayout.LayoutParams(dp(40), dp(40)));
                LinearLayout texts = column();
                texts.setPadding(dp(12), 0, 0, 0);
                TextView name = new TextView(ManagementActivity.this);
                name.setText(label(app.packageName));
                name.setTextSize(16);
                name.setTextColor(ink);
                name.setSingleLine(true);
                name.setEllipsize(android.text.TextUtils.TruncateAt.END);
                texts.addView(name);
                TextView pkg = new TextView(ManagementActivity.this);
                pkg.setText(app.packageName);
                pkg.setTextSize(12);
                pkg.setTextColor(muted);
                pkg.setSingleLine(true);
                pkg.setEllipsize(android.text.TextUtils.TruncateAt.END);
                texts.addView(pkg);
                row.addView(texts, new LinearLayout.LayoutParams(0, -2, 1f));
                return row;
            }
        };
        list.setAdapter(adapter);
        box.addView(list, new LinearLayout.LayoutParams(-1, dp(420)));
        // Same stacked-layer fix as the file-explorer picker: no dialog
        // button panel, cancel row inside the card, transparent window.
        AlertDialog dialog = new AlertDialog.Builder(ctx())
                .setView(box)
                .create();
        if (dialog.getWindow() != null)
            dialog.getWindow().setBackgroundDrawable(
                    new android.graphics.drawable.ColorDrawable(android.graphics.Color.TRANSPARENT));
        TextView cancel = text(box, "取消", 15, muted, false);
        cancel.setGravity(Gravity.END);
        cancel.setPadding(dp(4), dp(12), dp(4), dp(8));
        cancel.setOnClickListener(v -> dialog.dismiss());
        search.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence c, int a, int b, int d) { }
            @Override public void onTextChanged(CharSequence c, int a, int b, int d) {
                String q = c.toString().trim().toLowerCase(java.util.Locale.ROOT);
                shown.clear();
                for (ApplicationInfo app : apps)
                    if (q.isEmpty() || label(app.packageName).toLowerCase(java.util.Locale.ROOT).contains(q)
                            || app.packageName.toLowerCase(java.util.Locale.ROOT).contains(q))
                        shown.add(app);
                adapter.notifyDataSetChanged();
            }
            @Override public void afterTextChanged(Editable e) { }
        });
        list.setOnItemClickListener((parent, view, position, id) -> {
            String pkg = shown.get(position).packageName;
            dialog.dismiss();
            new AlertDialog.Builder(ctx())
                    .setTitle("确认创建")
                    .setMessage("为「" + label(pkg) + "」创建" + CloneSlots.description(slot)
                            + "（用户ID " + slot + "）？"
                            + (spaces.contains(slot) ? ""
                                    : "\n\n这是新槽位首次创建，约需十几秒，期间手势操作可能暂时无响应，请耐心等待，不要反复滑动或重启。"))
                    .setPositiveButton("创建", (d2, w2) -> operate(
                            CLI + " create " + pkg + " " + slot, "正在创建分身…"))
                    .setNegativeButton("取消", null)
                    .show();
        });
        dialog.show();
    }

    private void cloneActions(String pkg, int slot) {
        String[] items = slot == 999
                ? new String[]{"启动", "改名", "清除数据"}
                : new String[]{"启动", "改名", "清除数据", "删除分身"};
        new AlertDialog.Builder(ctx())
                .setTitle(label(pkg) + " · " + CloneSlots.description(slot))
                .setItems(items, (d, which) -> {
                    if (which == 0) operate(CLI + " start " + pkg + " " + slot, "正在启动…");
                    else if (which == 1) renameDialog(pkg, slot);
                    else if (which == 2) confirmClear(pkg, slot);
                    else confirmDelete(pkg, slot);
                })
                .show();
    }

    private void renameDialog(String pkg, int slot) {
        EditText input = new EditText(ctx());
        input.setHint("留空恢复默认名称");
        input.setSingleLine(true);
        new AlertDialog.Builder(ctx())
                .setTitle("改名 · " + label(pkg) + CloneSlots.description(slot).replace("分身 ", ""))
                .setView(input)
                .setPositiveButton("保存", (d, w) -> {
                    String name = input.getText().toString().trim().replace("'", "");
                    operate(CLI + " rename " + pkg + " " + slot
                            + (name.isEmpty() ? "" : " '" + name + "'"), "正在改名…");
                })
                .setNegativeButton("取消", null)
                .show();
    }

    private void confirmClear(String pkg, int slot) {
        new AlertDialog.Builder(ctx())
                .setTitle("清除数据")
                .setMessage("清除「" + label(pkg) + "」" + CloneSlots.description(slot)
                        + "的全部应用数据？分身本身保留，账号需重新登录。")
                .setPositiveButton("清除", (d, w) -> operate(
                        "pm clear --user " + slot + " " + pkg, "正在清除数据…"))
                .setNegativeButton("取消", null)
                .show();
    }

    private void confirmRemoveSpace(int slot) {
        new AlertDialog.Builder(ctx())
                .setTitle("删除整个槽位")
                .setMessage("删除" + CloneSlots.description(slot) + "（用户ID " + slot
                        + "）整个空间？该槽位全部应用分身和数据都会被清除。")
                .setPositiveButton("删除", (d, w) -> operate(
                        CLI + " remove-space " + slot, "正在删除槽位…"))
                .setNegativeButton("取消", null)
                .show();
    }

    private void confirmDelete(String pkg, int slot) {
        new AlertDialog.Builder(ctx())
                .setTitle("确认删除分身")
                .setMessage("删除「" + label(pkg) + "」的" + CloneSlots.description(slot)
                        + "（" + slot + "）？该分身的全部应用数据会被清除。")
                .setPositiveButton("删除", (d, w) -> operate(
                        CLI + " remove " + pkg + " " + slot, "正在删除分身…"))
                .setNegativeButton("取消", null)
                .show();
    }

    private void operate(String command, String doing) {
        if (busy) return;
        busy = true;
        statusView.setText(doing);
        LinearLayout box = column();
        box.setPadding(dp(24), dp(20), dp(24), dp(20));
        box.setBackground(panel(surface));
        android.widget.ProgressBar bar = new android.widget.ProgressBar(ctx());
        box.addView(bar, new LinearLayout.LayoutParams(-2, -2));
        TextView tip = text(box, doing + "\n系统正在处理，期间手势可能暂时无响应，请勿反复滑动或重启，完成后会自动恢复。",
                15, ink, false);
        tip.setPadding(0, dp(12), 0, 0);
        AlertDialog progress = new AlertDialog.Builder(ctx()).setView(box).create();
        progress.setCancelable(false);
        progress.setCanceledOnTouchOutside(false);
        if (progress.getWindow() != null)
            progress.getWindow().setBackgroundDrawable(
                    new android.graphics.drawable.ColorDrawable(android.graphics.Color.TRANSPARENT));
        progress.show();
        su(command, (out, code) -> {
            busy = false;
            progress.dismiss();
            Toast.makeText(ctx(), code == 0 ? "操作完成" : "操作失败（exit=" + code + "）",
                    Toast.LENGTH_LONG).show();
            statusView.setText(out);
            refresh();
        });
    }
}
