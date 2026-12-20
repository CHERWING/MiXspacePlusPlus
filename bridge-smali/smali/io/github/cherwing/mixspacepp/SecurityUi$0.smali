.class public final synthetic Lio/github/cherwing/mixspacepp/SecurityUi$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lio/github/cherwing/mixspacepp/SecurityUi;"
    method = "lambda$renameClone$7"
    proto = "(Landroid/widget/EditText;Landroid/content/Context;Ljava/lang/String;ILandroid/app/Activity;Ljava/lang/Object;Landroid/content/DialogInterface;I)V"
.end annotation


# instance fields
.field public final synthetic f$0:Landroid/widget/EditText;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:I

.field public final synthetic f$4:Landroid/app/Activity;

.field public final synthetic f$5:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;Landroid/content/Context;Ljava/lang/String;ILandroid/app/Activity;Ljava/lang/Object;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cherwing/mixspacepp/SecurityUi$0;->f$0:Landroid/widget/EditText;

    iput-object p2, p0, Lio/github/cherwing/mixspacepp/SecurityUi$0;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lio/github/cherwing/mixspacepp/SecurityUi$0;->f$2:Ljava/lang/String;

    iput p4, p0, Lio/github/cherwing/mixspacepp/SecurityUi$0;->f$3:I

    iput-object p5, p0, Lio/github/cherwing/mixspacepp/SecurityUi$0;->f$4:Landroid/app/Activity;

    iput-object p6, p0, Lio/github/cherwing/mixspacepp/SecurityUi$0;->f$5:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 8

    .line 0
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/SecurityUi$0;->f$0:Landroid/widget/EditText;

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/SecurityUi$0;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lio/github/cherwing/mixspacepp/SecurityUi$0;->f$2:Ljava/lang/String;

    iget v3, p0, Lio/github/cherwing/mixspacepp/SecurityUi$0;->f$3:I

    iget-object v4, p0, Lio/github/cherwing/mixspacepp/SecurityUi$0;->f$4:Landroid/app/Activity;

    iget-object v5, p0, Lio/github/cherwing/mixspacepp/SecurityUi$0;->f$5:Ljava/lang/Object;

    move-object v6, p1

    move v7, p2

    invoke-static/range {v0 .. v7}, Lio/github/cherwing/mixspacepp/SecurityUi;->lambda$renameClone$7(Landroid/widget/EditText;Landroid/content/Context;Ljava/lang/String;ILandroid/app/Activity;Ljava/lang/Object;Landroid/content/DialogInterface;I)V

    return-void
.end method
