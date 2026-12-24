.class public final Lio/github/cherwing/mixspacepp/ShortcutActivity;
.super Landroid/app/Activity;
.source "ShortcutActivity.java"


# direct methods
.method public static synthetic $r8$lambda$VnVcp-37RBlSX_z-7cav5qDNXBo(Lio/github/cherwing/mixspacepp/ShortcutActivity;Ljava/lang/Exception;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->lambda$onCreate$0(Ljava/lang/Exception;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZEpCu4xWk2J47MK3jTkjPHOYK7E(Lio/github/cherwing/mixspacepp/ShortcutActivity;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->lambda$onCreate$1(Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private synthetic lambda$onCreate$0(Ljava/lang/Exception;)V
    .locals 2

    .line 20
    nop

    .line 21
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u542f\u52a8\u5931\u8d25\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 20
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 21
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 20
    return-void
.end method

.method private synthetic lambda$onCreate$1(Ljava/lang/String;I)V
    .locals 3

    .line 16
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/data/adb/modules/mi_xspace_pp/bin/miapp start "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x3

    new-array p2, p2, [Ljava/lang/String;

    const-string v1, "su"

    const/4 v2, 0x0

    aput-object v1, p2, v2

    const-string v1, "-c"

    const/4 v2, 0x1

    aput-object v1, p2, v2

    const/4 v1, 0x2

    aput-object p1, p2, v1

    invoke-virtual {v0, p2}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p1

    .line 18
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 22
    goto :goto_0

    .line 19
    :catch_0
    move-exception p1

    .line 20
    new-instance p2, Lio/github/cherwing/mixspacepp/ShortcutActivity$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, p1}, Lio/github/cherwing/mixspacepp/ShortcutActivity$$ExternalSyntheticLambda0;-><init>(Lio/github/cherwing/mixspacepp/ShortcutActivity;Ljava/lang/Exception;)V

    invoke-virtual {p0, p2}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 23
    :goto_0
    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 10
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 11
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "pkg"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 12
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "slot"

    const/16 v2, 0x3e7

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 13
    if-eqz p1, :cond_0

    .line 14
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lio/github/cherwing/mixspacepp/ShortcutActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p1, v0}, Lio/github/cherwing/mixspacepp/ShortcutActivity$$ExternalSyntheticLambda1;-><init>(Lio/github/cherwing/mixspacepp/ShortcutActivity;Ljava/lang/String;I)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 23
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 25
    :cond_0
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->finish()V

    .line 26
    return-void
.end method
