.class public final synthetic Lio/github/cherwing/mixspacepp/NativePages$11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/github/cherwing/mixspacepp/NativePages$Change;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lio/github/cherwing/mixspacepp/NativePages;"
    method = "lambda$refresh$5"
    proto = "(Landroid/content/Context;Ljava/lang/String;ILandroid/app/Activity;Ljava/lang/Object;)Z"
.end annotation


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Ljava/lang/String;ILandroid/app/Activity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cherwing/mixspacepp/NativePages$11;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lio/github/cherwing/mixspacepp/NativePages$11;->f$1:Ljava/lang/String;

    iput p3, p0, Lio/github/cherwing/mixspacepp/NativePages$11;->f$2:I

    iput-object p4, p0, Lio/github/cherwing/mixspacepp/NativePages$11;->f$3:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run(Ljava/lang/Object;)Z
    .locals 4

    .line 0
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/NativePages$11;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/NativePages$11;->f$1:Ljava/lang/String;

    iget v2, p0, Lio/github/cherwing/mixspacepp/NativePages$11;->f$2:I

    iget-object v3, p0, Lio/github/cherwing/mixspacepp/NativePages$11;->f$3:Landroid/app/Activity;

    invoke-static {v0, v1, v2, v3, p1}, Lio/github/cherwing/mixspacepp/NativePages;->lambda$refresh$5(Landroid/content/Context;Ljava/lang/String;ILandroid/app/Activity;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
