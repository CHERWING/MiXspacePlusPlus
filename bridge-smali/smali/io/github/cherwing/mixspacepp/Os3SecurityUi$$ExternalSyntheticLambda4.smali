.class public final synthetic Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/github/cherwing/mixspacepp/Os3SecurityUi$Change;


# instance fields
.field public final synthetic f$0:Ljava/lang/Object;

.field public final synthetic f$1:Landroid/os/Bundle;

.field public final synthetic f$2:Ljava/lang/CharSequence;

.field public final synthetic f$3:I

.field public final synthetic f$4:Landroid/content/Context;

.field public final synthetic f$5:Ljava/lang/String;

.field public final synthetic f$6:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Landroid/os/Bundle;Ljava/lang/CharSequence;ILandroid/content/Context;Ljava/lang/String;Landroid/app/Activity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda4;->f$0:Ljava/lang/Object;

    iput-object p2, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda4;->f$1:Landroid/os/Bundle;

    iput-object p3, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda4;->f$2:Ljava/lang/CharSequence;

    iput p4, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda4;->f$3:I

    iput-object p5, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda4;->f$4:Landroid/content/Context;

    iput-object p6, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda4;->f$5:Ljava/lang/String;

    iput-object p7, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda4;->f$6:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run(Ljava/lang/Object;)Z
    .locals 8

    .line 0
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda4;->f$0:Ljava/lang/Object;

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda4;->f$1:Landroid/os/Bundle;

    iget-object v2, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda4;->f$2:Ljava/lang/CharSequence;

    iget v3, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda4;->f$3:I

    iget-object v4, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda4;->f$4:Landroid/content/Context;

    iget-object v5, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda4;->f$5:Ljava/lang/String;

    iget-object v6, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda4;->f$6:Landroid/app/Activity;

    move-object v7, p1

    invoke-static/range {v0 .. v7}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->lambda$refresh$6(Ljava/lang/Object;Landroid/os/Bundle;Ljava/lang/CharSequence;ILandroid/content/Context;Ljava/lang/String;Landroid/app/Activity;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
