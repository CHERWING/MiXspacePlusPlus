.class final Lio/github/cherwing/mixspacepp/RuntimeHealth;
.super Ljava/lang/Object;
.source "RuntimeHealth.java"


# static fields
.field private static final applications:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Properties;",
            ">;"
        }
    .end annotation
.end field

.field private static pkg:Ljava/lang/String;

.field private static process:Ljava/lang/String;

.field private static final status:Ljava/util/Properties;

.field private static system:Z


# direct methods
.method static bridge synthetic -$$Nest$smaccept(Landroid/os/Bundle;II)V
    .locals 0

    invoke-static {p0, p1, p2}, Lio/github/cherwing/mixspacepp/RuntimeHealth;->accept(Landroid/os/Bundle;II)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 12
    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V

    sput-object v0, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    .line 13
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    sput-object v0, Lio/github/cherwing/mixspacepp/RuntimeHealth;->applications:Ljava/util/Map;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static accept(Landroid/os/Bundle;II)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 90
    const-string v0, "package"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "process"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 91
    invoke-static {v0}, Lio/github/cherwing/mixspacepp/RuntimeHealth;->scoped(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    const-string v2, "android"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    const v2, 0x186a0

    div-int v2, p1, v2

    if-nez v2, :cond_6

    if-eqz v1, :cond_6

    .line 92
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "com.miui.securitycore"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".remote"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 93
    :cond_0
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/proc/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/cmdline"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lio/github/cherwing/mixspacepp/HealthFiles;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u0000"

    const/4 v4, 0x2

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aget-object v2, v2, v3

    .line 94
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 95
    const-string v2, "package"

    const-string v4, "android.content.pm.IPackageManager"

    invoke-static {v2, v4}, Lio/github/cherwing/mixspacepp/ProfileBackend;->service(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 96
    const-string v4, "getPackagesForUid"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v2, v4, p1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    .line 97
    if-eqz p1, :cond_4

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 98
    new-instance p1, Ljava/util/Properties;

    invoke-direct {p1}, Ljava/util/Properties;-><init>()V

    .line 99
    const-string v0, "state"

    const-string v2, "detail"

    const-string v4, "version"

    const-string v5, "versionCode"

    const-string v6, "build"

    filled-new-array {v0, v2, v4, v5, v6}, [Ljava/lang/String;

    move-result-object v0

    :goto_0
    const/4 v2, 0x5

    if-ge v3, v2, :cond_2

    aget-object v2, v0, v3

    .line 100
    invoke-virtual {p0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    const/16 v5, 0x708

    invoke-static {v4, v5}, Lio/github/cherwing/mixspacepp/HealthFiles;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v2, v4}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 99
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 102
    :cond_2
    const-string p0, "ready"

    const-string v0, "error"

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    const-string v0, "state"

    invoke-virtual {p1, v0}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 103
    const-string p0, "pid"

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    const-string p0, "start"

    invoke-static {p2}, Lio/github/cherwing/mixspacepp/HealthFiles;->startTime(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 104
    const-class p0, Lio/github/cherwing/mixspacepp/RuntimeHealth;

    monitor-enter p0

    :try_start_0
    sget-object p2, Lio/github/cherwing/mixspacepp/RuntimeHealth;->applications:Ljava/util/Map;

    invoke-interface {p2, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lio/github/cherwing/mixspacepp/RuntimeHealth;->publish()V

    monitor-exit p0

    .line 105
    return-void

    .line 104
    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    .line 102
    :cond_3
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Invalid report state"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 97
    :cond_4
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Reporter UID mismatch"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 94
    :cond_5
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Reporter process mismatch"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 92
    :cond_6
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Invalid reporter"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static declared-synchronized begin(Ljava/lang/String;)V
    .locals 3

    const-class v0, Lio/github/cherwing/mixspacepp/RuntimeHealth;

    monitor-enter v0

    .line 36
    :try_start_0
    sput-object p0, Lio/github/cherwing/mixspacepp/RuntimeHealth;->pkg:Ljava/lang/String;

    sget-object v1, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    const-string v2, "package"

    invoke-virtual {v1, v2, p0}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    sget-object p0, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    const-string v1, "state"

    const-string v2, "starting"

    invoke-virtual {p0, v1, v2}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    invoke-static {}, Lio/github/cherwing/mixspacepp/RuntimeHealth;->publish()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    .line 36
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static callbackFailure(Ljava/lang/reflect/Executable;Ljava/lang/Throwable;)V
    .locals 4

    .line 47
    :try_start_0
    invoke-static {p1}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/Throwable;)V

    .line 48
    const-class v0, Lio/github/cherwing/mixspacepp/RuntimeHealth;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    const-string v1, "error"

    sget-object v2, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    const-string v3, "state"

    invoke-virtual {v2, v3}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 49
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/reflect/Executable;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/reflect/Executable;->getName()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Hook \u56de\u8c03\u5931\u8d25 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/RuntimeHealth;->failure(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 50
    goto :goto_0

    .line 48
    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 50
    :catchall_1
    move-exception p0

    const-string p0, "MiAppXSpace"

    const-string v0, "Health reporting failed"

    invoke-static {p0, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 51
    :goto_0
    return-void
.end method

.method static declared-synchronized failure(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 4

    const-class v0, Lio/github/cherwing/mixspacepp/RuntimeHealth;

    monitor-enter v0

    .line 43
    :try_start_0
    sget-object v1, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    const-string v2, "state"

    const-string v3, "error"

    invoke-virtual {v1, v2, v3}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    sget-object v1, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    const-string v2, "detail"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, ": "

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x708

    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/HealthFiles;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, v2, p0}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    invoke-static {}, Lio/github/cherwing/mixspacepp/RuntimeHealth;->publish()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 44
    monitor-exit v0

    return-void

    .line 42
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static declared-synchronized initialize(Lio/github/libxposed/api/XposedInterface;Ljava/lang/String;Z)V
    .locals 4

    const-class v0, Lio/github/cherwing/mixspacepp/RuntimeHealth;

    monitor-enter v0

    .line 20
    :try_start_0
    sput-boolean p2, Lio/github/cherwing/mixspacepp/RuntimeHealth;->system:Z

    sput-object p1, Lio/github/cherwing/mixspacepp/RuntimeHealth;->process:Ljava/lang/String;

    .line 21
    sget-object p2, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    const-string v1, "version"

    const-string v2, "1.2.7"

    invoke-virtual {p2, v1, v2}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 22
    sget-object p2, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    const-string v1, "versionCode"

    const/16 v2, 0x272b

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v1, v2}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 23
    sget-object p2, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    const-string v1, "build"

    const-string v2, "30d3752a71765b2bc98556b77bf026baa1dfaa3cec64ceeaa896d94de9966401"

    invoke-virtual {p2, v1, v2}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 24
    sget-object p2, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    const-string v1, "framework"

    invoke-interface {p0}, Lio/github/libxposed/api/XposedInterface;->getFrameworkName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v1, v2}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 25
    sget-object p2, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    const-string v1, "frameworkVersion"

    invoke-interface {p0}, Lio/github/libxposed/api/XposedInterface;->getFrameworkVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v1, v2}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 26
    sget-object p2, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    const-string v1, "frameworkCode"

    invoke-interface {p0}, Lio/github/libxposed/api/XposedInterface;->getFrameworkVersionCode()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v1, v2}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 27
    sget-object p2, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    const-string v1, "api"

    invoke-interface {p0}, Lio/github/libxposed/api/XposedInterface;->getApiVersion()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, v1, p0}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 28
    sget-object p0, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    const-string p2, "connection"

    const-string v1, "libxposed API 102"

    invoke-virtual {p0, p2, v1}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 29
    sget-object p0, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    const-string p2, "pid"

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, p2, v1}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 30
    sget-object p0, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    const-string p2, "process"

    invoke-virtual {p0, p2, p1}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 31
    sget-object p0, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    const-string p1, "mode"

    const-string p2, "native-clone-profiles"

    invoke-virtual {p0, p1, p2}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 32
    sget-object p0, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    const-string p1, "rom"

    sget-object p2, Landroid/os/Build$VERSION;->INCREMENTAL:Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 33
    :try_start_1
    sget-object p0, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    const-string p1, "boot"

    invoke-static {}, Lio/github/cherwing/mixspacepp/HealthFiles;->bootId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    sget-object p0, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    const-string p1, "start"

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p2

    invoke-static {p2}, Lio/github/cherwing/mixspacepp/HealthFiles;->startTime(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 34
    :catch_0
    move-exception p0

    :try_start_2
    const-string p1, "MiAppXSpace"

    const-string p2, "Process identity unavailable"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_0
    nop

    .line 35
    monitor-exit v0

    return-void

    .line 19
    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method

.method static installEndpoint(Ljava/lang/ClassLoader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 74
    const-string v0, "android.os.IUserManager$Stub"

    invoke-static {v0, p0}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 75
    new-instance v0, Lio/github/cherwing/mixspacepp/RuntimeHealth$1;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/RuntimeHealth$1;-><init>()V

    const-string v1, "onTransact"

    invoke-static {p0, v1, v0}, Lio/github/cherwing/mixspacepp/Hooks;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lio/github/cherwing/mixspacepp/HookCallback;)Ljava/util/Set;

    move-result-object p0

    .line 87
    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    .line 88
    return-void

    .line 87
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "System health endpoint missing"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic lambda$publish$0(Landroid/os/Bundle;)V
    .locals 4

    .line 59
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x3

    if-ge v0, v1, :cond_1

    :try_start_0
    invoke-static {}, Lio/github/cherwing/mixspacepp/HealthRpc;->userService()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1, p0}, Lio/github/cherwing/mixspacepp/HealthRpc;->call(Landroid/os/IBinder;Landroid/os/Bundle;)Landroid/os/Bundle;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 60
    :catch_0
    move-exception v1

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    const-string v2, "MiAppXSpace"

    const-string v3, "Cannot report app hook state"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1

    :cond_0
    const-wide/16 v1, 0x3e8

    invoke-static {v1, v2}, Landroid/os/SystemClock;->sleep(J)V

    .line 59
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 61
    :cond_1
    return-void
.end method

.method private static declared-synchronized publish()V
    .locals 4

    const-class v0, Lio/github/cherwing/mixspacepp/RuntimeHealth;

    monitor-enter v0

    .line 53
    :try_start_0
    sget-boolean v1, Lio/github/cherwing/mixspacepp/RuntimeHealth;->system:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 54
    :try_start_1
    sget-object v1, Lio/github/cherwing/mixspacepp/Registry;->DIR:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    new-instance v1, Ljava/io/File;

    sget-object v2, Lio/github/cherwing/mixspacepp/Registry;->DIR:Ljava/io/File;

    const-string v3, "hook.status"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {}, Lio/github/cherwing/mixspacepp/RuntimeHealth;->snapshot()Ljava/util/Properties;

    move-result-object v2

    invoke-static {v1, v2}, Lio/github/cherwing/mixspacepp/HealthFiles;->write(Ljava/io/File;Ljava/util/Properties;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 55
    :catch_0
    move-exception v1

    :try_start_2
    const-string v2, "MiAppXSpace"

    const-string v3, "Cannot persist runtime health"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    goto :goto_1

    .line 56
    :cond_0
    sget-object v1, Lio/github/cherwing/mixspacepp/RuntimeHealth;->pkg:Ljava/lang/String;

    if-eqz v1, :cond_1

    const-string v1, "starting"

    sget-object v2, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    const-string v3, "state"

    invoke-virtual {v2, v3}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 57
    sget-object v1, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    invoke-static {v1}, Lio/github/cherwing/mixspacepp/HealthRpc;->bundle(Ljava/util/Properties;)Landroid/os/Bundle;

    move-result-object v1

    .line 58
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lio/github/cherwing/mixspacepp/RuntimeHealth$0;

    invoke-direct {v3, v1}, Lio/github/cherwing/mixspacepp/RuntimeHealth$0;-><init>(Landroid/os/Bundle;)V

    const-string v1, "MiApp-health-report"

    invoke-direct {v2, v3, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 61
    const/4 v1, 0x1

    invoke-virtual {v2, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 63
    :cond_1
    :goto_1
    monitor-exit v0

    return-void

    .line 52
    :catchall_0
    move-exception v1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v1
.end method

.method static declared-synchronized ready(I)V
    .locals 3

    const-class v0, Lio/github/cherwing/mixspacepp/RuntimeHealth;

    monitor-enter v0

    .line 38
    if-lez p0, :cond_1

    .line 39
    :try_start_0
    sget-object v1, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    const-string v2, "hooks"

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, v2, p0}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 40
    const-string p0, "error"

    sget-object v1, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    const-string v2, "state"

    invoke-virtual {v1, v2}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    sget-object p0, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    const-string v1, "state"

    const-string v2, "ready"

    invoke-virtual {p0, v1, v2}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    sget-object p0, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    const-string v1, "detail"

    invoke-virtual {p0, v1}, Ljava/util/Properties;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    invoke-static {}, Lio/github/cherwing/mixspacepp/RuntimeHealth;->publish()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 41
    monitor-exit v0

    return-void

    .line 37
    :catchall_0
    move-exception p0

    goto :goto_0

    .line 38
    :cond_1
    :try_start_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "No functional hooks installed"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 37
    :goto_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static declared-synchronized requireReady()V
    .locals 6

    const-class v0, Lio/github/cherwing/mixspacepp/RuntimeHealth;

    monitor-enter v0

    .line 71
    :try_start_0
    const-string v1, "ready"

    sget-object v2, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    const-string v3, "state"

    invoke-virtual {v2, v3}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 72
    monitor-exit v0

    return-void

    .line 71
    :cond_0
    :try_start_1
    new-instance v1, Ljava/lang/IllegalStateException;

    sget-object v2, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    const-string v3, "detail"

    sget-object v4, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    const-string v5, "state"

    invoke-virtual {v4, v5}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "System Hook is not ready: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 70
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method static scoped(Ljava/lang/String;)Z
    .locals 7

    .line 17
    const-string v4, "com.android.systemui"

    const-string v5, "com.android.settings"

    const-string v6, "com.android.fileexplorer"

    const-string v0, "android"

    const-string v1, "com.miui.home"

    const-string v2, "com.miui.securitycore"

    const-string v3, "com.miui.securitycenter"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static declared-synchronized snapshot()Ljava/util/Properties;
    .locals 9

    const-class v0, Lio/github/cherwing/mixspacepp/RuntimeHealth;

    monitor-enter v0

    .line 65
    :try_start_0
    new-instance v1, Ljava/util/Properties;

    invoke-direct {v1}, Ljava/util/Properties;-><init>()V

    sget-object v2, Lio/github/cherwing/mixspacepp/RuntimeHealth;->status:Ljava/util/Properties;

    invoke-virtual {v1, v2}, Ljava/util/Properties;->putAll(Ljava/util/Map;)V

    .line 66
    sget-object v2, Lio/github/cherwing/mixspacepp/RuntimeHealth;->applications:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Properties;

    invoke-virtual {v4}, Ljava/util/Properties;->stringPropertyNames()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 67
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "app."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Properties;

    invoke-virtual {v7, v5}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v6, v5}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 68
    :cond_1
    monitor-exit v0

    return-object v1

    .line 64
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method
