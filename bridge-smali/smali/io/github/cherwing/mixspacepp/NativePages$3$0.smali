.class public final synthetic Lio/github/cherwing/mixspacepp/NativePages$3$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/github/cherwing/mixspacepp/SecurityUi$Work;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lio/github/cherwing/mixspacepp/NativePages$3;"
    method = "lambda$afterHookedMethod$0"
    proto = "(Landroid/app/Activity;Ljava/lang/String;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cherwing/mixspacepp/NativePages$3$0;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lio/github/cherwing/mixspacepp/NativePages$3$0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/NativePages$3$0;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/NativePages$3$0;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/NativePages$3;->lambda$afterHookedMethod$0(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
