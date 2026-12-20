.class public final synthetic Lio/github/cherwing/mixspacepp/SecurityUi$11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lio/github/cherwing/mixspacepp/SecurityUi;"
    method = "lambda$async$1"
    proto = "(Lio/github/cherwing/mixspacepp/SecurityUi$Work;Landroid/content/Context;Ljava/lang/Runnable;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lio/github/cherwing/mixspacepp/SecurityUi$Work;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lio/github/cherwing/mixspacepp/SecurityUi$Work;Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cherwing/mixspacepp/SecurityUi$11;->f$0:Lio/github/cherwing/mixspacepp/SecurityUi$Work;

    iput-object p2, p0, Lio/github/cherwing/mixspacepp/SecurityUi$11;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lio/github/cherwing/mixspacepp/SecurityUi$11;->f$2:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/SecurityUi$11;->f$0:Lio/github/cherwing/mixspacepp/SecurityUi$Work;

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/SecurityUi$11;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lio/github/cherwing/mixspacepp/SecurityUi$11;->f$2:Ljava/lang/Runnable;

    invoke-static {v0, v1, v2}, Lio/github/cherwing/mixspacepp/SecurityUi;->lambda$async$1(Lio/github/cherwing/mixspacepp/SecurityUi$Work;Landroid/content/Context;Ljava/lang/Runnable;)V

    return-void
.end method
