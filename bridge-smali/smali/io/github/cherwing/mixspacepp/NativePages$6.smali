.class public final synthetic Lio/github/cherwing/mixspacepp/NativePages$6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/github/cherwing/mixspacepp/NativePages$Change;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lio/github/cherwing/mixspacepp/NativePages;"
    method = "lambda$refresh$6"
    proto = "(Ljava/lang/Object;Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;ILandroid/app/Activity;Ljava/lang/Object;)Z"
.end annotation


# instance fields
.field public final synthetic f$0:Ljava/lang/Object;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/content/Context;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:I

.field public final synthetic f$5:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;ILandroid/app/Activity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cherwing/mixspacepp/NativePages$6;->f$0:Ljava/lang/Object;

    iput-object p2, p0, Lio/github/cherwing/mixspacepp/NativePages$6;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lio/github/cherwing/mixspacepp/NativePages$6;->f$2:Landroid/content/Context;

    iput-object p4, p0, Lio/github/cherwing/mixspacepp/NativePages$6;->f$3:Ljava/lang/String;

    iput p5, p0, Lio/github/cherwing/mixspacepp/NativePages$6;->f$4:I

    iput-object p6, p0, Lio/github/cherwing/mixspacepp/NativePages$6;->f$5:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run(Ljava/lang/Object;)Z
    .locals 7

    .line 0
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/NativePages$6;->f$0:Ljava/lang/Object;

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/NativePages$6;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lio/github/cherwing/mixspacepp/NativePages$6;->f$2:Landroid/content/Context;

    iget-object v3, p0, Lio/github/cherwing/mixspacepp/NativePages$6;->f$3:Ljava/lang/String;

    iget v4, p0, Lio/github/cherwing/mixspacepp/NativePages$6;->f$4:I

    iget-object v5, p0, Lio/github/cherwing/mixspacepp/NativePages$6;->f$5:Landroid/app/Activity;

    move-object v6, p1

    invoke-static/range {v0 .. v6}, Lio/github/cherwing/mixspacepp/NativePages;->lambda$refresh$6(Ljava/lang/Object;Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;ILandroid/app/Activity;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
