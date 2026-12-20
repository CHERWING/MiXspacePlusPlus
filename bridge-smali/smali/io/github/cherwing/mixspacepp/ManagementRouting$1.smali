.class Lio/github/cherwing/mixspacepp/ManagementRouting$1;
.super Lio/github/cherwing/mixspacepp/HookCallback;
.source "ManagementRouting.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/ManagementRouting;->install(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 30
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

    .line 32
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    const-string v1, "intent"

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Intent;

    .line 33
    iget-object v2, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    const-string v3, "callingPackage"

    invoke-static {v2, v3}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 34
    invoke-static {v0}, Lio/github/cherwing/mixspacepp/ManagementIntent;->supported(Landroid/content/Intent;)Z

    move-result v3

    if-nez v3, :cond_0

    return-void

    .line 35
    :cond_0
    iget-object v3, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    const-string v4, "userId"

    invoke-static {v3, v4}, Lio/github/cherwing/mixspacepp/HookReflect;->getIntField(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v3

    .line 36
    invoke-static {v2}, Lio/github/cherwing/mixspacepp/ManagementIntent;->caller(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_5

    .line 37
    iget-object v3, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    const-string v5, "callingUid"

    invoke-static {v3, v5}, Lio/github/cherwing/mixspacepp/HookReflect;->getIntField(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v3

    .line 38
    if-gez v3, :cond_1

    iget-object v3, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    const-string v5, "realCallingUid"

    invoke-static {v3, v5}, Lio/github/cherwing/mixspacepp/HookReflect;->getIntField(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v3

    .line 39
    :cond_1
    if-gez v3, :cond_2

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    .line 40
    :cond_2
    invoke-static {v3}, Lio/github/cherwing/mixspacepp/ManagementIntent;->userOfUid(I)I

    move-result v5

    .line 41
    invoke-static {v5}, Lio/github/cherwing/mixspacepp/DisplayHooks;->isClone(I)Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/ManagementIntent;->packageName(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_0

    .line 43
    :cond_3
    invoke-static {v0, v5, v3}, Lio/github/cherwing/mixspacepp/ManagementIntent;->withIdentity(Landroid/content/Intent;II)Landroid/content/Intent;

    move-result-object v0

    move v3, v5

    goto :goto_1

    .line 41
    :cond_4
    :goto_0
    return-void

    .line 45
    :cond_5
    :goto_1
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v5

    .line 47
    :try_start_0
    invoke-static {v0, v3}, Lio/github/cherwing/mixspacepp/ManagementRouting;->normalize(Landroid/content/Intent;I)Landroid/content/Intent;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_6

    .line 54
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 47
    return-void

    .line 48
    :cond_6
    :try_start_1
    iget-object v2, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    invoke-static {v2, v1, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 49
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-static {v0, v4, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->setIntField(Ljava/lang/Object;Ljava/lang/String;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 54
    :goto_2
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_3

    :catchall_0
    move-exception p1

    goto :goto_4

    .line 50
    :catch_0
    move-exception v0

    .line 52
    :try_start_2
    const-string v1, "MiAppXSpace"

    const-string v2, "Clone settings launch refused"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 53
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Cannot resolve clone settings identity"

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {p1, v1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setThrowable(Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    .line 55
    :goto_3
    return-void

    .line 54
    :goto_4
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p1
.end method
