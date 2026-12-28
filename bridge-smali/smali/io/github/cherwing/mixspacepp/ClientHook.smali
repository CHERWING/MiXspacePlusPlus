.class final Lio/github/cherwing/mixspacepp/ClientHook;
.super Ljava/lang/Object;
.source "ClientHook.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static install(Lio/github/cherwing/mixspacepp/PackageContext;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 9
    const-string v0, "miui.securityspace.XSpaceUserHandle"

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/PackageContext;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 10
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    new-instance v2, Lio/github/cherwing/mixspacepp/ClientHook$1;

    invoke-direct {v2}, Lio/github/cherwing/mixspacepp/ClientHook$1;-><init>()V

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "isXSpaceUserId"

    invoke-static {v0, v2, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 14
    const-string v0, "android.app.ApplicationPackageManager"

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/PackageContext;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    const-string v2, "com.miui.home"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 15
    new-instance v1, Lio/github/cherwing/mixspacepp/ClientHook$2;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/ClientHook$2;-><init>()V

    const-string v2, "getUserBadgedIcon"

    invoke-static {v0, v2, v1}, Lio/github/cherwing/mixspacepp/Hooks;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lio/github/cherwing/mixspacepp/HookCallback;)Ljava/util/Set;

    :cond_0
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    const-string v2, "com.miui.home"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 23
    const-string v1, "android.util.IconDrawableFactory"

    iget-object v2, p0, Lio/github/cherwing/mixspacepp/PackageContext;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {v1, v2}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 24
    new-instance v2, Lio/github/cherwing/mixspacepp/ClientHook$3;

    invoke-direct {v2}, Lio/github/cherwing/mixspacepp/ClientHook$3;-><init>()V

    const-string v3, "getBadgedIcon"

    invoke-static {v1, v3, v2}, Lio/github/cherwing/mixspacepp/Hooks;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lio/github/cherwing/mixspacepp/HookCallback;)Ljava/util/Set;

    .line 33
    :cond_1
    new-instance v1, Lio/github/cherwing/mixspacepp/ClientHook$4;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/ClientHook$4;-><init>()V

    const-string v2, "getUserBadgedLabel"

    invoke-static {v0, v2, v1}, Lio/github/cherwing/mixspacepp/Hooks;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lio/github/cherwing/mixspacepp/HookCallback;)Ljava/util/Set;

    # Real-time clone title numbering (1.2.59): patch every Java label
    # entry point in the launcher process so numbers appear without
    # force-stopping home. Failures degrade to the old TSV path.
    :try_start_title
    new-instance v1, Lio/github/cherwing/mixspacepp/ClientHook$5;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/ClientHook$5;-><init>()V

    const-string v2, "getApplicationLabel"

    invoke-static {v0, v2, v1}, Lio/github/cherwing/mixspacepp/Hooks;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lio/github/cherwing/mixspacepp/HookCallback;)Ljava/util/Set;

    const-string v2, "android.content.pm.LauncherActivityInfo"

    iget-object v3, p0, Lio/github/cherwing/mixspacepp/PackageContext;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {v2, v3}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getLabel"

    invoke-static {v2, v3, v1}, Lio/github/cherwing/mixspacepp/Hooks;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lio/github/cherwing/mixspacepp/HookCallback;)Ljava/util/Set;

    const-string v2, "android.content.pm.PackageItemInfo"

    iget-object v3, p0, Lio/github/cherwing/mixspacepp/PackageContext;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {v2, v3}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "loadLabel"

    invoke-static {v2, v3, v1}, Lio/github/cherwing/mixspacepp/Hooks;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lio/github/cherwing/mixspacepp/HookCallback;)Ljava/util/Set;
    :try_end_title
    .catchall {:try_start_title .. :try_end_title} :catchall_title

    goto :title_done

    :catchall_title
    move-exception v1

    invoke-static {v1}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/Throwable;)V

    :title_done
    .line 40
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    iget-object p0, p0, Lio/github/cherwing/mixspacepp/PackageContext;->processName:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MiAppXSpace: client hooks ready "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 41
    return-void
.end method
