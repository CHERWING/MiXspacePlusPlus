.class public final synthetic Lio/github/cherwing/mixspacepp/SecurityUi$13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lio/github/cherwing/mixspacepp/SecurityUi;"
    method = "lambda$start$3"
    proto = "(Landroid/content/Context;Ljava/lang/String;I)V"
.end annotation


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cherwing/mixspacepp/SecurityUi$13;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lio/github/cherwing/mixspacepp/SecurityUi$13;->f$1:Ljava/lang/String;

    iput p3, p0, Lio/github/cherwing/mixspacepp/SecurityUi$13;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/SecurityUi$13;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/SecurityUi$13;->f$1:Ljava/lang/String;

    iget v2, p0, Lio/github/cherwing/mixspacepp/SecurityUi$13;->f$2:I

    invoke-static {v0, v1, v2}, Lio/github/cherwing/mixspacepp/SecurityUi;->lambda$start$3(Landroid/content/Context;Ljava/lang/String;I)V

    return-void
.end method
