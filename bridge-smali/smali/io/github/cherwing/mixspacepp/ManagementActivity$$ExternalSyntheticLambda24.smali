.class public final synthetic Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic f$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Landroid/app/AlertDialog;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;Landroid/app/AlertDialog;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda24;->f$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    iput-object p2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda24;->f$1:Ljava/util/List;

    iput-object p3, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda24;->f$2:Landroid/app/AlertDialog;

    iput p4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda24;->f$3:I

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 9

    .line 0
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda24;->f$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda24;->f$1:Ljava/util/List;

    iget-object v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda24;->f$2:Landroid/app/AlertDialog;

    iget v3, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda24;->f$3:I

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    move-wide v7, p4

    invoke-static/range {v0 .. v8}, Lio/github/cherwing/mixspacepp/ManagementActivity;->$r8$lambda$fy7Nm4ITy1Nw8Be5i6mBITBKeKA(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;Landroid/app/AlertDialog;ILandroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method
