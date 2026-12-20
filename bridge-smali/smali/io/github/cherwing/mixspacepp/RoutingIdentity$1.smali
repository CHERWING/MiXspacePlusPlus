.class Lio/github/cherwing/mixspacepp/RoutingIdentity$1;
.super Lio/github/cherwing/mixspacepp/HookCallback;
.source "RoutingIdentity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cherwing/mixspacepp/RoutingIdentity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/HookCallback;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 1

    .line 16
    const-string v0, "previous"

    invoke-virtual {p1, v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->getObjectExtra(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-nez p1, :cond_0

    invoke-static {}, Lio/github/cherwing/mixspacepp/RoutingIdentity;->-$$Nest$sfgetuser()Ljava/lang/ThreadLocal;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ThreadLocal;->remove()V

    goto :goto_0

    :cond_0
    invoke-static {}, Lio/github/cherwing/mixspacepp/RoutingIdentity;->-$$Nest$sfgetuser()Ljava/lang/ThreadLocal;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 17
    :goto_0
    return-void
.end method

.method protected beforeHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 9
    invoke-static {}, Lio/github/cherwing/mixspacepp/RoutingIdentity;->-$$Nest$sfgetuser()Ljava/lang/ThreadLocal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "previous"

    invoke-virtual {p1, v1, v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setObjectExtra(Ljava/lang/String;Ljava/lang/Object;)V

    .line 10
    iget-object p1, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    .line 11
    const-string v0, "callingUid"

    invoke-static {p1, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->getIntField(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v0

    .line 12
    if-gez v0, :cond_0

    const-string v0, "realCallingUid"

    invoke-static {p1, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->getIntField(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v0

    .line 13
    :cond_0
    invoke-static {}, Lio/github/cherwing/mixspacepp/RoutingIdentity;->-$$Nest$sfgetuser()Ljava/lang/ThreadLocal;

    move-result-object p1

    if-ltz v0, :cond_1

    const v1, 0x186a0

    div-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Ljava/lang/ThreadLocal;->remove()V

    .line 14
    :goto_0
    return-void
.end method
