.class final Lio/github/cherwing/mixspacepp/RoutingIdentity;
.super Ljava/lang/Object;
.source "RoutingIdentity.java"


# static fields
.field static final scope:Lio/github/cherwing/mixspacepp/HookCallback;

.field private static final user:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetuser()Ljava/lang/ThreadLocal;
    .locals 1

    sget-object v0, Lio/github/cherwing/mixspacepp/RoutingIdentity;->user:Ljava/lang/ThreadLocal;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 5
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lio/github/cherwing/mixspacepp/RoutingIdentity;->user:Ljava/lang/ThreadLocal;

    .line 7
    new-instance v0, Lio/github/cherwing/mixspacepp/RoutingIdentity$1;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/RoutingIdentity$1;-><init>()V

    sput-object v0, Lio/github/cherwing/mixspacepp/RoutingIdentity;->scope:Lio/github/cherwing/mixspacepp/HookCallback;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static install(Ljava/lang/ClassLoader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 20
    nop

    .line 21
    const-string v0, "com.android.server.wm.ActivityStarter$Request"

    invoke-static {v0, p0}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 22
    const-string v1, "com.android.server.wm.ActivityTaskSupervisor"

    invoke-static {v1, p0}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    sget-object v2, Lio/github/cherwing/mixspacepp/RoutingIdentity;->scope:Lio/github/cherwing/mixspacepp/HookCallback;

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    .line 20
    const-string v1, "com.android.server.wm.ActivityStarterImpl"

    const-string v2, "resolveXSpaceIntent"

    invoke-static {v1, p0, v2, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 23
    return-void
.end method

.method static user(I)I
    .locals 1

    .line 6
    sget-object v0, Lio/github/cherwing/mixspacepp/RoutingIdentity;->user:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    :goto_0
    return p0
.end method
