.class Lio/github/cherwing/mixspacepp/NotificationHooks$1;
.super Lio/github/cherwing/mixspacepp/HookCallback;
.source "NotificationHooks.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/NotificationHooks;->install(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/HookCallback;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 39
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "getActivity"

    invoke-static {v0, v3, v2}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 40
    if-nez v0, :cond_0

    return-void

    .line 41
    :cond_0
    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    if-nez v2, :cond_1

    return-void

    .line 42
    :cond_1
    iget-object v3, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    const-string v4, "getArguments"

    new-array v5, v1, [Ljava/lang/Object;

    invoke-static {v3, v4, v5}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Bundle;

    .line 43
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4, v2}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    .line 44
    if-eqz v3, :cond_2

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2, v3}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    const-string v5, ":settings:show_fragment_args"

    invoke-virtual {v4, v5, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    .line 45
    :cond_2
    invoke-static {v4, v1}, Lio/github/cherwing/mixspacepp/ManagementIntent;->user(Landroid/content/Intent;I)I

    move-result v1

    .line 46
    invoke-static {v1}, Lio/github/cherwing/mixspacepp/ManagementHooks;->cloneUser(I)Z

    move-result v2

    if-nez v2, :cond_3

    return-void

    .line 47
    :cond_3
    invoke-static {v4}, Lio/github/cherwing/mixspacepp/ManagementIntent;->packageName(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v2

    .line 49
    if-eqz v3, :cond_4

    const-string v5, "packageName"

    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "package"

    invoke-virtual {v3, v6, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 50
    if-eqz v5, :cond_4

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    return-void

    .line 51
    :cond_4
    if-nez v2, :cond_5

    return-void

    .line 53
    :cond_5
    :try_start_0
    invoke-static {v0, v2, v1}, Lio/github/cherwing/mixspacepp/NotificationHooks;->uid(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    .line 54
    invoke-static {v4, v1, v2}, Lio/github/cherwing/mixspacepp/ManagementIntent;->withIdentity(Landroid/content/Intent;II)Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/app/Activity;->setIntent(Landroid/content/Intent;)V

    .line 55
    if-eqz v3, :cond_6

    const-string v0, "uid"

    invoke-virtual {v3, v0, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "userId"

    invoke-virtual {v3, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 56
    :cond_6
    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Cannot open clone notification settings"

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {p1, v1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setThrowable(Ljava/lang/Throwable;)V

    .line 57
    :goto_0
    return-void
.end method
