.class Lio/github/cherwing/mixspacepp/ManagementHooks$1;
.super Lio/github/cherwing/mixspacepp/HookCallback;
.source "ManagementHooks.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/ManagementHooks;->install(Landroid/content/pm/ApplicationInfo;Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 86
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

    .line 88
    invoke-virtual {p1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->hasThrowable()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->getResult()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Ljava/util/List;

    if-nez v0, :cond_0

    goto :goto_0

    .line 89
    :cond_0
    const/4 v0, 0x0

    const/4 v1, -0x1

    const-string v2, "spaces"

    invoke-static {v2, v0, v1}, Lio/github/cherwing/mixspacepp/ProfileRpc;->call(Ljava/lang/String;Ljava/lang/String;I)Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "ids"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v0

    .line 90
    if-eqz v0, :cond_1

    .line 91
    array-length v1, v0

    const/4 v2, 0x1

    add-int/2addr v1, v2

    new-array v1, v1, [I

    const/16 v3, 0x3e7

    const/4 v4, 0x0

    aput v3, v1, v4

    array-length v3, v0

    invoke-static {v0, v4, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 92
    invoke-virtual {p1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->getResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    iget-object v2, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    aget-object v2, v2, v4

    check-cast v2, Landroid/content/pm/PackageManager;

    invoke-static {v0, v2, v1}, Lio/github/cherwing/mixspacepp/ManagementHooks;->packages(Ljava/util/List;Landroid/content/pm/PackageManager;[I)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    .line 93
    return-void

    .line 90
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Missing registered profile list"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 88
    :cond_2
    :goto_0
    return-void
.end method
