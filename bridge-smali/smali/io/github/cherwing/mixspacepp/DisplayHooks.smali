.class final Lio/github/cherwing/mixspacepp/DisplayHooks;
.super Ljava/lang/Object;
.source "DisplayHooks.java"


# static fields
.field static final TAG:Ljava/lang/String; = "MiAppXSpace"

.field static context:Landroid/content/Context;

.field static volatile nameCache:Ljava/util/Properties;

.field static volatile nameStamp:J


# direct methods
.method constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static activity(Landroid/content/pm/ActivityInfo;I)Landroid/content/pm/ActivityInfo;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 34
    new-instance v0, Landroid/content/pm/ActivityInfo;

    invoke-direct {v0, p0}, Landroid/content/pm/ActivityInfo;-><init>(Landroid/content/pm/ActivityInfo;)V

    iget-object v1, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-static {v1, p1}, Lio/github/cherwing/mixspacepp/DisplayHooks;->title(Ljava/lang/String;I)Ljava/lang/CharSequence;

    move-result-object v1

    iput-object v1, v0, Landroid/content/pm/ActivityInfo;->nonLocalizedLabel:Ljava/lang/CharSequence;

    const/4 v1, 0x0

    iput v1, v0, Landroid/content/pm/ActivityInfo;->labelRes:I

    .line 35
    iget-object p0, p0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/DisplayHooks;->app(Landroid/content/pm/ApplicationInfo;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iput-object p0, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    return-object v0
.end method

.method static app(Landroid/content/pm/ApplicationInfo;I)Landroid/content/pm/ApplicationInfo;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 31
    new-instance v0, Landroid/content/pm/ApplicationInfo;

    invoke-direct {v0, p0}, Landroid/content/pm/ApplicationInfo;-><init>(Landroid/content/pm/ApplicationInfo;)V

    iget-object p0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/DisplayHooks;->title(Ljava/lang/String;I)Ljava/lang/CharSequence;

    move-result-object p0

    iput-object p0, v0, Landroid/content/pm/ApplicationInfo;->nonLocalizedLabel:Ljava/lang/CharSequence;

    const/4 p0, 0x0

    iput p0, v0, Landroid/content/pm/ApplicationInfo;->labelRes:I

    return-object v0
.end method

.method static baseLabel(Ljava/lang/String;)Ljava/lang/CharSequence;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 24
    sget-object v0, Lio/github/cherwing/mixspacepp/ProfileBackend;->pm:Ljava/lang/Object;

    if-nez v0, :cond_0

    const-string v0, "package"

    const-string v1, "android.content.pm.IPackageManager"

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/ProfileBackend;->service(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Lio/github/cherwing/mixspacepp/ProfileBackend;->pm:Ljava/lang/Object;

    .line 25
    :cond_0
    sget-object v0, Lio/github/cherwing/mixspacepp/ProfileBackend;->pm:Ljava/lang/Object;

    const-wide/16 v1, 0x0

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {p0, v1, v3}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "getApplicationInfo"

    invoke-static {v0, v3, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ApplicationInfo;

    .line 26
    if-nez v0, :cond_1

    return-object p0

    .line 27
    :cond_1
    sget-object p0, Lio/github/cherwing/mixspacepp/DisplayHooks;->context:Landroid/content/Context;

    if-nez p0, :cond_2

    const-string p0, "android.app.ActivityThread"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const-string v1, "currentActivityThread"

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {p0, v1, v3}, Lio/github/cherwing/mixspacepp/HookReflect;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-string v1, "getSystemContext"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0, v1, v2}, Lio/github/cherwing/mixspacepp/HookReflect;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;

    sput-object p0, Lio/github/cherwing/mixspacepp/DisplayHooks;->context:Landroid/content/Context;

    .line 28
    :cond_2
    sget-object p0, Lio/github/cherwing/mixspacepp/DisplayHooks;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method static install(Ljava/lang/ClassLoader;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 53
    const-string v0, "com.android.server.pm.UserManagerService"

    invoke-static {v0, p0}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 54
    new-instance v1, Lio/github/cherwing/mixspacepp/DisplayHooks$1;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/DisplayHooks$1;-><init>()V

    const-string v2, "hasBadge"

    invoke-static {v0, v2, v1}, Lio/github/cherwing/mixspacepp/Hooks;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lio/github/cherwing/mixspacepp/HookCallback;)Ljava/util/Set;

    .line 57
    const-string v0, "com.android.server.pm.PackageManagerService$IPackageManagerImpl"

    invoke-static {v0, p0}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 58
    const-string v1, "getActivityInfo"

    const-string v2, "getPackageInfo"

    const-string v3, "getApplicationInfo"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_0

    aget-object v3, v1, v2

    invoke-static {v0, v3}, Lio/github/cherwing/mixspacepp/Reflect;->declaringClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    new-instance v5, Lio/github/cherwing/mixspacepp/DisplayHooks$2;

    invoke-direct {v5}, Lio/github/cherwing/mixspacepp/DisplayHooks$2;-><init>()V

    invoke-static {v4, v3, v5}, Lio/github/cherwing/mixspacepp/Hooks;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lio/github/cherwing/mixspacepp/HookCallback;)Ljava/util/Set;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 68
    :cond_0
    const-string v1, "com.android.server.pm.LauncherAppsService$LauncherAppsImpl"

    invoke-static {v1, p0}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 69
    new-instance v2, Lio/github/cherwing/mixspacepp/DisplayHooks$3;

    invoke-direct {v2}, Lio/github/cherwing/mixspacepp/DisplayHooks$3;-><init>()V

    .line 83
    const-string v3, "getLauncherActivities"

    invoke-static {v1, v3, v2}, Lio/github/cherwing/mixspacepp/Hooks;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lio/github/cherwing/mixspacepp/HookCallback;)Ljava/util/Set;

    .line 84
    const-string v3, "getActivityList"

    invoke-static {v1, v3, v2}, Lio/github/cherwing/mixspacepp/Hooks;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lio/github/cherwing/mixspacepp/HookCallback;)Ljava/util/Set;

    .line 85
    const-string v3, "getShortcutConfigActivities"

    invoke-static {v1, v3, v2}, Lio/github/cherwing/mixspacepp/Hooks;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lio/github/cherwing/mixspacepp/HookCallback;)Ljava/util/Set;

    .line 86
    new-instance v2, Lio/github/cherwing/mixspacepp/DisplayHooks$4;

    invoke-direct {v2}, Lio/github/cherwing/mixspacepp/DisplayHooks$4;-><init>()V

    const-string v3, "resolveActivity"

    invoke-static {v1, v3, v2}, Lio/github/cherwing/mixspacepp/Hooks;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lio/github/cherwing/mixspacepp/HookCallback;)Ljava/util/Set;

    .line 98
    const-string v1, "MiAppXSpace: launcher hooks installed"

    invoke-static {v1}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 102
    new-instance v1, Lio/github/cherwing/mixspacepp/DisplayHooks$5;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/DisplayHooks$5;-><init>()V

    .line 121
    const-string v2, "queryIntentActivities"

    invoke-static {v0, v2}, Lio/github/cherwing/mixspacepp/Reflect;->declaringClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, v2, v1}, Lio/github/cherwing/mixspacepp/Hooks;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lio/github/cherwing/mixspacepp/HookCallback;)Ljava/util/Set;

    .line 122
    const-string v0, "com.android.server.wm.ActivityTaskManagerService"

    invoke-static {v0, p0}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 123
    new-instance v0, Lio/github/cherwing/mixspacepp/DisplayHooks$6;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/DisplayHooks$6;-><init>()V

    .line 141
    const-string v1, "getRecentTasks"

    invoke-static {p0, v1, v0}, Lio/github/cherwing/mixspacepp/Hooks;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lio/github/cherwing/mixspacepp/HookCallback;)Ljava/util/Set;

    const-string v1, "getTasks"

    invoke-static {p0, v1, v0}, Lio/github/cherwing/mixspacepp/Hooks;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lio/github/cherwing/mixspacepp/HookCallback;)Ljava/util/Set;

    .line 142
    return-void
.end method

.method static isClone(I)Z
    .locals 1

    .line 14
    const/16 v0, 0x3e7

    if-eq p0, v0, :cond_1

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/ProfileHook;->extra(I)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method static registry()Ljava/util/Properties;
    .locals 4

    .line 41
    sget-object v0, Lio/github/cherwing/mixspacepp/CloneRegistry;->FILE:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    .line 42
    sget-object v2, Lio/github/cherwing/mixspacepp/DisplayHooks;->nameCache:Ljava/util/Properties;

    if-eqz v2, :cond_0

    sget-wide v2, Lio/github/cherwing/mixspacepp/DisplayHooks;->nameStamp:J

    cmp-long v2, v0, v2

    if-eqz v2, :cond_1

    :cond_0
    :try_start_0
    invoke-static {}, Lio/github/cherwing/mixspacepp/CloneRegistry;->read()Ljava/util/Properties;

    move-result-object v2

    sput-object v2, Lio/github/cherwing/mixspacepp/DisplayHooks;->nameCache:Ljava/util/Properties;

    sput-wide v0, Lio/github/cherwing/mixspacepp/DisplayHooks;->nameStamp:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 43
    :cond_1
    :goto_0
    sget-object v0, Lio/github/cherwing/mixspacepp/DisplayHooks;->nameCache:Ljava/util/Properties;

    return-object v0
.end method

.method static title(Ljava/lang/String;I)Ljava/lang/CharSequence;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 47
    invoke-static {}, Lio/github/cherwing/mixspacepp/DisplayHooks;->registry()Ljava/util/Properties;

    move-result-object v0

    .line 48
    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "name."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 49
    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    return-object v0

    .line 50
    :cond_1
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/DisplayHooks;->baseLabel(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/CloneSlots;->label(Ljava/lang/CharSequence;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static uiCaller()Z
    .locals 6

    .line 17
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lio/github/cherwing/mixspacepp/ProfileBackend;->pm:Ljava/lang/Object;

    if-nez v1, :cond_0

    const-string v1, "package"

    const-string v2, "android.content.pm.IPackageManager"

    invoke-static {v1, v2}, Lio/github/cherwing/mixspacepp/ProfileBackend;->service(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, Lio/github/cherwing/mixspacepp/ProfileBackend;->pm:Ljava/lang/Object;

    .line 18
    :cond_0
    sget-object v1, Lio/github/cherwing/mixspacepp/ProfileBackend;->pm:Ljava/lang/Object;

    const-string v2, "getPackagesForUid"

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 19
    if-eqz v1, :cond_3

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    const-string v5, "com.miui.home"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    const-string v5, "com.android.systemui"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    const-string v5, "com.miui.securitycore"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    const-string v5, "com.miui.securitycenter"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    const-string v5, "com.android.settings"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    const/4 v0, 0x1

    return v0

    .line 20
    :catch_0
    move-exception v1

    :cond_3
    nop

    .line 21
    return v0
.end method
