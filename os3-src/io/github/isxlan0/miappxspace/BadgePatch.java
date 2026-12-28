package io.github.cherwing.mixspacepp;

import android.content.Context;
import android.os.Build;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;

/** Loads the native Dart badge predicate extender in the launcher process. */
final class BadgePatch {
    private static boolean tried;

    static void install(String packageName) {
        if (tried || !"com.miui.home".equals(packageName)
                || Build.VERSION.SDK_INT < 37) return;
        tried = true;
        new Thread(() -> {
            for (int i = 0; i < 6; i++) {
                if (loadOnce()) return;
                try { Thread.sleep(3000); } catch (InterruptedException e) { return; }
            }
        }).start();
    }

    private static boolean loadOnce() {
        try {
            // The .so is deflate-compressed inside bridge.apk, so loading it
            // via the apk!/lib path fails. Extract to the launcher files dir
            // (not cache: service.sh clears launcher cache on version change
            // to re-render folder-preview badges, which must not delete the
            // extracted helper) and load from there.
            Context ctx = currentApplication();
            if (ctx == null) return false;
            File dir = ctx.getFilesDir();
            if (!dir.exists()) dir.mkdirs();
            File so = new File(dir, "libmixbadge.so");
            try (InputStream in = BadgePatch.class.getClassLoader()
                    .getResourceAsStream("lib/arm64-v8a/libmixbadge.so");
                 FileOutputStream out = new FileOutputStream(so)) {
                if (in == null) throw new IllegalStateException("so resource missing");
                byte[] buf = new byte[8192];
                int n;
                while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
            }
            so.setReadable(true, false);
            so.setExecutable(true, false);
            System.load(so.getAbsolutePath());
            Hooks.log(ProfileHook.TAG + ": badge patch helper loaded from " + so);
            return true;
        } catch (Throwable e) {
            Hooks.log(ProfileHook.TAG + ": badge patch helper failed: " + e);
            Hooks.log(e);
            return false;
        }
    }

    private static Context currentApplication() {
        try {
            Class<?> at = Class.forName("android.app.ActivityThread");
            Object app = at.getMethod("currentApplication").invoke(null);
            return app instanceof Context ? (Context) app : null;
        } catch (Throwable e) {
            return null;
        }
    }
}
