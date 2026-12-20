.class Lio/github/cherwing/mixspacepp/StockClone$1;
.super Ljava/lang/Object;
.source "StockClone.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/StockClone;->change(Landroid/content/Context;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$binder:[Landroid/os/IBinder;

.field final synthetic val$connected:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method constructor <init>([Landroid/os/IBinder;Ljava/util/concurrent/CountDownLatch;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 11
    iput-object p1, p0, Lio/github/cherwing/mixspacepp/StockClone$1;->val$binder:[Landroid/os/IBinder;

    iput-object p2, p0, Lio/github/cherwing/mixspacepp/StockClone$1;->val$connected:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNullBinding(Landroid/content/ComponentName;)V
    .locals 0

    .line 14
    iget-object p1, p0, Lio/github/cherwing/mixspacepp/StockClone$1;->val$connected:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 1

    .line 12
    iget-object p1, p0, Lio/github/cherwing/mixspacepp/StockClone$1;->val$binder:[Landroid/os/IBinder;

    const/4 v0, 0x0

    aput-object p2, p1, v0

    iget-object p1, p0, Lio/github/cherwing/mixspacepp/StockClone$1;->val$connected:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 2

    .line 13
    iget-object p1, p0, Lio/github/cherwing/mixspacepp/StockClone$1;->val$binder:[Landroid/os/IBinder;

    const/4 v0, 0x0

    const/4 v1, 0x0

    aput-object v1, p1, v0

    return-void
.end method
