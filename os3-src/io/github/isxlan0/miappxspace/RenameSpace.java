package io.github.cherwing.mixspacepp;

import java.lang.reflect.Method;

/** Rename a clone space (system user name) via UserManager.setUserName. */
final class RenameSpace {
    static void run(int userId, String name) throws Exception {
        Class<?> sm = Class.forName("android.os.ServiceManager");
        Object binder = sm.getMethod("getService", String.class).invoke(null, "user");
        Class<?> stub = Class.forName("android.os.IUserManager$Stub");
        Object service = stub.getMethod("asInterface", Class.forName("android.os.IBinder"))
                .invoke(null, binder);
        try {
            Method m = service.getClass().getMethod("setUserName", int.class, String.class);
            m.invoke(service, userId, name);
        } catch (NoSuchMethodException e) {
            // Fallback: UserManager via ActivityThread system context
            Class<?> at = Class.forName("android.app.ActivityThread");
            Object thread = at.getMethod("systemMain").invoke(null);
            Object context = at.getMethod("getSystemContext").invoke(thread);
            Object um = context.getClass()
                    .getMethod("getSystemService", String.class)
                    .invoke(context, "user");
            Method m = um.getClass().getMethod("setUserName", int.class, String.class);
            m.invoke(um, userId, name);
        }
        System.out.println("renamed space " + userId + " to " + name);
    }
}
