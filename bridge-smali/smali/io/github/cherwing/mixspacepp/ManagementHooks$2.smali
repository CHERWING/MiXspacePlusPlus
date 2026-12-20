.class Lio/github/cherwing/mixspacepp/ManagementHooks$2;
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


# instance fields
.field final synthetic val$bindings:Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;


# direct methods
.method constructor <init>(Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;)V
    .locals 0

    .line 95
    iput-object p1, p0, Lio/github/cherwing/mixspacepp/ManagementHooks$2;->val$bindings:Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/HookCallback;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 97
    invoke-virtual {p1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->hasThrowable()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->getResult()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 98
    :cond_0
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementHooks$2;->val$bindings:Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;

    invoke-virtual {p1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->getResult()Ljava/lang/Object;

    move-result-object v1

    const-string v2, "work.visible"

    const-string v3, "personal.visible"

    invoke-static {v0, v1, v2, v3}, Lio/github/cherwing/mixspacepp/ManagementHooks;->moveClones(Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementHooks$2;->val$bindings:Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;

    invoke-virtual {p1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->getResult()Ljava/lang/Object;

    move-result-object p1

    const-string v1, "work.all"

    const-string v2, "personal.all"

    invoke-static {v0, p1, v1, v2}, Lio/github/cherwing/mixspacepp/ManagementHooks;->moveClones(Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    return-void

    .line 97
    :cond_1
    :goto_0
    return-void
.end method
