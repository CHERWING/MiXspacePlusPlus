package io.github.cherwing.mixspacepp;

import android.os.UserHandle;

/**
 * getUserBadgedLabel replacement: the system badge label only knows the
 * stock clone suffix, so return the numbered clone title ourselves
 * (999 -> label2, 998 -> label3, ...). Previously this returned the plain
 * label, which left launcher icons without any number on HyperOS 3.
 */
final class ClientHook$4 extends HookCallback {
    @Override protected void beforeHookedMethod(Param param) throws Throwable {
        if (param.args.length < 2 || !(param.args[1] instanceof UserHandle)) return;
        int userId = ((Integer) Reflect.call(param.args[1], "getIdentifier")).intValue();
        if (userId != 999 && !ProfileRpc.extra(userId)) return;
        CharSequence label = (CharSequence) param.args[0];
        // Avoid double suffix when the caller already passed a numbered title.
        param.setResult(label.toString().endsWith(String.valueOf(1001 - userId))
                ? label : CloneSlots.label(label, userId));
    }
}
