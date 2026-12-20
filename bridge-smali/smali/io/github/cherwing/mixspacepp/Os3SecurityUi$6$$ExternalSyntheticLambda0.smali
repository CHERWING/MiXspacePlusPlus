.class public final synthetic Lio/github/cherwing/mixspacepp/Os3SecurityUi$6$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/github/cherwing/mixspacepp/SecurityUi$Work;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$6$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$6$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$6$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$6$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$6;->lambda$afterHookedMethod$0(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
