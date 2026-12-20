.class final Lio/github/cherwing/mixspacepp/StockClone;
.super Ljava/lang/Object;
.source "StockClone.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static change(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 10
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    new-array v2, v1, [Landroid/os/IBinder;

    const/4 v3, 0x0

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 11
    new-instance v3, Lio/github/cherwing/mixspacepp/StockClone$1;

    invoke-direct {v3, v2, v0}, Lio/github/cherwing/mixspacepp/StockClone$1;-><init>([Landroid/os/IBinder;Ljava/util/concurrent/CountDownLatch;)V

    .line 16
    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5}, Landroid/content/Intent;-><init>()V

    new-instance v6, Landroid/content/ComponentName;

    const-string v7, "com.miui.securitycore"

    const-string v8, "com.miui.xspace.service.XSpaceService"

    invoke-direct {v6, v7, v8}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v5

    .line 17
    new-instance v6, Landroid/os/HandlerThread;

    const-string v7, "XSpace-stock-callback"

    invoke-direct {v6, v7}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Landroid/os/HandlerThread;->start()V

    .line 18
    nop

    .line 20
    :try_start_0
    new-instance v7, Lio/github/cherwing/mixspacepp/StockClone$0;

    invoke-direct {v7, v6}, Lio/github/cherwing/mixspacepp/StockClone$0;-><init>(Landroid/os/HandlerThread;)V

    invoke-virtual {p0, v5, v1, v7, v3}, Landroid/content/Context;->bindService(Landroid/content/Intent;ILjava/util/concurrent/Executor;Landroid/content/ServiceConnection;)Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 21
    if-eqz v5, :cond_5

    :try_start_1
    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v8, 0xa

    invoke-virtual {v0, v8, v9, v7}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-eqz v0, :cond_5

    aget-object v0, v2, v4

    if-eqz v0, :cond_5

    .line 22
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 24
    :try_start_2
    const-string v8, "com.miui.xspace.service.IXSpaceManager"

    invoke-virtual {v0, v8}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 25
    aget-object v1, v2, v4

    const/4 v2, 0x3

    invoke-interface {v1, v2, v0, v7, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 26
    invoke-virtual {v7}, Landroid/os/Parcel;->readException()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 27
    :try_start_3
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v7}, Landroid/os/Parcel;->recycle()V

    .line 28
    nop

    :goto_1
    const/16 v0, 0xfa

    if-ge v4, v0, :cond_3

    .line 29
    const-string v0, "instances"

    const/4 v1, -0x1

    invoke-static {v0, p1, v1}, Lio/github/cherwing/mixspacepp/ProfileRpc;->call(Ljava/lang/String;Ljava/lang/String;I)Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "ids"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v0

    .line 30
    const/16 v1, 0x3e7

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/CloneSlots;->contains([II)Z

    move-result v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-ne v0, p2, :cond_2

    .line 34
    if-eqz v5, :cond_1

    invoke-virtual {p0, v3}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    :cond_1
    invoke-virtual {v6}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 30
    return-void

    .line 31
    :cond_2
    const-wide/16 v0, 0x64

    :try_start_4
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 28
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 33
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "\u7cfb\u7edf\u53cc\u5f00\u64cd\u4f5c\u5c1a\u672a\u5b8c\u6210\uff0c\u8bf7\u7a0d\u540e\u91cd\u65b0\u6253\u5f00\u7ba1\u7406\u9875\u67e5\u770b\u3002"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 25
    :cond_4
    :try_start_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "\u7cfb\u7edf\u53cc\u5f00\u63a5\u53e3\u4e0d\u53ef\u7528\u3002"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 27
    :catchall_0
    move-exception p1

    :try_start_6
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v7}, Landroid/os/Parcel;->recycle()V

    throw p1

    .line 21
    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "\u65e0\u6cd5\u8fde\u63a5\u7cfb\u7edf\u53cc\u5f00\u670d\u52a1\u3002"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 34
    :catchall_1
    move-exception p1

    move v4, v5

    goto :goto_2

    :catchall_2
    move-exception p1

    :goto_2
    if-eqz v4, :cond_6

    invoke-virtual {p0, v3}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    :cond_6
    invoke-virtual {v6}, Landroid/os/HandlerThread;->quitSafely()Z

    throw p1
.end method

.method static synthetic lambda$change$0(Landroid/os/HandlerThread;Ljava/lang/Runnable;)V
    .locals 1

    .line 20
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {p0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
