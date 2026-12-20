.class Lio/github/cherwing/mixspacepp/AccountResetUi$1;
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

    .line 12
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

    .line 15
    const-string v0, "string/stop_xspace_alert_content"

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/JavaBindings;->resource(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 16
    :cond_0
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    const-string v1, "\u786e\u8ba4\u540e\u5c06\u5220\u9664\u7cfb\u7edf\u5206\u8eab\u3001\u5168\u90e8\u7cfb\u7edf\u4ee5\u53ca\u6a21\u5757\u63d0\u4f9b\u7684\u65b0\u589e\u5206\u8eab\u53ca\u5176\u6570\u636e\uff0c\u8bf7\u8c28\u614e\u5220\u9664\uff01\uff01\uff01"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "dialog.message"

    invoke-static {v2, v0, v1}, Lio/github/cherwing/mixspacepp/JavaBindings;->call(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    .line 18
    return-void
.end method
