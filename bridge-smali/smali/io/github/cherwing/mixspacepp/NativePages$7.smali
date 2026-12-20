.class public final synthetic Lio/github/cherwing/mixspacepp/NativePages$7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/github/cherwing/mixspacepp/NativePages$Change;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lio/github/cherwing/mixspacepp/NativePages;"
    method = "lambda$refresh$9"
    proto = "(ZLandroid/content/Context;Ljava/lang/String;ILandroid/os/Bundle;Ljava/lang/CharSequence;Ljava/lang/Object;Ljava/lang/Object;)Z"
.end annotation


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:I

.field public final synthetic f$4:Landroid/os/Bundle;

.field public final synthetic f$5:Ljava/lang/CharSequence;

.field public final synthetic f$6:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ZLandroid/content/Context;Ljava/lang/String;ILandroid/os/Bundle;Ljava/lang/CharSequence;Ljava/lang/Object;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lio/github/cherwing/mixspacepp/NativePages$7;->f$0:Z

    iput-object p2, p0, Lio/github/cherwing/mixspacepp/NativePages$7;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lio/github/cherwing/mixspacepp/NativePages$7;->f$2:Ljava/lang/String;

    iput p4, p0, Lio/github/cherwing/mixspacepp/NativePages$7;->f$3:I

    iput-object p5, p0, Lio/github/cherwing/mixspacepp/NativePages$7;->f$4:Landroid/os/Bundle;

    iput-object p6, p0, Lio/github/cherwing/mixspacepp/NativePages$7;->f$5:Ljava/lang/CharSequence;

    iput-object p7, p0, Lio/github/cherwing/mixspacepp/NativePages$7;->f$6:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run(Ljava/lang/Object;)Z
    .locals 8

    .line 0
    iget-boolean v0, p0, Lio/github/cherwing/mixspacepp/NativePages$7;->f$0:Z

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/NativePages$7;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lio/github/cherwing/mixspacepp/NativePages$7;->f$2:Ljava/lang/String;

    iget v3, p0, Lio/github/cherwing/mixspacepp/NativePages$7;->f$3:I

    iget-object v4, p0, Lio/github/cherwing/mixspacepp/NativePages$7;->f$4:Landroid/os/Bundle;

    iget-object v5, p0, Lio/github/cherwing/mixspacepp/NativePages$7;->f$5:Ljava/lang/CharSequence;

    iget-object v6, p0, Lio/github/cherwing/mixspacepp/NativePages$7;->f$6:Ljava/lang/Object;

    move-object v7, p1

    invoke-static/range {v0 .. v7}, Lio/github/cherwing/mixspacepp/NativePages;->lambda$refresh$9(ZLandroid/content/Context;Ljava/lang/String;ILandroid/os/Bundle;Ljava/lang/CharSequence;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
