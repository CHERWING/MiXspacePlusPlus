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
.field private static final CLI:Ljava/lang/String; = "/data/adb/modules/mi_xspace_pp/bin/miapp"


# instance fields
.field private accent:I

.field private background:I

.field private border:I

.field private busy:Z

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
.method public static synthetic $r8$lambda$4Xzg9eRa6OYXiy3YUCniYv9BLSQ(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$pickApp$13(Ljava/lang/String;ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$C1TXO7JnD2DhycGeKLiDjIbw0RE(Lio/github/cherwing/mixspacepp/ManagementActivity;ILandroid/view/View;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$render$7(ILandroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$EcuICSRJF3GN-vY_InND3JfDZ6M(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/content/pm/ApplicationInfo;Landroid/content/pm/ApplicationInfo;)I
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$pickApp$11(Landroid/content/pm/ApplicationInfo;Landroid/content/pm/ApplicationInfo;)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$JO0XXPueYO6Gx3JpTChSxKAXTTc(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$render$10(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Qas7Io72YURJP1YedH_TgUOgSwI(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$confirmDelete$19(Ljava/lang/String;ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$VAH6kbGOlmVFw1P3Gmbx-SJo4WQ(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/app/AlertDialog;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$operate$20(Landroid/app/AlertDialog;Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$YG1ww3DMrRcmLuwDzPJDgBkxQmw(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/widget/EditText;Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$renameDialog$16(Landroid/widget/EditText;Ljava/lang/String;ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$YaPWD9_CEYDxOJzvD2xaBr8gzCY(Lio/github/cherwing/mixspacepp/ManagementActivity;ILjava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$confirmClear$17(ILjava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZjC-g50C0Wh2kFkSH-1NQYGYmw4(Lio/github/cherwing/mixspacepp/ManagementActivity;ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$confirmRemoveSpace$18(ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$c-DF9v1pH8ZoLOJ6M5HFqlQP7DE(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;Landroid/app/AlertDialog;ILandroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    invoke-direct/range {p0 .. p8}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$pickApp$14(Ljava/util/List;Landroid/app/AlertDialog;ILandroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method

.method public static synthetic $r8$lambda$cy2kEcCcEsJFjltT_ItJfsdRBzs(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;)Z
    .locals 0

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->isUserApp(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$fIgDrMjz1zv28J1SbMSJDSHZBvA(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$cloneActions$15(Ljava/lang/String;ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$niwLkhOouspMd1ZoQTXaf3mBBXo(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$su$2(Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V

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

    return-void
.end method

.method private actionButton(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/Button;
    .locals 4

    .line 152
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 153
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 154
    const/high16 p2, 0x41600000    # 14.0f

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setTextSize(F)V

    .line 155
    const/4 p2, 0x0

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 156
    iget p2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->accent:I

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setTextColor(I)V

    .line 157
    iget p2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->surface:I

    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 158
    const/16 p2, 0x30

    invoke-direct {p0, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setMinHeight(I)V

    .line 159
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

    .line 160
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p2, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 161
    return-object v0
.end method

.method private buildContent()Landroid/view/View;
    .locals 11

    .line 75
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

    .line 77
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

    .line 78
    if-eqz v1, :cond_2

    const-string v2, "#262626"

    goto :goto_2

    :cond_2
    const-string v2, "#FFFFFF"

    :goto_2
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->surface:I

    .line 79
    if-eqz v1, :cond_3

    const-string v2, "#F5F5F5"

    goto :goto_3

    :cond_3
    const-string v2, "#1A1A1A"

    :goto_3
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    .line 80
    if-eqz v1, :cond_4

    const-string v2, "#9A9A9A"

    goto :goto_4

    :cond_4
    const-string v2, "#8A8A8A"

    :goto_4
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    .line 81
    if-eqz v1, :cond_5

    const-string v2, "#5B9BFF"

    goto :goto_5

    :cond_5
    const-string v2, "#3482FF"

    :goto_5
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->accent:I

    .line 82
    if-eqz v1, :cond_6

    const-string v2, "#333333"

    goto :goto_6

    :cond_6
    const-string v2, "#EFEFEF"

    :goto_6
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->border:I

    .line 83
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v7

    .line 84
    iget v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->background:I

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 85
    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda6;

    invoke-direct {v2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda6;-><init>()V

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 90
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 91
    invoke-virtual {v2, v6}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 92
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v4

    iput-object v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    .line 93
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

    .line 94
    iget-object v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v8, -0x2

    const/4 v9, -0x1

    invoke-direct {v5, v9, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 95
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 96
    invoke-virtual {v7}, Landroid/widget/LinearLayout;->requestApplyInsets()V

    .line 97
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-eqz v2, :cond_8

    .line 98
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    if-eqz v1, :cond_7

    goto :goto_7

    .line 99
    :cond_7
    const/16 v3, 0x2010

    .line 98
    :goto_7
    invoke-virtual {v2, v3}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 101
    :cond_8
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    iget v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    const/4 v5, 0x1

    const-string v2, "\u5206\u8eab\u7ba1\u7406"

    const/16 v3, 0x1e

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    .line 102
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    iget v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    const/4 v5, 0x0

    const-string v2, "\u4e5d\u4e2a\u5206\u8eab\u69fd\u4f4d \u00b7 \u70b9\u69fd\u4f4d\u9009\u5e94\u7528\u521b\u5efa"

    const/16 v3, 0xe

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    .line 103
    const-string v1, "\u8fd0\u884c\u72b6\u6001"

    invoke-direct {p0, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->card(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 104
    iget v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    const-string v2, "\u6b63\u5728\u8bfb\u53d6\u5206\u8eab\u72b6\u6001\u2026\uff08\u9700\u8981\u7ed9\u672c\u5e94\u7528\u6388\u4e88 KernelSU \u8d85\u7ea7\u7528\u6237\u6743\u9650\uff09"

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->statusView:Landroid/widget/TextView;

    .line 106
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->statusView:Landroid/widget/TextView;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 107
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->refresh()V

    .line 108
    return-object v7
.end method

.method private card(Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 6

    .line 141
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 142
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

    .line 143
    iget v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->surface:I

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->panel(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 144
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v0, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 145
    invoke-direct {p0, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 146
    iget-object v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 147
    if-eqz p1, :cond_0

    iget v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    const/4 v5, 0x1

    const/16 v3, 0x12

    move-object v0, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    .line 148
    :cond_0
    return-object v1
.end method

.method private cloneActions(Ljava/lang/String;I)V
    .locals 8

    .line 500
    const/16 v0, 0x3e7

    const/4 v1, 0x3

    const-string v2, "\u6e05\u9664\u6570\u636e"

    const/4 v3, 0x2

    const-string v4, "\u6539\u540d"

    const/4 v5, 0x1

    const-string v6, "\u542f\u52a8"

    const/4 v7, 0x0

    if-ne p2, v0, :cond_0

    .line 501
    new-array v0, v1, [Ljava/lang/String;

    aput-object v6, v0, v7

    aput-object v4, v0, v5

    aput-object v2, v0, v3

    goto :goto_0

    .line 502
    :cond_0
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    aput-object v6, v0, v7

    aput-object v4, v0, v5

    aput-object v2, v0, v3

    const-string v2, "\u5220\u9664\u5206\u8eab"

    aput-object v2, v0, v1

    .line 503
    :goto_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 504
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p2}, Lio/github/cherwing/mixspacepp/CloneSlots;->description(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " \u00b7 "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda17;

    invoke-direct {v2, p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda17;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I)V

    .line 505
    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 511
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 512
    return-void
.end method

.method private column()Landroid/widget/LinearLayout;
    .locals 2

    .line 114
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 115
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 116
    return-object v0
.end method

.method private confirmClear(Ljava/lang/String;I)V
    .locals 5

    .line 531
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 532
    const-string v1, "\u6e05\u9664\u6570\u636e"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 533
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

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0, p2, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda11;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;ILjava/lang/String;)V

    .line 535
    const-string p1, "\u6e05\u9664"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 537
    const-string p2, "\u53d6\u6d88"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 538
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 539
    return-void
.end method

.method private confirmDelete(Ljava/lang/String;I)V
    .locals 5

    .line 553
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 554
    const-string v1, "\u786e\u8ba4\u5220\u9664\u5206\u8eab"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 555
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

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda21;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I)V

    .line 557
    const-string p1, "\u5220\u9664"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 559
    const-string p2, "\u53d6\u6d88"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 560
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 561
    return-void
.end method

.method private confirmRemoveSpace(I)V
    .locals 4

    .line 542
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 543
    const-string v1, "\u5220\u9664\u6574\u4e2a\u69fd\u4f4d"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 544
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

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda15;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;I)V

    .line 546
    invoke-virtual {v0, v3, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 548
    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 549
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 550
    return-void
.end method

.method private ctx()Landroid/app/Activity;
    .locals 1

    .line 60
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->host:Landroid/app/Activity;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->host:Landroid/app/Activity;

    goto :goto_0

    :cond_0
    move-object v0, p0

    :goto_0
    return-object v0
.end method

.method private dp(I)I
    .locals 1

    .line 111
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

.method private isUserApp(Ljava/lang/String;)Z
    .locals 3

    .line 188
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    .line 189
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

    .line 191
    :catch_0
    move-exception p1

    .line 192
    return v0
.end method

.method private label(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 282
    :try_start_0
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 283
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

    .line 284
    :catch_0
    move-exception v0

    return-object p1
.end method

.method static synthetic lambda$buildContent$0(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 4

    .line 86
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v1

    .line 87
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result v2

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v3

    .line 86
    invoke-virtual {p0, v0, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 88
    invoke-virtual {p1}, Landroid/view/WindowInsets;->consumeSystemWindowInsets()Landroid/view/WindowInsets;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$cloneActions$15(Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    .line 506
    if-nez p4, :cond_0

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "/data/adb/modules/mi_xspace_pp/bin/miapp start "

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

    const-string p2, "\u6b63\u5728\u542f\u52a8\u2026"

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->operate(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 507
    :cond_0
    const/4 p3, 0x1

    if-ne p4, p3, :cond_1

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->renameDialog(Ljava/lang/String;I)V

    goto :goto_0

    .line 508
    :cond_1
    const/4 p3, 0x2

    if-ne p4, p3, :cond_2

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->confirmClear(Ljava/lang/String;I)V

    goto :goto_0

    .line 509
    :cond_2
    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->confirmDelete(Ljava/lang/String;I)V

    .line 510
    :goto_0
    return-void
.end method

.method private synthetic lambda$confirmClear$17(ILjava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 535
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

.method private synthetic lambda$confirmDelete$19(Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    .line 557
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

.method private synthetic lambda$confirmRemoveSpace$18(ILandroid/content/DialogInterface;I)V
    .locals 0

    .line 546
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

.method private synthetic lambda$operate$20(Landroid/app/AlertDialog;Ljava/lang/String;I)V
    .locals 2

    .line 583
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->busy:Z

    .line 584
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 585
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object p1

    if-nez p3, :cond_0

    const-string p3, "\u64cd\u4f5c\u5b8c\u6210"

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u64cd\u4f5c\u5931\u8d25\uff08exit="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "\uff09"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    :goto_0
    const/4 v0, 0x1

    invoke-static {p1, p3, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 586
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 587
    iget-object p1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->statusView:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 588
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->refresh()V

    .line 589
    return-void
.end method

.method static synthetic lambda$parseRefresh$3(Ljava/lang/Integer;)Ljava/util/Set;
    .locals 0

    .line 226
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$parseRefresh$4(Ljava/lang/Integer;)Ljava/util/Set;
    .locals 0

    .line 233
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    return-object p0
.end method

.method private synthetic lambda$pickApp$11(Landroid/content/pm/ApplicationInfo;Landroid/content/pm/ApplicationInfo;)I
    .locals 0

    .line 395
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

.method static synthetic lambda$pickApp$12(Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 468
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method

.method private synthetic lambda$pickApp$13(Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    .line 491
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "/data/adb/modules/mi_xspace_pp/bin/miapp create "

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

    const-string p2, "\u6b63\u5728\u521b\u5efa\u5206\u8eab\u2026"

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->operate(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pickApp$14(Ljava/util/List;Landroid/app/AlertDialog;ILandroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 483
    invoke-interface {p1, p6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/pm/ApplicationInfo;

    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 484
    invoke-virtual {p2}, Landroid/app/AlertDialog;->dismiss()V

    .line 485
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object p4

    invoke-direct {p2, p4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 486
    const-string p4, "\u786e\u8ba4\u521b\u5efa"

    invoke-virtual {p2, p4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 487
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-static {p3}, Lio/github/cherwing/mixspacepp/CloneSlots;->description(I)Ljava/lang/String;

    move-result-object p5

    .line 489
    iget-object p6, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaces:Ljava/util/Set;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p7

    invoke-interface {p6, p7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p6

    if-eqz p6, :cond_0

    const-string p6, ""

    goto :goto_0

    .line 490
    :cond_0
    const-string p6, "\n\n\u8fd9\u662f\u65b0\u69fd\u4f4d\u9996\u6b21\u521b\u5efa\uff0c\u7ea6\u9700\u5341\u51e0\u79d2\uff0c\u671f\u95f4\u624b\u52bf\u64cd\u4f5c\u53ef\u80fd\u6682\u65f6\u65e0\u54cd\u5e94\uff0c\u8bf7\u8010\u5fc3\u7b49\u5f85\uff0c\u4e0d\u8981\u53cd\u590d\u6ed1\u52a8\u6216\u91cd\u542f\u3002"

    :goto_0
    new-instance p7, Ljava/lang/StringBuilder;

    invoke-direct {p7}, Ljava/lang/StringBuilder;-><init>()V

    const-string p8, "\u4e3a\u300c"

    invoke-virtual {p7, p8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p7

    invoke-virtual {p7, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string p7, "\u300d\u521b\u5efa"

    invoke-virtual {p4, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string p5, "\uff08\u7528\u6237ID "

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string p5, "\uff09\uff1f"

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    .line 487
    invoke-virtual {p2, p4}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance p4, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda9;

    invoke-direct {p4, p0, p1, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda9;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I)V

    .line 491
    const-string p1, "\u521b\u5efa"

    invoke-virtual {p2, p1, p4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 493
    const-string p2, "\u53d6\u6d88"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 494
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 495
    return-void
.end method

.method private synthetic lambda$refresh$5(Ljava/lang/String;I)V
    .locals 3

    .line 266
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->busy:Z

    .line 267
    new-instance v0, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda20;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    invoke-static {p1, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->parseRefresh(Ljava/lang/String;Ljava/util/function/Predicate;)Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;

    move-result-object v0

    .line 268
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    iget-object v2, v0, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->slotApps:Ljava/util/Map;

    invoke-interface {v1, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 269
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaces:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaces:Ljava/util/Set;

    iget-object v2, v0, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->spaces:Ljava/util/Set;

    invoke-interface {v1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 270
    if-eqz p2, :cond_0

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaces:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 271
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

    const-string p2, "\n\u8bf7\u5728 KernelSU \u7ba1\u7406\u5668\u4e2d\u7ed9 MiApp XSpace \u6388\u4e88\u8d85\u7ea7\u7528\u6237\u6743\u9650\u540e\u91cd\u8fdb\u672c\u9875\u3002"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 274
    :cond_0
    iget-object p1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->statusView:Landroid/widget/TextView;

    iget-object p2, v0, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->status:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_1

    const-string p2, "\u72b6\u6001\u672a\u77e5"

    goto :goto_0

    :cond_1
    iget-object p2, v0, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->status:Ljava/lang/String;

    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 276
    :goto_1
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->render()V

    .line 277
    return-void
.end method

.method private synthetic lambda$renameDialog$16(Landroid/widget/EditText;Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 1

    .line 522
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

    .line 523
    nop

    .line 524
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

    .line 523
    const-string p2, "\u6b63\u5728\u6539\u540d\u2026"

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->operate(Ljava/lang/String;Ljava/lang/String;)V

    .line 525
    return-void
.end method

.method private synthetic lambda$render$10(Landroid/view/View;)V
    .locals 0

    .line 380
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->refresh()V

    return-void
.end method

.method private synthetic lambda$render$6(ILandroid/view/View;)V
    .locals 0

    .line 317
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->pickApp(I)V

    return-void
.end method

.method private synthetic lambda$render$7(ILandroid/view/View;)Z
    .locals 0

    .line 319
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->confirmRemoveSpace(I)V

    const/4 p1, 0x1

    return p1
.end method

.method private synthetic lambda$render$8(Ljava/lang/String;ILandroid/view/View;)V
    .locals 0

    .line 374
    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->confirmDelete(Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic lambda$render$9(Ljava/lang/String;ILandroid/view/View;)V
    .locals 0

    .line 377
    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->cloneActions(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic lambda$su$1(Lio/github/cherwing/mixspacepp/ManagementActivity$Done;Ljava/lang/String;I)V
    .locals 0

    .line 182
    invoke-interface {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity$Done;->run(Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic lambda$su$2(Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V
    .locals 6

    .line 170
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

    .line 171
    invoke-virtual {v1, v5}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p1

    .line 172
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 173
    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    .line 174
    const/16 v3, 0x2000

    new-array v3, v3, [B

    .line 175
    :goto_0
    invoke-virtual {v2, v3}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-eq v5, v0, :cond_0

    invoke-virtual {v1, v3, v4, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 176
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I

    move-result p1

    .line 177
    new-instance v2, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 180
    goto :goto_1

    .line 178
    :catch_0
    move-exception p1

    .line 179
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    move-object v0, p1

    const/4 p1, -0x1

    .line 181
    :goto_1
    nop

    .line 182
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->main:Landroid/os/Handler;

    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, p2, v0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda0;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity$Done;Ljava/lang/String;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 183
    return-void
.end method

.method private operate(Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 564
    iget-boolean v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->busy:Z

    if-eqz v0, :cond_0

    return-void

    .line 565
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->busy:Z

    .line 566
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->statusView:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 567
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 568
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

    .line 569
    iget v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->surface:I

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->panel(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 570
    new-instance v0, Landroid/widget/ProgressBar;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    .line 571
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v1, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 572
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

    .line 574
    const/16 v0, 0xc

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v0

    const/4 v3, 0x0

    invoke-virtual {p2, v3, v0, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 575
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    invoke-virtual {p2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p2

    .line 576
    invoke-virtual {p2, v3}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 577
    invoke-virtual {p2, v3}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 578
    invoke-virtual {p2}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 579
    invoke-virtual {p2}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 581
    :cond_1
    invoke-virtual {p2}, Landroid/app/AlertDialog;->show()V

    .line 582
    new-instance v0, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda10;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/app/AlertDialog;)V

    invoke-direct {p0, p1, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->su(Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V

    .line 590
    return-void
.end method

.method private panel(I)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 120
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 121
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 122
    const/16 p1, 0x10

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 123
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result p1

    iget v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->border:I

    invoke-virtual {v0, p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 124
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

    .line 204
    new-instance v0, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;-><init>()V

    .line 205
    nop

    .line 206
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 207
    nop

    .line 208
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

    .line 209
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 210
    const-string v9, "---999---"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    const-string v10, "999"

    if-eqz v9, :cond_0

    move-object v6, v10

    goto/16 :goto_6

    .line 211
    :cond_0
    const-string v9, "---STATUS---"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    const-string v6, "status"

    goto/16 :goto_6

    .line 212
    :cond_1
    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6

    .line 213
    const/16 v9, 0x3d

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    .line 214
    if-gez v9, :cond_2

    goto/16 :goto_6

    .line 215
    :cond_2
    invoke-virtual {v8, v4, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    .line 216
    const-string v9, "space."

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    .line 217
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

    .line 218
    :catch_0
    move-exception v8

    :goto_1
    goto :goto_3

    .line 219
    :cond_3
    const-string v9, "app."

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 220
    const/4 v9, 0x4

    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    .line 221
    const/16 v9, 0x2e

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    .line 222
    if-lez v9, :cond_5

    .line 223
    :try_start_1
    invoke-virtual {v8, v4, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    .line 224
    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    .line 225
    invoke-interface {p1, v8}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    .line 226
    iget-object v9, v0, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->slotApps:Ljava/util/Map;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v11, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda7;

    invoke-direct {v11}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda7;-><init>()V

    invoke-interface {v9, v10, v11}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Set;

    invoke-interface {v9, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    .line 227
    :catch_1
    move-exception v8

    :cond_4
    :goto_2
    nop

    .line 229
    :cond_5
    :goto_3
    goto/16 :goto_6

    :cond_6
    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8

    .line 230
    const-string v9, "package:"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_c

    .line 231
    const/16 v9, 0x8

    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 232
    invoke-interface {p1, v8}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 233
    iget-object v9, v0, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->slotApps:Ljava/util/Map;

    const/16 v10, 0x3e7

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v11, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda8;

    invoke-direct {v11}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda8;-><init>()V

    invoke-interface {v9, v10, v11}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Set;

    invoke-interface {v9, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 234
    :cond_7
    goto :goto_6

    .line 239
    :cond_8
    const-string v9, "id="

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    .line 240
    if-ltz v9, :cond_a

    .line 241
    add-int/lit8 v9, v9, 0x3

    move v10, v9

    .line 242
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

    .line 243
    :cond_9
    if-le v10, v9, :cond_a

    .line 244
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

    .line 245
    :catch_2
    move-exception v9

    :goto_5
    nop

    .line 247
    :cond_a
    const/4 v9, 0x3

    if-ge v7, v9, :cond_c

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_c

    .line 248
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    if-lez v9, :cond_b

    const/16 v9, 0xa

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 249
    :cond_b
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 250
    add-int/lit8 v7, v7, 0x1

    .line 208
    :cond_c
    :goto_6
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 254
    :cond_d
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->status:Ljava/lang/String;

    .line 255
    return-object v0
.end method

.method private pickApp(I)V
    .locals 16

    .line 385
    move-object/from16 v0, p0

    move/from16 v6, p1

    invoke-virtual {v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    .line 386
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 387
    iget-object v1, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    .line 388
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

    .line 389
    iget v4, v3, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/2addr v4, v10

    if-eqz v4, :cond_0

    goto :goto_0

    .line 390
    :cond_0
    iget v4, v3, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit16 v4, v4, 0x80

    if-eqz v4, :cond_1

    goto :goto_0

    .line 391
    :cond_1
    iget-object v4, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    .line 392
    :cond_2
    iget-object v4, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v7, v4}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    if-nez v4, :cond_3

    goto :goto_0

    .line 393
    :cond_3
    invoke-interface {v8, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 394
    goto :goto_0

    .line 395
    :cond_4
    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda12;

    invoke-direct {v1, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda12;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    invoke-static {v8, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 396
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 398
    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 399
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

    .line 400
    iget v2, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->surface:I

    invoke-direct {v0, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->panel(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 401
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

    .line 403
    const/4 v13, 0x4

    invoke-direct {v0, v13}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    invoke-virtual {v2, v9, v9, v9, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 404
    new-instance v14, Landroid/widget/EditText;

    invoke-direct {v14, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 405
    const-string v2, "\u641c\u7d22\u5e94\u7528"

    invoke-virtual {v14, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 406
    invoke-virtual {v14, v10}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 407
    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {v14, v2}, Landroid/widget/EditText;->setTextSize(F)V

    .line 408
    iget v2, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    invoke-virtual {v14, v2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 409
    iget v2, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v14, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 410
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 411
    iget v3, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->background:I

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 412
    const/16 v15, 0xc

    invoke-direct {v0, v15}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 413
    invoke-direct {v0, v10}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    iget v4, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->border:I

    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 414
    invoke-virtual {v14, v2}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 415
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

    .line 416
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 417
    invoke-direct {v0, v12}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 418
    invoke-virtual {v1, v14, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 419
    new-instance v10, Landroid/widget/ListView;

    invoke-direct {v10, v0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 420
    invoke-virtual {v10, v9}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 421
    const v2, 0x106000d

    invoke-virtual {v10, v2}, Landroid/widget/ListView;->setSelector(I)V

    .line 422
    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$1;

    invoke-direct {v2, v0, v11, v7}, Lio/github/cherwing/mixspacepp/ManagementActivity$1;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;Landroid/content/pm/PackageManager;)V

    .line 455
    invoke-virtual {v10, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 456
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x1a4

    invoke-direct {v0, v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v10, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 459
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 460
    invoke-virtual {v3, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 461
    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v7

    .line 462
    invoke-virtual {v7}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 463
    invoke-virtual {v7}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    new-instance v4, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v4, v9}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v3, v4}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 465
    :cond_5
    iget v4, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    const/4 v5, 0x0

    move-object v3, v2

    const-string v2, "\u53d6\u6d88"

    move-object v9, v3

    const/16 v3, 0xf

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 466
    const v2, 0x800005

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 467
    invoke-direct {v0, v13}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v15}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v13}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v12}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 468
    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda13;

    invoke-direct {v2, v7}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda13;-><init>(Landroid/app/AlertDialog;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 469
    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$2;

    invoke-direct {v1, v0, v11, v8, v9}, Lio/github/cherwing/mixspacepp/ManagementActivity$2;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;Ljava/util/List;Landroid/widget/BaseAdapter;)V

    invoke-virtual {v14, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 482
    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda14;

    invoke-direct {v1, v0, v11, v7, v6}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda14;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;Landroid/app/AlertDialog;I)V

    invoke-virtual {v10, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 496
    invoke-virtual {v7}, Landroid/app/AlertDialog;->show()V

    .line 497
    return-void
.end method

.method private refresh()V
    .locals 2

    .line 261
    iget-boolean v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->busy:Z

    if-eqz v0, :cond_0

    return-void

    .line 262
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->busy:Z

    .line 263
    nop

    .line 265
    new-instance v0, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda16;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    const-string v1, "/data/adb/modules/mi_xspace_pp/bin/miapp list; echo ---999---; cmd package list packages --user 999 2>/dev/null; echo ---STATUS---; /data/adb/modules/mi_xspace_pp/bin/miapp status 2>&1"

    invoke-direct {p0, v1, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->su(Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V

    .line 278
    return-void
.end method

.method private renameDialog(Ljava/lang/String;I)V
    .locals 6

    .line 515
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 516
    const-string v1, "\u7559\u7a7a\u6062\u590d\u9ed8\u8ba4\u540d\u79f0"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 517
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 518
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->ctx()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 519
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

    .line 520
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda19;

    invoke-direct {v2, p0, v0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda19;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/widget/EditText;Ljava/lang/String;I)V

    .line 521
    const-string p1, "\u4fdd\u5b58"

    invoke-virtual {v1, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 526
    const-string p2, "\u53d6\u6d88"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 527
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 528
    return-void
.end method

.method private render()V
    .locals 16

    .line 288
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

    .line 289
    :cond_0
    const-string v0, "\u5206\u8eab\u69fd\u4f4d"

    invoke-direct {v1, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->card(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 290
    const/16 v2, 0x3e7

    :goto_1
    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x41800000    # 16.0f

    const/16 v10, 0x10

    const/16 v3, 0x3df

    const-string v11, " \u00b7 "

    const/4 v13, -0x2

    const/4 v14, 0x4

    const/4 v15, 0x0

    if-lt v2, v3, :cond_6

    .line 291
    nop

    .line 292
    iget-object v4, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Set;

    .line 293
    iget-object v5, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaces:Ljava/util/Set;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x1

    if-nez v5, :cond_2

    invoke-interface {v4}, Ljava/util/Set;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_2

    :cond_1
    const/4 v5, 0x0

    goto :goto_3

    :cond_2
    :goto_2
    const/4 v5, 0x1

    .line 294
    :goto_3
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 295
    invoke-virtual {v3, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 296
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 297
    invoke-direct {v1, v14}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v10

    const/16 v12, 0xa

    invoke-direct {v1, v12}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v7

    invoke-direct {v1, v14}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v14

    invoke-direct {v1, v12}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v12

    invoke-virtual {v3, v10, v7, v14, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 298
    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v7

    .line 299
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 300
    invoke-static {v2}, Lio/github/cherwing/mixspacepp/CloneSlots;->description(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 301
    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 302
    iget v9, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 303
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v10, v9, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 304
    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 305
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 306
    if-eqz v5, :cond_3

    const-string v10, "\u5df2\u521b\u5efa\u7a7a\u95f4"

    goto :goto_4

    :cond_3
    const-string v10, "\u672a\u521b\u5efa\u7a7a\u95f4"

    .line 307
    :goto_4
    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v4

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "\u7528\u6237ID "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v10, " \u4e2a\u5e94\u7528\u5206\u8eab"

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 306
    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 308
    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 309
    iget v4, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 310
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 311
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v15, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 312
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 313
    const-string v7, "\u203a"

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 314
    const/high16 v7, 0x41b00000    # 22.0f

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 315
    iget v7, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 316
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 317
    new-instance v4, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda1;

    invoke-direct {v4, v1, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda1;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;I)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 318
    if-eqz v5, :cond_4

    const/16 v4, 0x3e7

    if-eq v2, v4, :cond_4

    .line 319
    new-instance v4, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda2;

    invoke-direct {v4, v1, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda2;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;I)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 320
    :cond_4
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 321
    const/16 v3, 0x3df

    if-le v2, v3, :cond_5

    .line 322
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 323
    iget v4, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->border:I

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 324
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 290
    :cond_5
    add-int/lit8 v2, v2, -0x1

    goto/16 :goto_1

    .line 327
    :cond_6
    const-string v0, "\u5df2\u6709\u5206\u8eab"

    invoke-direct {v1, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->card(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 328
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    .line 329
    iget-object v3, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const-string v7, "@"

    if-eqz v4, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 330
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_6
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-direct {v1, v6}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-interface {v0, v6, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/high16 v8, 0x3f800000    # 1.0f

    goto :goto_6

    :cond_7
    const/high16 v8, 0x3f800000    # 1.0f

    goto :goto_5

    .line 331
    :cond_8
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_9

    iget v5, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    const/4 v6, 0x0

    const-string v3, "\u6682\u65e0\u5206\u8eab\u5e94\u7528"

    const/16 v4, 0xe

    invoke-direct/range {v1 .. v6}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    .line 332
    :cond_9
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 333
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 334
    nop

    .line 335
    iget-object v5, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v5, v6, v8}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 336
    invoke-direct {v1, v6}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_a

    goto :goto_8

    .line 335
    :cond_b
    const/4 v6, 0x0

    .line 337
    :goto_8
    if-nez v6, :cond_c

    goto :goto_7

    .line 338
    :cond_c
    nop

    .line 339
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 340
    invoke-virtual {v5, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 341
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 342
    invoke-direct {v1, v14}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v0

    const/16 v8, 0x8

    invoke-direct {v1, v8}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v12

    invoke-direct {v1, v14}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v10

    invoke-direct {v1, v8}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v14

    invoke-virtual {v5, v0, v12, v10, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 343
    new-instance v10, Landroid/widget/ImageView;

    invoke-direct {v10, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 344
    :try_start_0
    invoke-virtual {v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_9

    .line 345
    :catch_0
    move-exception v0

    :goto_9
    nop

    .line 346
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v12, 0x28

    invoke-direct {v1, v12}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v14

    invoke-direct {v1, v12}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 347
    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 348
    const/16 v10, 0xc

    invoke-direct {v1, v10}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v10

    invoke-direct {v1, v8}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v8

    invoke-virtual {v0, v10, v15, v8, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 349
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 350
    invoke-direct {v1, v6}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v4}, Lio/github/cherwing/mixspacepp/CloneSlots;->description(I)Ljava/lang/String;

    move-result-object v12

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 351
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 352
    iget v10, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 353
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 354
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 355
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, " \u00b7 \u7528\u6237ID "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 356
    const/high16 v10, 0x41400000    # 12.0f

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 357
    iget v12, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 358
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 359
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v8, v15, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 360
    const/16 v8, 0x3e7

    if-ne v4, v8, :cond_d

    .line 361
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 362
    const-string v14, "\u7cfb\u7edf\u5206\u8eab\n\u53cc\u5f00\u8bbe\u7f6e\u5220\u9664"

    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 363
    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 364
    iget v10, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 365
    const v10, 0x800005

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 366
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 367
    goto :goto_a

    .line 368
    :cond_d
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 369
    const-string v10, "\u5220\u9664"

    invoke-virtual {v0, v10}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 370
    const/high16 v10, 0x41600000    # 14.0f

    invoke-virtual {v0, v10}, Landroid/widget/Button;->setTextSize(F)V

    .line 371
    invoke-virtual {v0, v15}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 372
    const/16 v10, 0x41

    const/16 v14, 0x37

    const/16 v8, 0xbe

    invoke-static {v8, v10, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v8

    invoke-virtual {v0, v8}, Landroid/widget/Button;->setTextColor(I)V

    .line 373
    iget v8, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->surface:I

    invoke-static {v8}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/widget/Button;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 374
    new-instance v8, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda3;

    invoke-direct {v8, v1, v6, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda3;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I)V

    invoke-virtual {v0, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 375
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 377
    :goto_a
    new-instance v0, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, v1, v6, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda4;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I)V

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 378
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v0, v6, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 379
    const/16 v10, 0x10

    const/4 v14, 0x4

    goto/16 :goto_7

    .line 380
    :cond_e
    const-string v0, "\u5237\u65b0"

    invoke-direct {v1, v2, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->actionButton(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda5;

    invoke-direct {v2, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda5;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 381
    iget-object v2, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    iget v5, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    const/4 v6, 0x0

    const-string v3, "MiApp XSpace \u00b7 \u5f00\u6e90\u9879\u76ee"

    const/16 v4, 0xc

    invoke-direct/range {v1 .. v6}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 382
    return-void
.end method

.method private su(Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V
    .locals 2

    .line 167
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda18;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V

    const-string p1, "MiApp-manage"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 183
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 184
    return-void
.end method

.method private text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .locals 1

    .line 128
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 129
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 130
    int-to-float p2, p3

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 131
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 132
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, p2, p5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 133
    const/4 p2, 0x4

    invoke-direct {p0, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result p2

    int-to-float p2, p2

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-virtual {v0, p2, p3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 134
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 p4, -0x2

    invoke-direct {p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 135
    const/16 p3, 0x8

    invoke-direct {p0, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result p3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 136
    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    return-object v0
.end method


# virtual methods
.method public embed(Landroid/app/Activity;)Landroid/view/View;
    .locals 0

    .line 69
    iput-object p1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->host:Landroid/app/Activity;

    .line 70
    invoke-virtual {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->attachBaseContext(Landroid/content/Context;)V

    .line 71
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->buildContent()Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 63
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 64
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->buildContent()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->setContentView(Landroid/view/View;)V

    .line 65
    return-void
.end method

.method public refreshFromTab()V
    .locals 1

    .line 258
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->refresh()V

    :cond_0
    return-void
.end method
