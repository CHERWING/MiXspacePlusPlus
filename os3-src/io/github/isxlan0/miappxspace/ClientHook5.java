package io.github.cherwing.mixspacepp;

import android.content.pm.ActivityInfo;
import android.content.pm.ApplicationInfo;
import android.os.UserHandle;

/**
 * Real-time clone title numbering in the launcher process.
 *
 * OS4 MiuiHome is Flutter: its Java/plugin layer builds the icon DTOs, and
 * the Dart render layer caches titles, so rewriting the launcher TSV and
 * force-stopping home was the only way renames/numbers appeared. Instead,
 * patch every Java label entry point the launcher can read a title from
 * (LauncherActivityInfo.getLabel, PackageItemInfo.loadLabel,
 * ApplicationPackageManager.getApplicationLabel) and append the clone
 * number at read time. No launcher restart, no stale cache: the next
 * DTO build already carries Muse2/Muse3/Muse4.
 */
final class ClientHook$5 extends HookCallback {
    @Override protected void afterHookedMethod(Param param) throws Throwable {
        if (param.hasThrowable()) return;
        Object result = param.getResult();
        if (!(result instanceof CharSequence)) return;
        int userId = userIdOf(param);
        if (userId != 999 && !ProfileRpc.extra(userId)) return;
        String label = result.toString();
        String suffix = String.valueOf(1001 - userId);
        if (label.endsWith(suffix)) return;
        param.setResult(CloneSlots.label(label, userId));
    }

    private static int userIdOf(Param param) {
        try {
            Object self = param.thisObject;
            if (self != null
                    && "android.content.pm.LauncherActivityInfo"
                            .equals(self.getClass().getName())) {
                Object user = Reflect.call(self, "getUser");
                if (user instanceof UserHandle)
                    return ((Integer) Reflect.call(user, "getIdentifier")).intValue();
                return -1;
            }
            Object info = null;
            if (param.args != null && param.args.length > 0
                    && param.args[0] instanceof ApplicationInfo)
                info = param.args[0];
            else if (self instanceof ActivityInfo)
                info = ((ActivityInfo) self).applicationInfo;
            else if (self instanceof ApplicationInfo)
                info = self;
            if (info instanceof ApplicationInfo)
                return ((ApplicationInfo) info).uid / 100000;
        } catch (Throwable ignored) {
        }
        return -1;
    }
}
