.class final Lio/github/cherwing/mixspacepp/PermissionSettingsHooks;
.super Ljava/lang/Object;
.source "PermissionSettingsHooks.java"


# static fields
.field private static final spaCaller:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetspaCaller()Ljava/lang/ThreadLocal;
    .locals 1

    sget-object v0, Lio/github/cherwing/mixspacepp/PermissionSettingsHooks;->spaCaller:Ljava/lang/ThreadLocal;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smselfManagedUser(Landroid/app/Activity;Landroid/content/Intent;)I
    .locals 0

    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/PermissionSettingsHooks;->selfManagedUser(Landroid/app/Activity;Landroid/content/Intent;)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 9
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lio/github/cherwing/mixspacepp/PermissionSettingsHooks;->spaCaller:Ljava/lang/ThreadLocal;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static install(Ljava/lang/ClassLoader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 20
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/NotificationPolicyAccess;->install(Ljava/lang/ClassLoader;)V

    .line 24
    const-class v0, Landroid/content/Intent;

    new-instance v1, Lio/github/cherwing/mixspacepp/PermissionSettingsHooks$1;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/PermissionSettingsHooks$1;-><init>()V

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "com.android.settings.SettingsActivity"

    const-string v2, "getStartingFragmentClass"

    invoke-static {v1, p0, v2, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 32
    const-class v0, Landroid/os/Bundle;

    new-instance v1, Lio/github/cherwing/mixspacepp/PermissionSettingsHooks$2;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/PermissionSettingsHooks$2;-><init>()V

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "com.android.settings.spa.SpaAppBridgeActivity"

    const-string v2, "onCreate"

    invoke-static {v1, p0, v2, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 36
    const-class v0, Ljava/lang/String;

    const-class v1, Landroid/content/Intent;

    new-instance v2, Lio/github/cherwing/mixspacepp/PermissionSettingsHooks$3;

    invoke-direct {v2}, Lio/github/cherwing/mixspacepp/PermissionSettingsHooks$3;-><init>()V

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "com.android.settings.spa.SpaAppBridgeActivity$Companion"

    const-string v2, "getDestinationForApp"

    invoke-static {v1, p0, v2, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 44
    const-string v0, "com.android.settings.applications.AppInfoBase"

    invoke-static {v0, p0}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 45
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    const-string v2, "retrieveAppEntry"

    invoke-static {p0, v2, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->findMethodExact(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-instance v2, Lio/github/cherwing/mixspacepp/PermissionSettingsHooks$4;

    invoke-direct {v2}, Lio/github/cherwing/mixspacepp/PermissionSettingsHooks$4;-><init>()V

    invoke-static {v1, v2}, Lio/github/cherwing/mixspacepp/Hooks;->hookMethod(Ljava/lang/reflect/Executable;Lio/github/cherwing/mixspacepp/HookCallback;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    .line 64
    const-string v1, "hasInteractAcrossUsersFullPermission"

    new-array v0, v0, [Ljava/lang/Class;

    invoke-static {p0, v1, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findMethodExact(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-instance v0, Lio/github/cherwing/mixspacepp/PermissionSettingsHooks$5;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/PermissionSettingsHooks$5;-><init>()V

    invoke-static {p0, v0}, Lio/github/cherwing/mixspacepp/Hooks;->hookMethod(Ljava/lang/reflect/Executable;Lio/github/cherwing/mixspacepp/HookCallback;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    .line 79
    return-void
.end method

.method private static selfManagedUser(Landroid/app/Activity;Landroid/content/Intent;)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 11
    const/4 v0, -0x1

    if-eqz p1, :cond_5

    invoke-static {p1}, Lio/github/cherwing/mixspacepp/ManagementIntent;->supported(Landroid/content/Intent;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 12
    :cond_0
    const/4 v1, 0x0

    invoke-static {p1, v1}, Lio/github/cherwing/mixspacepp/ManagementIntent;->user(Landroid/content/Intent;I)I

    move-result v2

    invoke-static {v2}, Lio/github/cherwing/mixspacepp/ManagementHooks;->cloneUser(I)Z

    move-result v3

    if-nez v3, :cond_1

    return v0

    .line 13
    :cond_1
    invoke-static {p1}, Lio/github/cherwing/mixspacepp/ManagementIntent;->packageName(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_2

    return v0

    .line 14
    :cond_2
    invoke-static {p0, p1, v2}, Lio/github/cherwing/mixspacepp/NotificationHooks;->uid(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p1

    .line 15
    const-string v3, "activity"

    const-string v4, "android.app.IActivityManager"

    invoke-static {v3, v4}, Lio/github/cherwing/mixspacepp/ProfileBackend;->service(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 16
    const-string v4, "getActivityToken"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v4, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "getLaunchedFromUid"

    invoke-static {v3, v1, p0}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 17
    if-eq p0, p1, :cond_3

    const/16 p1, 0x3e8

    if-ne p0, p1, :cond_4

    :cond_3
    move v0, v2

    :cond_4
    return v0

    .line 11
    :cond_5
    :goto_0
    return v0
.end method
