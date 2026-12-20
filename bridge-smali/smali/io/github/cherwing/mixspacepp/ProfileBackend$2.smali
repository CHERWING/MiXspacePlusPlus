.class Lio/github/cherwing/mixspacepp/ProfileBackend$2;
.super Landroid/os/Binder;
.source "ProfileBackend.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/ProfileBackend;->execute(Ljava/lang/String;Ljava/lang/String;ILjava/util/Properties;Landroid/os/Bundle;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$done:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$status:[I


# direct methods
.method constructor <init>([ILjava/util/concurrent/CountDownLatch;)V
    .locals 0

    .line 188
    iput-object p1, p0, Lio/github/cherwing/mixspacepp/ProfileBackend$2;->val$status:[I

    iput-object p2, p0, Lio/github/cherwing/mixspacepp/ProfileBackend$2;->val$done:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


# virtual methods
.method protected onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 1

    .line 190
    const/4 p4, 0x0

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    const-string p1, "android.content.pm.IPackageDeleteObserver"

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    iget-object p1, p0, Lio/github/cherwing/mixspacepp/ProfileBackend$2;->val$status:[I

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    aput p2, p1, p4

    iget-object p1, p0, Lio/github/cherwing/mixspacepp/ProfileBackend$2;->val$done:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    if-eqz p3, :cond_0

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    :cond_0
    return v0

    :cond_1
    return p4
.end method
