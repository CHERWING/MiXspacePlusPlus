.class Lio/github/cherwing/mixspacepp/Os4SecurityUi$1;
.super Lio/github/cherwing/mixspacepp/HookCallback;
.source "Os4SecurityUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/Os4SecurityUi;->install(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 51
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/HookCallback;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 53
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    array-length v0, v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    instance-of v0, v0, Landroid/os/UserManager;

    if-eqz v0, :cond_0

    .line 54
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    aget-object v0, v0, v1

    const/16 v1, 0x3e7

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "getUserInfo"

    invoke-static {v0, v2, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    .line 55
    :cond_0
    return-void
.end method
