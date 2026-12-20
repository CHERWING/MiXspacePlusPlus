.class Lio/github/cherwing/mixspacepp/LauncherRename$1;
.super Lio/github/cherwing/mixspacepp/HookCallback;
.source "LauncherRename.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/LauncherRename;->install(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/HookCallback;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 27
    invoke-static {}, Lio/github/cherwing/mixspacepp/LauncherRename;->-$$Nest$sfgetregistered()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    array-length v0, v0

    if-eqz v0, :cond_1

    iget-object v0, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    instance-of v0, v0, Landroid/content/Context;

    if-nez v0, :cond_0

    goto :goto_0

    .line 28
    :cond_0
    iget-object p1, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    aget-object p1, p1, v1

    check-cast p1, Landroid/content/Context;

    invoke-static {p1}, Lio/github/cherwing/mixspacepp/LauncherRename;->-$$Nest$smregister(Landroid/content/Context;)V

    .line 29
    return-void

    .line 27
    :cond_1
    :goto_0
    return-void
.end method
