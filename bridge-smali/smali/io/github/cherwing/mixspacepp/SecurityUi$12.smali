.class public final synthetic Lio/github/cherwing/mixspacepp/SecurityUi$12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/github/cherwing/mixspacepp/SecurityUi$Work;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lio/github/cherwing/mixspacepp/SecurityUi;"
    method = "lambda$start$2"
    proto = "(Ljava/lang/String;I)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cherwing/mixspacepp/SecurityUi$12;->f$0:Ljava/lang/String;

    iput p2, p0, Lio/github/cherwing/mixspacepp/SecurityUi$12;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/SecurityUi$12;->f$0:Ljava/lang/String;

    iget v1, p0, Lio/github/cherwing/mixspacepp/SecurityUi$12;->f$1:I

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/SecurityUi;->lambda$start$2(Ljava/lang/String;I)V

    return-void
.end method
