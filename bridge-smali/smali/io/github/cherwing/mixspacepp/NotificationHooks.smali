.class final Lio/github/cherwing/mixspacepp/NotificationHooks;
.super Ljava/lang/Object;
.source "NotificationHooks.java"


# static fields
.field private static final singleInstance:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetsingleInstance()Ljava/lang/ThreadLocal;
    .locals 1

    sget-object v0, Lio/github/cherwing/mixspacepp/NotificationHooks;->singleInstance:Ljava/lang/ThreadLocal;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 12
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lio/github/cherwing/mixspacepp/NotificationHooks;->singleInstance:Ljava/lang/ThreadLocal;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static activity(Landroid/content/Context;)Landroid/app/Activity;
    .locals 2

    .line 15
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x10

    if-ge v0, v1, :cond_3

    if-eqz p0, :cond_3

    .line 16
    instance-of v1, p0, Landroid/app/Activity;

    if-eqz v1, :cond_0

    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 17
    :cond_0
    instance-of v1, p0, Landroid/content/ContextWrapper;

    if-nez v1, :cond_1

    goto :goto_1

    .line 18
    :cond_1
    move-object v1, p0

    check-cast v1, Landroid/content/ContextWrapper;

    invoke-virtual {v1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    if-ne v1, p0, :cond_2

    goto :goto_1

    .line 15
    :cond_2
    add-int/lit8 v0, v0, 0x1

    move-object p0, v1

    goto :goto_0

    .line 20
    :cond_3
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method

.method static install(Ljava/lang/ClassLoader;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 31
    const-string v0, "com.android.settings.notification.BaseNotificationSettings"

    invoke-static {v0, p0}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 32
    const-string v1, "miui.util.NotificationFilterHelper"

    invoke-static {v1, p0}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 33
    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Landroid/os/Bundle;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "onCreate"

    invoke-static {v0, v3, v2}, Lio/github/cherwing/mixspacepp/HookReflect;->findMethodExact(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 34
    const/4 v2, 0x4

    new-array v3, v2, [Ljava/lang/Class;

    const-class v5, Landroid/content/Context;

    aput-object v5, v3, v4

    const-class v5, Landroid/os/UserHandle;

    aput-object v5, v3, v1

    const-class v5, Ljava/lang/String;

    const/4 v6, 0x2

    aput-object v5, v3, v6

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x3

    aput-object v5, v3, v7

    const-string v5, "resolveAssociatedUid"

    invoke-static {p0, v5, v3}, Lio/github/cherwing/mixspacepp/HookReflect;->findMethodExact(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 35
    new-array v5, v7, [Ljava/lang/Class;

    const-class v8, Landroid/content/Context;

    aput-object v8, v5, v4

    const-class v8, Ljava/lang/String;

    aput-object v8, v5, v1

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v8, v5, v6

    const-string v8, "enableNotifications"

    invoke-static {p0, v8, v5}, Lio/github/cherwing/mixspacepp/HookReflect;->findMethodExact(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 36
    new-array v2, v2, [Ljava/lang/Class;

    const-class v9, Landroid/content/Context;

    aput-object v9, v2, v4

    const-class v4, Ljava/lang/String;

    aput-object v4, v2, v1

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v2, v6

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v1, v2, v7

    invoke-static {p0, v8, v2}, Lio/github/cherwing/mixspacepp/HookReflect;->findMethodExact(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 37
    new-instance v1, Lio/github/cherwing/mixspacepp/NotificationHooks$1;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/NotificationHooks$1;-><init>()V

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/Hooks;->hookMethod(Ljava/lang/reflect/Executable;Lio/github/cherwing/mixspacepp/HookCallback;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    .line 60
    new-instance v0, Lio/github/cherwing/mixspacepp/NotificationHooks$2;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/NotificationHooks$2;-><init>()V

    invoke-static {v3, v0}, Lio/github/cherwing/mixspacepp/Hooks;->hookMethod(Ljava/lang/reflect/Executable;Lio/github/cherwing/mixspacepp/HookCallback;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    .line 63
    new-instance v0, Lio/github/cherwing/mixspacepp/NotificationHooks$3;

    invoke-direct {v0, p0}, Lio/github/cherwing/mixspacepp/NotificationHooks$3;-><init>(Ljava/lang/reflect/Method;)V

    invoke-static {v5, v0}, Lio/github/cherwing/mixspacepp/Hooks;->hookMethod(Ljava/lang/reflect/Executable;Lio/github/cherwing/mixspacepp/HookCallback;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    .line 81
    return-void
.end method

.method static uid(Landroid/content/Context;Ljava/lang/String;I)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 24
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {p1, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getApplicationInfoAsUser"

    invoke-static {p0, v1, v0}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/pm/ApplicationInfo;

    .line 25
    if-eqz p0, :cond_0

    iget v0, p0, Landroid/content/pm/ApplicationInfo;->uid:I

    const v1, 0x186a0

    div-int/2addr v0, v1

    if-ne v0, p2, :cond_0

    iget v0, p0, Landroid/content/pm/ApplicationInfo;->flags:I

    const/high16 v1, 0x800000

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 27
    iget p0, p0, Landroid/content/pm/ApplicationInfo;->uid:I

    return p0

    .line 26
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Missing clone "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " user="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
