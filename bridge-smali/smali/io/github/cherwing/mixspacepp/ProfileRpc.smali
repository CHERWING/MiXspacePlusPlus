.class final Lio/github/cherwing/mixspacepp/ProfileRpc;
.super Ljava/lang/Object;
.source "ProfileRpc.java"


# static fields
.field static final TOKEN:Ljava/lang/String; = "io.github.cherwing.mixspacepp.rpc.v1"

.field static final TRANSACTION:I = 0x4d584301

.field private static checked:J

.field private static ids:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 22
    const/4 v0, 0x0

    new-array v0, v0, [I

    sput-object v0, Lio/github/cherwing/mixspacepp/ProfileRpc;->ids:[I

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static call(Ljava/lang/String;Ljava/lang/String;I)Landroid/os/Bundle;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 9
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lio/github/cherwing/mixspacepp/ProfileRpc;->call(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method static call(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Landroid/os/Bundle;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 11
    const-string v0, "android.os.ServiceManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "getService"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const-string v1, "user"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    .line 12
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 14
    :try_start_0
    const-string v4, "io.github.cherwing.mixspacepp.rpc.v1"

    invoke-virtual {v1, v4}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 15
    if-eqz p3, :cond_0

    invoke-virtual {v1, p3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 16
    :cond_0
    const p0, 0x4d584301    # 2.26766864E8f

    invoke-interface {v0, p0, v1, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_4

    .line 17
    invoke-virtual {v2}, Landroid/os/Parcel;->readException()V

    const-class p0, Lio/github/cherwing/mixspacepp/ProfileRpc;

    invoke-virtual {p0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p0

    invoke-virtual {v2, p0}, Landroid/os/Parcel;->readBundle(Ljava/lang/ClassLoader;)Landroid/os/Bundle;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 18
    const-string p1, "error"

    if-eqz p0, :cond_2

    :try_start_1
    invoke-virtual {p0, p1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p2, :cond_1

    goto :goto_0

    .line 19
    :cond_1
    nop

    .line 20
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 19
    return-object p0

    .line 18
    :cond_2
    :goto_0
    :try_start_2
    new-instance p2, Ljava/lang/IllegalStateException;

    if-nez p0, :cond_3

    const-string p0, "Empty system reply"

    goto :goto_1

    :cond_3
    invoke-virtual {p0, p1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_1
    invoke-direct {p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 16
    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "XSpace system extension unavailable; reboot required"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 20
    :catchall_0
    move-exception p0

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    throw p0
.end method

.method static declared-synchronized extra(I)Z
    .locals 9

    const-class v0, Lio/github/cherwing/mixspacepp/ProfileRpc;

    monitor-enter v0

    .line 25
    const/16 v1, 0x384

    const/4 v2, 0x0

    if-lt p0, v1, :cond_4

    const/16 v1, 0x3e6

    if-le p0, v1, :cond_0

    goto :goto_2

    .line 26
    :cond_0
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 27
    sget-wide v5, Lio/github/cherwing/mixspacepp/ProfileRpc;->checked:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-long v5, v3, v5

    const-wide/16 v7, 0x5dc

    cmp-long v1, v5, v7

    if-lez v1, :cond_1

    :try_start_1
    const-string v1, "spaces"

    const/4 v5, 0x0

    const/4 v6, -0x1

    invoke-static {v1, v5, v6}, Lio/github/cherwing/mixspacepp/ProfileRpc;->call(Ljava/lang/String;Ljava/lang/String;I)Landroid/os/Bundle;

    move-result-object v1

    const-string v5, "ids"

    invoke-virtual {v1, v5}, Landroid/os/Bundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v1

    sput-object v1, Lio/github/cherwing/mixspacepp/ProfileRpc;->ids:[I

    sput-wide v3, Lio/github/cherwing/mixspacepp/ProfileRpc;->checked:J
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception p0

    monitor-exit v0

    return v2

    .line 28
    :cond_1
    :goto_0
    :try_start_2
    sget-object v1, Lio/github/cherwing/mixspacepp/ProfileRpc;->ids:[I

    if-eqz v1, :cond_3

    sget-object v1, Lio/github/cherwing/mixspacepp/ProfileRpc;->ids:[I

    array-length v3, v1

    move v4, v2

    :goto_1
    if-ge v4, v3, :cond_3

    aget v5, v1, v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-ne v5, p0, :cond_2

    monitor-exit v0

    const/4 p0, 0x1

    return p0

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 29
    :cond_3
    monitor-exit v0

    return v2

    .line 24
    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0

    .line 25
    :cond_4
    :goto_2
    monitor-exit v0

    return v2
.end method
