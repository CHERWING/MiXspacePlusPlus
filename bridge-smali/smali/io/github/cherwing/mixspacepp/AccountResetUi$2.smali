.class Lio/github/cherwing/mixspacepp/AccountResetUi$2;
.super Lio/github/cherwing/mixspacepp/HookCallback;
.source "AccountResetUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/AccountResetUi;->install(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/HookCallback;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 22
    const/4 v0, 0x0

    const/4 v1, -0x1

    const-string v2, "reset-plan"

    invoke-static {v2, v0, v1}, Lio/github/cherwing/mixspacepp/ProfileRpc;->call(Ljava/lang/String;Ljava/lang/String;I)Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "ids"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v0

    .line 23
    array-length v0, v0

    if-nez v0, :cond_0

    return-void

    .line 24
    :cond_0
    const-string v0, "reset.category"

    iget-object v1, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/JavaBindings;->get(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "reset.row"

    iget-object p1, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    invoke-static {v1, p1}, Lio/github/cherwing/mixspacepp/JavaBindings;->get(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 25
    const-string v1, "pref.add"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lio/github/cherwing/mixspacepp/JavaBindings;->call(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "\u5220\u9664\u7cfb\u7edf\u63d0\u4f9b\u5206\u8eab\u53ca\u5168\u90e8\u6a21\u5757\u6240\u65b0\u589e\u5206\u8eab\u3002"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "setSummary"

    invoke-static {p1, v1, v0}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    return-void
.end method
