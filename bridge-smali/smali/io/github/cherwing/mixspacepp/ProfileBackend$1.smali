.class Lio/github/cherwing/mixspacepp/ProfileBackend$1;
.super Lio/github/cherwing/mixspacepp/HookCallback;
.source "ProfileBackend.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/ProfileBackend;->install(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 61
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/HookCallback;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 63
    move-object/from16 v1, p1

    const v0, 0x584302

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v2, v1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x2

    const/4 v4, 0x1

    .line 71
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    .line 63
    if-eqz v0, :cond_2

    .line 64
    iget-object v0, v1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    aget-object v0, v0, v4

    check-cast v0, Landroid/os/Parcel;

    iget-object v6, v1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    aget-object v2, v6, v2

    check-cast v2, Landroid/os/Parcel;

    .line 66
    :try_start_0
    const-string v6, "android.os.IUserManager"

    invoke-virtual {v0, v6}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v6

    invoke-virtual {v0}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 67
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 68
    :try_start_1
    iget-object v0, v1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    sput-object v0, Lio/github/cherwing/mixspacepp/ProfileBackend;->ums:Ljava/lang/Object;

    invoke-static {}, Lio/github/cherwing/mixspacepp/CloneRegistry;->read()Ljava/util/Properties;

    move-result-object v0

    invoke-static {v6, v0}, Lio/github/cherwing/mixspacepp/CloneRegistry;->extra(ILjava/util/Properties;)Z

    move-result v9

    if-eqz v9, :cond_0

    invoke-static {v6, v0}, Lio/github/cherwing/mixspacepp/ProfileBackend;->verify(ILjava/util/Properties;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move v0, v4

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    :try_start_2
    invoke-static {v7, v8}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 69
    invoke-virtual {v2}, Landroid/os/Parcel;->writeNoException()V

    if-eqz v0, :cond_1

    move v3, v4

    :cond_1
    invoke-virtual {v2, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 70
    goto :goto_1

    .line 68
    :catchall_0
    move-exception v0

    invoke-static {v7, v8}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 70
    :catchall_1
    move-exception v0

    new-instance v3, Ljava/lang/SecurityException;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Parcel;->writeException(Ljava/lang/Exception;)V

    .line 71
    :goto_1
    invoke-virtual {v1, v5}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    return-void

    .line 73
    :cond_2
    const v0, 0x4d584301    # 2.26766864E8f

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v6, v1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    aget-object v6, v6, v3

    invoke-virtual {v0, v6}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    return-void

    .line 74
    :cond_3
    iget-object v0, v1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    aget-object v0, v0, v4

    check-cast v0, Landroid/os/Parcel;

    iget-object v6, v1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    aget-object v2, v6, v2

    check-cast v2, Landroid/os/Parcel;

    .line 75
    new-instance v10, Landroid/os/Bundle;

    invoke-direct {v10}, Landroid/os/Bundle;-><init>()V

    .line 77
    const-wide/16 v6, 0x0

    :try_start_3
    const-string v8, "io.github.cherwing.mixspacepp.rpc.v1"

    invoke-virtual {v0, v8}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_b

    .line 78
    move-wide v7, v6

    :try_start_4
    invoke-virtual {v0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_a

    move-wide v8, v7

    :try_start_5
    invoke-virtual {v0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v7
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_9

    move-wide v11, v8

    :try_start_6
    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v8

    .line 80
    nop

    .line 81
    invoke-virtual {v0}, Landroid/os/Parcel;->dataAvail()I

    move-result v9

    if-lez v9, :cond_4

    invoke-virtual {v0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v9

    goto :goto_2

    :cond_4
    const/4 v9, 0x0

    .line 82
    :goto_2
    if-nez v9, :cond_5

    invoke-virtual {v0}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 83
    :cond_5
    const-string v0, "spaces"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 84
    invoke-static {v6}, Lio/github/cherwing/mixspacepp/NotificationPolicyAccess;->operation(Ljava/lang/String;)Z

    move-result v13

    .line 85
    if-eqz v13, :cond_7

    .line 86
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v14

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v15

    invoke-static {v14, v15}, Lio/github/cherwing/mixspacepp/ProfileBackend;->settings(II)Z

    move-result v14

    if-eqz v14, :cond_6

    goto :goto_3

    :cond_6
    new-instance v0, Ljava/lang/SecurityException;

    const-string v4, "Only owner Settings may manage clone notification policy"

    invoke-direct {v0, v4}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 87
    :cond_7
    if-nez v0, :cond_9

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v14

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v15

    invoke-static {v14, v15}, Lio/github/cherwing/mixspacepp/ProfileBackend;->trusted(II)Z

    move-result v14

    if-eqz v14, :cond_8

    goto :goto_3

    :cond_8
    new-instance v0, Ljava/lang/SecurityException;

    const-string v4, "Only owner SecurityCore may manage XSpace"

    invoke-direct {v0, v4}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 88
    :cond_9
    :goto_3
    if-nez v0, :cond_a

    invoke-static {}, Lio/github/cherwing/mixspacepp/RuntimeHealth;->requireReady()V

    .line 89
    :cond_a
    iget-object v14, v1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    sput-object v14, Lio/github/cherwing/mixspacepp/ProfileBackend;->ums:Ljava/lang/Object;

    .line 90
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v14
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_8

    .line 91
    :try_start_7
    sget-object v3, Lio/github/cherwing/mixspacepp/ProfileBackend;->pm:Ljava/lang/Object;

    if-nez v3, :cond_b

    const-string v3, "package"

    const-string v11, "android.content.pm.IPackageManager"

    invoke-static {v3, v11}, Lio/github/cherwing/mixspacepp/ProfileBackend;->service(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    sput-object v3, Lio/github/cherwing/mixspacepp/ProfileBackend;->pm:Ljava/lang/Object;

    .line 92
    :cond_b
    sget-object v3, Lio/github/cherwing/mixspacepp/ProfileBackend;->am:Ljava/lang/Object;

    if-nez v3, :cond_c

    const-string v3, "activity"

    const-string v11, "android.app.IActivityManager"

    invoke-static {v3, v11}, Lio/github/cherwing/mixspacepp/ProfileBackend;->service(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    sput-object v3, Lio/github/cherwing/mixspacepp/ProfileBackend;->am:Ljava/lang/Object;

    .line 93
    :cond_c
    const-class v3, Lio/github/cherwing/mixspacepp/ProfileBackend;

    monitor-enter v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    .line 94
    if-eqz v13, :cond_f

    .line 95
    if-eqz v7, :cond_e

    :try_start_8
    sget-object v0, Lio/github/cherwing/mixspacepp/Registry;->PACKAGE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 96
    invoke-static {}, Lio/github/cherwing/mixspacepp/CloneRegistry;->read()Ljava/util/Properties;

    move-result-object v0

    invoke-static {v8, v0}, Lio/github/cherwing/mixspacepp/ProfileBackend;->verify(ILjava/util/Properties;)V

    .line 97
    invoke-static {v7, v8}, Lio/github/cherwing/mixspacepp/ProfileBackend;->installed(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 98
    invoke-static {v6, v7, v8, v10}, Lio/github/cherwing/mixspacepp/NotificationPolicyAccess;->execute(Ljava/lang/String;Ljava/lang/String;ILandroid/os/Bundle;)V

    goto :goto_4

    .line 97
    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v6, "Missing clone application"

    invoke-direct {v0, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 95
    :cond_e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v6, "Invalid package"

    invoke-direct {v0, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 99
    :cond_f
    if-eqz v0, :cond_10

    .line 100
    const-string v0, "ids"

    invoke-static {}, Lio/github/cherwing/mixspacepp/CloneRegistry;->read()Ljava/util/Properties;

    move-result-object v6

    invoke-static {v6}, Lio/github/cherwing/mixspacepp/ProfileBackend;->spaces(Ljava/util/Properties;)[I

    move-result-object v6

    invoke-virtual {v10, v0, v6}, Landroid/os/Bundle;->putIntArray(Ljava/lang/String;[I)V

    .line 101
    const-string v0, "version"

    const-string v6, "1.2.7"

    invoke-virtual {v10, v0, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 103
    :cond_10
    const-string v0, "instances"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    move-object v11, v9

    invoke-static {}, Lio/github/cherwing/mixspacepp/CloneRegistry;->read()Ljava/util/Properties;

    move-result-object v9

    invoke-static/range {v6 .. v11}, Lio/github/cherwing/mixspacepp/ProfileBackend;->execute(Ljava/lang/String;Ljava/lang/String;ILjava/util/Properties;Landroid/os/Bundle;Ljava/lang/String;)V

    goto :goto_4

    .line 104
    :cond_11
    move-object v11, v9

    new-instance v12, Ljava/io/FileOutputStream;

    new-instance v0, Ljava/io/File;

    sget-object v9, Lio/github/cherwing/mixspacepp/Registry;->DIR:Ljava/io/File;

    const-string v13, "profile-control.lock"

    invoke-direct {v0, v9, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v12, v0, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    :try_start_9
    invoke-virtual {v12}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->lock()Ljava/nio/channels/FileLock;

    move-result-object v13
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 105
    :try_start_a
    invoke-static {}, Lio/github/cherwing/mixspacepp/CloneRegistry;->read()Ljava/util/Properties;

    move-result-object v9

    invoke-static/range {v6 .. v11}, Lio/github/cherwing/mixspacepp/ProfileBackend;->execute(Ljava/lang/String;Ljava/lang/String;ILjava/util/Properties;Landroid/os/Bundle;Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 106
    if-eqz v13, :cond_12

    :try_start_b
    invoke-virtual {v13}, Ljava/nio/channels/FileLock;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    :cond_12
    :try_start_c
    invoke-virtual {v12}, Ljava/io/FileOutputStream;->close()V

    .line 107
    :goto_4
    monitor-exit v3
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .line 111
    invoke-static {v14, v15}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_a

    .line 104
    :catchall_2
    move-exception v0

    move-object v6, v0

    if-eqz v13, :cond_13

    :try_start_d
    invoke-virtual {v13}, Ljava/nio/channels/FileLock;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception v0

    :try_start_e
    invoke-virtual {v6, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_13
    :goto_5
    throw v6
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    :catchall_4
    move-exception v0

    move-object v6, v0

    :try_start_f
    invoke-virtual {v12}, Ljava/io/FileOutputStream;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    goto :goto_6

    :catchall_5
    move-exception v0

    :try_start_10
    invoke-virtual {v6, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6
    throw v6

    .line 107
    :catchall_6
    move-exception v0

    monitor-exit v3
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_6

    :try_start_11
    throw v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    .line 108
    :catchall_7
    move-exception v0

    move v3, v4

    move-wide v6, v14

    goto :goto_8

    :catchall_8
    move-exception v0

    goto :goto_7

    :catchall_9
    move-exception v0

    move-wide v11, v8

    goto :goto_7

    :catchall_a
    move-exception v0

    move-wide v11, v7

    :goto_7
    move-wide v6, v11

    goto :goto_8

    :catchall_b
    move-exception v0

    move-wide v11, v6

    .line 109
    :goto_8
    move-object v4, v0

    :goto_9
    :try_start_12
    invoke-virtual {v4}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v8

    if-eqz v8, :cond_14

    invoke-virtual {v4}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v4

    goto :goto_9

    .line 110
    :cond_14
    const-string v8, "error"

    invoke-virtual {v4}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v10, v8, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "MiAppXSpace"

    const-string v8, "System RPC refused/failed"

    invoke-static {v4, v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_c

    .line 111
    if-eqz v3, :cond_15

    invoke-static {v6, v7}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 112
    :cond_15
    :goto_a
    invoke-virtual {v2}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {v2, v10}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    invoke-virtual {v1, v5}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    .line 113
    return-void

    .line 111
    :catchall_c
    move-exception v0

    if-eqz v3, :cond_16

    invoke-static {v6, v7}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    :cond_16
    throw v0
.end method
