package io.github.cherwing.mixspacepp;

import android.app.Activity;
import android.os.UserManager;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.os.UserHandle;
import android.view.View;
import android.widget.CheckBox;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.List;
import java.util.concurrent.atomic.AtomicBoolean;

/**
 * HyperOS 4 (SDK 37) SecurityCore UI injection, verified against the
 * shennong OS4.0.2.0.XNBCNXM jadx sample (rom-audit/):
 *   detail fragment l3.l onCreatePreferences(Bundle,String)/onResume,
 *   fields b=xspace_setting category, c=checkbox, d/e/f=send/login/open
 *   DropDownPreference, g=setting TextPreference;
 *   stock profile resolver K3.a.p(UserManager) (NOT F3.a: that class has
 *   no such method and hooking it threw before the detail hook installed,
 *   which is why no nine slots appeared);
 *   XSpaceService.a(XSpaceService,String,boolean) static;
 *   androidx Preference plain names (setKey/setTitle/setSummary/setOrder/
 *   setEnabled/setVisible/setIcon/setPersistent/getKey/getContext,
 *   setOnPreferenceChange/ClickListener), PreferenceGroup g=addPreference
 *   j=removeAll k=removePreference, miuix DropDownPreference h=entries
 *   i=entryValues j=summaries k=setValue, TextPreference h=setText.
 *   Preference keys in the stock XML: checkbox / xspace_setting /
 *   send / login / open / setting (l3.l.q renames send/login/open keys
 *   per app, e.g. weixin_pay/weixin_share/weixin_open for WeChat).
 */
final class Os4SecurityUi {
    private static final AtomicBoolean resetRunning = new AtomicBoolean();

    static void install(ClassLoader loader) throws Throwable {
        // Detail page first: it is the visible nine-slot injection, and a
        // failure in either stock-service guard below must not prevent it.
        installDetail(loader);
        try {
        // Stock service must never adopt an extra CLONE when 999 is absent.
        HookReflect.findAndHookMethod("K3.a", loader, "p", UserManager.class, new HookCallback() {
            @Override protected void beforeHookedMethod(Param m) throws Throwable {
                if (m.args.length == 1 && m.args[0] instanceof UserManager)
                    m.setResult(Reflect.call(m.args[0], "getUserInfo", 999));
            }
        });
        HookReflect.findAndHookMethod("com.miui.xspace.service.XSpaceService", loader, "a",
                HookReflect.findClass("com.miui.xspace.service.XSpaceService", loader),
                String.class, boolean.class, new HookCallback() {
            @Override protected void beforeHookedMethod(Param m) throws Throwable {
                if (m.args.length != 3 || !(m.args[1] instanceof String) || !(m.args[2] instanceof Boolean)) return;
                String pkg = (String) m.args[1]; boolean enable = (Boolean) m.args[2];
                int[] ids = ProfileRpc.call("instances", pkg, -1).getIntArray("ids");
                if (enable && !CloneSlots.contains(ids, 999)) {
                    try { CloneSlots.requireCreate(ids, 999); } catch (Exception e) { m.setThrowable(e); }
                } else if (!enable) {
                    for (int id : ids) if (id != 0 && id != 999) {
                        m.setThrowable(new IllegalStateException("请先删除其余分身，再删除系统分身。")); break;
                    }
                }
            }
        });
        } catch (Throwable e) {
            Hooks.log(ProfileHook.TAG + ": OS4 stock-service guard failed: " + e);
            Hooks.log(e);
        }
        try {
            installResolver(loader);
        } catch (Throwable e) {
            Hooks.log(ProfileHook.TAG + ": OS4 resolver hook failed: " + e);
            Hooks.log(e);
        }
        Hooks.log(ProfileHook.TAG + ": OS4 security UI hooks ready");
    }

    // ---- resolver: n3.d (OS4 sample p081n3/d.java) ----
    // Stock run() only ever shows main user + 999 (app1/app2 rows), so
    // extra clones never appear in share/open-with. Fields match OS3
    // x6.d: b=activity, c=outer, d=original, e=aim pkg, h=dialog
    // builder; a(int) launches. Builder letters shifted vs OS3:
    // d(false)=cancelable, i()=icon, y(title), z(view), n(cancel).
    private static void installResolver(ClassLoader loader) throws Throwable {
        HookReflect.findAndHookMethod("n3.d", loader, "run", new HookCallback() {
            @Override protected void beforeHookedMethod(Param m) throws Throwable {
                Intent outer = (Intent) HookReflect.getObjectField(m.thisObject, "c");
                String pkg = outer.getStringExtra("android.intent.extra.xspace_resolver_activity_aim_package");
                if (pkg == null) return;
                Bundle result = ProfileRpc.call("instances", pkg, -1);
                int[] ids = result.getIntArray("ids");
                if (ids == null || ids.length < 2) return;
                chooser(m.thisObject, outer, pkg, ids, result);
                m.setResult(null);
            }
        });
        Hooks.log(ProfileHook.TAG + ": OS4 resolver hook ready");
    }

    private static void chooser(Object runner, Intent outer, String pkg, int[] ids, Bundle names)
            throws Exception {
        Activity activity = (Activity) HookReflect.getObjectField(runner, "b");
        Context context = activity;
        Intent original = outer.getParcelableExtra("android.intent.extra.xspace_resolver_activity_original_intent");
        if (original == null) throw new IllegalArgumentException("Missing original Intent");
        HookReflect.setObjectField(runner, "d", original);
        HookReflect.setObjectField(runner, "e", pkg);
        String key = original.getComponent() == null ? pkg : original.getComponent().getClassName();
        String calling = original.getStringExtra("miui.intent.extra.xspace_resolver_activity_calling_package");
        if ("com.miui.voiceassist".equals(calling) || "com.google.android.googlequicksearchbox".equals(calling))
            key = calling + "-" + pkg;
        final String savedKey = pkg + "|" + key;
        SharedPreferences prefs = context.getSharedPreferences("miapp_xspace_defaults", 0);
        Class<?> settings = HookReflect.findClass("android.provider.MiuiSettings$XSpace", context.getClassLoader());
        int ask = (Integer) HookReflect.callStaticMethod(settings, "getAskType", context, key);
        int saved = outer.getBooleanExtra(ProfileRouting.FORCE_ASK, false) ? ResolverDefaults.ASK
                : ResolverDefaults.selected(prefs.getAll(), pkg, key, ask, ids);
        for (int id : ids) if (id == saved) { launch(runner, original, outer, id); return; }
        Object builder = HookReflect.getObjectField(runner, "h");
        Reflect.call(builder, "d", false);
        Reflect.call(builder, "i");
        Reflect.call(builder, "y", "选择要使用的应用");
        LinearLayout content = new LinearLayout(context);
        content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(SecurityUi.dp(context, 20), SecurityUi.dp(context, 6),
                SecurityUi.dp(context, 20), SecurityUi.dp(context, 8));
        CheckBox remember = new CheckBox(context);
        remember.setText("下次默认选择此项，不再提示");
        LinearLayout list = new LinearLayout(context);
        list.setOrientation(LinearLayout.VERTICAL);
        CharSequence label = context.getPackageManager()
                .getApplicationLabel(context.getPackageManager().getApplicationInfo(pkg, 0));
        for (int id : ids) {
            LinearLayout row = new LinearLayout(context);
            row.setGravity(android.view.Gravity.CENTER_VERTICAL);
            row.setPadding(SecurityUi.dp(context, 8), SecurityUi.dp(context, 12),
                    SecurityUi.dp(context, 8), SecurityUi.dp(context, 12));
            ImageView image = new ImageView(context);
            android.graphics.drawable.Drawable fresh = context.getPackageManager().getApplicationIcon(pkg);
            image.setImageDrawable(id == 0 ? fresh
                    : context.getPackageManager().getUserBadgedIcon(fresh, (UserHandle) HookReflect.newInstance(UserHandle.class, id)));
            row.addView(image, new LinearLayout.LayoutParams(
                    SecurityUi.dp(context, 48), SecurityUi.dp(context, 48)));
            TextView text = new TextView(context);
            text.setText(CloneSlots.display(names, label, id));
            text.setTextSize(17);
            text.setPadding(SecurityUi.dp(context, 16), 0, 0, 0);
            row.addView(text);
            row.setContentDescription(label + "，" + SecurityUi.name(id));
            row.setOnClickListener(v -> {
                try {
                    if (remember.isChecked()) prefs.edit().putInt(savedKey, id).apply();
                    launch(runner, original, outer, id);
                } catch (Exception e) { SecurityUi.message(context, e); }
            });
            list.addView(row);
        }
        ScrollView scroll = new ScrollView(context);
        scroll.addView(list);
        content.addView(scroll, new LinearLayout.LayoutParams(-1,
                Math.min(SecurityUi.dp(context, 360), SecurityUi.dp(context, 76) * ids.length)));
        content.addView(remember);
        Reflect.call(builder, "z", content);
        int cancel = context.getResources().getIdentifier(
                "cancel_button", "string", "com.miui.securitycore");
        Reflect.call(builder, "n", cancel != 0 ? cancel : android.R.string.cancel,
                (DialogInterface.OnClickListener) (d, n) -> activity.finish());
    }

    private static void launch(Object runner, Intent original, Intent outer, int id) throws Exception {
        Class<?> compat = HookReflect.findClass("miui.securityspace.XSpaceIntentCompat",
                runner.getClass().getClassLoader());
        HookReflect.callStaticMethod(compat, "prepareToLeaveUser", original,
                outer.getIntExtra("io.github.cherwing.mixspacepp.source_user", 0));
        original.putExtra("android.intent.extra.xspace_userid_selected", true);
        original.putExtra("android.intent.extra.picked_user_id", id);
        android.util.Log.i(ProfileHook.TAG, "Selected package=" + original.getComponent()
                + " actualUser=" + id);
        Reflect.call(runner, "a", id);
    }

    private static int resId(Context c, String name) {
        return c.getResources().getIdentifier(name, "id", "com.miui.securitycore");
    }

    // ---- detail page: l3.l ----
    private static void installDetail(ClassLoader loader) throws Throwable {
        HookReflect.findAndHookMethod("l3.l", loader, "onCreatePreferences", Bundle.class, String.class, new HookCallback() {
            @Override protected void afterHookedMethod(Param m) {
                if (m.hasThrowable()) {
                    Hooks.log(ProfileHook.TAG + ": OS4 detail setup skipped, stock threw");
                    return;
                }
                try {
                    setup(m.thisObject);
                    Hooks.log(ProfileHook.TAG + ": OS4 detail setup ok");
                } catch (Throwable e) {
                    Hooks.log(ProfileHook.TAG + ": OS4 detail setup failed: " + e);
                    Hooks.log(e);
                }
            }
        });
        HookReflect.findAndHookMethod("l3.l", loader, "onResume", new HookCallback() {
            @Override protected void afterHookedMethod(Param m) {
                try {
                    if (HookReflect.getAdditionalInstanceField(m.thisObject, "miapp.page") != null)
                        refresh(m.thisObject);
                } catch (Throwable e) {
                    Hooks.log(ProfileHook.TAG + ": OS4 detail refresh failed: " + e);
                    Hooks.log(e);
                }
            }
        });
        HookReflect.findAndHookMethod("com.miui.xspace.ui.activity.XSpaceDefaultAppActivity", loader,
                "onCreate", Bundle.class, new HookCallback() {
            @Override protected void afterHookedMethod(Param m) {
                Activity activity = (Activity) m.thisObject;
                int id = activity.getIntent().getIntExtra(NativePages.USER, -1);
                if (id >= 0) {
                    TextView title = (TextView) activity.findViewById(resId(activity, "name"));
                    if (title != null) title.setText(CloneSlots.label(title.getText(), id));
                }
                if (activity.getIntent().hasExtra(NativePages.STOCK)) try {
                    if (!Integer.valueOf(0).equals(Reflect.call(activity, "getLaunchedFromUid")))
                        throw new SecurityException("仅 root 命令可调用系统分身创建入口。");
                    activity.getIntent().removeExtra(NativePages.STOCK);
                    String pkg = activity.getIntent().getStringExtra("package_name");
                    SecurityUi.async(activity, "正在创建系统分身…",
                            () -> StockClone.change(activity, pkg, true), activity::finish);
                } catch (Exception e) { SecurityUi.message(activity, e); }
            }
        });
    }

    private static Context fragContext(Object fragment) throws Exception {
        return (Context) Reflect.call(fragment, "getContext");
    }
    private static Activity fragActivity(Object fragment) throws Exception {
        return (Activity) Reflect.call(fragment, "getActivity");
    }
    private static Object screen(Object fragment) throws Exception {
return Reflect.call(fragment, "getPreferenceScreen");
    }
    private static Object findPref(Object fragment, String key) throws Exception {
        return Reflect.call(fragment, "findPreference", key);
    }

    /** Obfuscated field read that must never abort setup/refresh. */
    private static Object fieldOrNull(Object fragment, String field) {
        try { return HookReflect.getObjectField(fragment, field); }
        catch (Throwable e) {
            Hooks.log(ProfileHook.TAG + ": OS4 detail field " + field + " unreadable: " + e);
            return null;
        }
    }

    static Object pref(Context c, String type, String key, String title) throws Exception {
        Class<?> cls = HookReflect.findClass(type, c.getClassLoader());
        Object value;
        try { value = cls.getConstructor(Context.class).newInstance(c); }
        catch (NoSuchMethodException missing) {
            value = cls.getConstructor(Context.class, android.util.AttributeSet.class).newInstance(c, null);
        }
        Reflect.call(value, "setKey", key);
        Reflect.call(value, "setTitle", title);
        Reflect.call(value, "setPersistent", false);
        return value;
    }

    interface Change { boolean run(Object value) throws Exception; }

    static void listener(Object pref, String setter, Change change) throws Exception {
        Method setterMethod = null;
        for (Method mm : pref.getClass().getMethods())
            if (mm.getName().equals(setter) && mm.getParameterTypes().length == 1) setterMethod = mm;
        if (setterMethod == null)
            throw new NoSuchMethodException(pref.getClass().getName() + "." + setter);
        Class<?> type = setterMethod.getParameterTypes()[0];
        Object proxy = Proxy.newProxyInstance(type.getClassLoader(), new Class<?>[]{type},
                (object, method, args) -> {
                    if (method.getName().equals("toString")) return "MiApp OS3 preference listener";
                    if (method.getName().equals("hashCode")) return System.identityHashCode(object);
                    if (method.getName().equals("equals")) return object == args[0];
                    try { return change.run(args.length > 1 ? args[1] : args[0]); }
                    catch (Exception e) {
                        SecurityUi.message((Context) Reflect.call(pref, "getContext"), e);
                        return false;
                    }
                });
        setterMethod.invoke(pref, proxy);
    }

    private static void setup(Object fragment) throws Exception {
        Context c = fragContext(fragment);
        Activity activity = fragActivity(fragment);
        String pkg = activity.getIntent().getStringExtra("package_name");
        if (pkg == null) {
            Hooks.log(ProfileHook.TAG + ": OS4 detail setup skipped, no package_name");
            return;
        }
        Object screen = screen(fragment);
        Object checkbox = findPref(fragment, "checkbox");
        Object personal = findPref(fragment, "xspace_setting");
        Hooks.log(ProfileHook.TAG + ": OS4 detail setup pkg=" + pkg
                + " screen=" + (screen != null) + " checkbox=" + (checkbox != null)
                + " xspace_setting=" + (personal != null));
        if (screen == null) throw new IllegalStateException("getPreferenceScreen() null");
        int selected = activity.getIntent().getIntExtra(NativePages.USER, -1);
        if (selected >= 0) {
            Reflect.call(screen, "j");
        } else if (checkbox != null && personal != null) {
            Reflect.call(checkbox, "setTitle", "系统分身");
            Reflect.call(checkbox, "setSummary", "使用系统提供分身,用户ID999,应用位ID为2");
            Reflect.call(checkbox, "setOrder", 0);
            Reflect.call(personal, "setOrder", 20);
        }
        Object category = pref(c, "miuix.preference.PreferenceCategory", "miapp.instances",
                selected < 0 ? "应用分身" : "分身管理");
        Reflect.call(category, "setOrder", 10);
        Reflect.call(screen, "g", category);
        HookReflect.setAdditionalInstanceField(fragment, "miapp.page", category);
        if (selected < 0) {
            Object note = pref(c, "miuix.preference.PreferenceCategory", "miapp.limit",
                    "最多创建 9 个分身(系统提供1个+模块额外提供8个)");
            Reflect.call(note, "setOrder", 11);
            Reflect.call(screen, "g", note);
            Object defaults = pref(c, "miuix.preference.DropDownPreference", "miapp.default", "默认打开应用");
            if (personal != null) Reflect.call(personal, "g", defaults);
            else Reflect.call(screen, "g", defaults);
            HookReflect.setAdditionalInstanceField(fragment, "miapp.default", defaults);
            for (String field : new String[]{"d", "e", "f"}) {
                Object row = fieldOrNull(fragment, field);
                if (row == null) continue;
                String key = (String) Reflect.call(row, "getKey");
                if ("send".equals(key) || "login".equals(key) || "open".equals(key))
                    Reflect.call(row, "setVisible", false);
            }
            if (!"com.tencent.mm".equals(pkg)) {
                Object row = fieldOrNull(fragment, "g");
                if (row != null) Reflect.call(row, "setVisible", false);
            }
        }
        refresh(fragment);
    }

    private static void dropdown(Object fragment, Object row, String resolverKey, int[] ids,
                                 CharSequence label, Bundle names) throws Exception {
        Context c = fragContext(fragment);
        Activity activity = fragActivity(fragment);
        String pkg = activity.getIntent().getStringExtra("package_name");
        SharedPreferences prefs = c.getSharedPreferences("miapp_xspace_defaults", 0);
        String savedKey = pkg + "|" + resolverKey;
        boolean custom = "*".equals(resolverKey) && ResolverDefaults.hasOverrides(prefs.getAll(), pkg);
        String[] entries = new String[ids.length + 1 + (custom ? 1 : 0)];
        String[] values = new String[entries.length];
        entries[0] = "每次询问"; values[0] = "-1";
        for (int i = 0; i < ids.length; i++) {
            entries[i + 1] = CloneSlots.display(names, label, ids[i]);
            values[i + 1] = Integer.toString(ids[i]);
        }
        if (custom) {
            entries[entries.length - 1] = "按已记住的选择";
            values[values.length - 1] = Integer.toString(ResolverDefaults.CUSTOM);
        }
        String[] summaries = new String[entries.length];
        summaries[0] = "每次打开时选择";
        for (int i = 0; i < ids.length; i++) summaries[i + 1] = "用户ID " + ids[i];
        if (custom) summaries[summaries.length - 1] = "沿用已记住的选择";
        Reflect.call(row, "h", (Object) entries);
        Reflect.call(row, "i", (Object) values);
        Reflect.call(row, "j", (Object) summaries);
        int saved = prefs.getInt(savedKey, -1);
        if (saved >= 0 && !CloneSlots.contains(ids, saved)) {
            prefs.edit().remove(savedKey).apply(); saved = -1;
        }
        Reflect.call(row, "k", Integer.toString(custom ? ResolverDefaults.CUSTOM : saved));
        Reflect.call(row, "setEnabled", ids.length > 1);
        listener(row, "setOnPreferenceChangeListener", value -> {
            int user = Integer.parseInt(value.toString());
            if (user == ResolverDefaults.CUSTOM) return false;
            SharedPreferences.Editor edit = prefs.edit();
            if ("*".equals(resolverKey))
                for (String key : prefs.getAll().keySet())
                    if (key.startsWith(pkg + "|")) edit.remove(key);
            edit.putInt(savedKey, user).apply();
            Class<?> settings = HookReflect.findClass("android.provider.MiuiSettings$XSpace", c.getClassLoader());
            HookReflect.callStaticMethod(settings, "setAskType", c, resolverKey,
                    user == 0 ? 1 : user == 999 ? 2 : 0);
            return true;
        });
    }

    private static void refresh(Object fragment) throws Exception {
        Context c = fragContext(fragment);
        Activity activity = fragActivity(fragment);
        if (activity == null || !SecurityUi.valid(c)) return;
        String pkg = activity.getIntent().getStringExtra("package_name");
        int selected = activity.getIntent().getIntExtra(NativePages.USER, -1);
        Bundle result = ProfileRpc.call("instances", pkg, -1);
        int[] ids = result.getIntArray("ids");
        if (ids == null) ids = new int[]{0};
        CharSequence label = c.getPackageManager()
                .getApplicationLabel(c.getPackageManager().getApplicationInfo(pkg, 0));
        Object category = HookReflect.getAdditionalInstanceField(fragment, "miapp.page");
        if (category == null) {
            Hooks.log(ProfileHook.TAG + ": OS4 detail refresh skipped, no miapp.page");
            return;
        }
        Reflect.call(category, "j");
        if (selected >= 0) {
            Object start = pref(c, "miuix.preference.TextPreference", "miapp.start",
                    "启动 " + CloneSlots.display(result, label, selected));
            Reflect.call(category, "g", start);
            listener(start, "setOnPreferenceClickListener", value -> { SecurityUi.start(c, pkg, selected); return true; });
            Object rename = pref(c, "miuix.preference.TextPreference", "miapp.rename", "重命名分身");
            Reflect.call(rename, "setSummary", "自定义桌面显示名称，清空恢复默认");
            Reflect.call(category, "g", rename);
            listener(rename, "setOnPreferenceClickListener", value -> {
                SecurityUi.renameClone(activity, c, pkg, selected, label.toString(), category);
                return true;
            });
            Object remove = pref(c, "miuix.preference.TextPreference", "miapp.remove", "删除这个分身");
            Reflect.call(category, "g", remove);
            listener(remove, "setOnPreferenceClickListener", value -> {
                Reflect.call(remove, "setTitle", "确认删除 " + CloneSlots.display(result, label, selected));
                Reflect.call(remove, "setSummary", "删除会清除这个分身的全部应用数据，再次点击确认。");
                listener(remove, "setOnPreferenceClickListener", again -> {
                    SecurityUi.async(c, "正在删除分身…", () -> {
                        Bundle r = ProfileRpc.call("remove", pkg, selected);
                        if (r.getBoolean("stock")) StockClone.change(c, pkg, false);
                    }, activity::finish);
                    return true;
                });
                return true;
            });
            return;
        }
        int next = -1;
        try { next = CloneSlots.next(ids); } catch (IllegalStateException ignored) { }
        for (int id : CloneSlots.USERS) {
            boolean exists = CloneSlots.contains(ids, id);
            Object row = pref(c, "miuix.preference.TextPreference", "miapp.user." + id,
                    CloneSlots.display(result, label, id));
            android.graphics.drawable.Drawable icon = c.getPackageManager().getApplicationIcon(pkg);
            int size = SecurityUi.dp(c, 40);
            android.graphics.Bitmap bitmap = android.graphics.Bitmap.createBitmap(
                    size, size, android.graphics.Bitmap.Config.ARGB_8888);
            icon.setBounds(0, 0, size, size);
            icon.draw(new android.graphics.Canvas(bitmap));
            Reflect.call(row, "setIcon", new android.graphics.drawable.BitmapDrawable(c.getResources(), bitmap));
            
            Reflect.call(row, "h", exists ? "已创建" : "点击创建");
            Reflect.call(row, "setEnabled", exists || id == next);
            Reflect.call(category, "g", row);
            listener(row, "setOnPreferenceClickListener", value -> {
                if (exists) NativePages.open(c, pkg, id);
                else SecurityUi.async(c, "正在创建 " + CloneSlots.label(label, id) + "…", () -> {
                    Bundle r = ProfileRpc.call("add", pkg, -1);
                    if (r.getBoolean("stock")) StockClone.change(c, pkg, true);
                    else SecurityUi.prepareClone(r.getInt("user"));
                }, () -> {
                    try { refresh(fragment); } catch (Exception e) { SecurityUi.message(c, e); }
                });
                return true;
            });
        }
        for (int id : ids) if (id != 0 && !CloneSlots.allowed(id)) {
            Object row = pref(c, "miuix.preference.TextPreference", "miapp.legacy." + id,
                    CloneSlots.label(label, id));
            Reflect.call(row, "setSummary", "旧版本分身，可进入清理");
            Reflect.call(category, "g", row);
            listener(row, "setOnPreferenceClickListener", value -> { NativePages.open(c, pkg, id); return true; });
        }
        Object personal = findPref(fragment, "xspace_setting");
        if (personal != null) Reflect.call(personal, "setEnabled", ids.length > 1);
        Object defaults = HookReflect.getAdditionalInstanceField(fragment, "miapp.default");
        if (defaults != null) dropdown(fragment, defaults, "*", ids, label, result);
        Class<?> settings = HookReflect.findClass("android.provider.MiuiSettings$XSpace", c.getClassLoader());
        for (String field : new String[]{"d", "e", "f"}) {
            Object row = fieldOrNull(fragment, field);
            if (row == null) continue;
            String key = (String) Reflect.call(row, "getKey");
            String resolverKey = (String) HookReflect.callStaticMethod(settings, "getSettingAppType", key);
            if (resolverKey != null && !resolverKey.isEmpty())
                dropdown(fragment, row, resolverKey, ids, label, result);
        }
        Object checkbox = findPref(fragment, "checkbox");
        if (checkbox != null)
            Reflect.call(checkbox, "setChecked", CloneSlots.contains(ids, 999));
    }

}
