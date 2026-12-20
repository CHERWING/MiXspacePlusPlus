.class Lio/github/cherwing/mixspacepp/DisplayHooks$2;
.super Lio/github/cherwing/mixspacepp/HookCallback;
.source "DisplayHooks.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/DisplayHooks;->install(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 58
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

    .line 60
    invoke-virtual {p1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->hasThrowable()Z

    move-result v0

    if-nez v0, :cond_8

    invoke-virtual {p1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->getResult()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-static {}, Lio/github/cherwing/mixspacepp/DisplayHooks;->uiCaller()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_4

    .line 61
    :cond_0
    invoke-virtual {p1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->getResult()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Landroid/content/pm/ActivityInfo;

    if-eqz v1, :cond_1

    move-object v2, v0

    check-cast v2, Landroid/content/pm/ActivityInfo;

    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    goto :goto_0

    :cond_1
    instance-of v2, v0, Landroid/content/pm/PackageInfo;

    if-eqz v2, :cond_2

    move-object v2, v0

    check-cast v2, Landroid/content/pm/PackageInfo;

    iget-object v2, v2, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    goto :goto_0

    :cond_2
    instance-of v2, v0, Landroid/content/pm/ApplicationInfo;

    if-eqz v2, :cond_3

    move-object v2, v0

    check-cast v2, Landroid/content/pm/ApplicationInfo;

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    .line 62
    :goto_0
    if-eqz v2, :cond_7

    iget v3, v2, Landroid/content/pm/ApplicationInfo;->uid:I

    const v4, 0x186a0

    div-int/2addr v3, v4

    invoke-static {v3}, Lio/github/cherwing/mixspacepp/DisplayHooks;->isClone(I)Z

    move-result v3

    if-nez v3, :cond_4

    goto :goto_3

    .line 63
    :cond_4
    iget v3, v2, Landroid/content/pm/ApplicationInfo;->uid:I

    div-int/2addr v3, v4

    .line 64
    instance-of v4, v0, Landroid/content/pm/PackageInfo;

    if-eqz v4, :cond_5

    check-cast v0, Landroid/content/pm/PackageInfo;

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/ManagementHooks;->copy(Landroid/content/pm/PackageInfo;)Landroid/content/pm/PackageInfo;

    move-result-object v0

    invoke-static {v2, v3}, Lio/github/cherwing/mixspacepp/DisplayHooks;->app(Landroid/content/pm/ApplicationInfo;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iput-object v1, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {p1, v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    goto :goto_2

    .line 65
    :cond_5
    if-eqz v1, :cond_6

    check-cast v0, Landroid/content/pm/ActivityInfo;

    invoke-static {v0, v3}, Lio/github/cherwing/mixspacepp/DisplayHooks;->activity(Landroid/content/pm/ActivityInfo;I)Landroid/content/pm/ActivityInfo;

    move-result-object v0

    goto :goto_1

    :cond_6
    invoke-static {v2, v3}, Lio/github/cherwing/mixspacepp/DisplayHooks;->app(Landroid/content/pm/ApplicationInfo;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    :goto_1
    invoke-virtual {p1, v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    .line 66
    :goto_2
    return-void

    .line 62
    :cond_7
    :goto_3
    return-void

    .line 60
    :cond_8
    :goto_4
    return-void
.end method
