.class Lio/github/cherwing/mixspacepp/PermissionSettingsHooks$5;
.super Lio/github/cherwing/mixspacepp/HookCallback;
.source "PermissionSettingsHooks.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/PermissionSettingsHooks;->install(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 64
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/HookCallback;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 66
    invoke-virtual {p1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->hasThrowable()Z

    move-result v0

    if-nez v0, :cond_6

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->getResult()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 67
    :cond_0
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    const-string v1, "getActivity"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v3}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-nez v0, :cond_1

    return-void

    .line 68
    :cond_1
    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-static {v1}, Lio/github/cherwing/mixspacepp/ManagementIntent;->supported(Landroid/content/Intent;)Z

    move-result v3

    if-nez v3, :cond_2

    return-void

    .line 69
    :cond_2
    invoke-static {v1, v2}, Lio/github/cherwing/mixspacepp/ManagementIntent;->user(Landroid/content/Intent;I)I

    move-result v3

    invoke-static {v3}, Lio/github/cherwing/mixspacepp/ManagementHooks;->cloneUser(I)Z

    move-result v4

    if-nez v4, :cond_3

    return-void

    .line 70
    :cond_3
    invoke-static {v1}, Lio/github/cherwing/mixspacepp/ManagementIntent;->packageName(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_4

    return-void

    .line 71
    :cond_4
    invoke-static {v0, v1, v3}, Lio/github/cherwing/mixspacepp/NotificationHooks;->uid(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    .line 72
    const-string v3, "getActivityToken"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v3, v2}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 73
    const-string v2, "activity"

    const-string v3, "android.app.IActivityManager"

    invoke-static {v2, v3}, Lio/github/cherwing/mixspacepp/ProfileBackend;->service(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 76
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v3, "getLaunchedFromUid"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v2, v3, v0}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    .line 77
    :cond_5
    return-void

    .line 66
    :cond_6
    :goto_0
    return-void
.end method
