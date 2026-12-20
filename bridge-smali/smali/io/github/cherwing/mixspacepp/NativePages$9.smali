.class public final synthetic Lio/github/cherwing/mixspacepp/NativePages$9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/github/cherwing/mixspacepp/SecurityUi$Work;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lio/github/cherwing/mixspacepp/NativePages;"
    method = "lambda$refresh$4"
    proto = "(Ljava/lang/String;ILandroid/content/Context;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;ILandroid/content/Context;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cherwing/mixspacepp/NativePages$9;->f$0:Ljava/lang/String;

    iput p2, p0, Lio/github/cherwing/mixspacepp/NativePages$9;->f$1:I

    iput-object p3, p0, Lio/github/cherwing/mixspacepp/NativePages$9;->f$2:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/NativePages$9;->f$0:Ljava/lang/String;

    iget v1, p0, Lio/github/cherwing/mixspacepp/NativePages$9;->f$1:I

    iget-object v2, p0, Lio/github/cherwing/mixspacepp/NativePages$9;->f$2:Landroid/content/Context;

    invoke-static {v0, v1, v2}, Lio/github/cherwing/mixspacepp/NativePages;->lambda$refresh$4(Ljava/lang/String;ILandroid/content/Context;)V

    return-void
.end method
