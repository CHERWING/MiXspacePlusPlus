.class Lio/github/cherwing/mixspacepp/Os3SecurityUi$2;
.super Lio/github/cherwing/mixspacepp/HookCallback;
.source "Os3SecurityUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/Os3SecurityUi;->install(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/HookCallback;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 50
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    array-length v0, v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_4

    iget-object v0, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    instance-of v0, v0, Ljava/lang/String;

    if-eqz v0, :cond_4

    iget-object v0, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v2, 0x2

    aget-object v0, v0, v2

    instance-of v0, v0, Ljava/lang/Boolean;

    if-nez v0, :cond_0

    goto :goto_2

    .line 51
    :cond_0
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    aget-object v0, v0, v1

    check-cast v0, Ljava/lang/String;

    iget-object v1, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    aget-object v1, v1, v2

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    .line 52
    const-string v2, "instances"

    const/4 v3, -0x1

    invoke-static {v2, v0, v3}, Lio/github/cherwing/mixspacepp/ProfileRpc;->call(Ljava/lang/String;Ljava/lang/String;I)Landroid/os/Bundle;

    move-result-object v0

    const-string v2, "ids"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v0

    .line 53
    const/16 v2, 0x3e7

    if-eqz v1, :cond_1

    invoke-static {v0, v2}, Lio/github/cherwing/mixspacepp/CloneSlots;->contains([II)Z

    move-result v3

    if-nez v3, :cond_1

    .line 54
    :try_start_0
    invoke-static {v0, v2}, Lio/github/cherwing/mixspacepp/CloneSlots;->requireCreate([II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    invoke-virtual {p1, v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setThrowable(Ljava/lang/Throwable;)V

    goto :goto_1

    .line 55
    :cond_1
    if-nez v1, :cond_3

    .line 56
    array-length v1, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_3

    aget v4, v0, v3

    if-eqz v4, :cond_2

    if-eq v4, v2, :cond_2

    .line 57
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "\u8bf7\u5148\u5220\u9664\u5176\u4f59\u5206\u8eab\uff0c\u518d\u5220\u9664\u7cfb\u7edf\u5206\u8eab\u3002"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setThrowable(Ljava/lang/Throwable;)V

    goto :goto_1

    .line 56
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 60
    :cond_3
    :goto_1
    return-void

    .line 50
    :cond_4
    :goto_2
    return-void
.end method
