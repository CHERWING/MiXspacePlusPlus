.class public final synthetic Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/github/cherwing/mixspacepp/Os3SecurityUi$Change;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:I

.field public final synthetic f$4:Ljava/lang/CharSequence;

.field public final synthetic f$5:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Landroid/content/Context;Ljava/lang/String;ILjava/lang/CharSequence;Ljava/lang/Object;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda3;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda3;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda3;->f$2:Ljava/lang/String;

    iput p4, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda3;->f$3:I

    iput-object p5, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda3;->f$4:Ljava/lang/CharSequence;

    iput-object p6, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda3;->f$5:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run(Ljava/lang/Object;)Z
    .locals 7

    .line 0
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda3;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda3;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda3;->f$2:Ljava/lang/String;

    iget v3, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda3;->f$3:I

    iget-object v4, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda3;->f$4:Ljava/lang/CharSequence;

    iget-object v5, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda3;->f$5:Ljava/lang/Object;

    move-object v6, p1

    invoke-static/range {v0 .. v6}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->lambda$refresh$3(Landroid/app/Activity;Landroid/content/Context;Ljava/lang/String;ILjava/lang/CharSequence;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
