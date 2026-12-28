.class Lio/github/cherwing/mixspacepp/ClientHook$1;
.super Lio/github/cherwing/mixspacepp/HookCallback;
.source "ClientHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/ClientHook;->install(Lio/github/cherwing/mixspacepp/PackageContext;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/HookCallback;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 2

    .line 11
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    # 1.2.71: also force isXSpaceUserId(999)=true (stock flag may have
    # been lost; extras already forced via extra()).
    const/16 v1, 0x3e7

    if-eq v0, v1, :cond_force

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/ProfileRpc;->extra(I)Z

    move-result v0

    if-eqz v0, :cond_0

    :cond_force
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
