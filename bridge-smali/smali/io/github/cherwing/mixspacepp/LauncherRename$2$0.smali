.class public final synthetic Lio/github/cherwing/mixspacepp/LauncherRename$2$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lio/github/cherwing/mixspacepp/LauncherRename$2;"
    method = "lambda$onReceive$0"
    proto = "(Landroid/content/Context;Landroid/content/Intent;Landroid/os/ResultReceiver;Landroid/content/BroadcastReceiver$PendingResult;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Landroid/content/Intent;

.field public final synthetic f$2:Landroid/os/ResultReceiver;

.field public final synthetic f$3:Landroid/content/BroadcastReceiver$PendingResult;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Landroid/content/Intent;Landroid/os/ResultReceiver;Landroid/content/BroadcastReceiver$PendingResult;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cherwing/mixspacepp/LauncherRename$2$0;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lio/github/cherwing/mixspacepp/LauncherRename$2$0;->f$1:Landroid/content/Intent;

    iput-object p3, p0, Lio/github/cherwing/mixspacepp/LauncherRename$2$0;->f$2:Landroid/os/ResultReceiver;

    iput-object p4, p0, Lio/github/cherwing/mixspacepp/LauncherRename$2$0;->f$3:Landroid/content/BroadcastReceiver$PendingResult;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/LauncherRename$2$0;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/LauncherRename$2$0;->f$1:Landroid/content/Intent;

    iget-object v2, p0, Lio/github/cherwing/mixspacepp/LauncherRename$2$0;->f$2:Landroid/os/ResultReceiver;

    iget-object v3, p0, Lio/github/cherwing/mixspacepp/LauncherRename$2$0;->f$3:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-static {v0, v1, v2, v3}, Lio/github/cherwing/mixspacepp/LauncherRename$2;->lambda$onReceive$0(Landroid/content/Context;Landroid/content/Intent;Landroid/os/ResultReceiver;Landroid/content/BroadcastReceiver$PendingResult;)V

    return-void
.end method
