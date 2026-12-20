.class public final synthetic Lio/github/cherwing/mixspacepp/StockClone$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Executor;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lio/github/cherwing/mixspacepp/StockClone;"
    method = "lambda$change$0"
    proto = "(Landroid/os/HandlerThread;Ljava/lang/Runnable;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Landroid/os/HandlerThread;


# direct methods
.method public synthetic constructor <init>(Landroid/os/HandlerThread;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cherwing/mixspacepp/StockClone$0;->f$0:Landroid/os/HandlerThread;

    return-void
.end method


# virtual methods
.method public final execute(Ljava/lang/Runnable;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/StockClone$0;->f$0:Landroid/os/HandlerThread;

    invoke-static {v0, p1}, Lio/github/cherwing/mixspacepp/StockClone;->lambda$change$0(Landroid/os/HandlerThread;Ljava/lang/Runnable;)V

    return-void
.end method
