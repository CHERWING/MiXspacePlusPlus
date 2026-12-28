package io.github.cherwing.mixspacepp;

import android.os.Binder;
import java.io.File;
import java.io.FileInputStream;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.Map;
import java.util.Properties;

/**
 * "Hide original clone icons" switch. When on, launcher activity lists
 * served to MiuiHome drop the 999~991 clone entries, so only the
 * module's badge shortcuts stay on the desktop. The clones themselves
 * are untouched and still launch (e.g. via the shortcuts).
 *
 * State lives in ui.properties under the registry dir so system_server
 * (DisplayHooks) can read it; the management page writes it via su.
 */
final class HideIcons {
    static final String KEY = "hide_original_icons";

    private static volatile boolean cached;
    private static volatile java.util.Set<String> cachedOnes =
            java.util.Collections.emptySet();
    private static volatile long stamp = -1;
    private static final Map<Integer, Boolean> homeUids = new HashMap<>();

    private static File file() {
        File dir = new File("/data/system/miapp_xspace");
        if (!dir.isDirectory()) {
            File alt = new File("/data/system/miapp_instances");
            if (alt.isDirectory()) dir = alt;
        }
        return new File(dir, "ui.properties");
    }

    static boolean enabled() {
        try {
            File f = file();
            long mtime = f.lastModified();
            if (mtime == stamp) return cached;
            boolean value = false;
            java.util.Set<String> ones = new java.util.HashSet<>();
            if (f.isFile()) {
                Properties p = new Properties();
                try (FileInputStream in = new FileInputStream(f)) {
                    p.load(in);
                }
                value = "1".equals(p.getProperty(KEY));
                String list = p.getProperty("hide_icons", "");
                for (String item : list.split(","))
                    if (!item.trim().isEmpty()) ones.add(item.trim());
            }
            cached = value;
            cachedOnes = ones;
            stamp = mtime;
            return value;
        } catch (Throwable e) {
            return false;
        }
    }

    /** True only when the binder caller is the MiuiHome process. */
    static boolean homeCaller() {
        int uid = Binder.getCallingUid();
        synchronized (homeUids) {
            Boolean known = homeUids.get(uid);
            if (known != null) return known;
        }
        boolean home = false;
        try {
            Class<?> sm = Class.forName("android.os.ServiceManager");
            Method getService = sm.getMethod("getService", String.class);
            Object binder = getService.invoke(null, "package");
            Class<?> stub = Class.forName("android.content.pm.IPackageManager$Stub");
            Method asInterface = stub.getMethod("asInterface",
                    Class.forName("android.os.IBinder"));
            Object pm = asInterface.invoke(null, binder);
            Method getPackages = pm.getClass().getMethod("getPackagesForUid", int.class);
            String[] packages = (String[]) getPackages.invoke(pm, uid);
            if (packages != null) {
                for (String pkg : packages) {
                    if ("com.miui.home".equals(pkg)) { home = true; break; }
                }
            }
        } catch (Throwable ignored) { }
        synchronized (homeUids) {
            homeUids.put(uid, home);
        }
        return home;
    }

    static boolean shouldHide() {
        return enabled() && homeCaller();
    }

    /** Global switch, or this exact clone is in the per-clone hide list. */
    static boolean shouldHide(String pkg, int slot) {
        if (!homeCaller()) return false;
        if (enabled()) return true;
        return pkg != null && cachedOnes.contains(pkg + "@" + slot);
    }
}
