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

    # OS3: MiuiHome is a Java launcher with no Dart badge layer; it renders
    # the dual-app badge via PM.getUserBadgedIcon. Keep the system badge in
    # the launcher process (999 and extra clones alike, told apart by the
    # numbered titles); other clients keep plain icons.
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    const-string v2, "com.miui.home"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_do_badge_strip

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x25

    if-lt v1, v2, :cond_skip_badge_strip

    :cond_do_badge_strip

    .line 15
    new-instance v1, Lio/github/cherwing/mixspacepp/ClientHook$2;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/ClientHook$2;-><init>()V

    const-string v2, "getUserBadgedIcon"

    invoke-static {v0, v2, v1}, Lio/github/cherwing/mixspacepp/Hooks;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lio/github/cherwing/mixspacepp/HookCallback;)Ljava/util/Set;

    :cond_skip_badge_strip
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
    new-instance v1, Lio/github/cherwing/mixspacepp/ClientHook$4;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/ClientHook$4;-><init>()V

    const-string v2, "getUserBadgedLabel"

    invoke-static {v0, v2, v1}, Lio/github/cherwing/mixspacepp/Hooks;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lio/github/cherwing/mixspacepp/HookCallback;)Ljava/util/Set;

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
