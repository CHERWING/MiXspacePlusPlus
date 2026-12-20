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
.field private static final CLI:Ljava/lang/String; = "/data/adb/modules/miapp_xspace/bin/miapp"


# instance fields
.field private accent:I

.field private background:I

.field private border:I

.field private busy:Z

.field private content:Landroid/widget/LinearLayout;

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
.method public static synthetic $r8$lambda$0bXoysckvn-5WlPwrPvkTQIS9mw(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$render$8(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$A9xuKIWtyAa7m1_eDg30V_hQJeE(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;Landroid/app/AlertDialog;ILandroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    invoke-direct/range {p0 .. p8}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$pickApp$12(Ljava/util/List;Landroid/app/AlertDialog;ILandroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method

.method public static synthetic $r8$lambda$NkdT07JajA6tzwtNGitc_lW5d4I(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$operate$14(Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$QSB0sDwBmYqtydkPVrYfrcMfElE(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$pickApp$11(Ljava/lang/String;ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$WOBEH5riAYWaVY-9h9T3ngXwIeE(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;ILandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$render$7(Ljava/lang/String;ILandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ainFFeCcyA7bbWR9LJD3piaFeGs(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$confirmDelete$13(Ljava/lang/String;ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$cy2kEcCcEsJFjltT_ItJfsdRBzs(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;)Z
    .locals 0

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->isUserApp(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$niwLkhOouspMd1ZoQTXaf3mBBXo(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$su$2(Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V

    return-void
.end method

.method public static synthetic $r8$lambda$pYcvJPe0DmKZzdViqtDeUCiTNo4(Lio/github/cherwing/mixspacepp/ManagementActivity;Landroid/content/pm/ApplicationInfo;Landroid/content/pm/ApplicationInfo;)I
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$pickApp$9(Landroid/content/pm/ApplicationInfo;Landroid/content/pm/ApplicationInfo;)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$utldQyqPasRP-Jj1Z8rO1B2QtQg(Lio/github/cherwing/mixspacepp/ManagementActivity;ILandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->lambda$render$6(ILandroid/view/View;)V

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

    .line 149
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 150
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 151
    const/high16 p2, 0x41600000    # 14.0f

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setTextSize(F)V

    .line 152
    const/4 p2, 0x0

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 153
    iget p2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->accent:I

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setTextColor(I)V

    .line 154
    iget p2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->surface:I

    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 155
    const/16 p2, 0x30

    invoke-direct {p0, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setMinHeight(I)V

    .line 156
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

    .line 157
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p2, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 158
    return-object v0
.end method

.method private buildContent()Landroid/view/View;
    .locals 11

    .line 72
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

    .line 74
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

    .line 75
    if-eqz v1, :cond_2

    const-string v2, "#262626"

    goto :goto_2

    :cond_2
    const-string v2, "#FFFFFF"

    :goto_2
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->surface:I

    .line 76
    if-eqz v1, :cond_3

    const-string v2, "#F5F5F5"

    goto :goto_3

    :cond_3
    const-string v2, "#1A1A1A"

    :goto_3
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    .line 77
    if-eqz v1, :cond_4

    const-string v2, "#9A9A9A"

    goto :goto_4

    :cond_4
    const-string v2, "#8A8A8A"

    :goto_4
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    .line 78
    if-eqz v1, :cond_5

    const-string v2, "#5B9BFF"

    goto :goto_5

    :cond_5
    const-string v2, "#3482FF"

    :goto_5
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->accent:I

    .line 79
    if-eqz v1, :cond_6

    const-string v2, "#333333"

    goto :goto_6

    :cond_6
    const-string v2, "#EFEFEF"

    :goto_6
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->border:I

    .line 80
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v7

    .line 81
    iget v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->background:I

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 82
    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda4;

    invoke-direct {v2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda4;-><init>()V

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 87
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 88
    invoke-virtual {v2, v6}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 89
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v4

    iput-object v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    .line 90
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

    .line 91
    iget-object v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v8, -0x2

    const/4 v9, -0x1

    invoke-direct {v5, v9, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 92
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    invoke-virtual {v7}, Landroid/widget/LinearLayout;->requestApplyInsets()V

    .line 94
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-eqz v2, :cond_8

    .line 95
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    if-eqz v1, :cond_7

    goto :goto_7

    .line 96
    :cond_7
    const/16 v3, 0x2010

    .line 95
    :goto_7
    invoke-virtual {v2, v3}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 98
    :cond_8
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    iget v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    const/4 v5, 0x1

    const-string v2, "\u5206\u8eab\u7ba1\u7406"

    const/16 v3, 0x1e

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    .line 99
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    iget v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    const/4 v5, 0x0

    const-string v2, "\u4e5d\u4e2a\u5206\u8eab\u69fd\u4f4d \u00b7 \u70b9\u69fd\u4f4d\u9009\u5e94\u7528\u521b\u5efa"

    const/16 v3, 0xe

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    .line 100
    const-string v1, "\u8fd0\u884c\u72b6\u6001"

    invoke-direct {p0, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->card(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 101
    iget v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    const-string v2, "\u6b63\u5728\u8bfb\u53d6\u5206\u8eab\u72b6\u6001\u2026\uff08\u9700\u8981\u7ed9\u672c\u5e94\u7528\u6388\u4e88 KernelSU \u8d85\u7ea7\u7528\u6237\u6743\u9650\uff09"

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->statusView:Landroid/widget/TextView;

    .line 103
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->statusView:Landroid/widget/TextView;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 104
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->refresh()V

    .line 105
    return-object v7
.end method

.method private card(Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 6

    .line 138
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 139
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

    .line 140
    iget v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->surface:I

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->panel(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 141
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v0, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 142
    invoke-direct {p0, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 143
    iget-object v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 144
    if-eqz p1, :cond_0

    iget v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    const/4 v5, 0x1

    const/16 v3, 0x12

    move-object v0, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    .line 145
    :cond_0
    return-object v1
.end method

.method private column()Landroid/widget/LinearLayout;
    .locals 2

    .line 111
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 112
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 113
    return-object v0
.end method

.method private confirmDelete(Ljava/lang/String;I)V
    .locals 5

    .line 492
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 493
    const-string v1, "\u786e\u8ba4\u5220\u9664\u5206\u8eab"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 494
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

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda15;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I)V

    .line 496
    const-string p1, "\u5220\u9664"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 498
    const-string p2, "\u53d6\u6d88"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 499
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 500
    return-void
.end method

.method private dp(I)I
    .locals 1

    .line 108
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

    .line 185
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    .line 186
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

    .line 188
    :catch_0
    move-exception p1

    .line 189
    return v0
.end method

.method private label(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 279
    :try_start_0
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 280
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

    .line 281
    :catch_0
    move-exception v0

    return-object p1
.end method

.method static synthetic lambda$buildContent$0(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 4

    .line 83
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v1

    .line 84
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result v2

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v3

    .line 83
    invoke-virtual {p0, v0, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 85
    invoke-virtual {p1}, Landroid/view/WindowInsets;->consumeSystemWindowInsets()Landroid/view/WindowInsets;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$confirmDelete$13(Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    .line 496
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "/data/adb/modules/miapp_xspace/bin/miapp remove "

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

.method private synthetic lambda$operate$14(Ljava/lang/String;I)V
    .locals 2

    .line 507
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->busy:Z

    .line 508
    if-nez p2, :cond_0

    const-string p2, "\u64cd\u4f5c\u5b8c\u6210"

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u64cd\u4f5c\u5931\u8d25\uff08exit="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\uff09"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_0
    const/4 v0, 0x1

    invoke-static {p0, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p2

    .line 509
    invoke-virtual {p2}, Landroid/widget/Toast;->show()V

    .line 510
    iget-object p2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->statusView:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 511
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->refresh()V

    .line 512
    return-void
.end method

.method static synthetic lambda$parseRefresh$3(Ljava/lang/Integer;)Ljava/util/Set;
    .locals 0

    .line 223
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$parseRefresh$4(Ljava/lang/Integer;)Ljava/util/Set;
    .locals 0

    .line 230
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$pickApp$10(Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 462
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method

.method private synthetic lambda$pickApp$11(Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .locals 0

    .line 483
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "/data/adb/modules/miapp_xspace/bin/miapp create "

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

.method private synthetic lambda$pickApp$12(Ljava/util/List;Landroid/app/AlertDialog;ILandroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 477
    invoke-interface {p1, p6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/pm/ApplicationInfo;

    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 478
    invoke-virtual {p2}, Landroid/app/AlertDialog;->dismiss()V

    .line 479
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 480
    const-string p4, "\u786e\u8ba4\u521b\u5efa"

    invoke-virtual {p2, p4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 481
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-static {p3}, Lio/github/cherwing/mixspacepp/CloneSlots;->description(I)Ljava/lang/String;

    move-result-object p5

    new-instance p6, Ljava/lang/StringBuilder;

    invoke-direct {p6}, Ljava/lang/StringBuilder;-><init>()V

    const-string p7, "\u4e3a\u300c"

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string p6, "\u300d\u521b\u5efa"

    invoke-virtual {p4, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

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

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance p4, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda8;

    invoke-direct {p4, p0, p1, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda8;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I)V

    .line 483
    const-string p1, "\u521b\u5efa"

    invoke-virtual {p2, p1, p4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 485
    const-string p2, "\u53d6\u6d88"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 486
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 487
    return-void
.end method

.method private synthetic lambda$pickApp$9(Landroid/content/pm/ApplicationInfo;Landroid/content/pm/ApplicationInfo;)I
    .locals 0

    .line 389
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

.method private synthetic lambda$refresh$5(Ljava/lang/String;I)V
    .locals 3

    .line 263
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->busy:Z

    .line 264
    new-instance v0, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda14;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    invoke-static {p1, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->parseRefresh(Ljava/lang/String;Ljava/util/function/Predicate;)Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;

    move-result-object v0

    .line 265
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    iget-object v2, v0, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->slotApps:Ljava/util/Map;

    invoke-interface {v1, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 266
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaces:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaces:Ljava/util/Set;

    iget-object v2, v0, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->spaces:Ljava/util/Set;

    invoke-interface {v1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 267
    if-eqz p2, :cond_0

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->spaces:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 268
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

    .line 271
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

    .line 273
    :goto_1
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->render()V

    .line 274
    return-void
.end method

.method private synthetic lambda$render$6(ILandroid/view/View;)V
    .locals 0

    .line 314
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->pickApp(I)V

    return-void
.end method

.method private synthetic lambda$render$7(Ljava/lang/String;ILandroid/view/View;)V
    .locals 0

    .line 369
    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->confirmDelete(Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic lambda$render$8(Landroid/view/View;)V
    .locals 0

    .line 374
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->refresh()V

    return-void
.end method

.method static synthetic lambda$su$1(Lio/github/cherwing/mixspacepp/ManagementActivity$Done;Ljava/lang/String;I)V
    .locals 0

    .line 179
    invoke-interface {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity$Done;->run(Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic lambda$su$2(Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V
    .locals 6

    .line 167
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

    .line 168
    invoke-virtual {v1, v5}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p1

    .line 169
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 170
    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    .line 171
    const/16 v3, 0x2000

    new-array v3, v3, [B

    .line 172
    :goto_0
    invoke-virtual {v2, v3}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-eq v5, v0, :cond_0

    invoke-virtual {v1, v3, v4, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 173
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I

    move-result p1

    .line 174
    new-instance v2, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 177
    goto :goto_1

    .line 175
    :catch_0
    move-exception p1

    .line 176
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    move-object v0, p1

    const/4 p1, -0x1

    .line 178
    :goto_1
    nop

    .line 179
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->main:Landroid/os/Handler;

    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, p2, v0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda0;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity$Done;Ljava/lang/String;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 180
    return-void
.end method

.method private operate(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 503
    iget-boolean v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->busy:Z

    if-eqz v0, :cond_0

    return-void

    .line 504
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->busy:Z

    .line 505
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->statusView:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 506
    new-instance p2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda7;

    invoke-direct {p2, p0}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda7;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->su(Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V

    .line 513
    return-void
.end method

.method private panel(I)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 117
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 118
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 119
    const/16 p1, 0x10

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 120
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result p1

    iget v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->border:I

    invoke-virtual {v0, p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 121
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

    .line 201
    new-instance v0, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;-><init>()V

    .line 202
    nop

    .line 203
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 204
    nop

    .line 205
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

    .line 206
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 207
    const-string v9, "---999---"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    const-string v10, "999"

    if-eqz v9, :cond_0

    move-object v6, v10

    goto/16 :goto_6

    .line 208
    :cond_0
    const-string v9, "---STATUS---"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    const-string v6, "status"

    goto/16 :goto_6

    .line 209
    :cond_1
    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6

    .line 210
    const/16 v9, 0x3d

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    .line 211
    if-gez v9, :cond_2

    goto/16 :goto_6

    .line 212
    :cond_2
    invoke-virtual {v8, v4, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    .line 213
    const-string v9, "space."

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    .line 214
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

    .line 215
    :catch_0
    move-exception v8

    :goto_1
    goto :goto_3

    .line 216
    :cond_3
    const-string v9, "app."

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 217
    const/4 v9, 0x4

    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    .line 218
    const/16 v9, 0x2e

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    .line 219
    if-lez v9, :cond_5

    .line 220
    :try_start_1
    invoke-virtual {v8, v4, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    .line 221
    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    .line 222
    invoke-interface {p1, v8}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    .line 223
    iget-object v9, v0, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->slotApps:Ljava/util/Map;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v11, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda5;

    invoke-direct {v11}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda5;-><init>()V

    invoke-interface {v9, v10, v11}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Set;

    invoke-interface {v9, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    .line 224
    :catch_1
    move-exception v8

    :cond_4
    :goto_2
    nop

    .line 226
    :cond_5
    :goto_3
    goto/16 :goto_6

    :cond_6
    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8

    .line 227
    const-string v9, "package:"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_c

    .line 228
    const/16 v9, 0x8

    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 229
    invoke-interface {p1, v8}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 230
    iget-object v9, v0, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->slotApps:Ljava/util/Map;

    const/16 v10, 0x3e7

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v11, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda6;

    invoke-direct {v11}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda6;-><init>()V

    invoke-interface {v9, v10, v11}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Set;

    invoke-interface {v9, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 231
    :cond_7
    goto :goto_6

    .line 236
    :cond_8
    const-string v9, "id="

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    .line 237
    if-ltz v9, :cond_a

    .line 238
    add-int/lit8 v9, v9, 0x3

    move v10, v9

    .line 239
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

    .line 240
    :cond_9
    if-le v10, v9, :cond_a

    .line 241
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

    .line 242
    :catch_2
    move-exception v9

    :goto_5
    nop

    .line 244
    :cond_a
    const/4 v9, 0x3

    if-ge v7, v9, :cond_c

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_c

    .line 245
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    if-lez v9, :cond_b

    const/16 v9, 0xa

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 246
    :cond_b
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 247
    add-int/lit8 v7, v7, 0x1

    .line 205
    :cond_c
    :goto_6
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 251
    :cond_d
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->status:Ljava/lang/String;

    .line 252
    return-object v0
.end method

.method private pickApp(I)V
    .locals 16

    .line 379
    move-object/from16 v0, p0

    move/from16 v6, p1

    invoke-virtual {v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    .line 380
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 381
    iget-object v1, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    .line 382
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

    .line 383
    iget v4, v3, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/2addr v4, v10

    if-eqz v4, :cond_0

    goto :goto_0

    .line 384
    :cond_0
    iget v4, v3, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit16 v4, v4, 0x80

    if-eqz v4, :cond_1

    goto :goto_0

    .line 385
    :cond_1
    iget-object v4, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    .line 386
    :cond_2
    iget-object v4, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v7, v4}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    if-nez v4, :cond_3

    goto :goto_0

    .line 387
    :cond_3
    invoke-interface {v8, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 388
    goto :goto_0

    .line 389
    :cond_4
    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda9;

    invoke-direct {v1, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda9;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    invoke-static {v8, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 390
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 392
    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 393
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

    .line 394
    iget v2, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->surface:I

    invoke-direct {v0, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->panel(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 395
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

    .line 397
    const/4 v13, 0x4

    invoke-direct {v0, v13}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    invoke-virtual {v2, v9, v9, v9, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 398
    new-instance v14, Landroid/widget/EditText;

    invoke-direct {v14, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 399
    const-string v2, "\u641c\u7d22\u5e94\u7528"

    invoke-virtual {v14, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 400
    invoke-virtual {v14, v10}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 401
    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {v14, v2}, Landroid/widget/EditText;->setTextSize(F)V

    .line 402
    iget v2, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    invoke-virtual {v14, v2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 403
    iget v2, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v14, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 404
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 405
    iget v3, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->background:I

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 406
    const/16 v15, 0xc

    invoke-direct {v0, v15}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 407
    invoke-direct {v0, v10}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    iget v4, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->border:I

    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 408
    invoke-virtual {v14, v2}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 409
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

    .line 410
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 411
    invoke-direct {v0, v12}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 412
    invoke-virtual {v1, v14, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 413
    new-instance v10, Landroid/widget/ListView;

    invoke-direct {v10, v0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 414
    invoke-virtual {v10, v9}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 415
    const v2, 0x106000d

    invoke-virtual {v10, v2}, Landroid/widget/ListView;->setSelector(I)V

    .line 416
    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$1;

    invoke-direct {v2, v0, v11, v7}, Lio/github/cherwing/mixspacepp/ManagementActivity$1;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;Landroid/content/pm/PackageManager;)V

    .line 449
    invoke-virtual {v10, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 450
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x1a4

    invoke-direct {v0, v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v10, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 453
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 454
    invoke-virtual {v3, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 455
    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v7

    .line 456
    invoke-virtual {v7}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 457
    invoke-virtual {v7}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    new-instance v4, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v4, v9}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v3, v4}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 459
    :cond_5
    iget v4, v0, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    const/4 v5, 0x0

    move-object v3, v2

    const-string v2, "\u53d6\u6d88"

    move-object v9, v3

    const/16 v3, 0xf

    invoke-direct/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 460
    const v2, 0x800005

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 461
    invoke-direct {v0, v13}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v15}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v13}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v12}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 462
    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda10;

    invoke-direct {v2, v7}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda10;-><init>(Landroid/app/AlertDialog;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 463
    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$2;

    invoke-direct {v1, v0, v11, v8, v9}, Lio/github/cherwing/mixspacepp/ManagementActivity$2;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;Ljava/util/List;Landroid/widget/BaseAdapter;)V

    invoke-virtual {v14, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 476
    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda11;

    invoke-direct {v1, v0, v11, v7, v6}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda11;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;Landroid/app/AlertDialog;I)V

    invoke-virtual {v10, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 488
    invoke-virtual {v7}, Landroid/app/AlertDialog;->show()V

    .line 489
    return-void
.end method

.method private refresh()V
    .locals 2

    .line 258
    iget-boolean v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->busy:Z

    if-eqz v0, :cond_0

    return-void

    .line 259
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->busy:Z

    .line 260
    nop

    .line 262
    new-instance v0, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda12;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    const-string v1, "/data/adb/modules/miapp_xspace/bin/miapp list; echo ---999---; cmd package list packages --user 999 2>/dev/null; echo ---STATUS---; /data/adb/modules/miapp_xspace/bin/miapp status 2>&1"

    invoke-direct {p0, v1, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->su(Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V

    .line 275
    return-void
.end method

.method private render()V
    .locals 16

    .line 285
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

    .line 286
    :cond_0
    const-string v0, "\u5206\u8eab\u69fd\u4f4d"

    invoke-direct {v1, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->card(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 287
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

    if-lt v2, v3, :cond_5

    .line 288
    nop

    .line 289
    iget-object v4, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Set;

    .line 290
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

    .line 291
    :goto_3
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 292
    invoke-virtual {v7, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 293
    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 294
    invoke-direct {v1, v14}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v10

    const/16 v3, 0xa

    invoke-direct {v1, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v12

    invoke-direct {v1, v14}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v14

    invoke-direct {v1, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v3

    invoke-virtual {v7, v10, v12, v14, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 295
    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v3

    .line 296
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 297
    invoke-static {v2}, Lio/github/cherwing/mixspacepp/CloneSlots;->description(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 298
    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 299
    iget v9, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 300
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v10, v9, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 301
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 302
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 303
    if-eqz v5, :cond_3

    const-string v5, "\u5df2\u521b\u5efa\u7a7a\u95f4"

    goto :goto_4

    :cond_3
    const-string v5, "\u672a\u521b\u5efa\u7a7a\u95f4"

    .line 304
    :goto_4
    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v4

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u7528\u6237ID "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u4e2a\u5e94\u7528\u5206\u8eab"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 303
    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 305
    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 306
    iget v4, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 307
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 308
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v15, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 309
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 310
    const-string v4, "\u203a"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 311
    const/high16 v4, 0x41b00000    # 22.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 312
    iget v4, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 313
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 314
    new-instance v3, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda1;

    invoke-direct {v3, v1, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda1;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;I)V

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 315
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 316
    const/16 v3, 0x3df

    if-le v2, v3, :cond_4

    .line 317
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 318
    iget v4, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->border:I

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 319
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 287
    :cond_4
    add-int/lit8 v2, v2, -0x1

    goto/16 :goto_1

    .line 322
    :cond_5
    const-string v0, "\u5df2\u6709\u5206\u8eab"

    invoke-direct {v1, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->card(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 323
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    .line 324
    iget-object v3, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->slotApps:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const-string v7, "@"

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 325
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_6
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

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

    :cond_6
    const/high16 v8, 0x3f800000    # 1.0f

    goto :goto_5

    .line 326
    :cond_7
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_8

    iget v5, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    const/4 v6, 0x0

    const-string v3, "\u6682\u65e0\u5206\u8eab\u5e94\u7528"

    const/16 v4, 0xe

    invoke-direct/range {v1 .. v6}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    .line 327
    :cond_8
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 328
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 329
    nop

    .line 330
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

    :cond_9
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 331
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

    if-eqz v8, :cond_9

    goto :goto_8

    .line 330
    :cond_a
    const/4 v6, 0x0

    .line 332
    :goto_8
    if-nez v6, :cond_b

    goto :goto_7

    .line 333
    :cond_b
    nop

    .line 334
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 335
    invoke-virtual {v5, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 336
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 337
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

    .line 338
    new-instance v10, Landroid/widget/ImageView;

    invoke-direct {v10, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 339
    :try_start_0
    invoke-virtual {v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_9

    .line 340
    :catch_0
    move-exception v0

    :goto_9
    nop

    .line 341
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v12, 0x28

    invoke-direct {v1, v12}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v14

    invoke-direct {v1, v12}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 342
    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 343
    const/16 v10, 0xc

    invoke-direct {v1, v10}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v10

    invoke-direct {v1, v8}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result v8

    invoke-virtual {v0, v10, v15, v8, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 344
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 345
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

    .line 346
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 347
    iget v10, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->ink:I

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 348
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 349
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 350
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

    .line 351
    const/high16 v10, 0x41400000    # 12.0f

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 352
    iget v12, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 353
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 354
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v8, v15, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 355
    const/16 v8, 0x3e7

    if-ne v4, v8, :cond_c

    .line 356
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 357
    const-string v4, "\u7cfb\u7edf\u5206\u8eab\n\u53cc\u5f00\u8bbe\u7f6e\u5220\u9664"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 358
    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 359
    iget v4, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 360
    const v4, 0x800005

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 361
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 362
    goto :goto_a

    .line 363
    :cond_c
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 364
    const-string v10, "\u5220\u9664"

    invoke-virtual {v0, v10}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 365
    const/high16 v10, 0x41600000    # 14.0f

    invoke-virtual {v0, v10}, Landroid/widget/Button;->setTextSize(F)V

    .line 366
    invoke-virtual {v0, v15}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 367
    const/16 v10, 0x41

    const/16 v14, 0x37

    const/16 v8, 0xbe

    invoke-static {v8, v10, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v8

    invoke-virtual {v0, v8}, Landroid/widget/Button;->setTextColor(I)V

    .line 368
    iget v8, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->surface:I

    invoke-static {v8}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/widget/Button;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 369
    new-instance v8, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda2;

    invoke-direct {v8, v1, v6, v4}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda2;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;I)V

    invoke-virtual {v0, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 370
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 372
    :goto_a
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v0, v4, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 373
    const/16 v10, 0x10

    const/4 v14, 0x4

    goto/16 :goto_7

    .line 374
    :cond_d
    const-string v0, "\u5237\u65b0"

    invoke-direct {v1, v2, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->actionButton(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda3;

    invoke-direct {v2, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda3;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 375
    iget-object v2, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    iget v5, v1, Lio/github/cherwing/mixspacepp/ManagementActivity;->muted:I

    const/4 v6, 0x0

    const-string v3, "MiApp XSpace \u00b7 \u5f00\u6e90\u9879\u76ee"

    const/16 v4, 0xc

    invoke-direct/range {v1 .. v6}, Lio/github/cherwing/mixspacepp/ManagementActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 376
    return-void
.end method

.method private su(Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V
    .locals 2

    .line 164
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity$$ExternalSyntheticLambda13;-><init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;Lio/github/cherwing/mixspacepp/ManagementActivity$Done;)V

    const-string p1, "MiApp-manage"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 180
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 181
    return-void
.end method

.method private text(Landroid/widget/LinearLayout;Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .locals 1

    .line 125
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 126
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 127
    int-to-float p2, p3

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 128
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 129
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, p2, p5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 130
    const/4 p2, 0x4

    invoke-direct {p0, p2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result p2

    int-to-float p2, p2

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-virtual {v0, p2, p3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 131
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 p4, -0x2

    invoke-direct {p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 132
    const/16 p3, 0x8

    invoke-direct {p0, p3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->dp(I)I

    move-result p3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 133
    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 134
    return-object v0
.end method


# virtual methods
.method public embed(Landroid/app/Activity;)Landroid/view/View;
    .locals 0

    .line 67
    invoke-virtual {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->attachBaseContext(Landroid/content/Context;)V

    .line 68
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->buildContent()Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 61
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 62
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->buildContent()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->setContentView(Landroid/view/View;)V

    .line 63
    return-void
.end method

.method public refreshFromTab()V
    .locals 1

    .line 255
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity;->content:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->refresh()V

    :cond_0
    return-void
.end method
