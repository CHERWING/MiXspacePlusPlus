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
 * HyperOS 3 SecurityCore UI injection. OS3 obfuscates androidx.preference and
 * the xspace fragments differently from OS4, so this hooks the OS3 classes by
 * their verified names (v6.k detail, v6.b account, t6.h list adapter,
 * x6.d resolver, s6.d uninstall listener) and drives preferences through the
 * OS3 letter-named API mapped from the OS3.0.306 ROM:
 *   Preference.I=setKey N=setTitle L=setSummary J=setOrder F=setEnabled
 *   O=setVisible H=setIcon(int) field a=context e=changeListener f=clickListener
 *   l=key s=persistent k=icon; PreferenceGroup.S=add W=removeAll X=remove;
 *   DropDownPreference.T=entries U=values W=setValue; TextPreference.T=setText;
 *   fragment J()=getContext H()=getActivity I0=findPreference K0=onCreatePreferences.
 */
final class Os3SecurityUi {
    private static final AtomicBoolean resetRunning = new AtomicBoolean();

    static void install(ClassLoader loader) throws Throwable {
        // Stock service must never adopt an extra CLONE when 999 is absent.
        HookReflect.findAndHookMethod("w7.a", loader, "C", UserManager.class, new HookCallback() {
            @Override protected void beforeHookedMethod(Param m) throws Throwable {
                if (m.args.length == 1 && m.args[0] instanceof UserManager)
                    m.setResult(Reflect.call(m.args[0], "getUserInfo", 999));
            }
        });
        HookReflect.findAndHookMethod("com.miui.xspace.service.XSpaceService", loader, "b",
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
        installList(loader);
        installDetail(loader);
        installResolver(loader);
        installReset(loader);
        Hooks.log(ProfileHook.TAG + ": OS3 security UI hooks ready");
    }

    // ---- dual-app list: t6.h.g(holder, position) ----
    private static void installList(ClassLoader loader) throws Throwable {
        Class<?> holder = HookReflect.findClass("androidx.recyclerview.widget.m1", loader);
        HookReflect.findAndHookMethod("t6.h", loader, "g", holder, int.class, new HookCallback() {
            @Override protected void afterHookedMethod(Param m) throws Throwable {
                if (m.hasThrowable() || m.args.length != 2 || !(m.args[1] instanceof Integer)) return;
                List<?> data = (List<?>) HookReflect.getObjectField(m.thisObject, "m");
                int position = (Integer) m.args[1];
                if (position < 0 || position >= data.size()) return;
                Object item = data.get(position);
                String pkg = (String) HookReflect.getObjectField(item, "b");
                if (pkg == null || !Registry.PACKAGE.matcher(pkg).matches()) return;
                View row = (View) HookReflect.getObjectField(m.args[0], "a");
                if (row == null) return;
                Context context = row.getContext();
                CharSequence label = (CharSequence) HookReflect.getObjectField(item, "a");
                row.setOnClickListener(v -> NativePages.open(context, pkg, -1));
                TextView title = (TextView) row.findViewById(resId(context, "title"));
                if (title != null) {
                    title.setText(label);
                    title.setContentDescription(label + "，点击管理分身");
                }
                View toggle = row.findViewById(resId(context, "sliding_button"));
                if (toggle != null) {
                    toggle.setVisibility(View.GONE); toggle.setEnabled(false); toggle.setClickable(false);
                }
                TextView summary = (TextView) row.findViewById(resId(context, "enable"));
                if (summary != null) { summary.setText("管理分身"); summary.setVisibility(View.VISIBLE); }
            }
        });
    }

    private static int resId(Context c, String name) {
        return c.getResources().getIdentifier(name, "id", "com.miui.securitycore");
    }

    // ---- detail page: v6.k ----
    private static void installDetail(ClassLoader loader) throws Throwable {
        HookReflect.findAndHookMethod("v6.k", loader, "K0", String.class, new HookCallback() {
            @Override protected void afterHookedMethod(Param m) throws Throwable {
                if (!m.hasThrowable()) setup(m.thisObject);
            }
        });
        HookReflect.findAndHookMethod("v6.k", loader, "m0", new HookCallback() {
            @Override protected void afterHookedMethod(Param m) throws Throwable {
                if (HookReflect.getAdditionalInstanceField(m.thisObject, "miapp.page") != null)
                    refresh(m.thisObject);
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
        return (Context) Reflect.call(fragment, "J");
    }
    private static Activity fragActivity(Object fragment) throws Exception {
        return (Activity) Reflect.call(fragment, "H");
    }
    private static Object screen(Object fragment) throws Exception {
        Object manager = HookReflect.getObjectField(fragment, "W");
        return HookReflect.getObjectField(manager, "g");
    }
    private static Object findPref(Object fragment, String key) throws Exception {
        return Reflect.call(fragment, "I0", key);
    }

    static Object pref(Context c, String type, String key, String title) throws Exception {
        Class<?> cls = HookReflect.findClass(type, c.getClassLoader());
        Object value;
        try { value = cls.getConstructor(Context.class).newInstance(c); }
        catch (NoSuchMethodException missing) {
            value = cls.getConstructor(Context.class, android.util.AttributeSet.class).newInstance(c, null);
        }
        Reflect.call(value, "I", key);
        Reflect.call(value, "N", title);
        Reflect.field(value, "s", false);
        return value;
    }

    interface Change { boolean run(Object value) throws Exception; }

    static void listener(Object pref, String fieldName, Change change) throws Exception {
        Field field = HookReflect.field(pref.getClass(), fieldName);
        Class<?> type = field.getType();
        Object proxy = Proxy.newProxyInstance(type.getClassLoader(), new Class<?>[]{type},
                (object, method, args) -> {
                    if (method.getName().equals("toString")) return "MiApp OS3 preference listener";
                    if (method.getName().equals("hashCode")) return System.identityHashCode(object);
                    if (method.getName().equals("equals")) return object == args[0];
                    try { return change.run(args.length > 1 ? args[1] : args[0]); }
                    catch (Exception e) {
                        SecurityUi.message((Context) HookReflect.getObjectField(pref, "a"), e);
                        return false;
                    }
                });
        field.set(pref, proxy);
    }

    private static void setup(Object fragment) throws Exception {
        Context c = fragContext(fragment);
        Activity activity = fragActivity(fragment);
        String pkg = activity.getIntent().getStringExtra("package_name");
        if (pkg == null) return;
        Object screen = screen(fragment);
        Object checkbox = findPref(fragment, "checkbox");
        Object personal = findPref(fragment, "xspace_setting");
        int selected = activity.getIntent().getIntExtra(NativePages.USER, -1);
        if (selected >= 0) {
            Reflect.call(screen, "W");
        } else {
            Reflect.call(checkbox, "N", "系统分身");
            Reflect.call(checkbox, "L", "使用系统提供分身,用户ID999,应用位ID为2");
            Reflect.call(checkbox, "J", 0);
            Reflect.call(personal, "J", 20);
        }
        Object category = pref(c, "miuix.preference.PreferenceCategory", "miapp.instances",
                selected < 0 ? "应用分身" : "分身管理");
        Reflect.call(category, "J", 10);
        Reflect.call(screen, "S", category);
        HookReflect.setAdditionalInstanceField(fragment, "miapp.page", category);
        if (selected < 0) {
            Object note = pref(c, "miuix.preference.PreferenceCategory", "miapp.limit",
                    "最多创建 9 个分身(系统提供1个+模块额外提供8个)");
            Reflect.call(note, "J", 11);
            Reflect.call(screen, "S", note);
            Object defaults = pref(c, "miuix.preference.DropDownPreference", "miapp.default", "默认打开应用");
            Reflect.call(personal, "S", defaults);
            HookReflect.setAdditionalInstanceField(fragment, "miapp.default", defaults);
            for (String field : new String[]{"A0", "B0", "C0"}) {
                Object row = HookReflect.getObjectField(fragment, field);
                if (row == null) continue;
                String key = (String) HookReflect.getObjectField(row, "l");
                if ("send".equals(key) || "login".equals(key) || "open".equals(key))
                    Reflect.call(row, "O", false);
            }
            if (!"com.tencent.mm".equals(pkg)) {
                Object row = HookReflect.getObjectField(fragment, "D0");
                if (row != null) Reflect.call(row, "O", false);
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
        Reflect.call(row, "T", (Object) entries);
        Reflect.call(row, "U", (Object) values);
        Reflect.field(row, "Z", values);
        int saved = prefs.getInt(savedKey, -1);
        if (saved >= 0 && !CloneSlots.contains(ids, saved)) {
            prefs.edit().remove(savedKey).apply(); saved = -1;
        }
        Reflect.call(row, "W", Integer.toString(custom ? ResolverDefaults.CUSTOM : saved));
        Reflect.call(row, "F", ids.length > 1);
        listener(row, "e", value -> {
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
        CharSequence label = c.getPackageManager()
                .getApplicationLabel(c.getPackageManager().getApplicationInfo(pkg, 0));
        Object category = HookReflect.getAdditionalInstanceField(fragment, "miapp.page");
        Reflect.call(category, "W");
        if (selected >= 0) {
            Object start = pref(c, "miuix.preference.TextPreference", "miapp.start",
                    "启动 " + CloneSlots.display(result, label, selected));
            Reflect.call(category, "S", start);
            listener(start, "f", value -> { SecurityUi.start(c, pkg, selected); return true; });
            Object rename = pref(c, "miuix.preference.TextPreference", "miapp.rename", "重命名分身");
            Reflect.call(rename, "L", "自定义桌面显示名称，清空恢复默认");
            Reflect.call(category, "S", rename);
            listener(rename, "f", value -> {
                SecurityUi.renameClone(activity, c, pkg, selected, label.toString(), category);
                return true;
            });
            Object remove = pref(c, "miuix.preference.TextPreference", "miapp.remove", "删除这个分身");
            Reflect.call(category, "S", remove);
            listener(remove, "f", value -> {
                Reflect.call(remove, "N", "确认删除 " + CloneSlots.display(result, label, selected));
                Reflect.call(remove, "L", "删除会清除这个分身的全部应用数据，再次点击确认。");
                listener(remove, "f", again -> {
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
            Reflect.field(row, "k", new android.graphics.drawable.BitmapDrawable(c.getResources(), bitmap));
            Reflect.call(row, "o");
            Reflect.call(row, "T", exists ? "已创建" : "点击创建");
            Reflect.call(row, "F", exists || id == next);
            Reflect.call(category, "S", row);
            listener(row, "f", value -> {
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
            Reflect.call(row, "L", "旧版本分身，可进入清理");
            Reflect.call(category, "S", row);
            listener(row, "f", value -> { NativePages.open(c, pkg, id); return true; });
        }
        Object personal = findPref(fragment, "xspace_setting");
        Reflect.call(personal, "F", ids.length > 1);
        Object defaults = HookReflect.getAdditionalInstanceField(fragment, "miapp.default");
        if (defaults != null) dropdown(fragment, defaults, "*", ids, label, result);
        Class<?> settings = HookReflect.findClass("android.provider.MiuiSettings$XSpace", c.getClassLoader());
        for (String field : new String[]{"A0", "B0", "C0"}) {
            Object row = HookReflect.getObjectField(fragment, field);
            if (row == null) continue;
            String key = (String) HookReflect.getObjectField(row, "l");
            String resolverKey = (String) HookReflect.callStaticMethod(settings, "getSettingAppType", key);
            if (resolverKey != null && !resolverKey.isEmpty())
                dropdown(fragment, row, resolverKey, ids, label, result);
        }
        Object checkbox = findPref(fragment, "checkbox");
        Reflect.call(checkbox, "setChecked", CloneSlots.contains(ids, 999));
    }

    // ---- resolver: x6.d ----
    private static void installResolver(ClassLoader loader) throws Throwable {
        HookReflect.findAndHookMethod("x6.d", loader, "run", new HookCallback() {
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
        Reflect.call(builder, "c", false);
        Reflect.call(builder, "h");
        Reflect.call(builder, "w", "选择要使用的应用");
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
        Reflect.call(builder, "x", content);
        Reflect.call(builder, "l", android.R.string.cancel,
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

    // ---- account reset: v6.b + s6.d + dialog builder ----
    private static void installReset(ClassLoader loader) throws Throwable {
        HookReflect.findAndHookMethod("miuix.appcompat.app.l", loader, "i", int.class, new HookCallback() {
            @Override protected void beforeHookedMethod(Param m) throws Throwable {
                Object params = HookReflect.getObjectField(m.thisObject, "a");
                Context c = (Context) HookReflect.getObjectField(params, "mContext");
                int stopId = c.getResources().getIdentifier(
                        "stop_xspace_alert_content", "string", "com.miui.securitycore");
                if (!Integer.valueOf(stopId).equals(m.args[0])) return;
                Reflect.call(m.thisObject, "j",
                        "确认后将删除系统分身、全部系统以及模块提供的新增分身及其数据，请谨慎删除！！！");
                m.setResult(null);
            }
        });
        HookReflect.findAndHookMethod("v6.b", loader, "K0", String.class, new HookCallback() {
            @Override protected void afterHookedMethod(Param m) throws Throwable {
                if (m.hasThrowable()) return;
                int[] ids = ProfileRpc.call("reset-plan", null, -1).getIntArray("ids");
                if (ids == null || ids.length == 0) return;
                Object category = HookReflect.getObjectField(m.thisObject, "x0");
                Object row = HookReflect.getObjectField(m.thisObject, "y0");
                if (category == null || row == null) return;
                Reflect.call(category, "S", row);
                Reflect.call(row, "L", "删除系统提供分身及全部模块所新增分身。");
            }
        });
        HookReflect.findAndHookMethod("s6.d", loader, "onClick",
                DialogInterface.class, int.class, new HookCallback() {
            @Override protected void beforeHookedMethod(Param m) throws Throwable {
                if (HookReflect.getIntField(m.thisObject, "a") != 0
                        || !Integer.valueOf(-1).equals(m.args[1])) return;
                Activity activity = (Activity) HookReflect.getObjectField(m.thisObject, "b");
                if (!activity.getClass().getName()
                        .equals("com.miui.xspace.ui.activity.XSpaceUninstallActivity")) return;
                m.setResult(null);
                if (!resetRunning.compareAndSet(false, true)) return;
                ((DialogInterface) m.args[0]).dismiss();
                SecurityUi.async(activity, "正在删除全部分身及数据…", () -> {
                    try { ProfileRpc.call("reset", null, -1); }
                    finally { resetRunning.set(false); }
                }, () -> {
                    activity.getSharedPreferences("miapp_xspace_defaults", 0).edit().clear().commit();
                    android.provider.Settings.Secure.putInt(
                            activity.getContentResolver(), "xSpace_used", 0);
                    android.widget.Toast.makeText(activity,
                            "已删除多开账户及全部分身,请重启设备。",
                            android.widget.Toast.LENGTH_LONG).show();
                    activity.finish();
                });
            }
        });
    }
}
