.class final Lio/github/cherwing/mixspacepp/LauncherRename;
.super Ljava/lang/Object;
.source "LauncherRename.java"


# static fields
.field static final ACTION_QUERY:Ljava/lang/String; = "io.github.cherwing.mixspacepp.QUERY_CLONE_NAME"

.field static final ACTION_RENAME:Ljava/lang/String; = "io.github.cherwing.mixspacepp.RENAME_CLONE"

.field static final TOKEN:Ljava/lang/String; = "io.github.cherwing.mixspacepp.rename.v1"

.field private static volatile registered:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetregistered()Z
    .locals 1

    sget-boolean v0, Lio/github/cherwing/mixspacepp/LauncherRename;->registered:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$smhandle(Landroid/content/Context;Landroid/content/Intent;Landroid/os/ResultReceiver;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lio/github/cherwing/mixspacepp/LauncherRename;->handle(Landroid/content/Context;Landroid/content/Intent;Landroid/os/ResultReceiver;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smregister(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/LauncherRename;->register(Landroid/content/Context;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 22
    const/4 v0, 0x0

    sput-boolean v0, Lio/github/cherwing/mixspacepp/LauncherRename;->registered:Z

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static handle(Landroid/content/Context;Landroid/content/Intent;Landroid/os/ResultReceiver;)V
    .locals 6

    .line 34
    const-string p0, "io.github.cherwing.mixspacepp.RENAME_CLONE"

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pkg"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 35
    const-string v2, "user"

    const/4 v3, -0x1

    invoke-virtual {p1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 36
    if-eqz v1, :cond_3

    sget-object v3, Lio/github/cherwing/mixspacepp/Registry;->PACKAGE:Ljava/util/regex/Pattern;

    invoke-virtual {v3, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->matches()Z

    move-result v3

    if-eqz v3, :cond_3

    const/16 v3, 0x384

    if-lt v2, v3, :cond_3

    const/16 v3, 0x3e7

    if-gt v2, v3, :cond_3

    .line 38
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 39
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v5, "name"

    if-eqz v4, :cond_0

    .line 40
    :try_start_1
    invoke-virtual {p1, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, v2, p1}, Lio/github/cherwing/mixspacepp/CustomNames;->set(Ljava/lang/String;ILjava/lang/String;)V

    .line 41
    invoke-static {v1, v2}, Lio/github/cherwing/mixspacepp/CustomNames;->get(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, v5, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 43
    :cond_0
    invoke-static {v1, v2}, Lio/github/cherwing/mixspacepp/CustomNames;->get(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, v5, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    :goto_0
    if-eqz p2, :cond_1

    const/4 p1, 0x0

    invoke-virtual {p2, p1, v3}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    .line 47
    :cond_1
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance p1, Lio/github/cherwing/mixspacepp/LauncherRename$0;

    invoke-direct {p1}, Lio/github/cherwing/mixspacepp/LauncherRename$0;-><init>()V

    const-wide/16 v0, 0x258

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 50
    :cond_2
    goto :goto_1

    .line 37
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid rename target"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 48
    :catchall_0
    move-exception p0

    .line 49
    if-eqz p2, :cond_4

    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string v0, "error"

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {p2, p0, p1}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    .line 51
    :cond_4
    :goto_1
    return-void
.end method

.method static install(Ljava/lang/ClassLoader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 24
    sget-boolean p0, Lio/github/cherwing/mixspacepp/LauncherRename;->registered:Z

    if-eqz p0, :cond_0

    return-void

    .line 25
    :cond_0
    const-class p0, Landroid/app/Application;

    new-instance v0, Lio/github/cherwing/mixspacepp/LauncherRename$1;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/LauncherRename$1;-><init>()V

    const-string v1, "attach"

    invoke-static {p0, v1, v0}, Lio/github/cherwing/mixspacepp/Hooks;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lio/github/cherwing/mixspacepp/HookCallback;)Ljava/util/Set;

    .line 31
    return-void
.end method

.method static synthetic lambda$handle$0()V
    .locals 1

    .line 47
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    return-void
.end method

.method private static declared-synchronized register(Landroid/content/Context;)V
    .locals 4

    const-class v0, Lio/github/cherwing/mixspacepp/LauncherRename;

    monitor-enter v0

    .line 53
    :try_start_0
    sget-boolean v1, Lio/github/cherwing/mixspacepp/LauncherRename;->registered:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 55
    :cond_0
    :try_start_1
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "io.github.cherwing.mixspacepp.RENAME_CLONE"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v2, "io.github.cherwing.mixspacepp.QUERY_CLONE_NAME"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 56
    new-instance v2, Lio/github/cherwing/mixspacepp/LauncherRename$2;

    invoke-direct {v2}, Lio/github/cherwing/mixspacepp/LauncherRename$2;-><init>()V

    .line 65
    const/4 v3, 0x2

    invoke-virtual {p0, v2, v1, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 66
    const/4 p0, 0x1

    sput-boolean p0, Lio/github/cherwing/mixspacepp/LauncherRename;->registered:Z

    .line 67
    const-string p0, "MiAppXSpace: clone rename receiver registered"

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 68
    :catchall_0
    move-exception p0

    :try_start_2
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MiAppXSpace: clone rename receiver failed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :goto_0
    nop

    .line 69
    monitor-exit v0

    return-void

    .line 52
    :catchall_1
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0
.end method
