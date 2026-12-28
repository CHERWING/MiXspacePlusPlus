.class public final Lio/github/cherwing/mixspacepp/ProfileHook;
.super Lio/github/libxposed/api/XposedModule;
.source "ProfileHook.java"


# static fields
.field static final TAG:Ljava/lang/String; = "MiAppXSpace"

.field private static volatile cached:Ljava/util/Properties;

.field private static volatile checked:J

.field private static final requested:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final loaded:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private processName:Ljava/lang/String;

.field private systemServer:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetrequested()Ljava/lang/ThreadLocal;
    .locals 1

    sget-object v0, Lio/github/cherwing/mixspacepp/ProfileHook;->requested:Ljava/lang/ThreadLocal;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputcached(Ljava/util/Properties;)V
    .locals 0

    sput-object p0, Lio/github/cherwing/mixspacepp/ProfileHook;->cached:Ljava/util/Properties;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputchecked(J)V
    .locals 0

    sput-wide p0, Lio/github/cherwing/mixspacepp/ProfileHook;->checked:J

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 15
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lio/github/cherwing/mixspacepp/ProfileHook;->requested:Ljava/lang/ThreadLocal;

    .line 16
    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V

    sput-object v0, Lio/github/cherwing/mixspacepp/ProfileHook;->cached:Ljava/util/Properties;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 13
    invoke-direct {p0}, Lio/github/libxposed/api/XposedModule;-><init>()V

    .line 20
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/ProfileHook;->loaded:Ljava/util/Set;

    return-void
.end method

.method static extra(I)Z
    .locals 8

    .line 58
    const/16 v0, 0x384

    const/4 v1, 0x0

    if-lt p0, v0, :cond_4

    const/16 v0, 0x3e6

    if-le p0, v0, :cond_0

    goto :goto_1

    .line 59
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 60
    sget-wide v4, Lio/github/cherwing/mixspacepp/ProfileHook;->checked:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x1f4

    cmp-long v0, v4, v6

    if-lez v0, :cond_1

    .line 61
    :try_start_0
    invoke-static {}, Lio/github/cherwing/mixspacepp/CloneRegistry;->read()Ljava/util/Properties;

    move-result-object v0

    sput-object v0, Lio/github/cherwing/mixspacepp/ProfileHook;->cached:Ljava/util/Properties;

    sput-wide v2, Lio/github/cherwing/mixspacepp/ProfileHook;->checked:J
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "MiAppXSpace"

    const-string v2, "Registry unavailable"

    invoke-static {v0, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1

    .line 63
    :cond_1
    :goto_0
    sget-object v0, Lio/github/cherwing/mixspacepp/ProfileHook;->cached:Ljava/util/Properties;

    invoke-static {p0, v0}, Lio/github/cherwing/mixspacepp/CloneRegistry;->extra(ILjava/util/Properties;)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lio/github/cherwing/mixspacepp/ProfileHook;->requested:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_3

    sget-object v0, Lio/github/cherwing/mixspacepp/ProfileHook;->requested:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, p0, :cond_3

    :cond_2
    const/4 v1, 0x1

    :cond_3
    return v1

    .line 58
    :cond_4
    :goto_1
    return v1
.end method

.method private handleLoadPackage(Lio/github/cherwing/mixspacepp/PackageContext;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 66
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    const-string v1, "android"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "com.android.systemui"

    const-string v3, "com.android.settings"

    const-string v4, "com.miui.securitycenter"

    const-string v5, "com.miui.home"

    const-string v6, "com.miui.securitycore"

    if-nez v0, :cond_0

    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    invoke-static {p1}, Lio/github/cherwing/mixspacepp/ProfileHook;->logEnvironment(Lio/github/cherwing/mixspacepp/PackageContext;)V

    .line 67
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x24

    if-lt v0, v7, :cond_f

    .line 70
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 71
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    const-string v7, "com.android.fileexplorer"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 72
    :cond_2
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    :try_start_0
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->appInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v1, p1, Lio/github/cherwing/mixspacepp/PackageContext;->classLoader:Ljava/lang/ClassLoader;

    # Dual: SDK37 (HyperOS4) uses original JavaBindings.prepare + patterns-os4;
    # SDK36 (HyperOS3) skips it, Os3SecurityUi hooks OS3 classes directly.
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x25

    goto :skip_prepare_os3

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/JavaBindings;->prepare(Landroid/content/pm/ApplicationInfo;Ljava/lang/ClassLoader;)V

    :skip_prepare_os3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 73
    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "Java adaptation refused (degraded, core hooks continue)"

    invoke-static {v1, v0}, Lio/github/cherwing/mixspacepp/ProfileHook;->logRefusal(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :cond_3

    .line 74
    :cond_3
    :goto_0
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    const-string v7, "com.android.fileexplorer"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_fileexplorer

    invoke-static {p1}, Lio/github/cherwing/mixspacepp/ClientHook;->install(Lio/github/cherwing/mixspacepp/PackageContext;)V

    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/BadgePatch;->install(Ljava/lang/String;)V

    goto :goto_client_done

    :cond_fileexplorer
    :try_start_fe
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->install(Ljava/lang/ClassLoader;)V
    :try_end_fe
    .catch Ljava/lang/Exception; {:try_start_fe .. :try_end_fe} :catch_fe

    goto :cond_8

    :catch_fe
    move-exception v0

    const-string v1, "File explorer adaptation refused (degraded)"

    invoke-static {v1, v0}, Lio/github/cherwing/mixspacepp/ProfileHook;->logRefusal(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :cond_8

    :goto_client_done

    .line 75
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    :try_start_1
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/LauncherRename;->install(Ljava/lang/ClassLoader;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 76
    goto :goto_2

    :catchall_0
    move-exception v0

    instance-of v1, v0, Ljava/lang/Exception;

    if-eqz v1, :cond_4

    check-cast v0, Ljava/lang/Exception;

    goto :goto_1

    :cond_4
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    move-object v0, v1

    :goto_1
    const-string v1, "Launcher rename adaptation refused"

    invoke-static {v1, v0}, Lio/github/cherwing/mixspacepp/ProfileHook;->logRefusal(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 77
    :cond_5
    :goto_2
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    :try_start_os3_ui
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->classLoader:Ljava/lang/ClassLoader;

    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x25

    if-lt v7, v2, :os3_security_ui

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->install(Ljava/lang/ClassLoader;)V

    goto :security_ui_done

    :os3_security_ui
    invoke-static {v0}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->install(Ljava/lang/ClassLoader;)V

    :security_ui_done
    :try_end_os3_ui
    .catch Ljava/lang/Exception; {:try_start_os3_ui .. :try_end_os3_ui} :catch_os3_ui

    goto :cond_6

    :catch_os3_ui
    move-exception v0

    const-string v1, "Security UI adaptation refused (degraded)"

    invoke-static {v1, v0}, Lio/github/cherwing/mixspacepp/ProfileHook;->logRefusal(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 78
    :cond_6
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    :try_start_2
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->appInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v1, p1, Lio/github/cherwing/mixspacepp/PackageContext;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/ManagementHooks;->install(Landroid/content/pm/ApplicationInfo;Ljava/lang/ClassLoader;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 79
    goto :goto_3

    :catch_1
    move-exception v0

    const-string v1, "App management adaptation refused (degraded)"

    invoke-static {v1, v0}, Lio/github/cherwing/mixspacepp/ProfileHook;->logRefusal(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :cond_7

    .line 80
    :cond_7
    :goto_3
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 81
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/NotificationHooks;->install(Ljava/lang/ClassLoader;)V

    iget-object p1, p1, Lio/github/cherwing/mixspacepp/PackageContext;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {p1}, Lio/github/cherwing/mixspacepp/PermissionSettingsHooks;->install(Ljava/lang/ClassLoader;)V

    .line 84
    :cond_8
    return-void

    .line 88
    :cond_9
    iget-boolean v0, p0, Lio/github/cherwing/mixspacepp/ProfileHook;->systemServer:Z

    if-eqz v0, :cond_e

    .line 91
    :try_start_3
    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V

    .line 92
    new-instance v1, Ljava/io/File;

    const-string v2, "/system"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/io/File;

    const-string v3, "/system_ext"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lio/github/cherwing/mixspacepp/JavaPrepare;->patterns()Ljava/util/Properties;

    move-result-object v3

    invoke-static {v1, v2, v3, v0}, Lio/github/cherwing/mixspacepp/JavaPrepare;->framework(Ljava/io/File;Ljava/io/File;Ljava/util/Properties;Ljava/util/Properties;)V

    .line 93
    const-string v1, "framework.binding.Lcom/android/server/pm/UserManagerService;->createUserInternalUnchecked(Ljava/lang/String;Ljava/lang/String;IIZ[Ljava/lang/String;Ljava/lang/Object;)Landroid/content/pm/UserInfo;"

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/JavaPrepare;->required(Ljava/util/Properties;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 94
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "M:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p1, Lio/github/cherwing/mixspacepp/PackageContext;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {v1, v2}, Lio/github/cherwing/mixspacepp/JavaBindings;->resolve(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/reflect/AccessibleObject;

    move-result-object v1

    check-cast v1, Ljava/lang/reflect/Method;

    .line 95
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MiAppXSpace: Verified user creation method: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    .line 97
    nop

    .line 98
    const-string v0, "com.android.server.pm.UserManagerService"

    iget-object v2, p1, Lio/github/cherwing/mixspacepp/PackageContext;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {v0, v2}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 99
    const-string v2, "com.android.server.pm.UserTypeDetails"

    iget-object v3, p1, Lio/github/cherwing/mixspacepp/PackageContext;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {v2, v3}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 100
    const-string v3, "miui.securityspace.XSpaceUserHandle"

    iget-object v4, p1, Lio/github/cherwing/mixspacepp/PackageContext;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {v3, v4}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 102
    new-instance v4, Lio/github/cherwing/mixspacepp/ProfileHook$1;

    invoke-direct {v4, p0}, Lio/github/cherwing/mixspacepp/ProfileHook$1;-><init>(Lio/github/cherwing/mixspacepp/ProfileHook;)V

    const-string v5, "getProfiles"

    invoke-static {v0, v5, v4}, Lio/github/cherwing/mixspacepp/Hooks;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lio/github/cherwing/mixspacepp/HookCallback;)Ljava/util/Set;

    move-result-object v4

    .line 112
    invoke-interface {v4}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_d

    .line 113
    new-instance v4, Lio/github/cherwing/mixspacepp/ProfileHook$2;

    invoke-direct {v4, p0, v0}, Lio/github/cherwing/mixspacepp/ProfileHook$2;-><init>(Lio/github/cherwing/mixspacepp/ProfileHook;Ljava/lang/Class;)V

    .line 126
    const-string v0, "getMaxAllowed"

    invoke-static {v2, v0, v4}, Lio/github/cherwing/mixspacepp/Hooks;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lio/github/cherwing/mixspacepp/HookCallback;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c

    const-string v0, "getMaxAllowedPerParent"

    invoke-static {v2, v0, v4}, Lio/github/cherwing/mixspacepp/Hooks;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lio/github/cherwing/mixspacepp/HookCallback;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c

    .line 129
    new-instance v0, Lio/github/cherwing/mixspacepp/ProfileHook$3;

    invoke-direct {v0, p0}, Lio/github/cherwing/mixspacepp/ProfileHook$3;-><init>(Lio/github/cherwing/mixspacepp/ProfileHook;)V

    invoke-static {v1, v0}, Lio/github/cherwing/mixspacepp/Hooks;->hookMethod(Ljava/lang/reflect/Executable;Lio/github/cherwing/mixspacepp/HookCallback;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    .line 158
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    new-instance v2, Lio/github/cherwing/mixspacepp/ProfileHook$4;

    invoke-direct {v2, p0}, Lio/github/cherwing/mixspacepp/ProfileHook$4;-><init>(Lio/github/cherwing/mixspacepp/ProfileHook;)V

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "checkAndGetXSpaceUserId"

    invoke-static {v3, v1, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 163
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    new-instance v1, Lio/github/cherwing/mixspacepp/ProfileHook$5;

    invoke-direct {v1, p0}, Lio/github/cherwing/mixspacepp/ProfileHook$5;-><init>(Lio/github/cherwing/mixspacepp/ProfileHook;)V

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "isXSpaceUserId"

    invoke-static {v3, v1, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 166
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    new-instance v2, Lio/github/cherwing/mixspacepp/ProfileHook$6;

    invoke-direct {v2, p0}, Lio/github/cherwing/mixspacepp/ProfileHook$6;-><init>(Lio/github/cherwing/mixspacepp/ProfileHook;)V

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "canCrossUser"

    invoke-static {v3, v1, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 172
    const-string v0, "com.miui.server.xspace.XSpaceManagerServiceImpl"

    iget-object v1, p1, Lio/github/cherwing/mixspacepp/PackageContext;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 173
    const/16 v1, 0x8

    new-array v1, v1, [Ljava/lang/Class;

    const/4 v2, 0x0

    const-class v3, Landroid/content/Intent;

    aput-object v3, v1, v2

    iget-object v2, p1, Lio/github/cherwing/mixspacepp/PackageContext;->classLoader:Ljava/lang/ClassLoader;

    .line 174
    const-string v3, "com.android.server.wm.ActivityTaskSupervisor"

    invoke-static {v3, v2}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const/4 v2, 0x2

    const-class v3, Ljava/lang/String;

    aput-object v3, v1, v2

    const/4 v2, 0x3

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v3, v1, v2

    iget-object v2, p1, Lio/github/cherwing/mixspacepp/PackageContext;->classLoader:Ljava/lang/ClassLoader;

    .line 175
    const-string v3, "android.app.ProfilerInfo"

    invoke-static {v3, v2}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    const/4 v3, 0x4

    aput-object v2, v1, v3

    const/4 v2, 0x5

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v3, v1, v2

    const/4 v2, 0x6

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v3, v1, v2

    const/4 v2, 0x7

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v3, v1, v2

    .line 173
    const-string v2, "resolveActivity"

    invoke-static {v0, v2, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->findMethodExact(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 176
    iget-object v1, p1, Lio/github/cherwing/mixspacepp/PackageContext;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {v1}, Lio/github/cherwing/mixspacepp/ProfileBackend;->install(Ljava/lang/ClassLoader;)V

    .line 177
    iget-object v1, p1, Lio/github/cherwing/mixspacepp/PackageContext;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {v1}, Lio/github/cherwing/mixspacepp/DisplayHooks;->install(Ljava/lang/ClassLoader;)V

    .line 178
    iget-object v1, p1, Lio/github/cherwing/mixspacepp/PackageContext;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {v1}, Lio/github/cherwing/mixspacepp/ManagementRouting;->install(Ljava/lang/ClassLoader;)V

    .line 179
    iget-object p1, p1, Lio/github/cherwing/mixspacepp/PackageContext;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {p1}, Lio/github/cherwing/mixspacepp/RoutingIdentity;->install(Ljava/lang/ClassLoader;)V

    .line 181
    new-instance p1, Lio/github/cherwing/mixspacepp/ProfileHook$7;

    invoke-direct {p1, p0}, Lio/github/cherwing/mixspacepp/ProfileHook$7;-><init>(Lio/github/cherwing/mixspacepp/ProfileHook;)V

    const-string v1, "checkXSpaceControl"

    invoke-static {v0, v1, p1}, Lio/github/cherwing/mixspacepp/Hooks;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lio/github/cherwing/mixspacepp/HookCallback;)Ljava/util/Set;

    move-result-object p1

    .line 185
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_b

    .line 186
    new-instance p1, Lio/github/cherwing/mixspacepp/ProfileHook$8;

    invoke-direct {p1, p0}, Lio/github/cherwing/mixspacepp/ProfileHook$8;-><init>(Lio/github/cherwing/mixspacepp/ProfileHook;)V

    const-string v1, "resolveXSpaceIntent"

    invoke-static {v0, v1, p1}, Lio/github/cherwing/mixspacepp/Hooks;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lio/github/cherwing/mixspacepp/HookCallback;)Ljava/util/Set;

    move-result-object p1

    .line 190
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_a

    .line 191
    new-instance p1, Lio/github/cherwing/mixspacepp/ProfileHook$9;

    invoke-direct {p1, p0}, Lio/github/cherwing/mixspacepp/ProfileHook$9;-><init>(Lio/github/cherwing/mixspacepp/ProfileHook;)V

    const-string v1, "getUserTypeCount"

    invoke-static {v0, v1, p1}, Lio/github/cherwing/mixspacepp/Hooks;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lio/github/cherwing/mixspacepp/HookCallback;)Ljava/util/Set;

    .line 196
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MiAppXSpace: native CLONE hooks ready pid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 197
    return-void

    .line 190
    :cond_a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "XSpace intent resolver missing"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 185
    :cond_b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "XSpace launch control missing"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 126
    :cond_c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "CLONE quota methods missing"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 112
    :cond_d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Profile query method missing"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 97
    :catch_2
    move-exception p1

    const-string v0, "Framework adaptation refused"

    invoke-static {v0, p1}, Lio/github/cherwing/mixspacepp/ProfileHook;->logRefusal(Ljava/lang/String;Ljava/lang/Exception;)V

    throw p1

    .line 88
    :cond_e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "System hooks require the system-server lifecycle"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 68
    :cond_f
    new-instance p1, Ljava/lang/IllegalStateException;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unsupported Android SDK: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (requires 36+)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private declared-synchronized load(Lio/github/cherwing/mixspacepp/PackageContext;)V
    .locals 2

    monitor-enter p0

    .line 33
    :try_start_0
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/RuntimeHealth;->scoped(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ProfileHook;->loaded:Ljava/util/Set;

    iget-object v1, p1, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 34
    :cond_0
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/RuntimeHealth;->begin(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 36
    :try_start_1
    const-string v0, "android"

    iget-object v1, p1, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p1, Lio/github/cherwing/mixspacepp/PackageContext;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/RuntimeHealth;->installEndpoint(Ljava/lang/ClassLoader;)V

    .line 37
    :cond_1
    invoke-static {}, Lio/github/cherwing/mixspacepp/Hooks;->begin()V

    .line 38
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ProfileHook;->handleLoadPackage(Lio/github/cherwing/mixspacepp/PackageContext;)V

    .line 39
    invoke-static {}, Lio/github/cherwing/mixspacepp/Hooks;->commit()I

    move-result p1

    invoke-static {p1}, Lio/github/cherwing/mixspacepp/RuntimeHealth;->ready(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 44
    goto :goto_0

    .line 40
    :catchall_0
    move-exception p1

    .line 41
    :try_start_2
    invoke-static {}, Lio/github/cherwing/mixspacepp/Hooks;->rollback()V

    .line 42
    const-string v0, "\u52a0\u8f7d/\u9002\u914d\u5931\u8d25"

    invoke-static {v0, p1}, Lio/github/cherwing/mixspacepp/RuntimeHealth;->failure(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 43
    invoke-static {p1}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 45
    :goto_0
    monitor-exit p0

    return-void

    .line 33
    :cond_2
    :goto_1
    monitor-exit p0

    return-void

    .line 32
    :catchall_1
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1
.end method

.method static logEnvironment(Lio/github/cherwing/mixspacepp/PackageContext;)V
    .locals 7

    .line 47
    sget-object v0, Lio/github/cherwing/mixspacepp/Hooks;->api:Lio/github/libxposed/api/XposedInterface;

    .line 48
    invoke-interface {v0}, Lio/github/libxposed/api/XposedInterface;->getApiVersion()I

    move-result v0

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    iget-object p0, p0, Lio/github/cherwing/mixspacepp/PackageContext;->processName:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MiAppXSpace: Runtime environment: module=1.2.7 (10027); libxposed API="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "; package="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; process="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 47
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 49
    sget-object p0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    sget-object v1, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    sget-object v2, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    sget-object v4, Landroid/os/Build$VERSION;->INCREMENTAL:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "MiAppXSpace: device="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v5, " "

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " ("

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "); Android="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "; SDK="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "; incremental="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 51
    sget-object p0, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MiAppXSpace: fingerprint="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 52
    return-void
.end method

.method static logRefusal(Ljava/lang/String;Ljava/lang/Exception;)V
    .locals 4

    .line 55
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ": "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length p1, p0

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    aget-object v1, p0, v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MiAppXSpace: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 56
    :cond_0
    return-void
.end method


# virtual methods
.method public onModuleLoaded(Lio/github/libxposed/api/XposedModuleInterface$ModuleLoadedParam;)V
    .locals 1

    .line 22
    sput-object p0, Lio/github/cherwing/mixspacepp/Hooks;->api:Lio/github/libxposed/api/XposedInterface;

    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$ModuleLoadedParam;->getProcessName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/ProfileHook;->processName:Ljava/lang/String;

    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$ModuleLoadedParam;->isSystemServer()Z

    move-result v0

    iput-boolean v0, p0, Lio/github/cherwing/mixspacepp/ProfileHook;->systemServer:Z

    .line 23
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ProfileHook;->processName:Ljava/lang/String;

    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$ModuleLoadedParam;->isSystemServer()Z

    move-result p1

    invoke-static {p0, v0, p1}, Lio/github/cherwing/mixspacepp/RuntimeHealth;->initialize(Lio/github/libxposed/api/XposedInterface;Ljava/lang/String;Z)V

    .line 24
    return-void
.end method

.method public onPackageReady(Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;)V
    .locals 4

    .line 29
    iget-boolean v0, p0, Lio/github/cherwing/mixspacepp/ProfileHook;->systemServer:Z

    if-nez v0, :cond_0

    const-string v0, "android"

    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 30
    new-instance v0, Lio/github/cherwing/mixspacepp/PackageContext;

    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lio/github/cherwing/mixspacepp/ProfileHook;->processName:Ljava/lang/String;

    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    invoke-direct {v0, v1, v2, v3, p1}, Lio/github/cherwing/mixspacepp/PackageContext;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;Landroid/content/pm/ApplicationInfo;)V

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ProfileHook;->load(Lio/github/cherwing/mixspacepp/PackageContext;)V

    .line 31
    :cond_0
    return-void
.end method

.method public onSystemServerStarting(Lio/github/libxposed/api/XposedModuleInterface$SystemServerStartingParam;)V
    .locals 4

    .line 26
    new-instance v0, Lio/github/cherwing/mixspacepp/PackageContext;

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ProfileHook;->processName:Ljava/lang/String;

    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$SystemServerStartingParam;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    const/4 v2, 0x0

    const-string v3, "android"

    invoke-direct {v0, v3, v1, p1, v2}, Lio/github/cherwing/mixspacepp/PackageContext;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;Landroid/content/pm/ApplicationInfo;)V

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ProfileHook;->load(Lio/github/cherwing/mixspacepp/PackageContext;)V

    .line 27
    return-void
.end method
