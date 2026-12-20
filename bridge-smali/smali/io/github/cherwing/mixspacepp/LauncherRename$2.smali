.class Lio/github/cherwing/mixspacepp/LauncherRename$2;
.super Landroid/content/BroadcastReceiver;
.source "LauncherRename.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/LauncherRename;->register(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 56
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method static synthetic lambda$onReceive$0(Landroid/content/Context;Landroid/content/Intent;Landroid/os/ResultReceiver;Landroid/content/BroadcastReceiver$PendingResult;)V
    .locals 0

    .line 62
    :try_start_0
    invoke-static {p0, p1, p2}, Lio/github/cherwing/mixspacepp/LauncherRename;->-$$Nest$smhandle(Landroid/content/Context;Landroid/content/Intent;Landroid/os/ResultReceiver;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p3}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {p3}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    throw p0
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    .line 58
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/LauncherRename$2;->getSentFromUid()I

    move-result v0

    .line 59
    const-string v1, "token"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "io.github.cherwing.mixspacepp.rename.v1"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x3e8

    if-eq v0, v1, :cond_0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 60
    :cond_0
    const-string v0, "reply"

    const-class v1, Landroid/os/ResultReceiver;

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/ResultReceiver;

    .line 61
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/LauncherRename$2;->goAsync()Landroid/content/BroadcastReceiver$PendingResult;

    move-result-object v1

    .line 62
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lio/github/cherwing/mixspacepp/LauncherRename$2$0;

    invoke-direct {v3, p1, p2, v0, v1}, Lio/github/cherwing/mixspacepp/LauncherRename$2$0;-><init>(Landroid/content/Context;Landroid/content/Intent;Landroid/os/ResultReceiver;Landroid/content/BroadcastReceiver$PendingResult;)V

    const-string p1, "MiAppRename"

    invoke-direct {v2, v3, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 63
    return-void

    .line 59
    :cond_1
    :goto_0
    return-void
.end method
