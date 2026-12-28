.class final Lio/github/cherwing/mixspacepp/ClientHook$5;
.super Lio/github/cherwing/mixspacepp/HookCallback;
.source "ClientHook5.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/HookCallback;-><init>()V

    return-void
.end method

.method private static userIdOf(Lio/github/cherwing/mixspacepp/HookCallback$Param;)I
    .locals 5

    .line 34
    const/4 v0, -0x1

    :try_start_0
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    .line 35
    const/4 v2, 0x0

    if-eqz v1, :cond_1

    const-string v3, "android.content.pm.LauncherActivityInfo"

    .line 37
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 38
    const-string p0, "getUser"

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v1, p0, v3}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 39
    instance-of v1, p0, Landroid/os/UserHandle;

    if-eqz v1, :cond_0

    .line 40
    const-string v1, "getIdentifier"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0, v1, v2}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 41
    :cond_0
    return v0

    .line 43
    :cond_1
    nop

    .line 44
    iget-object v3, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    if-eqz v3, :cond_2

    iget-object v3, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    array-length v3, v3

    if-lez v3, :cond_2

    iget-object v3, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    aget-object v3, v3, v2

    instance-of v3, v3, Landroid/content/pm/ApplicationInfo;

    if-eqz v3, :cond_2

    .line 46
    iget-object p0, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    aget-object v1, p0, v2

    goto :goto_0

    .line 47
    :cond_2
    instance-of p0, v1, Landroid/content/pm/ActivityInfo;

    if-eqz p0, :cond_3

    .line 48
    check-cast v1, Landroid/content/pm/ActivityInfo;

    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    goto :goto_0

    .line 49
    :cond_3
    instance-of p0, v1, Landroid/content/pm/ApplicationInfo;

    if-eqz p0, :cond_4

    .line 50
    goto :goto_0

    .line 49
    :cond_4
    const/4 v1, 0x0

    .line 51
    :goto_0
    instance-of p0, v1, Landroid/content/pm/ApplicationInfo;

    if-eqz p0, :cond_5

    .line 52
    check-cast v1, Landroid/content/pm/ApplicationInfo;

    iget p0, v1, Landroid/content/pm/ApplicationInfo;->uid:I

    const v1, 0x186a0

    div-int/2addr p0, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 54
    :cond_5
    goto :goto_1

    .line 53
    :catchall_0
    move-exception p0

    .line 55
    :goto_1
    return v0
.end method


# virtual methods
.method protected afterHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 21
    invoke-virtual {p1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->hasThrowable()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 22
    :cond_0
    invoke-virtual {p1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->getResult()Ljava/lang/Object;

    move-result-object v0

    .line 23
    instance-of v1, v0, Ljava/lang/CharSequence;

    if-nez v1, :cond_1

    return-void

    .line 24
    :cond_1
    invoke-static {p1}, Lio/github/cherwing/mixspacepp/ClientHook$5;->userIdOf(Lio/github/cherwing/mixspacepp/HookCallback$Param;)I

    move-result v1

    .line 25
    const/16 v2, 0x3e7

    if-eq v1, v2, :cond_2

    invoke-static {v1}, Lio/github/cherwing/mixspacepp/ProfileRpc;->extra(I)Z

    move-result v2

    if-nez v2, :cond_2

    return-void

    .line 26
    :cond_2
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 27
    rsub-int v2, v1, 0x3e9

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 28
    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    return-void

    .line 29
    :cond_3
    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/CloneSlots;->label(Ljava/lang/CharSequence;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    .line 30
    return-void
.end method
