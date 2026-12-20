.class public final synthetic Lio/github/cherwing/mixspacepp/RuntimeHealth$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lio/github/cherwing/mixspacepp/RuntimeHealth;"
    method = "lambda$publish$0"
    proto = "(Landroid/os/Bundle;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Landroid/os/Bundle;


# direct methods
.method public synthetic constructor <init>(Landroid/os/Bundle;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cherwing/mixspacepp/RuntimeHealth$0;->f$0:Landroid/os/Bundle;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/RuntimeHealth$0;->f$0:Landroid/os/Bundle;

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/RuntimeHealth;->lambda$publish$0(Landroid/os/Bundle;)V

    return-void
.end method
