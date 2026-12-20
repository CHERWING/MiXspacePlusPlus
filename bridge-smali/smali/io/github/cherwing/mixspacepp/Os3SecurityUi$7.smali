.class Lio/github/cherwing/mixspacepp/Os3SecurityUi$7;
.super Lio/github/cherwing/mixspacepp/HookCallback;
.source "Os3SecurityUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/Os3SecurityUi;->installResolver(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 368
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/HookCallback;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 370
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    const-string v1, "c"

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Intent;

    .line 371
    const-string v1, "android.intent.extra.xspace_resolver_activity_aim_package"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 372
    if-nez v1, :cond_0

    return-void

    .line 373
    :cond_0
    const-string v2, "instances"

    const/4 v3, -0x1

    invoke-static {v2, v1, v3}, Lio/github/cherwing/mixspacepp/ProfileRpc;->call(Ljava/lang/String;Ljava/lang/String;I)Landroid/os/Bundle;

    move-result-object v2

    .line 374
    const-string v3, "ids"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v3

    .line 375
    if-eqz v3, :cond_2

    array-length v4, v3

    const/4 v5, 0x2

    if-ge v4, v5, :cond_1

    goto :goto_0

    .line 376
    :cond_1
    iget-object v4, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    invoke-static {v4, v0, v1, v3, v2}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->-$$Nest$smchooser(Ljava/lang/Object;Landroid/content/Intent;Ljava/lang/String;[ILandroid/os/Bundle;)V

    .line 377
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    .line 378
    return-void

    .line 375
    :cond_2
    :goto_0
    return-void
.end method
