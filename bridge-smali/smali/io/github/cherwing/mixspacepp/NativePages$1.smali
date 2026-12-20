.class Lio/github/cherwing/mixspacepp/NativePages$1;
.super Lio/github/cherwing/mixspacepp/HookCallback;
.source "NativePages.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/NativePages;->install(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/HookCallback;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 20
    invoke-virtual {p1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->hasThrowable()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p1, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    invoke-static {p1}, Lio/github/cherwing/mixspacepp/NativePages;->setup(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
