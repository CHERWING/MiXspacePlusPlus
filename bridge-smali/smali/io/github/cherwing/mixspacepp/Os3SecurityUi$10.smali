.class Lio/github/cherwing/mixspacepp/Os3SecurityUi$10;
.super Lio/github/cherwing/mixspacepp/HookCallback;
.source "Os3SecurityUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/Os3SecurityUi;->installReset(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 489
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/HookCallback;-><init>()V

    return-void
.end method

.method static synthetic lambda$beforeHookedMethod$0()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 500
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "reset"

    const/4 v2, 0x0

    const/4 v3, -0x1

    invoke-static {v1, v2, v3}, Lio/github/cherwing/mixspacepp/ProfileRpc;->call(Ljava/lang/String;Ljava/lang/String;I)Landroid/os/Bundle;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 501
    invoke-static {}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->-$$Nest$sfgetresetRunning()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 502
    return-void

    .line 501
    :catchall_0
    move-exception v1

    invoke-static {}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->-$$Nest$sfgetresetRunning()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw v1
.end method

.method static synthetic lambda$beforeHookedMethod$1(Landroid/app/Activity;)V
    .locals 3

    .line 503
    const-string v0, "miapp_xspace_defaults"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 504
    nop

    .line 505
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 504
    const-string v2, "xSpace_used"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 506
    const-string v0, "\u5df2\u5220\u9664\u591a\u5f00\u8d26\u6237\u53ca\u5168\u90e8\u5206\u8eab,\u8bf7\u91cd\u542f\u8bbe\u5907\u3002"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 508
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 509
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 510
    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 491
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    const-string v1, "a"

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->getIntField(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_3

    .line 492
    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 493
    :cond_0
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    const-string v1, "b"

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 494
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    .line 495
    const-string v3, "com.miui.xspace.ui.activity.XSpaceUninstallActivity"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    .line 496
    :cond_1
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    .line 497
    invoke-static {}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->-$$Nest$sfgetresetRunning()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-nez v1, :cond_2

    return-void

    .line 498
    :cond_2
    iget-object p1, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    aget-object p1, p1, v3

    check-cast p1, Landroid/content/DialogInterface;

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 499
    new-instance p1, Lio/github/cherwing/mixspacepp/Os3SecurityUi$10$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$10$$ExternalSyntheticLambda0;-><init>()V

    new-instance v1, Lio/github/cherwing/mixspacepp/Os3SecurityUi$10$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$10$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u6b63\u5728\u5220\u9664\u5168\u90e8\u5206\u8eab\u53ca\u6570\u636e\u2026"

    invoke-static {v0, v2, p1, v1}, Lio/github/cherwing/mixspacepp/SecurityUi;->async(Landroid/content/Context;Ljava/lang/String;Lio/github/cherwing/mixspacepp/SecurityUi$Work;Ljava/lang/Runnable;)V

    .line 511
    return-void

    .line 492
    :cond_3
    :goto_0
    return-void
.end method
