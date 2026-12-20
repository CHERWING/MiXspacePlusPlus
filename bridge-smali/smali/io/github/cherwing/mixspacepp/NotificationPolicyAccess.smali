.class final Lio/github/cherwing/mixspacepp/NotificationPolicyAccess;
.super Ljava/lang/Object;
.source "NotificationPolicyAccess.java"


# static fields
.field static final READ:Ljava/lang/String; = "notification-policy-read"

.field static final REVOKE_RULES:Ljava/lang/String; = "notification-policy-revoke-rules"


# direct methods
.method static bridge synthetic -$$Nest$smuser(Landroid/content/Context;Ljava/lang/String;)I
    .locals 0

    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/NotificationPolicyAccess;->user(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static execute(Ljava/lang/String;Ljava/lang/String;ILandroid/os/Bundle;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 16
    const-string v0, "notification"

    const-string v1, "android.app.INotificationManager"

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/ProfileBackend;->service(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 17
    const-string v1, "this$0"

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 18
    const-string v1, "mConditionProviders"

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 19
    const-string v2, "notification-policy-read"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    .line 20
    sget-object p0, Lio/github/cherwing/mixspacepp/ProfileBackend;->pm:Ljava/lang/Object;

    const-wide/16 v2, 0x0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {p1, v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "getApplicationInfo"

    invoke-static {p0, v3, v2}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/pm/ApplicationInfo;

    .line 21
    const-string v2, "getContext"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Object;

    invoke-static {v0, v2, v4}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    .line 22
    const/4 v4, -0x1

    iget v5, p0, Landroid/content/pm/ApplicationInfo;->uid:I

    const-string v6, "android.permission.MANAGE_NOTIFICATIONS"

    invoke-virtual {v2, v6, v4, v5}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result v2

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 23
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "isPackageOrComponentAllowed"

    invoke-static {v1, p2, p1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move p1, v3

    goto :goto_1

    :cond_1
    :goto_0
    move p1, v4

    .line 24
    :goto_1
    const-string p2, "mDpm"

    invoke-static {v0, p2}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    .line 25
    if-nez p1, :cond_4

    if-eqz p2, :cond_4

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget v0, p0, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "isActiveProfileOwner"

    invoke-static {p2, v1, v0}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget p0, p0, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 26
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "isActiveDeviceOwner"

    invoke-static {p2, v0, p0}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_2
    move v3, v4

    :cond_3
    move p1, v3

    .line 27
    :cond_4
    const-string p0, "granted"

    invoke-virtual {p3, p0, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 28
    goto :goto_2

    .line 29
    :cond_5
    const-string p0, "mZenModeHelper"

    invoke-static {v0, p0}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 30
    const p3, 0x186a0

    mul-int/2addr p2, p3

    invoke-static {p2}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object p2

    const/4 p3, 0x3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|removeAutomaticZenRules"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 31
    const/16 v1, 0x3e8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {p2, p1, p3, v0, v1}, [Ljava/lang/Object;

    move-result-object p1

    .line 30
    const-string p2, "removeAutomaticZenRules"

    invoke-static {p0, p2, p1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    :goto_2
    return-void
.end method

.method static install(Ljava/lang/ClassLoader;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 43
    const-string v0, "com.android.settings.applications.specialaccess.zenaccess.ZenAccessController"

    invoke-static {v0, p0}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 44
    const-class v0, Landroid/content/Context;

    const-class v1, Ljava/lang/String;

    new-instance v2, Lio/github/cherwing/mixspacepp/NotificationPolicyAccess$1;

    invoke-direct {v2}, Lio/github/cherwing/mixspacepp/NotificationPolicyAccess$1;-><init>()V

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "hasAccess"

    invoke-static {p0, v1, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 50
    const-class v0, Landroid/content/Context;

    const-class v1, Ljava/lang/String;

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    new-instance v3, Lio/github/cherwing/mixspacepp/NotificationPolicyAccess$2;

    invoke-direct {v3}, Lio/github/cherwing/mixspacepp/NotificationPolicyAccess$2;-><init>()V

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "setAccess"

    invoke-static {p0, v1, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 57
    const-class v0, Landroid/content/Context;

    const-class v1, Ljava/lang/String;

    new-instance v2, Lio/github/cherwing/mixspacepp/NotificationPolicyAccess$3;

    invoke-direct {v2}, Lio/github/cherwing/mixspacepp/NotificationPolicyAccess$3;-><init>()V

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "deleteRules"

    invoke-static {p0, v1, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 63
    const-class v0, Landroid/content/Context;

    new-instance v1, Lio/github/cherwing/mixspacepp/NotificationPolicyAccess$4;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/NotificationPolicyAccess$4;-><init>()V

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getAutoApprovedPackages"

    invoke-static {p0, v1, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 73
    return-void
.end method

.method static operation(Ljava/lang/String;)Z
    .locals 1

    .line 12
    const-string v0, "notification-policy-read"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "notification-policy-revoke-rules"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private static user(Landroid/content/Context;Ljava/lang/String;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 35
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/NotificationHooks;->activity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    .line 36
    :cond_0
    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/ManagementIntent;->supported(Landroid/content/Intent;)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 37
    :cond_1
    if-eqz p1, :cond_2

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/ManagementIntent;->packageName(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    return v1

    .line 38
    :cond_2
    const/4 p1, 0x0

    invoke-static {v0, p1}, Lio/github/cherwing/mixspacepp/ManagementIntent;->user(Landroid/content/Intent;I)I

    move-result p1

    invoke-static {p1}, Lio/github/cherwing/mixspacepp/ManagementHooks;->cloneUser(I)Z

    move-result v2

    if-nez v2, :cond_3

    return v1

    .line 39
    :cond_3
    invoke-static {v0}, Lio/github/cherwing/mixspacepp/ManagementIntent;->packageName(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, p1}, Lio/github/cherwing/mixspacepp/NotificationHooks;->uid(Landroid/content/Context;Ljava/lang/String;I)I

    .line 40
    return p1

    .line 36
    :cond_4
    :goto_0
    return v1
.end method
