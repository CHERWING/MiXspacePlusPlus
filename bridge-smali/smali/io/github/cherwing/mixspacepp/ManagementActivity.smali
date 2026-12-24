.class public final Lio/github/cherwing/mixspacepp/ManagementActivity;
.super Landroid/app/Activity;
.source "ManagementActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/cherwing/mixspacepp/ManagementActivity$Done;,
        Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;
    }
.end annotation


# static fields
.field private static final BACKUP_DIR:Ljava/lang/String; = "/sdcard/MiXspacePlusPlus/backups"

.field private static final CLI:Ljava/lang/String; = "/data/adb/modules/mi_xspace_pp/bin/miapp"


# instance fields
.field private accent:I

.field private background:I

.field private border:I

.field private busy:Z

.field private cloneQuery:Ljava/lang/String;

.field private content:Landroid/widget/LinearLayout;

.field private host:Landroid/app/Activity;

.field private ink:I

.field private final main:Landroid/os/Handler;

.field private muted:I

.field private final slotApps:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private final slotSizes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final spaceNames:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final spaces:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private statusView:Landroid/widget/TextView;

.field private surface:I


# direct methods
.method public static synthetic $r8$lambda$3x4yHTvqAdaPJx-acPJ3tvkZL2E(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$render$11(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$4HVr1oXZM9PI-Rtl0qBOK9KkhGg(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/StringBuilder;Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$pickApp$17(Ljava/lang/StringBuilder;Ljava/lang/String;ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$7SbPjmfXRZIkBH2_tpLxf0WYNPY(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$backupManager$41(Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$ADxFeyro31sKmNjNh4exL1ZLmho(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/app/AlertDialog;ILandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$slotActions$30(Landroid/app/AlertDialog;ILandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$AiXevhVATncwgdnvIXa-b61XoLE(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$precreatePool$42(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$BhSdcctX7lYQ7PBqBUbaDrwH5nQ(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;ILandroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$backupData$23(Ljava/lang/String;ILandroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$C1TXO7JnD2DhycGeKLiDjIbw0RE(Lio/github/cherwing/mixspacepp/ManagementActivity;ILandroid/view/View;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$render$7(ILandroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$CtikBW47_yUF2QX8NYZuTshxnx4(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/widget/EditText;Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$renameDialog$21(Landroid/widget/EditText;Ljava/lang/String;ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$Fka8MbNUekQP3tOEk8Op_PTvo8o(Lio/github/cherwing/mixspacepp/ManagementActivity;ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$confirmRemoveSpace$34(ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$HfRF3zSkiyUTRBTuiTW4DOF5y74(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$render$14(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$JO0XXPueYO6Gx3JpTChSxKAXTTc(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$render$10(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$K18sqAAiUu90FzhTOQmVqMt4efw(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$render$13(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$NFNuPqMLpJ5DByZmLNYUtwMhrbM(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/widget/EditText;Landroid/app/AlertDialog;ILandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$renameSpaceDialog$32(Landroid/widget/EditText;Landroid/app/AlertDialog;ILandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$QgaQh_HJBRrAUhSJc6LP2La9dvo(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$backupDirDialog$22(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$R8LB68SL7sZZpSyZVVkBmg12XjU(Lio/github/cherwing/mixspacepp/ManagementActivity;ILjava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$confirmClear$28(ILjava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$TWJzgQ6I8Qfvmz1iMNNZdmR9gjk(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/app/AlertDialog;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$operate$43(Landroid/app/AlertDialog;Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$V3ByfC4iJImSxK7I_yOi3f9q9_M(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/content/pm/ApplicationInfo;Landroid/content/pm/ApplicationInfo;)I
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$pickApp$15(Landroid/content/pm/ApplicationInfo;Landroid/content/pm/ApplicationInfo;)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$VEJzxhxGlo1VM5TOy-zU7UsNzmg(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/app/AlertDialog;ILandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$slotActions$29(Landroid/app/AlertDialog;ILandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$VhyoEw5zPcEJRzK6tHR9mj7smF8(Lio/github/cherwing/mixspacepp/ManagementActivity;[Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$backupManager$39([Ljava/lang/String;ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$Wfqr5FwciIhqWss2z54m_lDaaiA(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$confirmDelete$35(Ljava/lang/String;ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$YSY5HSrh5JOQQ5303NvGLEZi-S0(Lio/github/cherwing/mixspacepp/ManagementActivity;[Ljava/lang/String;[Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$backupManager$40([Ljava/lang/String;[Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$cy2kEcCcEsJFjltT_ItJfsdRBzs(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;)Z
    .locals 0

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->isUserApp(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$eMo7HFVkIL5rLCSpcmweyuvVmA4(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$render$12(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$fy7Nm4ITy1Nw8Be5i6mBITBKeKA(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;Landroid/app/AlertDialog;ILandroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    invoke-direct/range {p0 .. p8}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$pickApp$18(Ljava/util/List;Landroid/app/AlertDialog;ILandroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method

.method public static synthetic $r8$lambda$nJlzdk1VFHlS8K9A59hUlqAbjW8(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$doRestore$27(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$ne47wz0rewFur0TuDN45ySfggaY(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$batchPickCount$38(Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$niwLkhOouspMd1ZoQTXaf3mBBXo(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$su$2(Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V

    return-void
.end method

.method public static synthetic $r8$lambda$teHOGbYMOiooVAv8e9cA6VeoDh0(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I[Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$restorePicker$24(Ljava/lang/String;I[Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$u9L28v5yaVA5MbOZFdGPFSWAla8(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$batchPickApp$37(Ljava/util/List;Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$uhnEDGxB317rb_5_aYS6pxjfnzs(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;ILjava/lang/String;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$confirmRestore$26(Ljava/lang/String;ILjava/lang/String;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$utldQyqPasRP-Jj1Z8rO1B2QtQg(Lio/github/cherwing/mixspacepp/ManagementActivity;ILandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$render$6(ILandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$w0n_MAlEMlhVxTPGwIiy7cF4iVU(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;ILandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$render$8(Ljava/lang/String;ILandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$wdkhBDFjCcGqYPbmzkmwmUIYjIw(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/app/AlertDialog;ILjava/lang/String;ILandroid/view/View;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$cloneActions$19(Landroid/app/AlertDialog;ILjava/lang/String;ILandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$xweYa3TF23755bR9CcHOa2Mpm48(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;ILandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$render$9(Ljava/lang/String;ILandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$yTWaA3ikJGPELLmo2PT3AyjFvJs(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;ILjava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$restorePicker$25(Ljava/lang/String;ILjava/lang/String;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$yqPyPtwaY_SPK2DeIDUV5Fw70ZM(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$refresh$5(Ljava/lang/String;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetcloneQuery(Lio/github/cherwing/mixspacepp/ManagementActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->cloneQuery:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetink(Lio/github/cherwing/mixspacepp/ManagementActivity;)I
    .locals 0

    iget p0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmuted(Lio/github/cherwing/mixspacepp/ManagementActivity;)I
    .locals 0

    iget p0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputcloneQuery(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->cloneQuery:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$mcolumn(Lio/github/cherwing/mixspacepp/ManagementActivity;)Landroid/widget/LinearLayout;
    .locals 0

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mdp(Lio/github/cherwing/mixspacepp/ManagementActivity;I)I
    .locals 0

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mlabel(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mrender(Lio/github/cherwing/mixspacepp/ManagementActivity;)V
    .locals 0

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->render()V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 50
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 55
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->main:Landroid/os/Handler;

    .line 56
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    .line 57
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaces:Ljava/util/Set;

    .line 58
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotSizes:Ljava/util/Map;

    .line 59
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaceNames:Ljava/util/Map;

    .line 60
    const-string v0, ""

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->cloneQuery:Ljava/lang/String;

    return-void
.end method

.method private actionButton(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/Button;
    .locals 4

    .line 155
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 156
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 157
    const/high16 p2, 0x41600000    # 14.0f

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setTextSize(F)V

    .line 158
    const/4 p2, 0x0

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 159
    iget p2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->accent:I

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setTextColor(I)V

    .line 160
    iget p2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->surface:I

    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 161
    const/16 p2, 0x30

    invoke-direct {p0, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setMinHeight(I)V

    .line 162
    const/16 p2, 0xc

    invoke-direct {p0, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v1

    const/16 v2, 0x8

    invoke-direct {p0, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result p2

    invoke-direct {p0, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v3, p2, v2}, Landroid/widget/Button;->setPadding(IIII)V

    .line 163
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p2, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 164
    return-object v0
.end method

.method private addShortcut(Ljava/lang/String;I)V
    .locals 8

    .line 852
    nop

    .line 853
    const/4 v0, 0x1

    :try_start_0
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    const-class v2, Landroid/content/pm/ShortcutManager;

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ShortcutManager;

    .line 854
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/content/pm/ShortcutManager;->isRequestPinShortcutSupported()Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_0

    .line 858
    :cond_0
    new-instance v2, Landroid/content/Intent;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v3

    const-class v4, Lio/github/cherwing/mixspacepp/ShortcutActivity;

    invoke-direct {v2, v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "android.intent.action.VIEW"

    .line 859
    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "pkg"

    .line 860
    invoke-virtual {v2, v3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "slot"

    invoke-virtual {v2, v3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v2

    .line 861
    nop

    .line 862
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 863
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v5, 0xc0

    invoke-static {v5, v5, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 865
    new-instance v6, Landroid/graphics/Canvas;

    invoke-direct {v6, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 866
    const/4 v7, 0x0

    invoke-virtual {v3, v7, v7, v5, v5}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 867
    invoke-virtual {v3, v6}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 868
    new-instance v3, Landroid/content/pm/ShortcutInfo$Builder;

    .line 869
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "-"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v3, v5, v6}, Landroid/content/pm/ShortcutInfo$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 870
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Lio/github/cherwing/mixspacepp/CloneSlots;->description(I)Ljava/lang/String;

    move-result-object p2

    const-string v5, "\u5206\u8eab "

    const-string v6, ""

    invoke-virtual {p2, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/content/pm/ShortcutInfo$Builder;->setShortLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object p1

    .line 871
    invoke-static {v4}, Landroid/graphics/drawable/Icon;->createWithBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Icon;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/pm/ShortcutInfo$Builder;->setIcon(Landroid/graphics/drawable/Icon;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object p1

    .line 872
    invoke-virtual {p1, v2}, Landroid/content/pm/ShortcutInfo$Builder;->setIntent(Landroid/content/Intent;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/pm/ShortcutInfo$Builder;->build()Landroid/content/pm/ShortcutInfo;

    move-result-object p1

    .line 873
    const/4 p2, 0x0

    invoke-virtual {v1, p1, p2}, Landroid/content/pm/ShortcutManager;->requestPinShortcut(Landroid/content/pm/ShortcutInfo;Landroid/content/IntentSender;)Z

    .line 874
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object p1

    const-string p2, "\u5df2\u8bf7\u6c42\u6dfb\u52a0\uff0c\u786e\u8ba4\u684c\u9762\u5f39\u7a97"

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 877
    goto :goto_1

    .line 855
    :cond_1
    :goto_0
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object p1

    const-string p2, "\u684c\u9762\u4e0d\u652f\u6301\u6dfb\u52a0\u5feb\u6377\u65b9\u5f0f"

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 856
    return-void

    .line 875
    :catch_0
    move-exception p1

    .line 876
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6dfb\u52a0\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 878
    :goto_1
    return-void
.end method

.method private backupData(Ljava/lang/String;I)V
    .locals 3

    .line 647
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 648
    const-string v1, "\u7559\u7a7a\u4e0d\u52a0\u5bc6"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 649
    const/16 v1, 0x81

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 651
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 652
    const-string v2, "\u5907\u4efd\u6570\u636e"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 653
    const-string v2, "\u53ef\u8bbe\u7f6e\u5bc6\u7801\u52a0\u5bc6\u5907\u4efd\uff08AES\uff09\uff0c\u6062\u590d\u65f6\u9700\u8f93\u5165\u540c\u4e00\u5bc6\u7801\u3002"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 654
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda29;

    invoke-direct {v2, p0, p1, p2, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda29;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;ILandroid/widget/EditText;)V

    .line 655
    const-string p1, "\u5907\u4efd"

    invoke-virtual {v1, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 657
    const-string p2, "\u53d6\u6d88"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 658
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 659
    return-void
.end method

.method private backupDir()Ljava/lang/String;
    .locals 3

    .line 623
    const-string v0, "mixspacepp"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "backup_dir"

    const-string v2, "/sdcard/MiXspacePlusPlus/backups"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private backupDirDialog()V
    .locals 3

    .line 627
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 628
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->backupDir()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 629
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 630
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 631
    const-string v2, "\u5907\u4efd\u4fdd\u5b58\u8def\u5f84"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 632
    const-string v2, "\u5907\u4efd\u6587\u4ef6\u4fdd\u5b58\u5230\u6b64\u76ee\u5f55\uff0c\u6062\u590d\u65f6\u4e5f\u4ece\u8fd9\u91cc\u8bfb\u53d6\u3002"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 633
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda16;

    invoke-direct {v2, p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda16;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/widget/EditText;)V

    .line 634
    const-string v0, "\u4fdd\u5b58"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 642
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 643
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 644
    return-void
.end method

.method private backupManager()V
    .locals 4

    .line 924
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->backupDir()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->backupDir()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ls -lt \'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\'/*.tar.gz \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'/*.tar.gz.enc 2>/dev/null | awk \'{print $5\" \"$9}\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda37;

    invoke-direct {v1, p0}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda37;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    invoke-direct {p0, v0, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->su(Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V

    .line 949
    return-void
.end method

.method private batchPickApp()V
    .locals 7

    .line 881
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 882
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 883
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 884
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/ApplicationInfo;

    .line 885
    iget v6, v5, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v6, v6, 0x1

    if-eqz v6, :cond_0

    goto :goto_0

    .line 886
    :cond_0
    iget v6, v5, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit16 v6, v6, 0x80

    if-eqz v6, :cond_1

    goto :goto_0

    .line 887
    :cond_1
    iget-object v6, v5, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v6}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v6

    if-nez v6, :cond_2

    goto :goto_0

    .line 888
    :cond_2
    iget-object v6, v5, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 889
    iget-object v5, v5, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-direct {p0, v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 890
    goto :goto_0

    .line 891
    :cond_3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 892
    const/4 v4, 0x0

    :goto_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 893
    :cond_4
    new-instance v4, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda19;

    invoke-direct {v4, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda19;-><init>(Ljava/util/List;)V

    invoke-static {v0, v4}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 894
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [Ljava/lang/String;

    .line 895
    nop

    :goto_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_5

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    aput-object v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 896
    :cond_5
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 897
    const-string v3, "\u6279\u91cf\u521b\u5efa\uff1a\u9009\u62e9\u5e94\u7528"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda20;

    invoke-direct {v3, p0, v1, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda20;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;Ljava/util/List;)V

    .line 898
    invoke-virtual {v2, v4, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 899
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 900
    return-void
.end method

.method private batchPickCount(Ljava/lang/String;)V
    .locals 5

    .line 903
    const/16 v0, 0x8

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "2 \u4e2a\u5206\u8eab\uff08\u5230\u5e94\u75283\uff09"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "3 \u4e2a\u5206\u8eab\uff08\u5230\u5e94\u75284\uff09"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "4 \u4e2a\u5206\u8eab\uff08\u5230\u5e94\u75285\uff09"

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const-string v1, "5 \u4e2a\u5206\u8eab\uff08\u5230\u5e94\u75286\uff09"

    const/4 v2, 0x3

    aput-object v1, v0, v2

    const-string v1, "6 \u4e2a\u5206\u8eab\uff08\u5230\u5e94\u75287\uff09"

    const/4 v2, 0x4

    aput-object v1, v0, v2

    const-string v1, "7 \u4e2a\u5206\u8eab\uff08\u5230\u5e94\u75288\uff09"

    const/4 v2, 0x5

    aput-object v1, v0, v2

    const-string v1, "8 \u4e2a\u5206\u8eab\uff08\u5230\u5e94\u75289\uff09"

    const/4 v2, 0x6

    aput-object v1, v0, v2

    const-string v1, "9 \u4e2a\u5206\u8eab\uff08\u5230\u5e94\u752810\uff09"

    const/4 v2, 0x7

    aput-object v1, v0, v2

    .line 906
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 907
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u6279\u91cf\u521b\u5efa\u300c"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u300d"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda26;

    invoke-direct {v2, p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda26;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;)V

    .line 908
    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 920
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 921
    return-void
.end method

.method private buildContent()Landroid/view/View;
    .locals 11

    .line 78
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v1, v1, 0x30

    const/16 v2, 0x20

    const/4 v3, 0x0

    const/4 v6, 0x1

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 80
    :goto_0
    if-eqz v1, :cond_1

    const-string v2, "#161616"

    goto :goto_1

    :cond_1
    const-string v2, "#F7F7F7"

    :goto_1
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->background:I

    .line 81
    if-eqz v1, :cond_2

    const-string v2, "#262626"

    goto :goto_2

    :cond_2
    const-string v2, "#FFFFFF"

    :goto_2
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->surface:I

    .line 82
    if-eqz v1, :cond_3

    const-string v2, "#F5F5F5"

    goto :goto_3

    :cond_3
    const-string v2, "#1A1A1A"

    :goto_3
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    .line 83
    if-eqz v1, :cond_4

    const-string v2, "#9A9A9A"

    goto :goto_4

    :cond_4
    const-string v2, "#8A8A8A"

    :goto_4
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    .line 84
    if-eqz v1, :cond_5

    const-string v2, "#5B9BFF"

    goto :goto_5

    :cond_5
    const-string v2, "#3482FF"

    :goto_5
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->accent:I

    .line 85
    if-eqz v1, :cond_6

    const-string v2, "#333333"

    goto :goto_6

    :cond_6
    const-string v2, "#EFEFEF"

    :goto_6
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->border:I

    .line 86
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v7

    .line 87
    iget v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->background:I

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 88
    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda12;

    invoke-direct {v2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda12;-><init>()V

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 93
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 94
    invoke-virtual {v2, v6}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 95
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v4

    iput-object v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    .line 96
    iget-object v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    const/16 v5, 0x10

    invoke-direct {p0, v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v8

    const/16 v9, 0x38

    invoke-direct {p0, v9}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v9

    invoke-direct {p0, v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    const/16 v10, 0x6e

    invoke-direct {p0, v10}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v10

    invoke-virtual {v4, v8, v9, v5, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 97
    iget-object v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v8, -0x2

    const/4 v9, -0x1

    invoke-direct {v5, v9, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 98
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 99
    invoke-virtual {v7}, Landroid/widget/LinearLayout;->requestApplyInsets()V

    .line 100
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-eqz v2, :cond_8

    .line 101
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    if-eqz v1, :cond_7

    goto :goto_7

    .line 102
    :cond_7
    const/16 v3, 0x2010

    .line 101
    :goto_7
    invoke-virtual {v2, v3}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 104
    :cond_8
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    iget v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    const/4 v5, 0x1

    const-string v2, "\u5206\u8eab\u7ba1\u7406"

    const/16 v3, 0x1e

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    .line 105
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    iget v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    const/4 v5, 0x0

    const-string v2, "\u4e5d\u4e2a\u5206\u8eab\u69fd\u4f4d \u00b7 \u70b9\u69fd\u4f4d\u9009\u5e94\u7528\u521b\u5efa"

    const/16 v3, 0xe

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    .line 106
    const-string v1, "\u8fd0\u884c\u72b6\u6001"

    invoke-direct {p0, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->card(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 107
    iget v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    const-string v2, "\u6b63\u5728\u8bfb\u53d6\u5206\u8eab\u72b6\u6001\u2026\uff08\u9700\u8981\u7ed9\u672c\u5e94\u7528\u6388\u4e88 KernelSU \u8d85\u7ea7\u7528\u6237\u6743\u9650\uff09"

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->statusView:Landroid/widget/TextView;

    .line 109
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->statusView:Landroid/widget/TextView;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 110
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->refresh()V

    .line 111
    return-object v7
.end method

.method private card(Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 6

    .line 144
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 145
    const/16 v0, 0x14

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v0

    const/16 v4, 0x10

    invoke-direct {p0, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v2, v3, v0, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 146
    iget v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->surface:I

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->panel(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 147
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v0, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 148
    invoke-direct {p0, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 149
    iget-object v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 150
    if-eqz p1, :cond_0

    iget v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    const/4 v5, 0x1

    const/16 v3, 0x12

    move-object v0, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    .line 151
    :cond_0
    return-object v1
.end method

.method private cardDialog(Landroid/widget/LinearLayout;)Landroid/app/AlertDialog;
    .locals 3

    .line 755
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 756
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 757
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 759
    :cond_0
    return-object p1
.end method

.method private cloneActions(Ljava/lang/String;I)V
    .locals 20

    .line 578
    move-object/from16 v1, p0

    move/from16 v5, p2

    const/16 v0, 0x3e7

    const/16 v2, 0x8

    const-string v3, "\u6dfb\u52a0\u5230\u684c\u9762"

    const/4 v4, 0x7

    const-string v6, "\u89e3\u51bb"

    const/4 v7, 0x6

    const-string v8, "\u51bb\u7ed3"

    const/4 v9, 0x5

    const-string v10, "\u6e05\u9664\u6570\u636e"

    const/4 v11, 0x4

    const-string v12, "\u6062\u590d\u6570\u636e"

    const/4 v13, 0x3

    const-string v14, "\u5907\u4efd\u6570\u636e"

    const/4 v15, 0x2

    const-string v16, "\u6539\u540d"

    const-string v17, "\u542f\u52a8"

    const/16 v18, 0x1

    const/16 v19, 0x0

    if-ne v5, v0, :cond_0

    .line 579
    new-array v0, v2, [Ljava/lang/String;

    aput-object v17, v0, v19

    aput-object v16, v0, v18

    aput-object v14, v0, v15

    aput-object v12, v0, v13

    aput-object v10, v0, v11

    aput-object v8, v0, v9

    aput-object v6, v0, v7

    aput-object v3, v0, v4

    move-object v6, v0

    goto :goto_0

    .line 580
    :cond_0
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/String;

    aput-object v17, v0, v19

    aput-object v16, v0, v18

    aput-object v14, v0, v15

    aput-object v12, v0, v13

    aput-object v10, v0, v11

    aput-object v8, v0, v9

    aput-object v6, v0, v7

    aput-object v3, v0, v4

    const-string v3, "\u5220\u9664\u5206\u8eab"

    aput-object v3, v0, v2

    move-object v6, v0

    .line 581
    :goto_0
    invoke-direct/range {p0 .. p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v5}, Lio/github/cherwing/mixspacepp/CloneSlots;->description(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u00b7 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v4, p1

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 \u7528\u6237ID "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dialogBox(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 583
    invoke-direct {v1, v7}, Lio/github/cherwing/mixspacepp/ManagementActivity;->cardDialog(Landroid/widget/LinearLayout;)Landroid/app/AlertDialog;

    move-result-object v2

    .line 584
    const/4 v3, 0x0

    :goto_1
    array-length v0, v6

    if-ge v3, v0, :cond_1

    .line 585
    nop

    .line 586
    aget-object v0, v6, v3

    invoke-direct {v1, v7, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->actionButton(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v8

    new-instance v0, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda31;

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda31;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/app/AlertDialog;ILjava/lang/String;I)V

    invoke-virtual {v8, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 584
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v4, p1

    move/from16 v5, p2

    goto :goto_1

    .line 600
    :cond_1
    const-string v0, "\u53d6\u6d88"

    invoke-direct {v1, v7, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->actionButton(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    new-instance v3, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda32;

    invoke-direct {v3, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda32;-><init>(Landroid/app/AlertDialog;)V

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 601
    invoke-virtual {v2}, Landroid/app/AlertDialog;->show()V

    .line 602
    return-void
.end method

.method private column()Landroid/widget/LinearLayout;
    .locals 2

    .line 117
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 118
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 119
    return-object v0
.end method

.method private confirmClear(Ljava/lang/String;I)V
    .locals 5

    .line 744
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 745
    const-string v1, "\u6e05\u9664\u6570\u636e"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 746
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p2}, Lio/github/cherwing/mixspacepp/CloneSlots;->description(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u6e05\u9664\u300c"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\u300d"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u7684\u5168\u90e8\u5e94\u7528\u6570\u636e\uff1f\u5206\u8eab\u672c\u8eab\u4fdd\u7559\uff0c\u8d26\u53f7\u9700\u91cd\u65b0\u767b\u5f55\u3002"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0, p2, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda21;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;ILjava/lang/String;)V

    .line 748
    const-string p1, "\u6e05\u9664"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 750
    const-string p2, "\u53d6\u6d88"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 751
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 752
    return-void
.end method

.method private confirmDelete(Ljava/lang/String;I)V
    .locals 5

    .line 839
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 840
    const-string v1, "\u786e\u8ba4\u5220\u9664\u5206\u8eab"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 841
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p2}, Lio/github/cherwing/mixspacepp/CloneSlots;->description(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5220\u9664\u300c"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\u300d\u7684"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff08"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff09\uff1f\u8be5\u5206\u8eab\u7684\u5168\u90e8\u5e94\u7528\u6570\u636e\u4f1a\u88ab\u6e05\u9664\u3002"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda38;

    invoke-direct {v1, p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda38;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I)V

    .line 843
    const-string p1, "\u5220\u9664"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 845
    const-string p2, "\u53d6\u6d88"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 846
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 847
    return-void
.end method

.method private confirmRemoveSpace(I)V
    .locals 4

    .line 828
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 829
    const-string v1, "\u5220\u9664\u6574\u4e2a\u69fd\u4f4d"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 830
    invoke-static {p1}, Lio/github/cherwing/mixspacepp/CloneSlots;->description(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5220\u9664"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff08\u7528\u6237ID "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff09\u6574\u4e2a\u7a7a\u95f4\uff1f\u8be5\u69fd\u4f4d\u5168\u90e8\u5e94\u7528\u5206\u8eab\u548c\u6570\u636e\u90fd\u4f1a\u88ab\u6e05\u9664\u3002"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda25;

    invoke-direct {v1, p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda25;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;I)V

    .line 832
    invoke-virtual {v0, v3, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 834
    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 835
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 836
    return-void
.end method

.method private confirmRestore(Ljava/lang/String;ILjava/lang/String;)V
    .locals 7

    .line 696
    const-string v0, ".enc"

    invoke-virtual {p3, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 697
    new-instance v6, Landroid/widget/EditText;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v0

    invoke-direct {v6, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 698
    const-string v0, "\u5907\u4efd\u5bc6\u7801"

    invoke-virtual {v6, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 699
    const/16 v0, 0x81

    invoke-virtual {v6, v0}, Landroid/widget/EditText;->setInputType(I)V

    .line 701
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 702
    const-string v1, "\u52a0\u5bc6\u5907\u4efd"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 703
    invoke-virtual {v0, v6}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda28;

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    invoke-direct/range {v1 .. v6}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda28;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;ILjava/lang/String;Landroid/widget/EditText;)V

    .line 704
    const-string p1, "\u6062\u590d"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 706
    const-string p2, "\u53d6\u6d88"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 707
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 708
    return-void

    .line 710
    :cond_0
    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    const-string p1, ""

    invoke-direct {p0, v3, v4, v5, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->doRestore(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 711
    return-void
.end method

.method private ctx()Landroid/app/Activity;
    .locals 1

    .line 63
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->host:Landroid/app/Activity;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->host:Landroid/app/Activity;

    goto :goto_0

    :cond_0
    move-object v0, p0

    :goto_0
    return-object v0
.end method

.method private dialogBox(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 6

    .line 763
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 764
    const/16 v0, 0x16

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x14

    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v0

    const/16 v4, 0xe

    invoke-direct {p0, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v4

    invoke-virtual {v1, v2, v3, v0, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 765
    iget v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->surface:I

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->panel(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 766
    iget v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    const/4 v5, 0x1

    const/16 v3, 0x12

    move-object v0, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    .line 767
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 768
    iget v4, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    const/4 v5, 0x0

    const/16 v3, 0xd

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 769
    const/4 p2, 0x6

    invoke-direct {p0, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result p2

    const/4 v3, 0x0

    invoke-virtual {p1, v3, v2, v3, p2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 771
    :cond_0
    return-object v1
.end method

.method private doBackup(Ljava/lang/String;ILjava/lang/String;)V
    .locals 3

    .line 662
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->backupDir()Ljava/lang/String;

    move-result-object v0

    .line 670
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_0

    goto :goto_0

    .line 672
    :cond_0
    const-string v1, "\'"

    invoke-virtual {p3, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "openssl enc -aes-256-cbc -salt -pbkdf2 -in $F -out $F.enc -pass pass:\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, "\' && rm -f $F && F=$F.enc; "

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_0
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DIR=\'"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "\'; mkdir -p $DIR; F=$DIR/"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "-"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "-$(date +%Y%m%d-%H%M%S).tar.gz; am force-stop --user "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " >/dev/null 2>&1; P=\'\'; for d in data/user/"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "/"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, " data/user_de/"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " storage/emulated/"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "/Android/data/"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "; do [ -e /$d ] && P=\"$P $d\"; done; tar -czf $F -C / $P 2>/data/local/tmp/miapp-backup.err; "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "if [ -s $F ]; then ls -lh $F; else echo BACKUP_FAILED; cat /data/local/tmp/miapp-backup.err; exit 1; fi"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 674
    const-string p2, "\u6b63\u5728\u5907\u4efd\u6570\u636e\u2026"

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->operate(Ljava/lang/String;Ljava/lang/String;)V

    .line 675
    return-void
.end method

.method private doRestore(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 714
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 715
    const-string v1, "\u6062\u590d\u6570\u636e"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 716
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p2}, Lio/github/cherwing/mixspacepp/CloneSlots;->description(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u7528\u5907\u4efd\u8986\u76d6\u300c"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\u300d"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u7684\u5f53\u524d\u6570\u636e\uff1f\u5f53\u524d\u6570\u636e\u4f1a\u88ab\u6e05\u9664\u3002"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda39;

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-object v6, p3

    move-object v5, p4

    invoke-direct/range {v1 .. v6}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda39;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 718
    const-string p1, "\u6062\u590d"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 739
    const-string p2, "\u53d6\u6d88"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 740
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 741
    return-void
.end method

.method private dp(I)I
    .locals 1

    .line 114
    int-to-float p1, p1

    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private static formatSize(J)Ljava/lang/String;
    .locals 5

    .line 311
    const-wide/16 v0, 0x400

    cmp-long v2, p0, v0

    if-gez v2, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " B"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 312
    :cond_0
    const-wide/32 v0, 0x100000

    const/4 v2, 0x0

    const/4 v3, 0x1

    cmp-long v4, p0, v0

    if-gez v4, :cond_1

    long-to-double p0, p0

    const-wide/high16 v0, 0x4090000000000000L    # 1024.0

    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    new-array p1, v3, [Ljava/lang/Object;

    aput-object p0, p1, v2

    const-string p0, "%.0f KB"

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 313
    :cond_1
    const-wide/32 v0, 0x40000000

    cmp-long v4, p0, v0

    if-gez v4, :cond_2

    long-to-double p0, p0

    const-wide/high16 v0, 0x4130000000000000L    # 1048576.0

    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    new-array p1, v3, [Ljava/lang/Object;

    aput-object p0, p1, v2

    const-string p0, "%.1f MB"

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 314
    :cond_2
    long-to-double p0, p0

    const-wide/high16 v0, 0x41d0000000000000L    # 1.073741824E9

    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    new-array p1, v3, [Ljava/lang/Object;

    aput-object p0, p1, v2

    const-string p0, "%.2f GB"

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static friendlyError(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 972
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object v4, v0, v3

    .line 973
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 974
    const-string v5, "Exception: "

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    .line 975
    if-ltz v5, :cond_0

    add-int/lit8 v5, v5, 0xb

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u64cd\u4f5c\u5931\u8d25\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 976
    :cond_0
    const-string v5, "\u64cd\u4f5c\u5931\u8d25"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2

    const-string v5, "\u5931\u8d25"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    .line 972
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 976
    :cond_2
    :goto_1
    return-object v4

    .line 978
    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x12c

    if-le v0, v1, :cond_4

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_4
    return-object p0
.end method

.method private isUserApp(Ljava/lang/String;)Z
    .locals 3

    .line 191
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    .line 192
    iget v1, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    const/4 v2, 0x1

    and-int/2addr v1, v2

    if-nez v1, :cond_0

    iget p1, p1, Landroid/content/pm/ApplicationInfo;->flags:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    and-int/lit16 p1, p1, 0x80

    if-nez p1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 194
    :catch_0
    move-exception p1

    .line 195
    return v0
.end method

.method private label(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 319
    :try_start_0
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 320
    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 321
    :catch_0
    move-exception v0

    return-object p1
.end method

.method private synthetic lambda$backupData$23(Ljava/lang/String;ILandroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 656
    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->doBackup(Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$backupDirDialog$22(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 635
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 636
    const-string p2, "/"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "/sdcard/"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 637
    :cond_0
    const-string p2, "mixspacepp"

    const/4 p3, 0x0

    invoke-virtual {p0, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    .line 638
    const-string p3, "backup_dir"

    invoke-interface {p2, p3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 639
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5df2\u4fdd\u5b58\uff1a"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x1

    invoke-static {p2, p1, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 640
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->render()V

    .line 641
    return-void
.end method

.method private synthetic lambda$backupManager$39([Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    .line 944
    aget-object p1, p1, p2

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "rm -f \'"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\'; echo deleted"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\u6b63\u5728\u5220\u9664\u5907\u4efd\u2026"

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->operate(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$backupManager$40([Ljava/lang/String;[Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 941
    new-instance p3, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v0

    invoke-direct {p3, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 942
    const-string v0, "\u5220\u9664\u5907\u4efd"

    invoke-virtual {p3, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    aget-object p1, p1, p4

    .line 943
    invoke-virtual {p3, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p3, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda17;

    invoke-direct {p3, p0, p2, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda17;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;[Ljava/lang/String;I)V

    .line 944
    const-string p2, "\u5220\u9664"

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 946
    const-string p2, "\u53d6\u6d88"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 941
    return-void
.end method

.method private synthetic lambda$backupManager$41(Ljava/lang/String;I)V
    .locals 8

    .line 926
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    const/4 v0, 0x1

    if-eqz p2, :cond_0

    .line 927
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object p1

    const-string p2, "\u6682\u65e0\u5907\u4efd"

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 928
    return-void

    .line 930
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\n"

    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 931
    array-length p2, p1

    new-array p2, p2, [Ljava/lang/String;

    .line 932
    array-length v1, p1

    new-array v1, v1, [Ljava/lang/String;

    .line 933
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    array-length v4, p1

    if-ge v3, v4, :cond_3

    .line 934
    aget-object v4, p1, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    const-string v5, " "

    const/4 v6, 0x2

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    .line 935
    array-length v5, v4

    if-le v5, v0, :cond_1

    aget-object v5, v4, v0

    goto :goto_1

    :cond_1
    aget-object v5, v4, v2

    :goto_1
    aput-object v5, v1, v3

    .line 936
    aget-object v5, v1, v3

    aget-object v6, v1, v3

    const/16 v7, 0x2f

    invoke-virtual {v6, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v6

    add-int/2addr v6, v0

    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 937
    array-length v6, v4

    if-le v6, v0, :cond_2

    aget-object v4, v4, v2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "  ("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ")"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    :cond_2
    const-string v4, ""

    :goto_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, p2, v3

    .line 933
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 939
    :cond_3
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 940
    const-string v0, "\u5907\u4efd\u7ba1\u7406\uff08\u70b9\u6309\u5220\u9664\uff09"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda41;

    invoke-direct {v0, p0, p2, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda41;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 941
    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 947
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 948
    return-void
.end method

.method static synthetic lambda$batchPickApp$36(Ljava/util/List;Ljava/lang/Integer;Ljava/lang/Integer;)I
    .locals 0

    .line 893
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private synthetic lambda$batchPickApp$37(Ljava/util/List;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 898
    invoke-interface {p2, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->batchPickCount(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$batchPickCount$38(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 5

    .line 909
    const/4 p2, 0x1

    add-int/2addr p3, p2

    const/16 v0, 0x3e7

    rsub-int p3, p3, 0x3e7

    .line 910
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 911
    nop

    :goto_0
    if-lt v0, p3, :cond_1

    .line 912
    iget-object v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Set;

    invoke-interface {v2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 913
    const-string v2, "/data/adb/modules/mi_xspace_pp/bin/miapp"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " create "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x20

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "; "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 911
    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 914
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-nez p1, :cond_2

    .line 915
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object p1

    const-string p3, "\u8fd9\u4e9b\u5206\u8eab\u5df2\u5168\u90e8\u5b58\u5728"

    invoke-static {p1, p3, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 916
    return-void

    .line 918
    :cond_2
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "echo batch-done"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\u6b63\u5728\u6279\u91cf\u521b\u5efa\u5206\u8eab\u2026"

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->operate(Ljava/lang/String;Ljava/lang/String;)V

    .line 919
    return-void
.end method

.method static synthetic lambda$buildContent$0(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 4

    .line 89
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v1

    .line 90
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result v2

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v3

    .line 89
    invoke-virtual {p0, v0, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 91
    invoke-virtual {p1}, Landroid/view/WindowInsets;->consumeSystemWindowInsets()Landroid/view/WindowInsets;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$cloneActions$19(Landroid/app/AlertDialog;ILjava/lang/String;ILandroid/view/View;)V
    .locals 0

    .line 587
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 588
    const-string p1, " "

    if-nez p2, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "/data/adb/modules/mi_xspace_pp/bin/miapp start "

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\u6b63\u5728\u542f\u52a8\u2026"

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->operate(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 589
    :cond_0
    const/4 p5, 0x1

    if-ne p2, p5, :cond_1

    invoke-direct {p0, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->renameDialog(Ljava/lang/String;I)V

    goto/16 :goto_0

    .line 590
    :cond_1
    const/4 p5, 0x2

    if-ne p2, p5, :cond_2

    invoke-direct {p0, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->backupData(Ljava/lang/String;I)V

    goto/16 :goto_0

    .line 591
    :cond_2
    const/4 p5, 0x3

    if-ne p2, p5, :cond_3

    invoke-direct {p0, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->restorePicker(Ljava/lang/String;I)V

    goto/16 :goto_0

    .line 592
    :cond_3
    const/4 p5, 0x4

    if-ne p2, p5, :cond_4

    invoke-direct {p0, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->confirmClear(Ljava/lang/String;I)V

    goto :goto_0

    .line 593
    :cond_4
    const/4 p5, 0x5

    if-ne p2, p5, :cond_5

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "pm disable --user "

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p5, "; am force-stop --user "

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "; echo frozen"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\u6b63\u5728\u51bb\u7ed3\u2026"

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->operate(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 595
    :cond_5
    const/4 p5, 0x6

    if-ne p2, p5, :cond_6

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "pm enable --user "

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "; echo unfrozen"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\u6b63\u5728\u89e3\u51bb\u2026"

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->operate(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 596
    :cond_6
    const/4 p1, 0x7

    if-ne p2, p1, :cond_7

    invoke-direct {p0, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->addShortcut(Ljava/lang/String;I)V

    goto :goto_0

    .line 597
    :cond_7
    invoke-direct {p0, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->confirmDelete(Ljava/lang/String;I)V

    .line 598
    :goto_0
    return-void
.end method

.method static synthetic lambda$cloneActions$20(Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 600
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method

.method private synthetic lambda$confirmClear$28(ILjava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 748
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "pm clear --user "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\u6b63\u5728\u6e05\u9664\u6570\u636e\u2026"

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->operate(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$confirmDelete$35(Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    .line 843
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "/data/adb/modules/mi_xspace_pp/bin/miapp remove "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\u6b63\u5728\u5220\u9664\u5206\u8eab\u2026"

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->operate(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$confirmRemoveSpace$34(ILandroid/content/DialogInterface;I)V
    .locals 0

    .line 832
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "/data/adb/modules/mi_xspace_pp/bin/miapp remove-space "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\u6b63\u5728\u5220\u9664\u69fd\u4f4d\u2026"

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->operate(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$confirmRestore$26(Ljava/lang/String;ILjava/lang/String;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 705
    invoke-virtual {p4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-direct {p0, p1, p2, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->doRestore(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$doRestore$27(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 3

    .line 720
    const p5, 0x186a0

    const/4 p6, 0x0

    :try_start_0
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, p1, p6}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    rem-int p6, v0, p5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 721
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 722
    mul-int p5, p5, p2

    add-int/2addr p5, p6

    .line 723
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p6

    if-eqz p6, :cond_0

    move-object p6, p4

    goto :goto_1

    :cond_0
    const-string p6, "/data/local/tmp/miapp-restore.tar.gz"

    .line 724
    :goto_1
    nop

    .line 726
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_1

    goto :goto_2

    .line 729
    :cond_1
    const-string v0, "\'"

    invoke-virtual {p3, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "openssl enc -d -aes-256-cbc -pbkdf2 -in \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\' -out "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " -pass pass:\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "\' && "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_2
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "am force-stop --user "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v2, " >/dev/null 2>&1; pm clear --user "

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " >/dev/null 2>&1; "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "tar -xzf \'"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p6, "\' -C / && chown -R "

    invoke-virtual {p3, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p6, ":"

    invoke-virtual {p3, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p5, " /data/user/"

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p5, "/"

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p6, " /data/user_de/"

    invoke-virtual {p3, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " 2>/dev/null; restorecon -R /data/user/"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " 2>/dev/null; echo restored "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 737
    const-string p2, "\u6b63\u5728\u6062\u590d\u6570\u636e\u2026"

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->operate(Ljava/lang/String;Ljava/lang/String;)V

    .line 738
    return-void
.end method

.method private synthetic lambda$operate$43(Landroid/app/AlertDialog;Ljava/lang/String;I)V
    .locals 2

    .line 1001
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->busy:Z

    .line 1002
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 1003
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object p1

    if-nez p3, :cond_0

    const-string v0, "\u64cd\u4f5c\u5b8c\u6210"

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u64cd\u4f5c\u5931\u8d25\uff08exit="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 1004
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1005
    iget-object p1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->statusView:Landroid/widget/TextView;

    if-nez p3, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->friendlyError(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_1
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1006
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->refresh()V

    .line 1007
    return-void
.end method

.method static synthetic lambda$parseRefresh$3(Ljava/lang/Integer;)Ljava/util/Set;
    .locals 0

    .line 229
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$parseRefresh$4(Ljava/lang/Integer;)Ljava/util/Set;
    .locals 0

    .line 236
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    return-object p0
.end method

.method private synthetic lambda$pickApp$15(Landroid/content/pm/ApplicationInfo;Landroid/content/pm/ApplicationInfo;)I
    .locals 0

    .line 467
    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-direct {p0, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method static synthetic lambda$pickApp$16(Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 540
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method

.method private synthetic lambda$pickApp$17(Ljava/lang/StringBuilder;Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    .line 569
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p4, "/data/adb/modules/mi_xspace_pp/bin/miapp create "

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\u6b63\u5728\u521b\u5efa\u5206\u8eab\u2026"

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->operate(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pickApp$18(Ljava/util/List;Landroid/app/AlertDialog;ILandroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 2

    .line 555
    invoke-interface {p1, p6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/pm/ApplicationInfo;

    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 556
    invoke-virtual {p2}, Landroid/app/AlertDialog;->dismiss()V

    .line 557
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 558
    const/16 p4, 0x3e7

    :goto_0
    if-le p4, p3, :cond_1

    .line 559
    iget-object p5, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p6

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p7

    invoke-interface {p5, p6, p7}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/util/Set;

    invoke-interface {p5, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_0

    .line 560
    const-string p5, "/data/adb/modules/mi_xspace_pp/bin/miapp"

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    const-string p6, " create "

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    const/16 p6, 0x20

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p5

    const-string p6, " && "

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 558
    :cond_0
    add-int/lit8 p4, p4, -0x1

    goto :goto_0

    .line 561
    :cond_1
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->length()I

    move-result p4

    if-lez p4, :cond_2

    const/4 p4, 0x1

    goto :goto_1

    :cond_2
    const/4 p4, 0x0

    .line 562
    :goto_1
    new-instance p5, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object p6

    invoke-direct {p5, p6}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 563
    const-string p6, "\u786e\u8ba4\u521b\u5efa"

    invoke-virtual {p5, p6}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p5

    .line 564
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p6

    invoke-static {p3}, Lio/github/cherwing/mixspacepp/CloneSlots;->description(I)Ljava/lang/String;

    move-result-object p7

    .line 566
    const-string p8, ""

    if-eqz p4, :cond_3

    const-string p4, "\n\n\u5206\u8eab\u9700\u6309\u987a\u5e8f\u521b\u5efa\uff0c\u5c06\u81ea\u52a8\u8865\u5efa\u4e2d\u95f4\u69fd\u4f4d\uff0c\u518d\u521b\u5efa\u76ee\u6807\u69fd\u4f4d\u3002"

    goto :goto_2

    :cond_3
    move-object p4, p8

    .line 567
    :goto_2
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaces:Ljava/util/Set;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_3

    .line 568
    :cond_4
    const-string p8, "\n\n\u8fd9\u662f\u65b0\u69fd\u4f4d\u9996\u6b21\u521b\u5efa\uff0c\u7ea6\u9700\u5341\u51e0\u79d2\uff0c\u671f\u95f4\u624b\u52bf\u64cd\u4f5c\u53ef\u80fd\u6682\u65f6\u65e0\u54cd\u5e94\uff0c\u8bf7\u8010\u5fc3\u7b49\u5f85\uff0c\u4e0d\u8981\u53cd\u590d\u6ed1\u52a8\u6216\u91cd\u542f\u3002"

    :goto_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u4e3a\u300c"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    const-string v0, "\u300d\u521b\u5efa"

    invoke-virtual {p6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    const-string p7, "\uff08\u7528\u6237ID "

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p6

    const-string p7, "\uff09\uff1f"

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    .line 564
    invoke-virtual {p5, p4}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p4

    new-instance p5, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda30;

    invoke-direct {p5, p0, p2, p1, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda30;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    .line 569
    const-string p1, "\u521b\u5efa"

    invoke-virtual {p4, p1, p5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 571
    const-string p2, "\u53d6\u6d88"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 572
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 573
    return-void
.end method

.method private synthetic lambda$precreatePool$42(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 957
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 958
    const/16 p2, 0x3e6

    :goto_0
    const/16 v0, 0x3df

    if-lt p2, v0, :cond_1

    .line 959
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaces:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 960
    const-string v0, "/data/adb/modules/mi_xspace_pp/bin/miapp"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " create-space "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 958
    :cond_0
    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    .line 961
    :cond_1
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p2

    if-nez p2, :cond_2

    .line 962
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object p1

    const-string p2, "\u5168\u90e8\u69fd\u4f4d\u5df2\u521b\u5efa"

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 963
    return-void

    .line 965
    :cond_2
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "echo pool-done"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\u6b63\u5728\u9884\u521b\u5efa\u69fd\u4f4d\u2026"

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->operate(Ljava/lang/String;Ljava/lang/String;)V

    .line 966
    return-void
.end method

.method private synthetic lambda$refresh$5(Ljava/lang/String;I)V
    .locals 11

    .line 273
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->busy:Z

    .line 274
    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda35;

    invoke-direct {v1, p0}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda35;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    invoke-static {p1, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->parseRefresh(Ljava/lang/String;Ljava/util/function/Predicate;)Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;

    move-result-object v1

    .line 275
    iget-object v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    iget-object v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    iget-object v3, v1, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->slotApps:Ljava/util/Map;

    invoke-interface {v2, v3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 276
    iget-object v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaces:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    iget-object v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaces:Ljava/util/Set;

    iget-object v3, v1, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->spaces:Ljava/util/Set;

    invoke-interface {v2, v3}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 277
    iget-object v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaceNames:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 278
    const-string v2, "\n"

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_2

    aget-object v6, v3, v5

    .line 279
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 281
    const-string v7, "UserInfo{"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 283
    const/16 v7, 0x3a

    :try_start_0
    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    .line 284
    const/16 v9, 0x9

    invoke-virtual {v6, v9, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    .line 285
    invoke-virtual {v6, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v7

    .line 286
    if-le v7, v8, :cond_0

    iget-object v10, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaceNames:Ljava/util/Map;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v6, v8, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v10, v9, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 287
    :catch_0
    move-exception v6

    :cond_0
    :goto_1
    nop

    .line 278
    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 290
    :cond_2
    iget-object v3, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotSizes:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->clear()V

    .line 291
    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    :goto_2
    if-ge v0, v3, :cond_4

    aget-object v4, v2, v0

    .line 292
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 293
    const-string v5, "size."

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 294
    const/16 v5, 0x3d

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 295
    :try_start_1
    iget-object v6, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotSizes:Ljava/util/Map;

    const/4 v7, 0x5

    invoke-virtual {v4, v7, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    add-int/lit8 v5, v5, 0x1

    .line 296
    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    .line 295
    invoke-interface {v6, v7, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    .line 297
    :catch_1
    move-exception v4

    :goto_3
    nop

    .line 291
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 300
    :cond_4
    if-eqz p2, :cond_5

    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaces:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 301
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->statusView:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8bfb\u53d6\u5931\u8d25\uff08exit="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "\uff09\uff1a\n"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\n\u8bf7\u5728 KernelSU \u7ba1\u7406\u5668\u4e2d\u7ed9 MiXspace++ \u6388\u4e88\u8d85\u7ea7\u7528\u6237\u6743\u9650\u540e\u91cd\u8fdb\u672c\u9875\u3002"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_5

    .line 304
    :cond_5
    iget-object p1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->statusView:Landroid/widget/TextView;

    iget-object p2, v1, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->status:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_6

    const-string p2, "\u72b6\u6001\u672a\u77e5"

    goto :goto_4

    :cond_6
    iget-object p2, v1, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->status:Ljava/lang/String;

    :goto_4
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 306
    :goto_5
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->render()V

    .line 307
    return-void
.end method

.method private synthetic lambda$renameDialog$21(Landroid/widget/EditText;Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 1

    .line 612
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string p4, "\'"

    const-string p5, ""

    invoke-virtual {p1, p4, p5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 613
    nop

    .line 614
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " \'"

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "/data/adb/modules/mi_xspace_pp/bin/miapp rename "

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 613
    const-string p2, "\u6b63\u5728\u6539\u540d\u2026"

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->operate(Ljava/lang/String;Ljava/lang/String;)V

    .line 615
    return-void
.end method

.method private synthetic lambda$renameSpaceDialog$32(Landroid/widget/EditText;Landroid/app/AlertDialog;ILandroid/view/View;)V
    .locals 1

    .line 816
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string p4, "\'"

    const-string v0, ""

    invoke-virtual {p1, p4, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 817
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p4

    if-eqz p4, :cond_0

    return-void

    .line 818
    :cond_0
    invoke-virtual {p2}, Landroid/app/AlertDialog;->dismiss()V

    .line 819
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "/data/adb/modules/mi_xspace_pp/bin/miapp rename-space "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p4, " \'"

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\'; cmd user list | grep \'UserInfo{"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ":\'"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\u6b63\u5728\u4fee\u6539\u7a7a\u95f4\u540d\u79f0\u2026"

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->operate(Ljava/lang/String;Ljava/lang/String;)V

    .line 822
    return-void
.end method

.method static synthetic lambda$renameSpaceDialog$33(Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 823
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method

.method private synthetic lambda$render$10(Landroid/view/View;)V
    .locals 0

    .line 447
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->batchPickApp()V

    return-void
.end method

.method private synthetic lambda$render$11(Landroid/view/View;)V
    .locals 0

    .line 448
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->backupManager()V

    return-void
.end method

.method private synthetic lambda$render$12(Landroid/view/View;)V
    .locals 0

    .line 449
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->precreatePool()V

    return-void
.end method

.method private synthetic lambda$render$13(Landroid/view/View;)V
    .locals 0

    .line 451
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->backupDirDialog()V

    return-void
.end method

.method private synthetic lambda$render$14(Landroid/view/View;)V
    .locals 0

    .line 452
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->refresh()V

    return-void
.end method

.method private synthetic lambda$render$6(ILandroid/view/View;)V
    .locals 0

    .line 357
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->pickApp(I)V

    return-void
.end method

.method private synthetic lambda$render$7(ILandroid/view/View;)Z
    .locals 0

    .line 359
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotActions(I)V

    const/4 p1, 0x1

    return p1
.end method

.method private synthetic lambda$render$8(Ljava/lang/String;ILandroid/view/View;)V
    .locals 0

    .line 441
    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->confirmDelete(Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic lambda$render$9(Ljava/lang/String;ILandroid/view/View;)V
    .locals 0

    .line 444
    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->cloneActions(Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic lambda$restorePicker$24(Ljava/lang/String;I[Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 690
    aget-object p3, p3, p5

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->confirmRestore(Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$restorePicker$25(Ljava/lang/String;ILjava/lang/String;I)V
    .locals 5

    .line 680
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p4

    const/4 v0, 0x0

    if-eqz p4, :cond_0

    new-array p3, v0, [Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string p4, "\n"

    invoke-virtual {p3, p4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p3

    .line 681
    :goto_0
    array-length p4, p3

    const/4 v1, 0x1

    if-nez p4, :cond_1

    .line 682
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object p1

    const-string p2, "\u6ca1\u6709\u8fd9\u4e2a\u5206\u8eab\u7684\u5907\u4efd"

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 683
    return-void

    .line 685
    :cond_1
    array-length p4, p3

    new-array p4, p4, [Ljava/lang/String;

    .line 686
    nop

    :goto_1
    array-length v2, p3

    if-ge v0, v2, :cond_2

    .line 687
    aget-object v2, p3, v0

    aget-object v3, p3, v0

    const/16 v4, 0x2f

    invoke-virtual {v3, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    add-int/2addr v3, v1

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, p4, v0

    .line 686
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 688
    :cond_2
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 689
    const-string v1, "\u9009\u62e9\u5907\u4efd\u6062\u590d"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda40;

    invoke-direct {v1, p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda40;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I[Ljava/lang/String;)V

    .line 690
    invoke-virtual {v0, p4, v1}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 691
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 692
    return-void
.end method

.method private synthetic lambda$slotActions$29(Landroid/app/AlertDialog;ILandroid/view/View;)V
    .locals 0

    .line 780
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 781
    invoke-direct {p0, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->renameSpaceDialog(I)V

    .line 782
    return-void
.end method

.method private synthetic lambda$slotActions$30(Landroid/app/AlertDialog;ILandroid/view/View;)V
    .locals 0

    .line 785
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 786
    invoke-direct {p0, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->confirmRemoveSpace(I)V

    .line 787
    return-void
.end method

.method static synthetic lambda$slotActions$31(Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 788
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$su$1(Lio/github/cherwing/mixspacepp/ManagementActivity$Done;Ljava/lang/String;I)V
    .locals 0

    .line 185
    invoke-interface {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity$Done;->run(Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic lambda$su$2(Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V
    .locals 6

    .line 173
    const/4 v0, -0x1

    :try_start_0
    new-instance v1, Ljava/lang/ProcessBuilder;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "su"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "-c"

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const/4 v3, 0x2

    aput-object p1, v2, v3

    invoke-direct {v1, v2}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 174
    invoke-virtual {v1, v5}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p1

    .line 175
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 176
    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    .line 177
    const/16 v3, 0x2000

    new-array v3, v3, [B

    .line 178
    :goto_0
    invoke-virtual {v2, v3}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-eq v5, v0, :cond_0

    invoke-virtual {v1, v3, v4, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 179
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I

    move-result p1

    .line 180
    new-instance v2, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 183
    goto :goto_1

    .line 181
    :catch_0
    move-exception p1

    .line 182
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    move-object v0, p1

    const/4 p1, -0x1

    .line 184
    :goto_1
    nop

    .line 185
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->main:Landroid/os/Handler;

    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, p2, v0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda0;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity$Done;Ljava/lang/String;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 186
    return-void
.end method

.method private operate(Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 982
    iget-boolean v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->busy:Z

    if-eqz v0, :cond_0

    return-void

    .line 983
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->busy:Z

    .line 984
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->statusView:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 985
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 986
    const/16 v0, 0x18

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v1

    const/16 v3, 0x14

    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v0

    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    invoke-virtual {v2, v1, v4, v0, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 987
    iget v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->surface:I

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->panel(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 988
    new-instance v0, Landroid/widget/ProgressBar;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    .line 989
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v1, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 990
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\n\u7cfb\u7edf\u6b63\u5728\u5904\u7406\uff0c\u671f\u95f4\u624b\u52bf\u53ef\u80fd\u6682\u65f6\u65e0\u54cd\u5e94\uff0c\u8bf7\u52ff\u53cd\u590d\u6ed1\u52a8\u6216\u91cd\u542f\uff0c\u5b8c\u6210\u540e\u4f1a\u81ea\u52a8\u6062\u590d\u3002"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v5, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    const/4 v6, 0x0

    const/16 v4, 0xf

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 992
    const/16 v0, 0xc

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v0

    const/4 v3, 0x0

    invoke-virtual {p2, v3, v0, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 993
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    invoke-virtual {p2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p2

    .line 994
    invoke-virtual {p2, v3}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 995
    invoke-virtual {p2, v3}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 996
    invoke-virtual {p2}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 997
    invoke-virtual {p2}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 999
    :cond_1
    invoke-virtual {p2}, Landroid/app/AlertDialog;->show()V

    .line 1000
    new-instance v0, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda15;

    invoke-direct {v0, p0, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda15;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/app/AlertDialog;)V

    invoke-direct {p0, p1, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->su(Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V

    .line 1008
    return-void
.end method

.method private panel(I)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 123
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 124
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 125
    const/16 p1, 0x10

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 126
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result p1

    iget v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->border:I

    invoke-virtual {v0, p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 127
    return-object v0
.end method

.method static parseRefresh(Ljava/lang/String;Ljava/util/function/Predicate;)Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Ljava/lang/String;",
            ">;)",
            "Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;"
        }
    .end annotation

    .line 207
    new-instance v0, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;-><init>()V

    .line 208
    nop

    .line 209
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 210
    nop

    .line 211
    const-string v2, "\n"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v2, p0

    const-string v3, "list"

    const/4 v4, 0x0

    move-object v6, v3

    const/4 v5, 0x0

    const/4 v7, 0x0

    :goto_0
    if-ge v5, v2, :cond_d

    aget-object v8, p0, v5

    .line 212
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 213
    const-string v9, "---999---"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    const-string v10, "999"

    if-eqz v9, :cond_0

    move-object v6, v10

    goto/16 :goto_6

    .line 214
    :cond_0
    const-string v9, "---STATUS---"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    const-string v6, "status"

    goto/16 :goto_6

    .line 215
    :cond_1
    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6

    .line 216
    const/16 v9, 0x3d

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    .line 217
    if-gez v9, :cond_2

    goto/16 :goto_6

    .line 218
    :cond_2
    invoke-virtual {v8, v4, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    .line 219
    const-string v9, "space."

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    .line 220
    :try_start_0
    iget-object v9, v0, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->spaces:Ljava/util/Set;

    const/4 v10, 0x6

    invoke-virtual {v8, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v9, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 221
    :catch_0
    move-exception v8

    :goto_1
    goto :goto_3

    .line 222
    :cond_3
    const-string v9, "app."

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 223
    const/4 v9, 0x4

    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    .line 224
    const/16 v9, 0x2e

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    .line 225
    if-lez v9, :cond_5

    .line 226
    :try_start_1
    invoke-virtual {v8, v4, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    .line 227
    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    .line 228
    invoke-interface {p1, v8}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    .line 229
    iget-object v9, v0, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->slotApps:Ljava/util/Map;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v11, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda13;

    invoke-direct {v11}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda13;-><init>()V

    invoke-interface {v9, v10, v11}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Set;

    invoke-interface {v9, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    .line 230
    :catch_1
    move-exception v8

    :cond_4
    :goto_2
    nop

    .line 232
    :cond_5
    :goto_3
    goto/16 :goto_6

    :cond_6
    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8

    .line 233
    const-string v9, "package:"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_c

    .line 234
    const/16 v9, 0x8

    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 235
    invoke-interface {p1, v8}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 236
    iget-object v9, v0, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->slotApps:Ljava/util/Map;

    const/16 v10, 0x3e7

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v11, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda14;

    invoke-direct {v11}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda14;-><init>()V

    invoke-interface {v9, v10, v11}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Set;

    invoke-interface {v9, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 237
    :cond_7
    goto :goto_6

    .line 242
    :cond_8
    const-string v9, "id="

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    .line 243
    if-ltz v9, :cond_a

    .line 244
    add-int/lit8 v9, v9, 0x3

    move v10, v9

    .line 245
    :goto_4
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v11

    if-ge v10, v11, :cond_9

    invoke-virtual {v8, v10}, Ljava/lang/String;->charAt(I)C

    move-result v11

    invoke-static {v11}, Ljava/lang/Character;->isDigit(C)Z

    move-result v11

    if-eqz v11, :cond_9

    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    .line 246
    :cond_9
    if-le v10, v9, :cond_a

    .line 247
    :try_start_2
    iget-object v11, v0, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->spaces:Ljava/util/Set;

    invoke-virtual {v8, v9, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v11, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_5

    .line 248
    :catch_2
    move-exception v9

    :goto_5
    nop

    .line 250
    :cond_a
    const/4 v9, 0x3

    if-ge v7, v9, :cond_c

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_c

    .line 251
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    if-lez v9, :cond_b

    const/16 v9, 0xa

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 252
    :cond_b
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 253
    add-int/lit8 v7, v7, 0x1

    .line 211
    :cond_c
    :goto_6
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 257
    :cond_d
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->status:Ljava/lang/String;

    .line 258
    return-object v0
.end method

.method private pickApp(I)V
    .locals 16

    .line 457
    move-object/from16 v0, p0

    move/from16 v6, p1

    invoke-virtual {v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    .line 458
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 459
    iget-object v1, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    .line 460
    const/4 v9, 0x0

    invoke-virtual {v7, v9}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v10, 0x1

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ApplicationInfo;

    .line 461
    iget v4, v3, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/2addr v4, v10

    if-eqz v4, :cond_0

    goto :goto_0

    .line 462
    :cond_0
    iget v4, v3, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit16 v4, v4, 0x80

    if-eqz v4, :cond_1

    goto :goto_0

    .line 463
    :cond_1
    iget-object v4, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    .line 464
    :cond_2
    iget-object v4, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v7, v4}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    if-nez v4, :cond_3

    goto :goto_0

    .line 465
    :cond_3
    invoke-interface {v8, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 466
    goto :goto_0

    .line 467
    :cond_4
    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda22;

    invoke-direct {v1, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda22;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    invoke-static {v8, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 468
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 470
    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 471
    const/16 v2, 0x14

    invoke-direct {v0, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x10

    invoke-direct {v0, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v2

    const/16 v12, 0x8

    invoke-direct {v0, v12}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 472
    iget v2, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->surface:I

    invoke-direct {v0, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->panel(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 473
    invoke-static {v6}, Lio/github/cherwing/mixspacepp/CloneSlots;->description(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5728"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\uff08"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\uff09\u521b\u5efa\u5206\u8eab"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v4, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    const/4 v5, 0x1

    const/16 v3, 0x12

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 475
    const/4 v13, 0x4

    invoke-direct {v0, v13}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    invoke-virtual {v2, v9, v9, v9, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 476
    new-instance v14, Landroid/widget/EditText;

    invoke-direct {v14, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 477
    const-string v2, "\u641c\u7d22\u5e94\u7528"

    invoke-virtual {v14, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 478
    invoke-virtual {v14, v10}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 479
    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {v14, v2}, Landroid/widget/EditText;->setTextSize(F)V

    .line 480
    iget v2, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    invoke-virtual {v14, v2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 481
    iget v2, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v14, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 482
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 483
    iget v3, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->background:I

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 484
    const/16 v15, 0xc

    invoke-direct {v0, v15}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 485
    invoke-direct {v0, v10}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    iget v4, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->border:I

    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 486
    invoke-virtual {v14, v2}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 487
    const/16 v2, 0xe

    invoke-direct {v0, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    const/16 v4, 0xa

    invoke-direct {v0, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v4

    invoke-virtual {v14, v3, v5, v2, v4}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 488
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 489
    invoke-direct {v0, v12}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 490
    invoke-virtual {v1, v14, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 491
    new-instance v10, Landroid/widget/ListView;

    invoke-direct {v10, v0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 492
    invoke-virtual {v10, v9}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 493
    const v2, 0x106000d

    invoke-virtual {v10, v2}, Landroid/widget/ListView;->setSelector(I)V

    .line 494
    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$2;

    invoke-direct {v2, v0, v11, v7}, Lio/github/cherwing/mixspacepp/ManagementActivity$2;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;Landroid/content/pm/PackageManager;)V

    .line 527
    invoke-virtual {v10, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 528
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x1a4

    invoke-direct {v0, v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v10, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 531
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 532
    invoke-virtual {v3, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 533
    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v7

    .line 534
    invoke-virtual {v7}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 535
    invoke-virtual {v7}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    new-instance v4, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v4, v9}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v3, v4}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 537
    :cond_5
    iget v4, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    const/4 v5, 0x0

    move-object v3, v2

    const-string v2, "\u53d6\u6d88"

    move-object v9, v3

    const/16 v3, 0xf

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 538
    const v2, 0x800005

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 539
    invoke-direct {v0, v13}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v15}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v13}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v12}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 540
    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda23;

    invoke-direct {v2, v7}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda23;-><init>(Landroid/app/AlertDialog;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 541
    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$3;

    invoke-direct {v1, v0, v11, v8, v9}, Lio/github/cherwing/mixspacepp/ManagementActivity$3;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;Ljava/util/List;Landroid/widget/BaseAdapter;)V

    invoke-virtual {v14, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 554
    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda24;

    invoke-direct {v1, v0, v11, v7, v6}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda24;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;Landroid/app/AlertDialog;I)V

    invoke-virtual {v10, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 574
    invoke-virtual {v7}, Landroid/app/AlertDialog;->show()V

    .line 575
    return-void
.end method

.method private precreatePool()V
    .locals 3

    .line 952
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 953
    const-string v1, "\u9884\u521b\u5efa\u5168\u90e8\u69fd\u4f4d"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 954
    const-string v1, "\u63d0\u524d\u521b\u5efa 998~991 \u5168\u90e8\u7a7a\u69fd\u4f4d\uff0c\u4e4b\u540e\u52a0\u5e94\u7528\u4e0d\u518d\u5361\u5341\u51e0\u79d2\u3002\u521b\u5efa\u8fc7\u7a0b\u7ea6\u9700\u4e00\u4e24\u5206\u949f\uff0c\u671f\u95f4\u624b\u52bf\u53ef\u80fd\u6682\u65f6\u65e0\u54cd\u5e94\u3002"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda18;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    .line 956
    const-string v2, "\u5f00\u59cb"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 967
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 968
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 969
    return-void
.end method

.method private refresh()V
    .locals 2

    .line 264
    iget-boolean v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->busy:Z

    if-eqz v0, :cond_0

    return-void

    .line 265
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->busy:Z

    .line 266
    nop

    .line 272
    new-instance v0, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda27;

    invoke-direct {v0, p0}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda27;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    const-string v1, "/data/adb/modules/mi_xspace_pp/bin/miapp list; echo ---999---; cmd package list packages --user 999 2>/dev/null; echo ---STATUS---; /data/adb/modules/mi_xspace_pp/bin/miapp status 2>&1; echo ---USERS---; cmd user list 2>/dev/null; echo ---SIZES---; for i in 999 998 997 996 995 994 993 992 991; do d=$(du -sk /data/user/$i /data/user_de/$i /storage/emulated/$i/Android/data 2>/dev/null | awk \'{t+=$1} END {print t+0}\'); echo size.$i=$d; done"

    invoke-direct {p0, v1, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->su(Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V

    .line 308
    return-void
.end method

.method private renameDialog(Ljava/lang/String;I)V
    .locals 6

    .line 605
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 606
    const-string v1, "\u7559\u7a7a\u6062\u590d\u9ed8\u8ba4\u540d\u79f0"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 607
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 608
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 609
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p2}, Lio/github/cherwing/mixspacepp/CloneSlots;->description(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u5206\u8eab "

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u6539\u540d \u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 610
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda34;

    invoke-direct {v2, p0, v0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda34;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/widget/EditText;Ljava/lang/String;I)V

    .line 611
    const-string p1, "\u4fdd\u5b58"

    invoke-virtual {v1, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 616
    const-string p2, "\u53d6\u6d88"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 617
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 618
    return-void
.end method

.method private renameSpaceDialog(I)V
    .locals 6

    .line 793
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaceNames:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 794
    nop

    .line 795
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "\uff08\u672a\u77e5\uff09"

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5f53\u524d\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\nLSPosed \u9876\u90e8\u6807\u7b7e\u3001\u7cfb\u7edf\u591a\u7528\u6237\u7b49\u5904\u90fd\u4f1a\u663e\u793a\u65b0\u540d\u3002"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 794
    const-string v2, "\u4fee\u6539\u7a7a\u95f4\u540d\u79f0"

    invoke-direct {p0, v2, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dialogBox(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 797
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 798
    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 799
    rsub-int v0, p1, 0x3e9

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u4f8b\u5982\uff1a\u5206\u8eab"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 800
    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 801
    const/high16 v3, 0x41700000    # 15.0f

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setTextSize(F)V

    .line 802
    iget v3, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setTextColor(I)V

    .line 803
    iget v3, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 804
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 805
    iget v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->background:I

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 806
    const/16 v4, 0xc

    invoke-direct {p0, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 807
    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v0

    iget v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->border:I

    invoke-virtual {v3, v0, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 808
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 809
    const/16 v0, 0xe

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    const/16 v4, 0xa

    invoke-direct {p0, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v0

    invoke-direct {p0, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v4

    invoke-virtual {v2, v3, v5, v0, v4}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 810
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v0, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 811
    const/16 v3, 0x8

    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 812
    const/4 v3, 0x6

    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 813
    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 814
    invoke-direct {p0, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->cardDialog(Landroid/widget/LinearLayout;)Landroid/app/AlertDialog;

    move-result-object v0

    .line 815
    const-string v3, "\u4fdd\u5b58"

    invoke-direct {p0, v1, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->actionButton(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    new-instance v4, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda10;

    invoke-direct {v4, p0, v2, v0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda10;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/widget/EditText;Landroid/app/AlertDialog;I)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 823
    const-string p1, "\u53d6\u6d88"

    invoke-direct {p0, v1, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->actionButton(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object p1

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda11;

    invoke-direct {v1, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda11;-><init>(Landroid/app/AlertDialog;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 824
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 825
    return-void
.end method

.method private render()V
    .locals 20

    .line 325
    move-object/from16 v1, p0

    :goto_0
    iget-object v0, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v2, 0x3

    if-le v0, v2, :cond_0

    iget-object v0, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    goto :goto_0

    .line 326
    :cond_0
    const-string v0, "\u5206\u8eab\u69fd\u4f4d"

    invoke-direct {v1, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->card(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 327
    const/16 v2, 0x3e7

    :goto_1
    const/high16 v9, 0x41800000    # 16.0f

    const/16 v10, 0x10

    const/16 v3, 0x3df

    const-string v11, " \u00b7 "

    const/4 v12, 0x4

    const/16 v4, 0xa

    const/4 v13, -0x2

    const/4 v5, 0x1

    const/4 v15, 0x0

    if-lt v2, v3, :cond_8

    .line 328
    nop

    .line 329
    iget-object v6, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v6, v7, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Set;

    .line 330
    iget-object v6, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaces:Ljava/util/Set;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1

    goto :goto_2

    :cond_1
    const/4 v6, 0x0

    goto :goto_3

    :cond_2
    :goto_2
    const/4 v6, 0x1

    .line 331
    :goto_3
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 332
    invoke-virtual {v7, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 333
    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 334
    invoke-direct {v1, v12}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v10

    invoke-direct {v1, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v14

    invoke-direct {v1, v12}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v12

    invoke-direct {v1, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v4

    invoke-virtual {v7, v10, v14, v12, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 335
    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v4

    .line 336
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 337
    invoke-static {v2}, Lio/github/cherwing/mixspacepp/CloneSlots;->description(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 338
    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 339
    iget v9, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 340
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v10, v9, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 341
    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 342
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 343
    iget-object v10, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotSizes:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-wide/16 v16, 0x0

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-interface {v10, v12, v14}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Long;

    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v18

    .line 344
    if-eqz v6, :cond_3

    const-string v10, "\u5df2\u521b\u5efa\u7a7a\u95f4"

    goto :goto_4

    :cond_3
    const-string v10, "\u672a\u521b\u5efa\u7a7a\u95f4"

    .line 345
    :goto_4
    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    .line 346
    const-string v12, ""

    if-eqz v6, :cond_4

    cmp-long v14, v18, v16

    if-lez v14, :cond_4

    const-wide/16 v16, 0x400

    mul-long v18, v18, v16

    invoke-static/range {v18 .. v19}, Lio/github/cherwing/mixspacepp/ManagementActivity;->formatSize(J)Ljava/lang/String;

    move-result-object v14

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_5

    :cond_4
    move-object v5, v12

    .line 347
    :goto_5
    iget-object v14, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaceNames:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v14, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    iget-object v8, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaceNames:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v8, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "\n\u7a7a\u95f4\u540d\uff1a"

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    :cond_5
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "\u7528\u6237ID "

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, " \u4e2a\u5e94\u7528\u5206\u8eab"

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 344
    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 348
    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 349
    iget v3, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 350
    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 351
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v15, v13, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 352
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 353
    const-string v4, "\u203a"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 354
    const/high16 v4, 0x41b00000    # 22.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 355
    iget v4, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 356
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 357
    new-instance v3, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda1;

    invoke-direct {v3, v1, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda1;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;I)V

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 358
    if-eqz v6, :cond_6

    .line 359
    new-instance v3, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda2;

    invoke-direct {v3, v1, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda2;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;I)V

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 360
    :cond_6
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 361
    const/16 v3, 0x3df

    if-le v2, v3, :cond_7

    .line 362
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 363
    iget v4, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->border:I

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 364
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x1

    invoke-direct {v1, v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 327
    :cond_7
    add-int/lit8 v2, v2, -0x1

    goto/16 :goto_1

    .line 367
    :cond_8
    const-string v0, "\u5df2\u6709\u5206\u8eab"

    invoke-direct {v1, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->card(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 368
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 369
    const-string v3, "\u641c\u7d22\u5206\u8eab"

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 370
    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 371
    iget-object v3, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->cloneQuery:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 372
    const/high16 v3, 0x41700000    # 15.0f

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setTextSize(F)V

    .line 373
    iget v3, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setTextColor(I)V

    .line 374
    iget v3, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 375
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 376
    iget v5, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->background:I

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 377
    const/16 v7, 0xc

    invoke-direct {v1, v7}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 378
    const/4 v5, 0x1

    invoke-direct {v1, v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    iget v6, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->border:I

    invoke-virtual {v3, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 379
    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 380
    const/16 v3, 0xe

    invoke-direct {v1, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    invoke-direct {v1, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v6

    invoke-direct {v1, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    invoke-direct {v1, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v5, v6, v3, v4}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 381
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 382
    const/4 v4, 0x6

    invoke-direct {v1, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 383
    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 384
    new-instance v3, Lio/github/cherwing/mixspacepp/ManagementActivity$1;

    invoke-direct {v3, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity$1;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 392
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    .line 393
    iget-object v3, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const-string v8, "@"

    if-eqz v4, :cond_a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 394
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_7
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_9

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-direct {v1, v6}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v14

    invoke-static {v14}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    invoke-interface {v0, v6, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v13, -0x2

    goto :goto_7

    :cond_9
    const/4 v13, -0x2

    goto :goto_6

    .line 395
    :cond_a
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_b

    iget v5, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    const/4 v6, 0x0

    const-string v3, "\u6682\u65e0\u5206\u8eab\u5e94\u7528"

    const/16 v4, 0xe

    invoke-direct/range {v1 .. v6}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    .line 396
    :cond_b
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_8
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 397
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 398
    nop

    .line 399
    iget-object v5, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v13

    invoke-interface {v5, v6, v13}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_c
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_d

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 400
    invoke-direct {v1, v6}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_c

    goto :goto_9

    .line 399
    :cond_d
    const/4 v6, 0x0

    .line 401
    :goto_9
    if-nez v6, :cond_e

    goto :goto_8

    .line 402
    :cond_e
    iget-object v0, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->cloneQuery:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f

    .line 403
    invoke-direct {v1, v6}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    iget-object v5, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->cloneQuery:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 404
    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    iget-object v5, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->cloneQuery:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_f

    goto/16 :goto_8

    .line 405
    :cond_f
    nop

    .line 406
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 407
    invoke-virtual {v5, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 408
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 409
    invoke-direct {v1, v12}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v0

    const/16 v13, 0x8

    invoke-direct {v1, v13}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v14

    invoke-direct {v1, v12}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v10

    invoke-direct {v1, v13}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v12

    invoke-virtual {v5, v0, v14, v10, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 410
    new-instance v10, Landroid/widget/ImageView;

    invoke-direct {v10, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 411
    :try_start_0
    invoke-virtual {v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_a

    .line 412
    :catch_0
    move-exception v0

    :goto_a
    nop

    .line 413
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v12, 0x28

    invoke-direct {v1, v12}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v14

    invoke-direct {v1, v12}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 414
    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 415
    invoke-direct {v1, v7}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v10

    invoke-direct {v1, v13}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v12

    invoke-virtual {v0, v10, v15, v12, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 416
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 417
    invoke-direct {v1, v6}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v4}, Lio/github/cherwing/mixspacepp/CloneSlots;->description(I)Ljava/lang/String;

    move-result-object v13

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 418
    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 419
    iget v12, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 420
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 421
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 422
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, " \u00b7 \u7528\u6237ID "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 423
    const/high16 v12, 0x41400000    # 12.0f

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 424
    iget v13, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 425
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 426
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, -0x2

    invoke-direct {v10, v15, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 427
    const/16 v10, 0x3e7

    if-ne v4, v10, :cond_10

    .line 428
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 429
    const-string v14, "\u7cfb\u7edf\u5206\u8eab\n\u53cc\u5f00\u8bbe\u7f6e\u5220\u9664"

    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 430
    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 431
    iget v12, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 432
    const v12, 0x800005

    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 433
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 434
    goto :goto_b

    .line 435
    :cond_10
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 436
    const-string v12, "\u5220\u9664"

    invoke-virtual {v0, v12}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 437
    const/high16 v12, 0x41600000    # 14.0f

    invoke-virtual {v0, v12}, Landroid/widget/Button;->setTextSize(F)V

    .line 438
    invoke-virtual {v0, v15}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 439
    const/16 v12, 0x41

    const/16 v14, 0x37

    const/16 v7, 0xbe

    invoke-static {v7, v12, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-virtual {v0, v7}, Landroid/widget/Button;->setTextColor(I)V

    .line 440
    iget v7, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->surface:I

    invoke-static {v7}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/widget/Button;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 441
    new-instance v7, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda3;

    invoke-direct {v7, v1, v6, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda3;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I)V

    invoke-virtual {v0, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 442
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 444
    :goto_b
    new-instance v0, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, v1, v6, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda4;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I)V

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 445
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v14, -0x2

    invoke-direct {v0, v4, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 446
    const/16 v7, 0xc

    const/16 v10, 0x10

    const/4 v12, 0x4

    goto/16 :goto_8

    .line 447
    :cond_11
    const-string v0, "\u6279\u91cf\u521b\u5efa\u5206\u8eab"

    invoke-direct {v1, v2, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->actionButton(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    new-instance v3, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda5;

    invoke-direct {v3, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda5;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 448
    const-string v0, "\u5907\u4efd\u7ba1\u7406"

    invoke-direct {v1, v2, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->actionButton(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    new-instance v3, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda6;

    invoke-direct {v3, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda6;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 449
    const-string v0, "\u9884\u521b\u5efa\u5168\u90e8\u69fd\u4f4d"

    invoke-direct {v1, v2, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->actionButton(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    new-instance v3, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda7;

    invoke-direct {v3, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda7;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 450
    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->backupDir()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5907\u4efd\u4fdd\u5b58\u8def\u5f84\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->actionButton(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    new-instance v3, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda8;

    invoke-direct {v3, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda8;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    .line 451
    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 452
    const-string v0, "\u5237\u65b0"

    invoke-direct {v1, v2, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->actionButton(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda9;

    invoke-direct {v2, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda9;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 453
    iget-object v2, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    iget v5, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    const/4 v6, 0x0

    const-string v3, "MiXspace++ \u00b7 \u5f00\u6e90\u9879\u76ee"

    const/16 v4, 0xc

    invoke-direct/range {v1 .. v6}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 454
    return-void
.end method

.method private restorePicker(Ljava/lang/String;I)V
    .locals 3

    .line 678
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->backupDir()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ls -1t \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-*.tar.gz* 2>/dev/null"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda36;

    invoke-direct {v1, p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda36;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I)V

    invoke-direct {p0, v0, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->su(Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V

    .line 693
    return-void
.end method

.method private slotActions(I)V
    .locals 4

    .line 775
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaceNames:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "\uff08\u672a\u77e5\uff09"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 776
    invoke-static {p1}, Lio/github/cherwing/mixspacepp/CloneSlots;->description(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff08\u7528\u6237ID "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5f53\u524d\u7a7a\u95f4\u540d\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dialogBox(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 778
    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->cardDialog(Landroid/widget/LinearLayout;)Landroid/app/AlertDialog;

    move-result-object v1

    .line 779
    const-string v2, "\u4fee\u6539\u7a7a\u95f4\u540d\u79f0"

    invoke-direct {p0, v0, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->actionButton(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    new-instance v3, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda42;

    invoke-direct {v3, p0, v1, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda42;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/app/AlertDialog;I)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 783
    const/16 v2, 0x3e7

    if-eq p1, v2, :cond_0

    .line 784
    const-string v2, "\u5220\u9664\u6574\u4e2a\u69fd\u4f4d"

    invoke-direct {p0, v0, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->actionButton(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    new-instance v3, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda43;

    invoke-direct {v3, p0, v1, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda43;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/app/AlertDialog;I)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 788
    :cond_0
    const-string p1, "\u53d6\u6d88"

    invoke-direct {p0, v0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->actionButton(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object p1

    new-instance v0, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda44;

    invoke-direct {v0, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda44;-><init>(Landroid/app/AlertDialog;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 789
    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 790
    return-void
.end method

.method private su(Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V
    .locals 2

    .line 170
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda33;

    invoke-direct {v1, p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda33;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V

    const-string p1, "MiApp-manage"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 186
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 187
    return-void
.end method

.method private text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .locals 1

    .line 131
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 132
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 133
    int-to-float p2, p3

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 134
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 135
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, p2, p5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 136
    const/4 p2, 0x4

    invoke-direct {p0, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result p2

    int-to-float p2, p2

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-virtual {v0, p2, p3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 137
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 p4, -0x2

    invoke-direct {p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 138
    const/16 p3, 0x8

    invoke-direct {p0, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result p3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 139
    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 140
    return-object v0
.end method


# virtual methods
.method public embed(Landroid/app/Activity;)Landroid/view/View;
    .locals 0

    .line 72
    iput-object p1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->host:Landroid/app/Activity;

    .line 73
    invoke-virtual {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->attachBaseContext(Landroid/content/Context;)V

    .line 74
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->buildContent()Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 66
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 67
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->buildContent()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->setContentView(Landroid/view/View;)V

    .line 68
    return-void
.end method

.method public refreshFromTab()V
    .locals 1

    .line 261
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->refresh()V

    :cond_0
    return-void
.end method
