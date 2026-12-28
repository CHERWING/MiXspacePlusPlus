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

.field private static final KEY_HIDE_ORIGINAL:Ljava/lang/String; = "hide_original_icons"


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
.method public static synthetic $r8$lambda$0aLbT5vQaCPBu4cEtr-0O1bHe58(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$badgeOptionRow$30(Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$3x4yHTvqAdaPJx-acPJ3tvkZL2E(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$render$11(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$4DfbKP82hi3tqTvXZqmkj9fadtI(Lio/github/cherwing/mixspacepp/ManagementActivity;ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$confirmRemoveSpace$48(ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$4WnzORWNeKsQw-D-aGheUH1fswI(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$addShortcut$50(Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$7kXE08mV88d5iPQvqianboYCEX4(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$replaceOneIcon$21(Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$A2XSs89HUHrxoPiJhC76P-FcoVA(Lio/github/cherwing/mixspacepp/ManagementActivity;ILjava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$confirmClear$44(ILjava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$A7xlBSJu4oKarW9UayWH8H-nArE(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;Landroid/widget/TextView;Landroid/app/AlertDialog;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$batchReplaceInternal$29(Ljava/util/List;Landroid/widget/TextView;Landroid/app/AlertDialog;)V

    return-void
.end method

.method public static synthetic $r8$lambda$AHJ_XBCDSSU5uJULtL8K90a4yis(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$doRestore$43(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$AIt9DJFgAhwgG-_2MYDlefJK0Hs(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;ILandroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$backupData$39(Ljava/lang/String;ILandroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$AXXe5yeUR5GPCkuDcdKqRAk5cmw(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/StringBuilder;Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$pickApp$34(Ljava/lang/StringBuilder;Ljava/lang/String;ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$AwPRJ_OK34ZyEEy9OmaxzMt03CU(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$replaceOneIcon$20(Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$C1TXO7JnD2DhycGeKLiDjIbw0RE(Lio/github/cherwing/mixspacepp/ManagementActivity;ILandroid/view/View;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$render$7(ILandroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$DViAQUj7jN79fSbslrMfUC5ny6M(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$batchReplaceWithPerm$24(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$E2FTI4jP94uTAxUH0qjgwdINebY(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$backupDirDialog$38(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$E42CBBpv5-nHJ88LKTmTlKkEx-w(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/app/AlertDialog;II)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$batchReplaceInternal$28(Landroid/app/AlertDialog;II)V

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

.method public static synthetic $r8$lambda$JPvB7NI2vxX7TjabBL_qkY5yJHI(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/widget/EditText;Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$renameDialog$37(Landroid/widget/EditText;Ljava/lang/String;ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$K18sqAAiUu90FzhTOQmVqMt4efw(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$render$13(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$KIec_uZz9iCwKXab6jWrpoMrg3o(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$batchReplaceIcons$23(Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$Kd8b0Wdgp8OArqm6ijGUAelqUv0(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I[Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$restorePicker$40(Ljava/lang/String;I[Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$L0w2Tskj9QqczZgblk1BF-yJqx4(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/app/AlertDialog;ILjava/lang/String;IZLandroid/view/View;)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$cloneActions$36(Landroid/app/AlertDialog;ILjava/lang/String;IZLandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$LZAMAwsse-hEa7JEM2RAbKKwh1s(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$batchPickApp$53(Ljava/util/List;Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$NmpQpepvJjxBsJEg6MtEE3TA_yc(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/app/AlertDialog;ILandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$slotActions$46(Landroid/app/AlertDialog;ILandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$QpH0yt-DvcI65BjQLlcU2ZOYx2I(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/widget/EditText;ZLandroid/content/SharedPreferences;Landroid/widget/ImageView;Landroid/view/View;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$badgeCard$16(Landroid/widget/EditText;ZLandroid/content/SharedPreferences;Landroid/widget/ImageView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$RCbnAnmdPjsIdeEq4YqtF6qG5BM(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$confirmDelete$49(Ljava/lang/String;ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$T51i4LVqWvleHPQHuQe-hsWbsD0(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$batchPickCount$54(Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$TSS20puNZ3NQDVK_iUDRfXVNBrM(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/widget/TextView;ILjava/util/List;Ljava/lang/String;I)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$batchReplaceInternal$26(Landroid/widget/TextView;ILjava/util/List;Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$TfGq4--d4aZJGA3UKFl8QxHW7WI(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$precreatePool$58(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZN3su5fXHBbT6-nf8ze0PLJp7wY(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/app/AlertDialog;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$operate$59(Landroid/app/AlertDialog;Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$aQhquGkPcQSmWOZOp143KAbAANg(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$batchReplaceWithPerm$25(Ljava/util/List;)V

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

.method public static synthetic $r8$lambda$gISrvcw2MgXh_MM-6a1EZDKNaZc(Lio/github/cherwing/mixspacepp/ManagementActivity;[ZLjava/lang/String;ILjava/util/concurrent/CountDownLatch;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$batchReplaceInternal$27([ZLjava/lang/String;ILjava/util/concurrent/CountDownLatch;)V

    return-void
.end method

.method public static synthetic $r8$lambda$gORyZ8JJJNe1rLiQtfr3m-IiK4E(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/content/SharedPreferences;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$badgeCard$15(Landroid/content/SharedPreferences;Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$jN6tY0tRSj5cJXjFKv1VltwPwmk(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;ILjava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$restorePicker$41(Ljava/lang/String;ILjava/lang/String;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$k1UwoVs92JSWmw6RSGVvT8EVVuo(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$badgeCard$17(Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$ke2SCFtrsQHfhjlJsi9gXyjjOs0(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/widget/EditText;Landroid/app/AlertDialog;ILandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$renameSpaceDialog$47(Landroid/widget/EditText;Landroid/app/AlertDialog;ILandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$nQrAkEYV_Xc_umbyGmW7lOVFqYM(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;ILjava/lang/String;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$confirmRestore$42(Ljava/lang/String;ILjava/lang/String;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$niwLkhOouspMd1ZoQTXaf3mBBXo(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$su$2(Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V

    return-void
.end method

.method public static synthetic $r8$lambda$np2yqmk-WnLd4K2eT14DSn3G2Eo(Lio/github/cherwing/mixspacepp/ManagementActivity;[Ljava/lang/String;[Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$backupManager$56([Ljava/lang/String;[Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$oGsYNzv5z1-iegSCKjcnQQm7CFk(Lio/github/cherwing/mixspacepp/ManagementActivity;[Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$backupManager$55([Ljava/lang/String;ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$qr6CilDaFFNjYKSOp-4aTdhUvzA(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/content/pm/ApplicationInfo;Landroid/content/pm/ApplicationInfo;)I
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$pickApp$32(Landroid/content/pm/ApplicationInfo;Landroid/content/pm/ApplicationInfo;)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$r1t4NM72WOb_rQs1ugbskgINp5E(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$badgeCard$18(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$rjbWmJ8woQxpH_9qYHNPprdPx1U(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$allClones$22(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$roA_bKFsS339mLQvGQyHUGvkprI(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$backupManager$57(Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$sctbMMeSvQBv_yi06F_UVLaWriA(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;Landroid/app/AlertDialog;ILandroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    invoke-direct/range {p0 .. p8}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$pickApp$35(Ljava/util/List;Landroid/app/AlertDialog;ILandroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method

.method public static synthetic $r8$lambda$utldQyqPasRP-Jj1Z8rO1B2QtQg(Lio/github/cherwing/mixspacepp/ManagementActivity;ILandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$render$6(ILandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vj8abOuCfVvyw2ucXathq3W8qlU(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/app/AlertDialog;ILandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$slotActions$45(Landroid/app/AlertDialog;ILandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$w0n_MAlEMlhVxTPGwIiy7cF4iVU(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;ILandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$render$8(Ljava/lang/String;ILandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$x-8Y3eRw_zEEuCH2_L7kKo74Snw(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$addShortcut$51(Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$xweYa3TF23755bR9CcHOa2Mpm48(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;ILandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$render$9(Ljava/lang/String;ILandroid/view/View;)V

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

    .line 51
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 56
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->main:Landroid/os/Handler;

    .line 57
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    .line 58
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaces:Ljava/util/Set;

    .line 59
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotSizes:Ljava/util/Map;

    .line 60
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaceNames:Ljava/util/Map;

    .line 61
    const-string v0, ""

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->cloneQuery:Ljava/lang/String;

    return-void
.end method

.method private actionButton(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/Button;
    .locals 4

    .line 156
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 157
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 158
    const/high16 p2, 0x41600000    # 14.0f

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setTextSize(F)V

    .line 159
    const/4 p2, 0x0

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 160
    iget p2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->accent:I

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setTextColor(I)V

    .line 161
    iget p2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->surface:I

    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 162
    const/16 p2, 0x30

    invoke-direct {p0, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setMinHeight(I)V

    .line 163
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

    .line 164
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p2, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 165
    return-object v0
.end method

.method private addShortcut(Ljava/lang/String;I)V
    .locals 3

    .line 1336
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->shortcutPermAllowed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1337
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v0

    const-string v1, "\u9700\u8981\u5148\u5141\u8bb8\u300c\u684c\u9762\u5feb\u6377\u65b9\u5f0f\u300d\u6743\u9650\uff0c\u6388\u6743\u540e\u81ea\u52a8\u7ee7\u7eed\u521b\u5efa"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 1338
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1339
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->openShortcutPermSettings()V

    .line 1340
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda45;

    invoke-direct {v1, p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda45;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1348
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1349
    return-void

    .line 1351
    :cond_0
    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->addShortcutInternal(Ljava/lang/String;I)V

    .line 1352
    return-void
.end method

.method private addShortcutInternal(Ljava/lang/String;I)V
    .locals 1

    .line 1355
    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->pinShortcut(Ljava/lang/String;I)Z

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_0

    .line 1356
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object p1

    const-string v0, "\u5df2\u8bf7\u6c42\u6dfb\u52a0\uff0c\u786e\u8ba4\u684c\u9762\u5f39\u7a97"

    invoke-static {p1, v0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 1358
    :cond_0
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object p1

    const-string v0, "\u6dfb\u52a0\u5931\u8d25\uff1a\u684c\u9762\u4e0d\u652f\u6301\u6216\u56fe\u6807\u751f\u6210\u5931\u8d25"

    invoke-static {p1, v0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1359
    :goto_0
    return-void
.end method

.method private allClones()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 667
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 668
    const/16 v1, 0x3e7

    :goto_0
    const/16 v2, 0x3df

    if-lt v1, v2, :cond_1

    .line 669
    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    .line 670
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Collection;

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 671
    new-instance v3, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda52;

    invoke-direct {v3, p0}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda52;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    invoke-static {v2, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 672
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v3, v5, v6

    const/4 v3, 0x1

    aput-object v4, v5, v3

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 668
    :cond_0
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 674
    :cond_1
    return-object v0
.end method

.method private backupData(Ljava/lang/String;I)V
    .locals 3

    .line 1096
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1097
    const-string v1, "\u7559\u7a7a\u4e0d\u52a0\u5bc6"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1098
    const/16 v1, 0x81

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 1100
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1101
    const-string v2, "\u5907\u4efd\u6570\u636e"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1102
    const-string v2, "\u53ef\u8bbe\u7f6e\u5bc6\u7801\u52a0\u5bc6\u5907\u4efd\uff08AES\uff09\uff0c\u6062\u590d\u65f6\u9700\u8f93\u5165\u540c\u4e00\u5bc6\u7801\u3002"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1103
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda37;

    invoke-direct {v2, p0, p1, p2, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda37;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;ILandroid/widget/EditText;)V

    .line 1104
    const-string p1, "\u5907\u4efd"

    invoke-virtual {v1, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1106
    const-string p2, "\u53d6\u6d88"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1107
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1108
    return-void
.end method

.method private backupDir()Ljava/lang/String;
    .locals 3

    .line 1072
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

    .line 1076
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1077
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->backupDir()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1078
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1079
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1080
    const-string v2, "\u5907\u4efd\u4fdd\u5b58\u8def\u5f84"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1081
    const-string v2, "\u5907\u4efd\u6587\u4ef6\u4fdd\u5b58\u5230\u6b64\u76ee\u5f55\uff0c\u6062\u590d\u65f6\u4e5f\u4ece\u8fd9\u91cc\u8bfb\u53d6\u3002"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1082
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda18;

    invoke-direct {v2, p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda18;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/widget/EditText;)V

    .line 1083
    const-string v0, "\u4fdd\u5b58"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1091
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1092
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1093
    return-void
.end method

.method private backupManager()V
    .locals 4

    .line 1405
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

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda53;

    invoke-direct {v1, p0}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda53;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    invoke-direct {p0, v0, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->su(Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V

    .line 1430
    return-void
.end method

.method private badgeCard()V
    .locals 16

    .line 465
    move-object/from16 v1, p0

    .line 466
    const-string v0, "mixspacepp"

    const/4 v8, 0x0

    invoke-virtual {v1, v0, v8}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v9

    .line 467
    const-string v0, "\u89d2\u6807\u8bbe\u7f6e"

    invoke-direct {v1, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->card(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 468
    iget v5, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    const/4 v6, 0x0

    const-string v3, "\u684c\u9762\u539f\u751f\u89d2\u6807\u7531\u684c\u9762\uff08Dart \u5c42\uff09\u7ed8\u5236\uff0c\u6a21\u5757\u6539\u4e0d\u4e86\u5b83\u7684\u6837\u5f0f\uff1b\u8fd9\u91cc\u81ea\u5b9a\u4e49\u7684\u662f\u300c\u6dfb\u52a0\u5230\u684c\u9762\u300d\u5408\u6210\u7684\u5feb\u6377\u65b9\u5f0f\u56fe\u6807\u89d2\u6807\uff0c\u6539\u5b8c\u91cd\u65b0\u6dfb\u52a0\u5feb\u6377\u65b9\u5f0f\u751f\u6548\u3002"

    const/16 v4, 0xd

    invoke-direct/range {v1 .. v6}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    .line 472
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 473
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 474
    const/16 v10, 0x10

    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 475
    const/4 v11, 0x4

    invoke-direct {v1, v11}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v0

    const/16 v4, 0xa

    invoke-direct {v1, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    invoke-direct {v1, v11}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v6

    invoke-direct {v1, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v4

    invoke-virtual {v3, v0, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 476
    new-instance v12, Landroid/widget/ImageView;

    invoke-direct {v12, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 478
    :try_start_0
    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v0

    .line 479
    invoke-virtual {v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    invoke-virtual {v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 478
    const/16 v5, 0x3e6

    invoke-static {v0, v4, v5}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->composeIcon(Landroid/content/Context;Landroid/graphics/drawable/Drawable;I)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 480
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 481
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x40

    invoke-direct {v1, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    invoke-direct {v1, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 482
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 483
    const-string v4, "\u5b9e\u65f6\u9884\u89c8\uff08\u5206\u8eab 3 \u793a\u4f8b\uff09"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 484
    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 485
    iget v4, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 486
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v4, v8, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 487
    const/16 v5, 0xe

    invoke-direct {v1, v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 488
    invoke-virtual {v3, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 489
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 491
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 492
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 493
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 494
    invoke-direct {v1, v11}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    const/4 v15, 0x6

    invoke-direct {v1, v15}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v4

    invoke-direct {v1, v11}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    invoke-direct {v1, v15}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 495
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 496
    const-string v4, "\u663e\u793a\u89d2\u6807"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 497
    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 498
    iget v5, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 499
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v8, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 500
    new-instance v3, Landroid/widget/Switch;

    invoke-direct {v3, v1}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 501
    invoke-static {v1}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->badgeEnabled(Landroid/content/Context;)Z

    move-result v5

    invoke-virtual {v3, v5}, Landroid/widget/Switch;->setChecked(Z)V

    .line 502
    new-instance v5, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda38;

    invoke-direct {v5, v1, v9}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda38;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/content/SharedPreferences;)V

    invoke-virtual {v3, v5}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 506
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 507
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 508
    const/high16 v0, 0x41800000    # 16.0f

    sget-object v4, Lio/github/cherwing/mixspacepp/ShortcutActivity;->COLORS:[[Ljava/lang/String;

    .line 509
    invoke-static {v1}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->badgeColor(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    .line 508
    const-string v3, "\u989c\u8272"

    const-string v6, "badge_color"

    const/4 v7, 0x1

    invoke-direct/range {v1 .. v7}, Lio/github/cherwing/mixspacepp/ManagementActivity;->badgeOptionRow(Landroid/widget/LinearLayout;Ljava/lang/String;[[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 510
    sget-object v4, Lio/github/cherwing/mixspacepp/ShortcutActivity;->SHAPES:[[Ljava/lang/String;

    .line 511
    invoke-static/range {p0 .. p0}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->badgeShape(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    .line 510
    const-string v3, "\u5f62\u72b6"

    const-string v6, "badge_shape"

    const/4 v7, 0x0

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v7}, Lio/github/cherwing/mixspacepp/ManagementActivity;->badgeOptionRow(Landroid/widget/LinearLayout;Ljava/lang/String;[[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 512
    sget-object v4, Lio/github/cherwing/mixspacepp/ShortcutActivity;->CONTENTS:[[Ljava/lang/String;

    .line 513
    invoke-static/range {p0 .. p0}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->badgeContent(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    .line 512
    const-string v3, "\u5185\u5bb9"

    const-string v6, "badge_content"

    invoke-direct/range {v1 .. v7}, Lio/github/cherwing/mixspacepp/ManagementActivity;->badgeOptionRow(Landroid/widget/LinearLayout;Ljava/lang/String;[[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 514
    move-object v6, v2

    invoke-static {v1}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->badgeContent(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 515
    const-string v3, "custom"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v7, 0x1

    const-string v4, "template"

    if-nez v3, :cond_1

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    move-object v2, v6

    const/high16 v12, 0x41800000    # 16.0f

    goto/16 :goto_3

    .line 516
    :cond_1
    :goto_1
    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 517
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 518
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 519
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 520
    invoke-direct {v1, v11}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v4

    invoke-direct {v1, v15}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    invoke-direct {v1, v11}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v0

    invoke-direct {v1, v15}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v11

    invoke-virtual {v2, v4, v5, v0, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 524
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v4

    invoke-direct {v0, v4}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 525
    if-eqz v3, :cond_2

    const-string v4, "\u6a21\u677f\uff0c\u5982 m{n}\uff08{n}=\u5e8f\u53f7\uff09"

    goto :goto_2

    :cond_2
    const-string v4, "\u81ea\u5b9a\u4e49\u6587\u5b57\uff081-2 \u5b57\uff09"

    :goto_2
    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 526
    invoke-static {v1}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->badgeText(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    .line 527
    if-eqz v3, :cond_3

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3

    const-string v4, "m{n}"

    :cond_3
    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 528
    invoke-virtual {v0, v7}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 529
    iget v4, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setTextColor(I)V

    .line 530
    iget v4, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 531
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 532
    new-instance v11, Landroid/widget/Button;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v4

    invoke-direct {v11, v4}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 533
    const-string v4, "\u4fdd\u5b58"

    invoke-virtual {v11, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 534
    move-object v4, v2

    move-object v2, v0

    new-instance v0, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda39;

    move-object v5, v9

    move-object v9, v4

    move-object v4, v5

    move-object v5, v12

    const/high16 v12, 0x41800000    # 16.0f

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda39;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/widget/EditText;ZLandroid/content/SharedPreferences;Landroid/widget/ImageView;)V

    invoke-virtual {v11, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 550
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 551
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 552
    if-eqz v3, :cond_4

    iget v5, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    move-object v2, v6

    const/4 v6, 0x0

    const-string v3, "{n} \u4f1a\u66ff\u6362\u6210\u8be5\u5206\u8eab\u5e8f\u53f7\uff0c\u5982 m{n} \u663e\u793a m3 / m4"

    move-object v9, v4

    const/16 v4, 0xc

    invoke-direct/range {v1 .. v6}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    goto :goto_3

    :cond_4
    move-object v9, v4

    move-object v2, v6

    .line 555
    :goto_3
    sget-object v4, Lio/github/cherwing/mixspacepp/ShortcutActivity;->POSITIONS:[[Ljava/lang/String;

    .line 556
    invoke-static/range {p0 .. p0}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->badgePos(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    .line 555
    const-string v3, "\u4f4d\u7f6e"

    const-string v6, "badge_pos"

    const/4 v0, 0x1

    const/4 v7, 0x0

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v7}, Lio/github/cherwing/mixspacepp/ManagementActivity;->badgeOptionRow(Landroid/widget/LinearLayout;Ljava/lang/String;[[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 560
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 561
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 562
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 563
    const/4 v4, 0x4

    invoke-direct {v1, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    invoke-direct {v1, v15}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v6

    invoke-direct {v1, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v4

    invoke-direct {v1, v15}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v7

    invoke-virtual {v3, v5, v6, v4, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 564
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 565
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 566
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 567
    const-string v5, "\u9690\u85cf\u684c\u9762\u539f\u5206\u8eab\u56fe\u6807"

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 568
    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 569
    iget v5, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 570
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 571
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 572
    const-string v5, "\u539f\u56fe\u6807\u4ece\u684c\u9762\u6d88\u5931\uff08\u5206\u8eab\u4fdd\u7559\uff09\uff0c\u53ea\u7559\u5e26\u89d2\u6807\u5feb\u6377\u65b9\u5f0f\uff1b\u5173\u6389\u6062\u590d"

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 573
    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 574
    iget v5, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 575
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 576
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v8, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 577
    new-instance v0, Landroid/widget/Switch;

    invoke-direct {v0, v1}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 578
    const-string v4, "hide_original_icons"

    invoke-interface {v9, v4, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/Switch;->setChecked(Z)V

    .line 579
    new-instance v4, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda40;

    invoke-direct {v4, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda40;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    invoke-virtual {v0, v4}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 585
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 586
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 587
    iget v5, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    const/4 v6, 0x0

    const-string v3, "\u628a\u5168\u90e8\u5df2\u6709\u5206\u8eab\u6309\u5f53\u524d\u89d2\u6807\u8bbe\u7f6e\u6279\u91cf\u751f\u6210\u5e26\u89d2\u6807\u56fe\u6807\uff0c\u751f\u6210\u540e\u81ea\u52a8\u9690\u85cf\u684c\u9762\u539f\u5206\u8eab\u56fe\u6807\u5b8c\u6210\u66ff\u6362\uff08\u4e0d\u7528\u5220\uff0c\u5220\u539f\u56fe\u6807\u4f1a\u5378\u8f7d\u5206\u8eab\uff09\u3002"

    const/16 v4, 0xd

    invoke-direct/range {v1 .. v6}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    .line 590
    const-string v0, "\u6279\u91cf\u66ff\u6362\u73b0\u6709\u56fe\u6807"

    invoke-direct {v1, v2, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->actionButton(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda41;

    invoke-direct {v2, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda41;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 591
    return-void
.end method

.method private badgeOptionRow(Landroid/widget/LinearLayout;Ljava/lang/String;[[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 16

    .line 796
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 797
    move-object/from16 v4, p2

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 798
    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 799
    iget v4, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 800
    const/4 v4, 0x4

    invoke-direct {v0, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    const/16 v6, 0xa

    invoke-direct {v0, v6}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v6

    invoke-direct {v0, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v7

    invoke-direct {v0, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v8

    invoke-virtual {v3, v5, v6, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 801
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 802
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 803
    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 804
    invoke-direct {v0, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v6

    const/4 v7, 0x2

    invoke-direct {v0, v7}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v8

    invoke-direct {v0, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v4

    const/4 v9, 0x6

    invoke-direct {v0, v9}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v9

    invoke-virtual {v3, v6, v8, v4, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 805
    array-length v4, v2

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v4, :cond_5

    aget-object v8, v2, v6

    .line 806
    aget-object v9, v8, v5

    .line 807
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 808
    const/4 v11, 0x1

    aget-object v12, v8, v11

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 809
    const/high16 v12, 0x41600000    # 14.0f

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 810
    const/16 v12, 0x11

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 811
    const/16 v12, 0xe

    invoke-direct {v0, v12}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v13

    const/4 v14, 0x7

    invoke-direct {v0, v14}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v15

    invoke-direct {v0, v12}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v14}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v14

    invoke-virtual {v10, v13, v15, v12, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 812
    move-object/from16 v12, p4

    invoke-virtual {v9, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    .line 813
    new-instance v14, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v14}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 814
    const/16 v15, 0x10

    invoke-direct {v0, v15}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v15

    int-to-float v15, v15

    invoke-virtual {v14, v15}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 815
    const/4 v15, -0x1

    if-eqz p6, :cond_0

    .line 816
    aget-object v8, v8, v7

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v14, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 817
    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 818
    if-eqz v13, :cond_4

    const/4 v8, 0x3

    invoke-direct {v0, v8}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v8

    iget v13, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    invoke-virtual {v14, v8, v13}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    sget-object v8, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v10, v8, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    goto :goto_3

    .line 820
    :cond_0
    if-eqz v13, :cond_1

    iget v8, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->accent:I

    goto :goto_1

    :cond_1
    iget v8, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->surface:I

    :goto_1
    invoke-virtual {v14, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 821
    if-nez v13, :cond_2

    invoke-direct {v0, v11}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v8

    iget v11, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->border:I

    invoke-virtual {v14, v8, v11}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 822
    :cond_2
    if-eqz v13, :cond_3

    goto :goto_2

    :cond_3
    iget v15, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    :goto_2
    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 824
    :cond_4
    :goto_3
    invoke-virtual {v10, v14}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 825
    new-instance v8, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda59;

    move-object/from16 v11, p5

    invoke-direct {v8, v0, v11, v9}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda59;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 830
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v8, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 832
    const/16 v9, 0x8

    invoke-direct {v0, v9}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 833
    invoke-virtual {v3, v10, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 805
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    .line 835
    :cond_5
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 836
    return-void
.end method

.method private batchPickApp()V
    .locals 7

    .line 1362
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 1363
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1364
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1365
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

    .line 1366
    iget v6, v5, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v6, v6, 0x1

    if-eqz v6, :cond_0

    goto :goto_0

    .line 1367
    :cond_0
    iget v6, v5, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit16 v6, v6, 0x80

    if-eqz v6, :cond_1

    goto :goto_0

    .line 1368
    :cond_1
    iget-object v6, v5, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v6}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v6

    if-nez v6, :cond_2

    goto :goto_0

    .line 1369
    :cond_2
    iget-object v6, v5, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1370
    iget-object v5, v5, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-direct {p0, v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1371
    goto :goto_0

    .line 1372
    :cond_3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1373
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

    .line 1374
    :cond_4
    new-instance v4, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda23;

    invoke-direct {v4, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda23;-><init>(Ljava/util/List;)V

    invoke-static {v0, v4}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1375
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [Ljava/lang/String;

    .line 1376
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

    .line 1377
    :cond_5
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1378
    const-string v3, "\u6279\u91cf\u521b\u5efa\uff1a\u9009\u62e9\u5e94\u7528"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda24;

    invoke-direct {v3, p0, v1, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda24;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;Ljava/util/List;)V

    .line 1379
    invoke-virtual {v2, v4, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1380
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1381
    return-void
.end method

.method private batchPickCount(Ljava/lang/String;)V
    .locals 5

    .line 1384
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

    .line 1387
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1388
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

    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda33;

    invoke-direct {v2, p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda33;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;)V

    .line 1389
    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1401
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1402
    return-void
.end method

.method private batchReplaceIcons()V
    .locals 5

    .line 678
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->allClones()Ljava/util/List;

    move-result-object v0

    .line 679
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 680
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v0

    const-string v1, "\u6682\u65e0\u5df2\u6709\u5206\u8eab\uff0c\u5148\u5237\u65b0\u6216\u521b\u5efa\u5206\u8eab"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 681
    return-void

    .line 683
    :cond_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 684
    const-string v2, "\u6279\u91cf\u66ff\u6362\u73b0\u6709\u56fe\u6807"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 685
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5c06\u4e3a\u5168\u90e8 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u4e2a\u5df2\u6709\u5206\u8eab\u6309\u5f53\u524d\u89d2\u6807\u8bbe\u7f6e\u751f\u6210\u5e26\u89d2\u6807\u56fe\u6807\uff08\u540c\u540d\u5feb\u6377\u65b9\u5f0f\u4f1a\u66f4\u65b0\uff0c\u4e0d\u91cd\u590d\u521b\u5efa\uff09\u3002\n\n\u751f\u6210\u5b8c\u6210\u540e\u4f1a\u81ea\u52a8\u6253\u5f00\u300c\u9690\u85cf\u684c\u9762\u539f\u5206\u8eab\u56fe\u6807\u300d\uff0c\u539f\u56fe\u6807\u4ece\u684c\u9762\u6d88\u5931\uff08\u5206\u8eab\u4fdd\u7559\uff0c\u4e0d\u8981\u624b\u52a8\u5220\u539f\u56fe\u6807\uff0c\u4f1a\u5378\u8f7d\u5206\u8eab\uff09\u3002"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda46;

    invoke-direct {v2, p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda46;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;)V

    .line 689
    const-string v0, "\u5f00\u59cb"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 690
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 691
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 692
    return-void
.end method

.method private batchReplaceInternal(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 714
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 715
    const/16 v0, 0x18

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x14

    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v0

    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    invoke-virtual {v1, v2, v4, v0, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 716
    iget v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->surface:I

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->panel(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 717
    new-instance v0, Landroid/widget/ProgressBar;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    .line 718
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 719
    iget v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    const/4 v5, 0x0

    const-string v2, "\u6b63\u5728\u751f\u6210\u5e26\u89d2\u6807\u56fe\u6807\u2026"

    const/16 v3, 0xf

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 720
    const/16 v3, 0xc

    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 721
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v5

    invoke-direct {v3, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 722
    invoke-virtual {v1, v4}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 723
    invoke-virtual {v1, v4}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 724
    invoke-virtual {v1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 725
    invoke-virtual {v1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    new-instance v5, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v5, v4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v3, v5}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 727
    :cond_0
    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 728
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda30;

    invoke-direct {v4, p0, p1, v2, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda30;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;Landroid/widget/TextView;Landroid/app/AlertDialog;)V

    invoke-direct {v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 763
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 764
    return-void
.end method

.method private batchReplaceWithPerm(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 695
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->shortcutPermAllowed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 696
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v0

    const-string v1, "\u9700\u8981\u5148\u5141\u8bb8\u300c\u684c\u9762\u5feb\u6377\u65b9\u5f0f\u300d\u6743\u9650\uff0c\u6388\u6743\u540e\u81ea\u52a8\u7ee7\u7eed"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 697
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 698
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->openShortcutPermSettings()V

    .line 699
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda54;

    invoke-direct {v1, p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda54;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 707
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 708
    return-void

    .line 710
    :cond_0
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->batchReplaceInternal(Ljava/util/List;)V

    .line 711
    return-void
.end method

.method private buildContent()Landroid/view/View;
    .locals 11

    .line 79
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

    .line 81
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

    .line 82
    if-eqz v1, :cond_2

    const-string v2, "#262626"

    goto :goto_2

    :cond_2
    const-string v2, "#FFFFFF"

    :goto_2
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->surface:I

    .line 83
    if-eqz v1, :cond_3

    const-string v2, "#F5F5F5"

    goto :goto_3

    :cond_3
    const-string v2, "#1A1A1A"

    :goto_3
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    .line 84
    if-eqz v1, :cond_4

    const-string v2, "#9A9A9A"

    goto :goto_4

    :cond_4
    const-string v2, "#8A8A8A"

    :goto_4
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    .line 85
    if-eqz v1, :cond_5

    const-string v2, "#5B9BFF"

    goto :goto_5

    :cond_5
    const-string v2, "#3482FF"

    :goto_5
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->accent:I

    .line 86
    if-eqz v1, :cond_6

    const-string v2, "#333333"

    goto :goto_6

    :cond_6
    const-string v2, "#EFEFEF"

    :goto_6
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->border:I

    .line 87
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v7

    .line 88
    iget v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->background:I

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 89
    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda12;

    invoke-direct {v2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda12;-><init>()V

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 94
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 95
    invoke-virtual {v2, v6}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 96
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v4

    iput-object v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    .line 97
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

    .line 98
    iget-object v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v8, -0x2

    const/4 v9, -0x1

    invoke-direct {v5, v9, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 99
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 100
    invoke-virtual {v7}, Landroid/widget/LinearLayout;->requestApplyInsets()V

    .line 101
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-eqz v2, :cond_8

    .line 102
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    if-eqz v1, :cond_7

    goto :goto_7

    .line 103
    :cond_7
    const/16 v3, 0x2010

    .line 102
    :goto_7
    invoke-virtual {v2, v3}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 105
    :cond_8
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    iget v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    const/4 v5, 0x1

    const-string v2, "\u5206\u8eab\u7ba1\u7406"

    const/16 v3, 0x1e

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    .line 106
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    iget v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    const/4 v5, 0x0

    const-string v2, "\u4e5d\u4e2a\u5206\u8eab\u69fd\u4f4d \u00b7 \u70b9\u69fd\u4f4d\u9009\u5e94\u7528\u521b\u5efa"

    const/16 v3, 0xe

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    .line 107
    const-string v1, "\u8fd0\u884c\u72b6\u6001"

    invoke-direct {p0, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->card(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 108
    iget v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    const-string v2, "\u6b63\u5728\u8bfb\u53d6\u5206\u8eab\u72b6\u6001\u2026\uff08\u9700\u8981\u7ed9\u672c\u5e94\u7528\u6388\u4e88 KernelSU \u8d85\u7ea7\u7528\u6237\u6743\u9650\uff09"

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->statusView:Landroid/widget/TextView;

    .line 110
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->statusView:Landroid/widget/TextView;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 111
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->refresh()V

    .line 112
    return-object v7
.end method

.method private card(Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 6

    .line 145
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 146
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

    .line 147
    iget v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->surface:I

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->panel(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 148
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v0, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 149
    invoke-direct {p0, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 150
    iget-object v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 151
    if-eqz p1, :cond_0

    iget v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    const/4 v5, 0x1

    const/16 v3, 0x12

    move-object v0, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    .line 152
    :cond_0
    return-object v1
.end method

.method private cardDialog(Landroid/widget/LinearLayout;)Landroid/app/AlertDialog;
    .locals 3

    .line 1204
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 1205
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1206
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1208
    :cond_0
    return-object p1
.end method

.method private cloneActions(Ljava/lang/String;I)V
    .locals 28

    .line 1005
    move-object/from16 v0, p0

    move/from16 v5, p2

    invoke-direct/range {p0 .. p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->isHiddenOne(Ljava/lang/String;I)Z

    move-result v6

    .line 1006
    const/4 v1, 0x2

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eqz v6, :cond_0

    .line 1007
    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "\u53d6\u6d88\u9690\u85cf\u539f\u56fe\u6807"

    aput-object v3, v2, v7

    const-string v3, "\u6062\u590d\u684c\u9762\u539f\u5206\u8eab\u56fe\u6807"

    aput-object v3, v2, v8

    goto :goto_0

    .line 1008
    :cond_0
    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "\u9690\u85cf\u539f\u56fe\u6807"

    aput-object v3, v2, v7

    const-string v3, "\u539f\u56fe\u6807\u4ece\u684c\u9762\u6d88\u5931\uff0c\u5206\u8eab\u4fdd\u7559"

    aput-object v3, v2, v8

    .line 1009
    :goto_0
    const-string v3, "\u6062\u590d\u53ef\u7528"

    const-string v4, "\u89e3\u51bb"

    const-string v10, "\u7981\u7528\u5e76\u5f3a\u505c\u8fd9\u4e2a\u5206\u8eab"

    const-string v11, "\u51bb\u7ed3"

    const/4 v12, 0x5

    const-string v13, "\u4fdd\u7559\u5206\u8eab\uff0c\u8d26\u53f7\u9700\u91cd\u65b0\u767b\u5f55"

    const-string v14, "\u6e05\u9664\u6570\u636e"

    const/4 v15, 0x4

    const-string v16, "\u4ece\u5907\u4efd\u8986\u76d6\u5f53\u524d\u6570\u636e"

    const-string v17, "\u6062\u590d\u6570\u636e"

    const/16 v18, 0x3

    const-string v19, "\u6253\u5305\u5206\u8eab\u6570\u636e\uff0c\u53ef\u52a0\u5bc6"

    const-string v20, "\u5907\u4efd\u6570\u636e"

    const-string v21, "\u684c\u9762\u663e\u793a\u540d\u79f0"

    const-string v22, "\u6539\u540d"

    const-string v23, "\u6253\u5f00\u8fd9\u4e2a\u5206\u8eab"

    const-string v24, "\u542f\u52a8"

    const/16 v25, 0x0

    const/16 v7, 0x3e7

    if-ne v5, v7, :cond_1

    .line 1010
    const/16 v26, 0x1

    const/16 v8, 0xa

    new-array v8, v8, [[Ljava/lang/String;

    const/16 v27, 0x6

    new-array v9, v1, [Ljava/lang/String;

    aput-object v24, v9, v25

    aput-object v23, v9, v26

    aput-object v9, v8, v25

    new-array v9, v1, [Ljava/lang/String;

    aput-object v22, v9, v25

    aput-object v21, v9, v26

    aput-object v9, v8, v26

    new-array v9, v1, [Ljava/lang/String;

    aput-object v20, v9, v25

    aput-object v19, v9, v26

    aput-object v9, v8, v1

    new-array v9, v1, [Ljava/lang/String;

    aput-object v17, v9, v25

    aput-object v16, v9, v26

    aput-object v9, v8, v18

    new-array v9, v1, [Ljava/lang/String;

    aput-object v14, v9, v25

    aput-object v13, v9, v26

    aput-object v9, v8, v15

    new-array v9, v1, [Ljava/lang/String;

    aput-object v11, v9, v25

    aput-object v10, v9, v26

    aput-object v9, v8, v12

    new-array v9, v1, [Ljava/lang/String;

    aput-object v4, v9, v25

    aput-object v3, v9, v26

    aput-object v9, v8, v27

    new-array v3, v1, [Ljava/lang/String;

    const-string v4, "\u6dfb\u52a0\u5230\u684c\u9762"

    aput-object v4, v3, v25

    const-string v4, "\u5408\u6210\u5e26\u89d2\u6807\u7684\u5feb\u6377\u65b9\u5f0f\u56fe\u6807"

    aput-object v4, v3, v26

    const/4 v4, 0x7

    aput-object v3, v8, v4

    const/16 v3, 0x8

    aput-object v2, v8, v3

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "\u66ff\u6362\u56fe\u6807"

    aput-object v2, v1, v25

    const-string v2, "\u751f\u6210\u5e26\u89d2\u6807\u56fe\u6807\u5e76\u9690\u85cf\u539f\u56fe\u6807"

    aput-object v2, v1, v26

    const/16 v2, 0x9

    aput-object v1, v8, v2

    goto :goto_1

    .line 1015
    :cond_1
    const/16 v26, 0x1

    const/16 v27, 0x6

    const/16 v8, 0xb

    new-array v8, v8, [[Ljava/lang/String;

    new-array v9, v1, [Ljava/lang/String;

    aput-object v24, v9, v25

    aput-object v23, v9, v26

    aput-object v9, v8, v25

    new-array v9, v1, [Ljava/lang/String;

    aput-object v22, v9, v25

    aput-object v21, v9, v26

    aput-object v9, v8, v26

    new-array v9, v1, [Ljava/lang/String;

    aput-object v20, v9, v25

    aput-object v19, v9, v26

    aput-object v9, v8, v1

    new-array v9, v1, [Ljava/lang/String;

    aput-object v17, v9, v25

    aput-object v16, v9, v26

    aput-object v9, v8, v18

    new-array v9, v1, [Ljava/lang/String;

    aput-object v14, v9, v25

    aput-object v13, v9, v26

    aput-object v9, v8, v15

    new-array v9, v1, [Ljava/lang/String;

    aput-object v11, v9, v25

    aput-object v10, v9, v26

    aput-object v9, v8, v12

    new-array v9, v1, [Ljava/lang/String;

    aput-object v4, v9, v25

    aput-object v3, v9, v26

    aput-object v9, v8, v27

    new-array v3, v1, [Ljava/lang/String;

    const-string v4, "\u6dfb\u52a0\u5230\u684c\u9762"

    aput-object v4, v3, v25

    const-string v4, "\u5408\u6210\u5e26\u89d2\u6807\u7684\u5feb\u6377\u65b9\u5f0f\u56fe\u6807"

    aput-object v4, v3, v26

    const/4 v4, 0x7

    aput-object v3, v8, v4

    const/16 v3, 0x8

    aput-object v2, v8, v3

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "\u66ff\u6362\u56fe\u6807"

    aput-object v3, v2, v25

    const-string v3, "\u751f\u6210\u5e26\u89d2\u6807\u56fe\u6807\u5e76\u9690\u85cf\u539f\u56fe\u6807"

    aput-object v3, v2, v26

    const/16 v3, 0x9

    aput-object v2, v8, v3

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "\u5220\u9664\u5206\u8eab"

    aput-object v2, v1, v25

    const-string v2, "\u6e05\u9664\u8be5\u5206\u8eab\u5168\u90e8\u6570\u636e"

    aput-object v2, v1, v26

    const/16 v2, 0xa

    aput-object v1, v8, v2

    .line 1021
    :goto_1
    invoke-direct/range {p0 .. p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v5}, Lio/github/cherwing/mixspacepp/CloneSlots;->description(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u00b7 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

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

    invoke-direct {v0, v1, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dialogBox(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 1023
    invoke-direct {v0, v9}, Lio/github/cherwing/mixspacepp/ManagementActivity;->cardDialog(Landroid/widget/LinearLayout;)Landroid/app/AlertDialog;

    move-result-object v2

    .line 1024
    const/4 v3, 0x0

    :goto_2
    array-length v1, v8

    if-ge v3, v1, :cond_5

    .line 1025
    nop

    .line 1026
    if-lez v3, :cond_2

    invoke-direct {v0, v9}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dialogDivider(Landroid/widget/LinearLayout;)V

    .line 1027
    :cond_2
    array-length v1, v8

    add-int/lit8 v1, v1, -0x1

    if-ne v3, v1, :cond_3

    if-eq v5, v7, :cond_3

    const/4 v1, 0x1

    goto :goto_3

    :cond_3
    const/4 v1, 0x0

    .line 1028
    :goto_3
    aget-object v10, v8, v3

    aget-object v10, v10, v25

    aget-object v11, v8, v3

    aget-object v11, v11, v26

    .line 1029
    if-eqz v1, :cond_4

    const/16 v1, 0x41

    const/16 v12, 0x37

    const/16 v13, 0xbe

    invoke-static {v13, v1, v12}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    goto :goto_4

    :cond_4
    iget v1, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    :goto_4
    move v12, v1

    new-instance v0, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda43;

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v6}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda43;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/app/AlertDialog;ILjava/lang/String;IZ)V

    .line 1028
    move-object v13, v2

    move v14, v3

    move-object v5, v0

    move-object v1, v9

    move-object v2, v10

    move-object v3, v11

    move v4, v12

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dialogMenuRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 1024
    add-int/lit8 v3, v14, 0x1

    move-object/from16 v4, p1

    move/from16 v5, p2

    move-object v2, v13

    goto :goto_2

    .line 1049
    :cond_5
    move-object v13, v2

    move-object v1, v9

    invoke-direct {v0, v1, v13}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dialogCancelRow(Landroid/widget/LinearLayout;Landroid/app/AlertDialog;)V

    .line 1050
    invoke-virtual {v13}, Landroid/app/AlertDialog;->show()V

    .line 1051
    return-void
.end method

.method private column()Landroid/widget/LinearLayout;
    .locals 2

    .line 118
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 119
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 120
    return-object v0
.end method

.method private confirmClear(Ljava/lang/String;I)V
    .locals 5

    .line 1193
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1194
    const-string v1, "\u6e05\u9664\u6570\u636e"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1195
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

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda25;

    invoke-direct {v1, p0, p2, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda25;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;ILjava/lang/String;)V

    .line 1197
    const-string p1, "\u6e05\u9664"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1199
    const-string p2, "\u53d6\u6d88"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1200
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1201
    return-void
.end method

.method private confirmDelete(Ljava/lang/String;I)V
    .locals 5

    .line 1291
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1292
    const-string v1, "\u786e\u8ba4\u5220\u9664\u5206\u8eab"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1293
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

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda56;

    invoke-direct {v1, p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda56;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I)V

    .line 1295
    const-string p1, "\u5220\u9664"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1297
    const-string p2, "\u53d6\u6d88"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1298
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1299
    return-void
.end method

.method private confirmRemoveSpace(I)V
    .locals 4

    .line 1280
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1281
    const-string v1, "\u5220\u9664\u6574\u4e2a\u69fd\u4f4d"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1282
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

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda31;

    invoke-direct {v1, p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda31;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;I)V

    .line 1284
    invoke-virtual {v0, v3, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1286
    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1287
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1288
    return-void
.end method

.method private confirmRestore(Ljava/lang/String;ILjava/lang/String;)V
    .locals 7

    .line 1145
    const-string v0, ".enc"

    invoke-virtual {p3, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1146
    new-instance v6, Landroid/widget/EditText;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v0

    invoke-direct {v6, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1147
    const-string v0, "\u5907\u4efd\u5bc6\u7801"

    invoke-virtual {v6, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1148
    const/16 v0, 0x81

    invoke-virtual {v6, v0}, Landroid/widget/EditText;->setInputType(I)V

    .line 1150
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1151
    const-string v1, "\u52a0\u5bc6\u5907\u4efd"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1152
    invoke-virtual {v0, v6}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda35;

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    invoke-direct/range {v1 .. v6}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda35;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;ILjava/lang/String;Landroid/widget/EditText;)V

    .line 1153
    const-string p1, "\u6062\u590d"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1155
    const-string p2, "\u53d6\u6d88"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1156
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1157
    return-void

    .line 1159
    :cond_0
    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    const-string p1, ""

    invoke-direct {p0, v3, v4, v5, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->doRestore(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 1160
    return-void
.end method

.method private ctx()Landroid/app/Activity;
    .locals 1

    .line 64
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

    .line 1212
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1213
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

    .line 1214
    iget v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->surface:I

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->panel(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1215
    iget v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    const/4 v5, 0x1

    const/16 v3, 0x12

    move-object v0, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    .line 1216
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 1217
    iget v4, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    const/4 v5, 0x0

    const/16 v3, 0xd

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 1218
    const/4 p2, 0x6

    invoke-direct {p0, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result p2

    const/4 v3, 0x0

    invoke-virtual {p1, v3, v2, v3, p2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1220
    :cond_0
    return-object v1
.end method

.method private dialogCancelRow(Landroid/widget/LinearLayout;Landroid/app/AlertDialog;)V
    .locals 5

    .line 871
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dialogDivider(Landroid/widget/LinearLayout;)V

    .line 872
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 873
    const-string v1, "\u53d6\u6d88"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 874
    const/high16 v1, 0x41700000    # 15.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 875
    iget v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 876
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 877
    const/4 v1, 0x4

    invoke-direct {p0, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v2

    const/16 v3, 0xd

    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v1

    const/16 v4, 0xa

    invoke-direct {p0, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 878
    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda17;

    invoke-direct {v1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda17;-><init>(Landroid/app/AlertDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 879
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p2, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 880
    return-void
.end method

.method private dialogDivider(Landroid/widget/LinearLayout;)V
    .locals 4

    .line 841
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 842
    iget v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->border:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 843
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x1

    invoke-direct {p0, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 844
    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 845
    invoke-direct {p0, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 846
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 847
    return-void
.end method

.method private dialogMenuRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;)V
    .locals 5

    .line 851
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 852
    const/4 v1, 0x4

    invoke-direct {p0, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v2

    const/16 v3, 0xb

    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 853
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 854
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 855
    const/high16 p2, 0x41800000    # 16.0f

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 856
    invoke-virtual {v1, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 857
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 858
    if-eqz p3, :cond_0

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_0

    .line 859
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 860
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 861
    const/high16 p3, 0x41400000    # 12.0f

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 862
    iget p3, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 863
    const/4 p3, 0x2

    invoke-direct {p0, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result p3

    const/4 p4, 0x0

    invoke-virtual {p2, p4, p3, p4, p4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 864
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 866
    :cond_0
    invoke-virtual {v0, p5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 867
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 p4, -0x2

    invoke-direct {p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 868
    return-void
.end method

.method private doBackup(Ljava/lang/String;ILjava/lang/String;)V
    .locals 3

    .line 1111
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->backupDir()Ljava/lang/String;

    move-result-object v0

    .line 1119
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1121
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

    .line 1123
    const-string p2, "\u6b63\u5728\u5907\u4efd\u6570\u636e\u2026"

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->operate(Ljava/lang/String;Ljava/lang/String;)V

    .line 1124
    return-void
.end method

.method private doRestore(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 1163
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1164
    const-string v1, "\u6062\u590d\u6570\u636e"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1165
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

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda57;

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-object v6, p3

    move-object v5, p4

    invoke-direct/range {v1 .. v6}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda57;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 1167
    const-string p1, "\u6062\u590d"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1188
    const-string p2, "\u53d6\u6d88"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1189
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1190
    return-void
.end method

.method private dp(I)I
    .locals 1

    .line 115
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

    .line 312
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

    .line 313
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

    .line 314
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

    .line 315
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

    .line 1453
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object v4, v0, v3

    .line 1454
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 1455
    const-string v5, "Exception: "

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    .line 1456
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

    .line 1457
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

    .line 1453
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1457
    :cond_2
    :goto_1
    return-object v4

    .line 1459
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

.method private isHiddenOne(Ljava/lang/String;I)Z
    .locals 7

    .line 616
    const-string v0, "mixspacepp"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 617
    const-string v2, "hide_icons"

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 618
    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v0, v3

    .line 619
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "@"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 p1, 0x1

    return p1

    .line 618
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 620
    :cond_1
    return v1
.end method

.method private isUserApp(Ljava/lang/String;)Z
    .locals 3

    .line 192
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    .line 193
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

    .line 195
    :catch_0
    move-exception p1

    .line 196
    return v0
.end method

.method private label(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 320
    :try_start_0
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 321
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

    .line 322
    :catch_0
    move-exception v0

    return-object p1
.end method

.method private synthetic lambda$addShortcut$50(Ljava/lang/String;I)V
    .locals 0

    .line 1344
    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->addShortcutInternal(Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic lambda$addShortcut$51(Ljava/lang/String;I)V
    .locals 3

    .line 1341
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x2d

    if-ge v0, v1, :cond_1

    .line 1342
    const-wide/16 v1, 0x7d0

    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1343
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->shortcutPermAllowed()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1344
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->main:Landroid/os/Handler;

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda55;

    invoke-direct {v1, p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda55;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1345
    return-void

    .line 1341
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1342
    :catch_0
    move-exception p1

    return-void

    .line 1348
    :cond_1
    return-void
.end method

.method private synthetic lambda$allClones$22(Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    .line 671
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private synthetic lambda$backupData$39(Ljava/lang/String;ILandroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1105
    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->doBackup(Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$backupDirDialog$38(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1084
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1085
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

    .line 1086
    :cond_0
    const-string p2, "mixspacepp"

    const/4 p3, 0x0

    invoke-virtual {p0, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    .line 1087
    const-string p3, "backup_dir"

    invoke-interface {p2, p3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1088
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

    .line 1089
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->render()V

    .line 1090
    return-void
.end method

.method private synthetic lambda$backupManager$55([Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    .line 1425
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

.method private synthetic lambda$backupManager$56([Ljava/lang/String;[Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1422
    new-instance p3, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v0

    invoke-direct {p3, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1423
    const-string v0, "\u5220\u9664\u5907\u4efd"

    invoke-virtual {p3, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    aget-object p1, p1, p4

    .line 1424
    invoke-virtual {p3, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p3, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda58;

    invoke-direct {p3, p0, p2, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda58;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;[Ljava/lang/String;I)V

    .line 1425
    const-string p2, "\u5220\u9664"

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1427
    const-string p2, "\u53d6\u6d88"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1422
    return-void
.end method

.method private synthetic lambda$backupManager$57(Ljava/lang/String;I)V
    .locals 8

    .line 1407
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    const/4 v0, 0x1

    if-eqz p2, :cond_0

    .line 1408
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object p1

    const-string p2, "\u6682\u65e0\u5907\u4efd"

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1409
    return-void

    .line 1411
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\n"

    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1412
    array-length p2, p1

    new-array p2, p2, [Ljava/lang/String;

    .line 1413
    array-length v1, p1

    new-array v1, v1, [Ljava/lang/String;

    .line 1414
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    array-length v4, p1

    if-ge v3, v4, :cond_3

    .line 1415
    aget-object v4, p1, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    const-string v5, " "

    const/4 v6, 0x2

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    .line 1416
    array-length v5, v4

    if-le v5, v0, :cond_1

    aget-object v5, v4, v0

    goto :goto_1

    :cond_1
    aget-object v5, v4, v2

    :goto_1
    aput-object v5, v1, v3

    .line 1417
    aget-object v5, v1, v3

    aget-object v6, v1, v3

    const/16 v7, 0x2f

    invoke-virtual {v6, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v6

    add-int/2addr v6, v0

    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 1418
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

    .line 1414
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1420
    :cond_3
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1421
    const-string v0, "\u5907\u4efd\u7ba1\u7406\uff08\u70b9\u6309\u5220\u9664\uff09"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda32;

    invoke-direct {v0, p0, p2, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda32;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 1422
    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1428
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1429
    return-void
.end method

.method private synthetic lambda$badgeCard$15(Landroid/content/SharedPreferences;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 503
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "badge_enabled"

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 504
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->render()V

    .line 505
    return-void
.end method

.method private synthetic lambda$badgeCard$16(Landroid/widget/EditText;ZLandroid/content/SharedPreferences;Landroid/widget/ImageView;Landroid/view/View;)V
    .locals 2

    .line 535
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p5

    .line 536
    if-eqz p2, :cond_0

    const/4 p2, 0x6

    goto :goto_0

    :cond_0
    const/4 p2, 0x2

    .line 537
    :goto_0
    invoke-virtual {p5}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-le v0, p2, :cond_1

    invoke-virtual {p5, v1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p5

    .line 538
    :cond_1
    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string p3, "badge_text"

    invoke-interface {p2, p3, p5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 539
    invoke-virtual {p1, p5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 540
    invoke-virtual {p5}, Ljava/lang/String;->length()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setSelection(I)V

    .line 544
    :try_start_0
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object p1

    .line 545
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getPackageName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 544
    const/16 p3, 0x3e6

    invoke-static {p1, p2, p3}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->composeIcon(Landroid/content/Context;Landroid/graphics/drawable/Drawable;I)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {p4, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 546
    :catch_0
    move-exception p1

    :goto_1
    nop

    .line 547
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object p1

    const-string p2, "\u89d2\u6807\u6587\u5b57\u5df2\u4fdd\u5b58\uff0c\u91cd\u65b0\u6dfb\u52a0\u5feb\u6377\u65b9\u5f0f\u751f\u6548"

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 548
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 549
    return-void
.end method

.method private synthetic lambda$badgeCard$17(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 580
    invoke-direct {p0, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->setHideOriginal(Z)V

    .line 581
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object p1

    if-eqz p2, :cond_0

    .line 582
    const-string p2, "\u5df2\u9690\u85cf\u684c\u9762\u539f\u5206\u8eab\u56fe\u6807\uff0c\u684c\u9762\u5237\u65b0\u4e2d"

    goto :goto_0

    .line 583
    :cond_0
    const-string p2, "\u5df2\u6062\u590d\u684c\u9762\u539f\u5206\u8eab\u56fe\u6807\uff0c\u684c\u9762\u5237\u65b0\u4e2d"

    :goto_0
    nop

    .line 581
    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 583
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 584
    return-void
.end method

.method private synthetic lambda$badgeCard$18(Landroid/view/View;)V
    .locals 0

    .line 590
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->batchReplaceIcons()V

    return-void
.end method

.method private synthetic lambda$badgeOptionRow$30(Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .locals 1

    .line 826
    const-string p3, "mixspacepp"

    const/4 v0, 0x0

    invoke-virtual {p0, p3, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p3

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    .line 827
    invoke-interface {p3, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 828
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->render()V

    .line 829
    return-void
.end method

.method static synthetic lambda$batchPickApp$52(Ljava/util/List;Ljava/lang/Integer;Ljava/lang/Integer;)I
    .locals 0

    .line 1374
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

.method private synthetic lambda$batchPickApp$53(Ljava/util/List;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1379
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

.method private synthetic lambda$batchPickCount$54(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 5

    .line 1390
    const/4 p2, 0x1

    add-int/2addr p3, p2

    const/16 v0, 0x3e7

    rsub-int p3, p3, 0x3e7

    .line 1391
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1392
    nop

    :goto_0
    if-lt v0, p3, :cond_1

    .line 1393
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

    .line 1394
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

    .line 1392
    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 1395
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-nez p1, :cond_2

    .line 1396
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object p1

    const-string p3, "\u8fd9\u4e9b\u5206\u8eab\u5df2\u5168\u90e8\u5b58\u5728"

    invoke-static {p1, p3, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1397
    return-void

    .line 1399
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

    .line 1400
    return-void
.end method

.method private synthetic lambda$batchReplaceIcons$23(Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 689
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->batchReplaceWithPerm(Ljava/util/List;)V

    return-void
.end method

.method private synthetic lambda$batchReplaceInternal$26(Landroid/widget/TextView;ILjava/util/List;Ljava/lang/String;I)V
    .locals 2

    .line 734
    nop

    .line 735
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    invoke-direct {p0, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    .line 736
    invoke-static {p5}, Lio/github/cherwing/mixspacepp/CloneSlots;->description(I)Ljava/lang/String;

    move-result-object p5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6b63\u5728\u751f\u6210\u5e26\u89d2\u6807\u56fe\u6807\uff1a\u7b2c "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " / "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " \u4e2a\n"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " \u00b7 "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 734
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private synthetic lambda$batchReplaceInternal$27([ZLjava/lang/String;ILjava/util/concurrent/CountDownLatch;)V
    .locals 1

    .line 742
    const/4 v0, 0x0

    invoke-direct {p0, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->pinShortcut(Ljava/lang/String;I)Z

    move-result p2

    aput-boolean p2, p1, v0

    .line 743
    invoke-virtual {p4}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 744
    return-void
.end method

.method private synthetic lambda$batchReplaceInternal$28(Landroid/app/AlertDialog;II)V
    .locals 2

    .line 751
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 752
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->setHideOriginal(Z)V

    .line 753
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->render()V

    .line 754
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 755
    const-string v0, "\u6279\u91cf\u66ff\u6362\u5b8c\u6210"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 757
    if-lez p3, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\uff0c"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " \u4e2a\u5931\u8d25"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    goto :goto_0

    :cond_0
    const-string p3, ""

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u751f\u6210 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " \u4e2a\u5e26\u89d2\u6807\u56fe\u6807"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "\u3002\n\n\u5df2\u81ea\u52a8\u9690\u85cf\u684c\u9762\u539f\u5206\u8eab\u56fe\u6807\uff0c\u684c\u9762\u5237\u65b0\u540e\u53ea\u4fdd\u7559\u5e26\u89d2\u6807\u56fe\u6807\uff1b\u60f3\u6062\u590d\u5728\u89d2\u6807\u8bbe\u7f6e\u91cc\u5173\u6389\u5f00\u5173\u3002"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 756
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 760
    const-string p2, "\u77e5\u9053\u4e86"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 761
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 762
    return-void
.end method

.method private synthetic lambda$batchReplaceInternal$29(Ljava/util/List;Landroid/widget/TextView;Landroid/app/AlertDialog;)V
    .locals 12

    .line 729
    nop

    .line 730
    const/4 v7, 0x0

    const/4 v0, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 731
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/Object;

    aget-object v2, v2, v7

    move-object v3, v2

    check-cast v3, Ljava/lang/String;

    .line 732
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/Object;

    const/4 v10, 0x1

    aget-object v2, v2, v10

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 733
    add-int/lit8 v0, v0, 0x1

    .line 734
    iget-object v11, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->main:Landroid/os/Handler;

    move-object v5, v3

    move v3, v0

    new-instance v0, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda19;

    move-object v1, p0

    move-object v4, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v6}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda19;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/widget/TextView;ILjava/util/List;Ljava/lang/String;I)V

    move v4, v6

    move v6, v3

    invoke-virtual {v11, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 738
    new-array v2, v10, [Z

    .line 739
    move-object v3, v5

    new-instance v5, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v5, v10}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 741
    iget-object v10, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->main:Landroid/os/Handler;

    new-instance v0, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda20;

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda20;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;[ZLjava/lang/String;ILjava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v10, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 745
    :try_start_0
    invoke-virtual {v5}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1

    .line 746
    aget-boolean v0, v2, v7

    if-eqz v0, :cond_0

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v8, v8, 0x1

    .line 747
    :goto_1
    const-wide/16 v2, 0x2bc

    :try_start_1
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 730
    move v0, v6

    goto :goto_0

    .line 747
    :catch_0
    move-exception v0

    goto :goto_2

    .line 745
    :catch_1
    move-exception v0

    .line 749
    :cond_1
    :goto_2
    nop

    .line 750
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->main:Landroid/os/Handler;

    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda21;

    invoke-direct {v2, p0, p3, v9, v8}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda21;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/app/AlertDialog;II)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 763
    return-void
.end method

.method private synthetic lambda$batchReplaceWithPerm$24(Ljava/util/List;)V
    .locals 0

    .line 703
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->batchReplaceInternal(Ljava/util/List;)V

    return-void
.end method

.method private synthetic lambda$batchReplaceWithPerm$25(Ljava/util/List;)V
    .locals 3

    .line 700
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x2d

    if-ge v0, v1, :cond_1

    .line 701
    const-wide/16 v1, 0x7d0

    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 702
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->shortcutPermAllowed()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 703
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->main:Landroid/os/Handler;

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda13;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 704
    return-void

    .line 700
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 701
    :catch_0
    move-exception p1

    return-void

    .line 707
    :cond_1
    return-void
.end method

.method static synthetic lambda$buildContent$0(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 4

    .line 90
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v1

    .line 91
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result v2

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v3

    .line 90
    invoke-virtual {p0, v0, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 92
    invoke-virtual {p1}, Landroid/view/WindowInsets;->consumeSystemWindowInsets()Landroid/view/WindowInsets;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$cloneActions$36(Landroid/app/AlertDialog;ILjava/lang/String;IZLandroid/view/View;)V
    .locals 0

    .line 1030
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 1031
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

    goto/16 :goto_1

    .line 1032
    :cond_0
    const/4 p6, 0x1

    if-ne p2, p6, :cond_1

    invoke-direct {p0, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->renameDialog(Ljava/lang/String;I)V

    goto/16 :goto_1

    .line 1033
    :cond_1
    const/4 p6, 0x2

    if-ne p2, p6, :cond_2

    invoke-direct {p0, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->backupData(Ljava/lang/String;I)V

    goto/16 :goto_1

    .line 1034
    :cond_2
    const/4 p6, 0x3

    if-ne p2, p6, :cond_3

    invoke-direct {p0, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->restorePicker(Ljava/lang/String;I)V

    goto/16 :goto_1

    .line 1035
    :cond_3
    const/4 p6, 0x4

    if-ne p2, p6, :cond_4

    invoke-direct {p0, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->confirmClear(Ljava/lang/String;I)V

    goto/16 :goto_1

    .line 1036
    :cond_4
    const/4 p6, 0x5

    if-ne p2, p6, :cond_5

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

    goto :goto_1

    .line 1038
    :cond_5
    const/4 p6, 0x6

    if-ne p2, p6, :cond_6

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

    goto :goto_1

    .line 1039
    :cond_6
    const/4 p1, 0x7

    if-ne p2, p1, :cond_7

    invoke-direct {p0, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->addShortcut(Ljava/lang/String;I)V

    goto :goto_1

    .line 1040
    :cond_7
    const/16 p1, 0x8

    if-ne p2, p1, :cond_9

    .line 1041
    xor-int/lit8 p1, p5, 0x1

    invoke-direct {p0, p3, p4, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->setHideOne(Ljava/lang/String;IZ)V

    .line 1042
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object p1

    if-eqz p5, :cond_8

    const-string p2, "\u5df2\u6062\u590d\u539f\u56fe\u6807\uff0c\u684c\u9762\u5237\u65b0\u4e2d"

    goto :goto_0

    .line 1043
    :cond_8
    const-string p2, "\u5df2\u9690\u85cf\u539f\u56fe\u6807\uff0c\u684c\u9762\u5237\u65b0\u4e2d"

    :goto_0
    nop

    .line 1042
    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 1043
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 1045
    :cond_9
    const/16 p1, 0x9

    if-ne p2, p1, :cond_a

    invoke-direct {p0, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->replaceOneIcon(Ljava/lang/String;I)V

    goto :goto_1

    .line 1046
    :cond_a
    invoke-direct {p0, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->confirmDelete(Ljava/lang/String;I)V

    .line 1047
    :goto_1
    return-void
.end method

.method private synthetic lambda$confirmClear$44(ILjava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1197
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

.method private synthetic lambda$confirmDelete$49(Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    .line 1295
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

.method private synthetic lambda$confirmRemoveSpace$48(ILandroid/content/DialogInterface;I)V
    .locals 0

    .line 1284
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

.method private synthetic lambda$confirmRestore$42(Ljava/lang/String;ILjava/lang/String;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1154
    invoke-virtual {p4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-direct {p0, p1, p2, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->doRestore(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$dialogCancelRow$31(Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 878
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method

.method private synthetic lambda$doRestore$43(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 3

    .line 1169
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

    .line 1170
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 1171
    mul-int p5, p5, p2

    add-int/2addr p5, p6

    .line 1172
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p6

    if-eqz p6, :cond_0

    move-object p6, p4

    goto :goto_1

    :cond_0
    const-string p6, "/data/local/tmp/miapp-restore.tar.gz"

    .line 1173
    :goto_1
    nop

    .line 1175
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_1

    goto :goto_2

    .line 1178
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

    .line 1186
    const-string p2, "\u6b63\u5728\u6062\u590d\u6570\u636e\u2026"

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->operate(Ljava/lang/String;Ljava/lang/String;)V

    .line 1187
    return-void
.end method

.method private synthetic lambda$operate$59(Landroid/app/AlertDialog;Ljava/lang/String;I)V
    .locals 2

    .line 1482
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->busy:Z

    .line 1483
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 1484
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

    .line 1485
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1486
    iget-object p1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->statusView:Landroid/widget/TextView;

    if-nez p3, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->friendlyError(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_1
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1487
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->refresh()V

    .line 1488
    return-void
.end method

.method static synthetic lambda$parseRefresh$3(Ljava/lang/Integer;)Ljava/util/Set;
    .locals 0

    .line 230
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$parseRefresh$4(Ljava/lang/Integer;)Ljava/util/Set;
    .locals 0

    .line 237
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    return-object p0
.end method

.method private synthetic lambda$pickApp$32(Landroid/content/pm/ApplicationInfo;Landroid/content/pm/ApplicationInfo;)I
    .locals 0

    .line 894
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

.method static synthetic lambda$pickApp$33(Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 967
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method

.method private synthetic lambda$pickApp$34(Ljava/lang/StringBuilder;Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    .line 996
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

.method private synthetic lambda$pickApp$35(Ljava/util/List;Landroid/app/AlertDialog;ILandroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 2

    .line 982
    invoke-interface {p1, p6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/pm/ApplicationInfo;

    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 983
    invoke-virtual {p2}, Landroid/app/AlertDialog;->dismiss()V

    .line 984
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 985
    const/16 p4, 0x3e7

    :goto_0
    if-le p4, p3, :cond_1

    .line 986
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

    .line 987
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

    .line 985
    :cond_0
    add-int/lit8 p4, p4, -0x1

    goto :goto_0

    .line 988
    :cond_1
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->length()I

    move-result p4

    if-lez p4, :cond_2

    const/4 p4, 0x1

    goto :goto_1

    :cond_2
    const/4 p4, 0x0

    .line 989
    :goto_1
    new-instance p5, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object p6

    invoke-direct {p5, p6}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 990
    const-string p6, "\u786e\u8ba4\u521b\u5efa"

    invoke-virtual {p5, p6}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p5

    .line 991
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p6

    invoke-static {p3}, Lio/github/cherwing/mixspacepp/CloneSlots;->description(I)Ljava/lang/String;

    move-result-object p7

    .line 993
    const-string p8, ""

    if-eqz p4, :cond_3

    const-string p4, "\n\n\u5206\u8eab\u9700\u6309\u987a\u5e8f\u521b\u5efa\uff0c\u5c06\u81ea\u52a8\u8865\u5efa\u4e2d\u95f4\u69fd\u4f4d\uff0c\u518d\u521b\u5efa\u76ee\u6807\u69fd\u4f4d\u3002"

    goto :goto_2

    :cond_3
    move-object p4, p8

    .line 994
    :goto_2
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaces:Ljava/util/Set;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_3

    .line 995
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

    .line 991
    invoke-virtual {p5, p4}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p4

    new-instance p5, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda44;

    invoke-direct {p5, p0, p2, p1, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda44;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/StringBuilder;Ljava/lang/String;I)V

    .line 996
    const-string p1, "\u521b\u5efa"

    invoke-virtual {p4, p1, p5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 998
    const-string p2, "\u53d6\u6d88"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 999
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1000
    return-void
.end method

.method private synthetic lambda$precreatePool$58(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1438
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1439
    const/16 p2, 0x3e6

    :goto_0
    const/16 v0, 0x3df

    if-lt p2, v0, :cond_1

    .line 1440
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaces:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1441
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

    .line 1439
    :cond_0
    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    .line 1442
    :cond_1
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p2

    if-nez p2, :cond_2

    .line 1443
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object p1

    const-string p2, "\u5168\u90e8\u69fd\u4f4d\u5df2\u521b\u5efa"

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1444
    return-void

    .line 1446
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

    .line 1447
    return-void
.end method

.method private synthetic lambda$refresh$5(Ljava/lang/String;I)V
    .locals 11

    .line 274
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->busy:Z

    .line 275
    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda50;

    invoke-direct {v1, p0}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda50;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    invoke-static {p1, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->parseRefresh(Ljava/lang/String;Ljava/util/function/Predicate;)Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;

    move-result-object v1

    .line 276
    iget-object v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    iget-object v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    iget-object v3, v1, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->slotApps:Ljava/util/Map;

    invoke-interface {v2, v3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 277
    iget-object v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaces:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    iget-object v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaces:Ljava/util/Set;

    iget-object v3, v1, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->spaces:Ljava/util/Set;

    invoke-interface {v2, v3}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 278
    iget-object v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaceNames:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 279
    const-string v2, "\n"

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_2

    aget-object v6, v3, v5

    .line 280
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 282
    const-string v7, "UserInfo{"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 284
    const/16 v7, 0x3a

    :try_start_0
    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    .line 285
    const/16 v9, 0x9

    invoke-virtual {v6, v9, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    .line 286
    invoke-virtual {v6, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v7

    .line 287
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

    .line 288
    :catch_0
    move-exception v6

    :cond_0
    :goto_1
    nop

    .line 279
    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 291
    :cond_2
    iget-object v3, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotSizes:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->clear()V

    .line 292
    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    :goto_2
    if-ge v0, v3, :cond_4

    aget-object v4, v2, v0

    .line 293
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 294
    const-string v5, "size."

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 295
    const/16 v5, 0x3d

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 296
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

    .line 297
    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    .line 296
    invoke-interface {v6, v7, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    .line 298
    :catch_1
    move-exception v4

    :goto_3
    nop

    .line 292
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 301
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

    .line 302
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

    .line 305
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

    .line 307
    :goto_5
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->render()V

    .line 308
    return-void
.end method

.method private synthetic lambda$renameDialog$37(Landroid/widget/EditText;Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 1

    .line 1061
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

    .line 1062
    nop

    .line 1063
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

    .line 1062
    const-string p2, "\u6b63\u5728\u6539\u540d\u2026"

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->operate(Ljava/lang/String;Ljava/lang/String;)V

    .line 1064
    return-void
.end method

.method private synthetic lambda$renameSpaceDialog$47(Landroid/widget/EditText;Landroid/app/AlertDialog;ILandroid/view/View;)V
    .locals 1

    .line 1268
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

    .line 1269
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p4

    if-eqz p4, :cond_0

    return-void

    .line 1270
    :cond_0
    invoke-virtual {p2}, Landroid/app/AlertDialog;->dismiss()V

    .line 1271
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

    .line 1274
    return-void
.end method

.method private synthetic lambda$render$10(Landroid/view/View;)V
    .locals 0

    .line 448
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->batchPickApp()V

    return-void
.end method

.method private synthetic lambda$render$11(Landroid/view/View;)V
    .locals 0

    .line 449
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->backupManager()V

    return-void
.end method

.method private synthetic lambda$render$12(Landroid/view/View;)V
    .locals 0

    .line 450
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->precreatePool()V

    return-void
.end method

.method private synthetic lambda$render$13(Landroid/view/View;)V
    .locals 0

    .line 452
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->backupDirDialog()V

    return-void
.end method

.method private synthetic lambda$render$14(Landroid/view/View;)V
    .locals 0

    .line 453
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->refresh()V

    return-void
.end method

.method private synthetic lambda$render$6(ILandroid/view/View;)V
    .locals 0

    .line 358
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->pickApp(I)V

    return-void
.end method

.method private synthetic lambda$render$7(ILandroid/view/View;)Z
    .locals 0

    .line 360
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotActions(I)V

    const/4 p1, 0x1

    return p1
.end method

.method private synthetic lambda$render$8(Ljava/lang/String;ILandroid/view/View;)V
    .locals 0

    .line 442
    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->confirmDelete(Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic lambda$render$9(Ljava/lang/String;ILandroid/view/View;)V
    .locals 0

    .line 445
    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->cloneActions(Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic lambda$replaceOneIcon$20(Ljava/lang/String;I)V
    .locals 0

    .line 644
    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->replaceOneInternal(Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic lambda$replaceOneIcon$21(Ljava/lang/String;I)V
    .locals 3

    .line 641
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x2d

    if-ge v0, v1, :cond_1

    .line 642
    const-wide/16 v1, 0x7d0

    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 643
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->shortcutPermAllowed()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 644
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->main:Landroid/os/Handler;

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda47;

    invoke-direct {v1, p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda47;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 645
    return-void

    .line 641
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 642
    :catch_0
    move-exception p1

    return-void

    .line 648
    :cond_1
    return-void
.end method

.method private synthetic lambda$restorePicker$40(Ljava/lang/String;I[Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1139
    aget-object p3, p3, p5

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->confirmRestore(Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$restorePicker$41(Ljava/lang/String;ILjava/lang/String;I)V
    .locals 5

    .line 1129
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

    .line 1130
    :goto_0
    array-length p4, p3

    const/4 v1, 0x1

    if-nez p4, :cond_1

    .line 1131
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object p1

    const-string p2, "\u6ca1\u6709\u8fd9\u4e2a\u5206\u8eab\u7684\u5907\u4efd"

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1132
    return-void

    .line 1134
    :cond_1
    array-length p4, p3

    new-array p4, p4, [Ljava/lang/String;

    .line 1135
    nop

    :goto_1
    array-length v2, p3

    if-ge v0, v2, :cond_2

    .line 1136
    aget-object v2, p3, v0

    aget-object v3, p3, v0

    const/16 v4, 0x2f

    invoke-virtual {v3, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    add-int/2addr v3, v1

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, p4, v0

    .line 1135
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1137
    :cond_2
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1138
    const-string v1, "\u9009\u62e9\u5907\u4efd\u6062\u590d"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda29;

    invoke-direct {v1, p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda29;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I[Ljava/lang/String;)V

    .line 1139
    invoke-virtual {v0, p4, v1}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1140
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1141
    return-void
.end method

.method private synthetic lambda$slotActions$45(Landroid/app/AlertDialog;ILandroid/view/View;)V
    .locals 0

    .line 1229
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 1230
    invoke-direct {p0, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->renameSpaceDialog(I)V

    .line 1231
    return-void
.end method

.method private synthetic lambda$slotActions$46(Landroid/app/AlertDialog;ILandroid/view/View;)V
    .locals 0

    .line 1236
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 1237
    invoke-direct {p0, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->confirmRemoveSpace(I)V

    .line 1238
    return-void
.end method

.method static synthetic lambda$su$1(Lio/github/cherwing/mixspacepp/ManagementActivity$Done;Ljava/lang/String;I)V
    .locals 0

    .line 186
    invoke-interface {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity$Done;->run(Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic lambda$su$2(Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V
    .locals 6

    .line 174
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

    .line 175
    invoke-virtual {v1, v5}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p1

    .line 176
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 177
    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    .line 178
    const/16 v3, 0x2000

    new-array v3, v3, [B

    .line 179
    :goto_0
    invoke-virtual {v2, v3}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-eq v5, v0, :cond_0

    invoke-virtual {v1, v3, v4, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 180
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I

    move-result p1

    .line 181
    new-instance v2, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 184
    goto :goto_1

    .line 182
    :catch_0
    move-exception p1

    .line 183
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    move-object v0, p1

    const/4 p1, -0x1

    .line 185
    :goto_1
    nop

    .line 186
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->main:Landroid/os/Handler;

    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, p2, v0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda1;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity$Done;Ljava/lang/String;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 187
    return-void
.end method

.method static synthetic lambda$writeUiProps$19(Ljava/lang/String;I)V
    .locals 0

    .line 606
    return-void
.end method

.method private openShortcutPermSettings()V
    .locals 6

    .line 1317
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 1318
    new-instance v1, Landroid/content/Intent;

    const-string v2, "miui.intent.action.APP_PERM_EDITOR"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1320
    const-string v3, "com.miui.securitycenter"

    const-string v4, "com.miui.permcenter.permissions.PermissionsEditorActivity"

    invoke-virtual {v1, v3, v4}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 1322
    const-string v3, "extra_pkgname"

    invoke-virtual {v1, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1324
    invoke-virtual {v4, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "package:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1327
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v0

    const/4 v3, 0x3

    new-array v4, v3, [Landroid/content/Intent;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    const/4 v1, 0x1

    aput-object v2, v4, v1

    const/4 v1, 0x2

    aput-object v0, v4, v1

    .line 1329
    nop

    :goto_0
    if-ge v5, v3, :cond_0

    aget-object v0, v4, v5

    .line 1330
    :try_start_0
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 1331
    :catchall_0
    move-exception v0

    .line 1329
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 1333
    :cond_0
    return-void
.end method

.method private operate(Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 1463
    iget-boolean v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->busy:Z

    if-eqz v0, :cond_0

    return-void

    .line 1464
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->busy:Z

    .line 1465
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->statusView:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1466
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1467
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

    .line 1468
    iget v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->surface:I

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->panel(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1469
    new-instance v0, Landroid/widget/ProgressBar;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    .line 1470
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v1, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1471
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

    .line 1473
    const/16 v0, 0xc

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v0

    const/4 v3, 0x0

    invoke-virtual {p2, v3, v0, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1474
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    invoke-virtual {p2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p2

    .line 1475
    invoke-virtual {p2, v3}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 1476
    invoke-virtual {p2, v3}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 1477
    invoke-virtual {p2}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1478
    invoke-virtual {p2}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1480
    :cond_1
    invoke-virtual {p2}, Landroid/app/AlertDialog;->show()V

    .line 1481
    new-instance v0, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda16;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/app/AlertDialog;)V

    invoke-direct {p0, p1, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->su(Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V

    .line 1489
    return-void
.end method

.method private panel(I)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 124
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 125
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 126
    const/16 p1, 0x10

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 127
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result p1

    iget v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->border:I

    invoke-virtual {v0, p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 128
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

    .line 208
    new-instance v0, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;-><init>()V

    .line 209
    nop

    .line 210
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 211
    nop

    .line 212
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

    .line 213
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 214
    const-string v9, "---999---"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    const-string v10, "999"

    if-eqz v9, :cond_0

    move-object v6, v10

    goto/16 :goto_6

    .line 215
    :cond_0
    const-string v9, "---STATUS---"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    const-string v6, "status"

    goto/16 :goto_6

    .line 216
    :cond_1
    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6

    .line 217
    const/16 v9, 0x3d

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    .line 218
    if-gez v9, :cond_2

    goto/16 :goto_6

    .line 219
    :cond_2
    invoke-virtual {v8, v4, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    .line 220
    const-string v9, "space."

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    .line 221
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

    .line 222
    :catch_0
    move-exception v8

    :goto_1
    goto :goto_3

    .line 223
    :cond_3
    const-string v9, "app."

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 224
    const/4 v9, 0x4

    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    .line 225
    const/16 v9, 0x2e

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    .line 226
    if-lez v9, :cond_5

    .line 227
    :try_start_1
    invoke-virtual {v8, v4, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    .line 228
    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    .line 229
    invoke-interface {p1, v8}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    .line 230
    iget-object v9, v0, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->slotApps:Ljava/util/Map;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v11, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda14;

    invoke-direct {v11}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda14;-><init>()V

    invoke-interface {v9, v10, v11}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Set;

    invoke-interface {v9, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    .line 231
    :catch_1
    move-exception v8

    :cond_4
    :goto_2
    nop

    .line 233
    :cond_5
    :goto_3
    goto/16 :goto_6

    :cond_6
    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8

    .line 234
    const-string v9, "package:"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_c

    .line 235
    const/16 v9, 0x8

    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 236
    invoke-interface {p1, v8}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 237
    iget-object v9, v0, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->slotApps:Ljava/util/Map;

    const/16 v10, 0x3e7

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v11, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda15;

    invoke-direct {v11}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda15;-><init>()V

    invoke-interface {v9, v10, v11}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Set;

    invoke-interface {v9, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 238
    :cond_7
    goto :goto_6

    .line 243
    :cond_8
    const-string v9, "id="

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    .line 244
    if-ltz v9, :cond_a

    .line 245
    add-int/lit8 v9, v9, 0x3

    move v10, v9

    .line 246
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

    .line 247
    :cond_9
    if-le v10, v9, :cond_a

    .line 248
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

    .line 249
    :catch_2
    move-exception v9

    :goto_5
    nop

    .line 251
    :cond_a
    const/4 v9, 0x3

    if-ge v7, v9, :cond_c

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_c

    .line 252
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    if-lez v9, :cond_b

    const/16 v9, 0xa

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 253
    :cond_b
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 254
    add-int/lit8 v7, v7, 0x1

    .line 212
    :cond_c
    :goto_6
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 258
    :cond_d
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->status:Ljava/lang/String;

    .line 259
    return-object v0
.end method

.method private pickApp(I)V
    .locals 16

    .line 884
    move-object/from16 v0, p0

    move/from16 v6, p1

    invoke-virtual {v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    .line 885
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 886
    iget-object v1, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    .line 887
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

    .line 888
    iget v4, v3, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/2addr v4, v10

    if-eqz v4, :cond_0

    goto :goto_0

    .line 889
    :cond_0
    iget v4, v3, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit16 v4, v4, 0x80

    if-eqz v4, :cond_1

    goto :goto_0

    .line 890
    :cond_1
    iget-object v4, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    .line 891
    :cond_2
    iget-object v4, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v7, v4}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    if-nez v4, :cond_3

    goto :goto_0

    .line 892
    :cond_3
    invoke-interface {v8, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 893
    goto :goto_0

    .line 894
    :cond_4
    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda26;

    invoke-direct {v1, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda26;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    invoke-static {v8, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 895
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 897
    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 898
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

    .line 899
    iget v2, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->surface:I

    invoke-direct {v0, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->panel(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 900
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

    .line 902
    const/4 v13, 0x4

    invoke-direct {v0, v13}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    invoke-virtual {v2, v9, v9, v9, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 903
    new-instance v14, Landroid/widget/EditText;

    invoke-direct {v14, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 904
    const-string v2, "\u641c\u7d22\u5e94\u7528"

    invoke-virtual {v14, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 905
    invoke-virtual {v14, v10}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 906
    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {v14, v2}, Landroid/widget/EditText;->setTextSize(F)V

    .line 907
    iget v2, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    invoke-virtual {v14, v2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 908
    iget v2, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v14, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 909
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 910
    iget v3, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->background:I

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 911
    const/16 v15, 0xc

    invoke-direct {v0, v15}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 912
    invoke-direct {v0, v10}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    iget v4, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->border:I

    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 913
    invoke-virtual {v14, v2}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 914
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

    .line 915
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 916
    invoke-direct {v0, v12}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 917
    invoke-virtual {v1, v14, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 918
    new-instance v10, Landroid/widget/ListView;

    invoke-direct {v10, v0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 919
    invoke-virtual {v10, v9}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 920
    const v2, 0x106000d

    invoke-virtual {v10, v2}, Landroid/widget/ListView;->setSelector(I)V

    .line 921
    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$2;

    invoke-direct {v2, v0, v11, v7}, Lio/github/cherwing/mixspacepp/ManagementActivity$2;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;Landroid/content/pm/PackageManager;)V

    .line 954
    invoke-virtual {v10, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 955
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x1a4

    invoke-direct {v0, v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v10, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 958
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 959
    invoke-virtual {v3, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 960
    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v7

    .line 961
    invoke-virtual {v7}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 962
    invoke-virtual {v7}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    new-instance v4, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v4, v9}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v3, v4}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 964
    :cond_5
    iget v4, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    const/4 v5, 0x0

    move-object v3, v2

    const-string v2, "\u53d6\u6d88"

    move-object v9, v3

    const/16 v3, 0xf

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 965
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 966
    invoke-direct {v0, v13}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v15}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v13}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v12}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 967
    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda27;

    invoke-direct {v2, v7}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda27;-><init>(Landroid/app/AlertDialog;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 968
    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$3;

    invoke-direct {v1, v0, v11, v8, v9}, Lio/github/cherwing/mixspacepp/ManagementActivity$3;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;Ljava/util/List;Landroid/widget/BaseAdapter;)V

    invoke-virtual {v14, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 981
    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda28;

    invoke-direct {v1, v0, v11, v7, v6}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda28;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;Landroid/app/AlertDialog;I)V

    invoke-virtual {v10, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 1001
    invoke-virtual {v7}, Landroid/app/AlertDialog;->show()V

    .line 1002
    return-void
.end method

.method private pinShortcut(Ljava/lang/String;I)Z
    .locals 8

    .line 769
    nop

    .line 770
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    const-class v2, Landroid/content/pm/ShortcutManager;

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ShortcutManager;

    .line 771
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Landroid/content/pm/ShortcutManager;->isRequestPinShortcutSupported()Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_1

    .line 772
    :cond_0
    new-instance v2, Landroid/content/Intent;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v3

    const-class v4, Lio/github/cherwing/mixspacepp/ShortcutActivity;

    invoke-direct {v2, v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "android.intent.action.VIEW"

    .line 773
    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "pkg"

    .line 774
    invoke-virtual {v2, v3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "slot"

    invoke-virtual {v2, v3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v2

    .line 775
    nop

    .line 776
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 777
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v4

    invoke-static {v4, v3, p2}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->composeIcon(Landroid/content/Context;Landroid/graphics/drawable/Drawable;I)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 778
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 779
    new-instance v5, Landroid/content/pm/ShortcutInfo$Builder;

    .line 780
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v6

    invoke-direct {v5, v6, v4}, Landroid/content/pm/ShortcutInfo$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 781
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Lio/github/cherwing/mixspacepp/CloneSlots;->description(I)Ljava/lang/String;

    move-result-object p2

    const-string v6, "\u5206\u8eab "

    const-string v7, ""

    invoke-virtual {p2, v6, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Landroid/content/pm/ShortcutInfo$Builder;->setShortLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object p1

    .line 782
    invoke-static {v3}, Landroid/graphics/drawable/Icon;->createWithBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Icon;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/pm/ShortcutInfo$Builder;->setIcon(Landroid/graphics/drawable/Icon;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object p1

    .line 783
    invoke-virtual {p1, v2}, Landroid/content/pm/ShortcutInfo$Builder;->setIntent(Landroid/content/Intent;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/pm/ShortcutInfo$Builder;->build()Landroid/content/pm/ShortcutInfo;

    move-result-object p1

    .line 784
    nop

    .line 785
    invoke-virtual {v1}, Landroid/content/pm/ShortcutManager;->getPinnedShortcuts()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ShortcutInfo;

    .line 786
    invoke-virtual {v2}, Landroid/content/pm/ShortcutInfo;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 p2, 0x1

    goto :goto_0

    .line 785
    :cond_2
    const/4 p2, 0x0

    .line 787
    :goto_0
    if-eqz p2, :cond_3

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/content/pm/ShortcutManager;->updateShortcuts(Ljava/util/List;)Z

    move-result p1

    return p1

    .line 788
    :cond_3
    const/4 p2, 0x0

    invoke-virtual {v1, p1, p2}, Landroid/content/pm/ShortcutManager;->requestPinShortcut(Landroid/content/pm/ShortcutInfo;Landroid/content/IntentSender;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    .line 771
    :cond_4
    :goto_1
    return v0

    .line 789
    :catch_0
    move-exception p1

    .line 790
    return v0
.end method

.method private precreatePool()V
    .locals 3

    .line 1433
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1434
    const-string v1, "\u9884\u521b\u5efa\u5168\u90e8\u69fd\u4f4d"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1435
    const-string v1, "\u63d0\u524d\u521b\u5efa 998~991 \u5168\u90e8\u7a7a\u69fd\u4f4d\uff0c\u4e4b\u540e\u52a0\u5e94\u7528\u4e0d\u518d\u5361\u5341\u51e0\u79d2\u3002\u521b\u5efa\u8fc7\u7a0b\u7ea6\u9700\u4e00\u4e24\u5206\u949f\uff0c\u671f\u95f4\u624b\u52bf\u53ef\u80fd\u6682\u65f6\u65e0\u54cd\u5e94\u3002"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda22;

    invoke-direct {v1, p0}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda22;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    .line 1437
    const-string v2, "\u5f00\u59cb"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1448
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1449
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1450
    return-void
.end method

.method private refresh()V
    .locals 2

    .line 265
    iget-boolean v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->busy:Z

    if-eqz v0, :cond_0

    return-void

    .line 266
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->busy:Z

    .line 267
    nop

    .line 273
    new-instance v0, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda34;

    invoke-direct {v0, p0}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda34;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    const-string v1, "/data/adb/modules/mi_xspace_pp/bin/miapp list; echo ---999---; cmd package list packages --user 999 2>/dev/null; echo ---STATUS---; /data/adb/modules/mi_xspace_pp/bin/miapp status 2>&1; echo ---USERS---; cmd user list 2>/dev/null; echo ---SIZES---; for i in 999 998 997 996 995 994 993 992 991; do d=$(du -sk /data/user/$i /data/user_de/$i /storage/emulated/$i/Android/data 2>/dev/null | awk \'{t+=$1} END {print t+0}\'); echo size.$i=$d; done"

    invoke-direct {p0, v1, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->su(Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V

    .line 309
    return-void
.end method

.method private renameDialog(Ljava/lang/String;I)V
    .locals 6

    .line 1054
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1055
    const-string v1, "\u7559\u7a7a\u6062\u590d\u9ed8\u8ba4\u540d\u79f0"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1056
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1057
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1058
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

    .line 1059
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda49;

    invoke-direct {v2, p0, v0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda49;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/widget/EditText;Ljava/lang/String;I)V

    .line 1060
    const-string p1, "\u4fdd\u5b58"

    invoke-virtual {v1, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1065
    const-string p2, "\u53d6\u6d88"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1066
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1067
    return-void
.end method

.method private renameSpaceDialog(I)V
    .locals 9

    .line 1245
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaceNames:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1246
    nop

    .line 1247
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

    .line 1246
    const-string v2, "\u4fee\u6539\u7a7a\u95f4\u540d\u79f0"

    invoke-direct {p0, v2, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dialogBox(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 1249
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1250
    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1251
    rsub-int v0, p1, 0x3e9

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u4f8b\u5982\uff1a\u5206\u8eab"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1252
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1253
    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextSize(F)V

    .line 1254
    iget v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1255
    iget v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 1256
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1257
    iget v3, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->background:I

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1258
    const/16 v3, 0xc

    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1259
    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v0

    iget v3, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->border:I

    invoke-virtual {v2, v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1260
    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1261
    const/16 v0, 0xe

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v2

    const/16 v3, 0xa

    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v0

    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    invoke-virtual {v1, v2, v5, v0, v3}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 1262
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v0, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1263
    const/16 v2, 0x8

    invoke-direct {p0, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1264
    const/4 v2, 0x6

    invoke-direct {p0, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1265
    invoke-virtual {v4, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1266
    invoke-direct {p0, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->cardDialog(Landroid/widget/LinearLayout;)Landroid/app/AlertDialog;

    move-result-object v0

    .line 1267
    iget v7, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->accent:I

    new-instance v8, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda11;

    invoke-direct {v8, p0, v1, v0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda11;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/widget/EditText;Landroid/app/AlertDialog;I)V

    const-string v5, "\u4fdd\u5b58"

    const/4 v6, 0x0

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dialogMenuRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 1275
    invoke-direct {p0, v4, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dialogCancelRow(Landroid/widget/LinearLayout;Landroid/app/AlertDialog;)V

    .line 1276
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 1277
    return-void
.end method

.method private render()V
    .locals 20

    .line 326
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

    .line 327
    :cond_0
    const-string v0, "\u5206\u8eab\u69fd\u4f4d"

    invoke-direct {v1, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->card(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 328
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

    .line 329
    nop

    .line 330
    iget-object v6, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v6, v7, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Set;

    .line 331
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

    .line 332
    :goto_3
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 333
    invoke-virtual {v7, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 334
    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 335
    invoke-direct {v1, v12}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v10

    invoke-direct {v1, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v14

    invoke-direct {v1, v12}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v12

    invoke-direct {v1, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v4

    invoke-virtual {v7, v10, v14, v12, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 336
    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v4

    .line 337
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 338
    invoke-static {v2}, Lio/github/cherwing/mixspacepp/CloneSlots;->description(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 339
    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 340
    iget v9, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 341
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v10, v9, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 342
    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 343
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 344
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

    .line 345
    if-eqz v6, :cond_3

    const-string v10, "\u5df2\u521b\u5efa\u7a7a\u95f4"

    goto :goto_4

    :cond_3
    const-string v10, "\u672a\u521b\u5efa\u7a7a\u95f4"

    .line 346
    :goto_4
    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    .line 347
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

    .line 348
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

    .line 345
    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 349
    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 350
    iget v3, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 351
    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 352
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v15, v13, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 353
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 354
    const-string v4, "\u203a"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 355
    const/high16 v4, 0x41b00000    # 22.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 356
    iget v4, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 357
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 358
    new-instance v3, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda2;

    invoke-direct {v3, v1, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda2;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;I)V

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 359
    if-eqz v6, :cond_6

    .line 360
    new-instance v3, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda3;

    invoke-direct {v3, v1, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda3;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;I)V

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 361
    :cond_6
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 362
    const/16 v3, 0x3df

    if-le v2, v3, :cond_7

    .line 363
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 364
    iget v4, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->border:I

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 365
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x1

    invoke-direct {v1, v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 328
    :cond_7
    add-int/lit8 v2, v2, -0x1

    goto/16 :goto_1

    .line 368
    :cond_8
    const-string v0, "\u5df2\u6709\u5206\u8eab"

    invoke-direct {v1, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->card(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 369
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 370
    const-string v3, "\u641c\u7d22\u5206\u8eab"

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 371
    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 372
    iget-object v3, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->cloneQuery:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 373
    const/high16 v3, 0x41700000    # 15.0f

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setTextSize(F)V

    .line 374
    iget v3, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setTextColor(I)V

    .line 375
    iget v3, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 376
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 377
    iget v5, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->background:I

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 378
    const/16 v7, 0xc

    invoke-direct {v1, v7}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 379
    const/4 v5, 0x1

    invoke-direct {v1, v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    iget v6, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->border:I

    invoke-virtual {v3, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 380
    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 381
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

    .line 382
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 383
    const/4 v4, 0x6

    invoke-direct {v1, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 384
    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 385
    new-instance v3, Lio/github/cherwing/mixspacepp/ManagementActivity$1;

    invoke-direct {v3, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity$1;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 393
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    .line 394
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

    .line 395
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

    .line 396
    :cond_a
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_b

    iget v5, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    const/4 v6, 0x0

    const-string v3, "\u6682\u65e0\u5206\u8eab\u5e94\u7528"

    const/16 v4, 0xe

    invoke-direct/range {v1 .. v6}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    .line 397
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

    .line 398
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 399
    nop

    .line 400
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

    .line 401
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

    .line 400
    :cond_d
    const/4 v6, 0x0

    .line 402
    :goto_9
    if-nez v6, :cond_e

    goto :goto_8

    .line 403
    :cond_e
    iget-object v0, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->cloneQuery:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f

    .line 404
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

    .line 405
    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    iget-object v5, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->cloneQuery:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_f

    goto/16 :goto_8

    .line 406
    :cond_f
    nop

    .line 407
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 408
    invoke-virtual {v5, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 409
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 410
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

    .line 411
    new-instance v10, Landroid/widget/ImageView;

    invoke-direct {v10, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 412
    :try_start_0
    invoke-virtual {v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_a

    .line 413
    :catch_0
    move-exception v0

    :goto_a
    nop

    .line 414
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v12, 0x28

    invoke-direct {v1, v12}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v14

    invoke-direct {v1, v12}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 415
    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 416
    invoke-direct {v1, v7}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v10

    invoke-direct {v1, v13}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v12

    invoke-virtual {v0, v10, v15, v12, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 417
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 418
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

    .line 419
    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 420
    iget v12, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 421
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 422
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 423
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

    .line 424
    const/high16 v12, 0x41400000    # 12.0f

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 425
    iget v13, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 426
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 427
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, -0x2

    invoke-direct {v10, v15, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 428
    const/16 v10, 0x3e7

    if-ne v4, v10, :cond_10

    .line 429
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 430
    const-string v14, "\u7cfb\u7edf\u5206\u8eab\n\u53cc\u5f00\u8bbe\u7f6e\u5220\u9664"

    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 431
    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 432
    iget v12, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 433
    const v12, 0x800005

    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 434
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 435
    goto :goto_b

    .line 436
    :cond_10
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 437
    const-string v12, "\u5220\u9664"

    invoke-virtual {v0, v12}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 438
    const/high16 v12, 0x41600000    # 14.0f

    invoke-virtual {v0, v12}, Landroid/widget/Button;->setTextSize(F)V

    .line 439
    invoke-virtual {v0, v15}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 440
    const/16 v12, 0x41

    const/16 v14, 0x37

    const/16 v7, 0xbe

    invoke-static {v7, v12, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-virtual {v0, v7}, Landroid/widget/Button;->setTextColor(I)V

    .line 441
    iget v7, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->surface:I

    invoke-static {v7}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/widget/Button;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 442
    new-instance v7, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda4;

    invoke-direct {v7, v1, v6, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda4;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I)V

    invoke-virtual {v0, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 443
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 445
    :goto_b
    new-instance v0, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda5;

    invoke-direct {v0, v1, v6, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda5;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I)V

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 446
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v14, -0x2

    invoke-direct {v0, v4, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 447
    const/16 v7, 0xc

    const/16 v10, 0x10

    const/4 v12, 0x4

    goto/16 :goto_8

    .line 448
    :cond_11
    const-string v0, "\u6279\u91cf\u521b\u5efa\u5206\u8eab"

    invoke-direct {v1, v2, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->actionButton(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    new-instance v3, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda6;

    invoke-direct {v3, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda6;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 449
    const-string v0, "\u5907\u4efd\u7ba1\u7406"

    invoke-direct {v1, v2, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->actionButton(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    new-instance v3, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda7;

    invoke-direct {v3, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda7;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 450
    const-string v0, "\u9884\u521b\u5efa\u5168\u90e8\u69fd\u4f4d"

    invoke-direct {v1, v2, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->actionButton(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    new-instance v3, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda8;

    invoke-direct {v3, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda8;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 451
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

    new-instance v3, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda9;

    invoke-direct {v3, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda9;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    .line 452
    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 453
    const-string v0, "\u5237\u65b0"

    invoke-direct {v1, v2, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->actionButton(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda10;

    invoke-direct {v2, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda10;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 454
    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->badgeCard()V

    .line 455
    iget-object v2, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    iget v5, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    const/4 v6, 0x0

    const-string v3, "MiXspace++ \u00b7 \u5f00\u6e90\u9879\u76ee"

    const/16 v4, 0xc

    invoke-direct/range {v1 .. v6}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 456
    return-void
.end method

.method private replaceOneIcon(Ljava/lang/String;I)V
    .locals 3

    .line 636
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->shortcutPermAllowed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 637
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v0

    const-string v1, "\u9700\u8981\u5148\u5141\u8bb8\u300c\u684c\u9762\u5feb\u6377\u65b9\u5f0f\u300d\u6743\u9650\uff0c\u6388\u6743\u540e\u81ea\u52a8\u7ee7\u7eed"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 638
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 639
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->openShortcutPermSettings()V

    .line 640
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda36;

    invoke-direct {v1, p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda36;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 648
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 649
    return-void

    .line 651
    :cond_0
    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->replaceOneInternal(Ljava/lang/String;I)V

    .line 652
    return-void
.end method

.method private replaceOneInternal(Ljava/lang/String;I)V
    .locals 2

    .line 655
    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->pinShortcut(Ljava/lang/String;I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 656
    invoke-direct {p0, p1, p2, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->setHideOne(Ljava/lang/String;IZ)V

    .line 657
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object p1

    const-string p2, "\u5df2\u66ff\u6362\uff1a\u5e26\u89d2\u6807\u56fe\u6807\u5df2\u751f\u6210\uff0c\u539f\u56fe\u6807\u5df2\u9690\u85cf"

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 658
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 660
    :cond_0
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object p1

    const-string p2, "\u66ff\u6362\u5931\u8d25\uff1a\u684c\u9762\u4e0d\u652f\u6301\u6216\u56fe\u6807\u751f\u6210\u5931\u8d25"

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 661
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 663
    :goto_0
    return-void
.end method

.method private restorePicker(Ljava/lang/String;I)V
    .locals 3

    .line 1127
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

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda51;

    invoke-direct {v1, p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda51;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I)V

    invoke-direct {p0, v0, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->su(Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V

    .line 1142
    return-void
.end method

.method private setHideOne(Ljava/lang/String;IZ)V
    .locals 9

    .line 624
    nop

    .line 625
    const-string v0, "mixspacepp"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 626
    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    .line 627
    const-string v3, ""

    const-string v4, "hide_icons"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, ","

    invoke-virtual {v3, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v6, v3

    :goto_0
    if-ge v1, v6, :cond_1

    aget-object v7, v3, v1

    .line 628
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_0

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 627
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 629
    :cond_1
    const-string v1, "@"

    if-eqz p3, :cond_2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z

    .line 630
    :goto_1
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-static {v5, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticBackport0;->m(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v4, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 631
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->writeUiProps()V

    .line 632
    return-void
.end method

.method private setHideOriginal(Z)V
    .locals 2

    .line 610
    const-string v0, "mixspacepp"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 611
    const-string v1, "hide_original_icons"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 612
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->writeUiProps()V

    .line 613
    return-void
.end method

.method private shortcutPermAllowed()Z
    .locals 9

    .line 1305
    const/4 v0, 0x1

    :try_start_0
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    const-string v2, "appops"

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 1306
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "checkOpNoThrow"

    const/4 v4, 0x3

    new-array v5, v4, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    aput-object v6, v5, v0

    const-class v6, Ljava/lang/String;

    const/4 v8, 0x2

    aput-object v6, v5, v8

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 1308
    const/16 v3, 0x2721

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 1309
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v6

    invoke-virtual {v6}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v6

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v3, v4, v7

    aput-object v5, v4, v0

    aput-object v6, v4, v8

    .line 1308
    invoke-virtual {v2, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1310
    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    .line 1311
    :catchall_0
    move-exception v1

    .line 1312
    return v0
.end method

.method private slotActions(I)V
    .locals 8

    .line 1224
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaceNames:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "\uff08\u672a\u77e5\uff09"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1225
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

    move-result-object v3

    .line 1227
    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->cardDialog(Landroid/widget/LinearLayout;)Landroid/app/AlertDialog;

    move-result-object v0

    .line 1228
    iget v6, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    new-instance v7, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda60;

    invoke-direct {v7, p0, v0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda60;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/app/AlertDialog;I)V

    const-string v4, "\u4fee\u6539\u7a7a\u95f4\u540d\u79f0"

    const-string v5, "LSPosed \u6807\u7b7e\u3001\u7cfb\u7edf\u591a\u7528\u6237\u7b49\u5904\u540c\u6b65\u663e\u793a"

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dialogMenuRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 1232
    const/16 v1, 0x3e7

    if-eq p1, v1, :cond_0

    .line 1233
    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dialogDivider(Landroid/widget/LinearLayout;)V

    .line 1234
    nop

    .line 1235
    const/16 v1, 0xbe

    const/16 v4, 0x41

    const/16 v5, 0x37

    invoke-static {v1, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    new-instance v7, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda61;

    invoke-direct {v7, p0, v0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda61;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/app/AlertDialog;I)V

    .line 1234
    const-string v4, "\u5220\u9664\u6574\u4e2a\u69fd\u4f4d"

    const-string v5, "\u8be5\u69fd\u4f4d\u5168\u90e8\u5e94\u7528\u5206\u8eab\u548c\u6570\u636e\u90fd\u4f1a\u88ab\u6e05\u9664"

    invoke-direct/range {v2 .. v7}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dialogMenuRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View$OnClickListener;)V

    .line 1240
    :cond_0
    invoke-direct {p0, v3, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dialogCancelRow(Landroid/widget/LinearLayout;Landroid/app/AlertDialog;)V

    .line 1241
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 1242
    return-void
.end method

.method private su(Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V
    .locals 2

    .line 171
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda48;

    invoke-direct {v1, p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda48;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V

    const-string p1, "MiApp-manage"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 187
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 188
    return-void
.end method

.method private text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .locals 1

    .line 132
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 133
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 134
    int-to-float p2, p3

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 135
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 136
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, p2, p5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 137
    const/4 p2, 0x4

    invoke-direct {p0, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result p2

    int-to-float p2, p2

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-virtual {v0, p2, p3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 138
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 p4, -0x2

    invoke-direct {p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 139
    const/16 p3, 0x8

    invoke-direct {p0, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result p3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 140
    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    return-object v0
.end method

.method private writeUiProps()V
    .locals 4

    .line 597
    nop

    .line 598
    const-string v0, "mixspacepp"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 599
    const-string v2, "hide_original_icons"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 600
    const-string v2, "hide_icons"

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 601
    nop

    .line 602
    if-eqz v1, :cond_0

    const-string v1, "1"

    goto :goto_0

    :cond_0
    const-string v1, "0"

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mkdir -p /data/system/miapp_xspace && printf \'hide_original_icons="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\\nhide_icons="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\\n\' > /data/system/miapp_xspace/ui.properties && chmod 644 /data/system/miapp_xspace/ui.properties && am force-stop com.miui.home"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda42;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda42;-><init>()V

    .line 601
    invoke-direct {p0, v0, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->su(Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V

    .line 607
    return-void
.end method


# virtual methods
.method public embed(Landroid/app/Activity;)Landroid/view/View;
    .locals 0

    .line 73
    iput-object p1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->host:Landroid/app/Activity;

    .line 74
    invoke-virtual {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->attachBaseContext(Landroid/content/Context;)V

    .line 75
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->buildContent()Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 67
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 68
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->buildContent()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->setContentView(Landroid/view/View;)V

    .line 69
    return-void
.end method

.method public refreshFromTab()V
    .locals 1

    .line 262
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->refresh()V

    :cond_0
    return-void
.end method
