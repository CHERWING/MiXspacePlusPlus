.class public final Lio/github/cherwing/mixspacepp/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# instance fields
.field private accent:I

.field private bg:I

.field private card:I

.field private divider:I

.field private green:I

.field private ink:I

.field private management:Lio/github/cherwing/mixspacepp/ManagementActivity;

.field private muted:I

.field private pages:[Landroid/view/View;

.field private red:I

.field private statusDetail:Landroid/widget/TextView;

.field private statusDot:Landroid/widget/TextView;

.field private statusTitle:Landroid/widget/TextView;

.field private tabLabels:[Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$5UoefVq7tvMx9_QepPJuR39iJ9Y(Lio/github/cherwing/mixspacepp/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->lambda$checkStatus$8()V

    return-void
.end method

.method public static synthetic $r8$lambda$6bAbnRiGT-z9cmt57EtLRm-2uIk(Lio/github/cherwing/mixspacepp/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->lambda$homePage$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$HjqDDEWZ8r9O7eHBI2xCJZzmc-w(Lio/github/cherwing/mixspacepp/MainActivity;Lio/github/cherwing/mixspacepp/ActivationStatus;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/MainActivity;->lambda$checkStatus$7(Lio/github/cherwing/mixspacepp/ActivationStatus;)V

    return-void
.end method

.method public static synthetic $r8$lambda$K7F1MsauWjHsutlaTk0WtBcAlG0(Lio/github/cherwing/mixspacepp/MainActivity;ILandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/MainActivity;->lambda$tabBar$5(ILandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Meusf_vU6Scm0TnYlynyQyMPIdc(Lio/github/cherwing/mixspacepp/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->lambda$aboutPage$4()V

    return-void
.end method

.method public static synthetic $r8$lambda$NckLTdENG0ambvzLeP8FWrxws-8(Lio/github/cherwing/mixspacepp/MainActivity;Lio/github/cherwing/mixspacepp/ActivationStatus;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/MainActivity;->lambda$checkStatus$6(Lio/github/cherwing/mixspacepp/ActivationStatus;)V

    return-void
.end method

.method public static synthetic $r8$lambda$irj0mouteS1zxFmLrrYK3lbwRVo(Lio/github/cherwing/mixspacepp/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->lambda$aboutPage$3()V

    return-void
.end method

.method public static synthetic $r8$lambda$vWDVtqNcUSgNtLqyv5wYfZeKxCo(Lio/github/cherwing/mixspacepp/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->lambda$aboutPage$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$xof-3VeDjWODCetdmyHBM0QgBjg(Lio/github/cherwing/mixspacepp/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->lambda$homePage$1()V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private aboutPage()Landroid/view/View;
    .locals 8

    .line 113
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->pageRoot()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 114
    iget v1, p0, Lio/github/cherwing/mixspacepp/MainActivity;->ink:I

    const/4 v2, 0x1

    const-string v3, "\u5173\u4e8e"

    const/16 v4, 0x22

    invoke-direct {p0, v3, v4, v1, v2}, Lio/github/cherwing/mixspacepp/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 115
    iget v1, p0, Lio/github/cherwing/mixspacepp/MainActivity;->muted:I

    const-string v2, "\u94fe\u63a5 \u00b7 \u81f4\u8c22 \u00b7 \u8bf4\u660e"

    const/16 v3, 0xe

    const/4 v4, 0x0

    invoke-direct {p0, v2, v3, v1, v4}, Lio/github/cherwing/mixspacepp/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 116
    const/4 v2, 0x2

    invoke-direct {p0, v2}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v2

    const/4 v3, 0x6

    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v3

    const/16 v5, 0x18

    invoke-direct {p0, v5}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 117
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 119
    const-string v1, "\u94fe\u63a5"

    invoke-direct {p0, v1}, Lio/github/cherwing/mixspacepp/MainActivity;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 120
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->cardBox()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 121
    const/16 v2, 0x14

    invoke-direct {p0, v2}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v3

    const/4 v5, 0x4

    invoke-direct {p0, v5}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v2}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v5}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v3, v6, v7, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 122
    new-instance v3, Lio/github/cherwing/mixspacepp/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0}, Lio/github/cherwing/mixspacepp/MainActivity$$ExternalSyntheticLambda2;-><init>(Lio/github/cherwing/mixspacepp/MainActivity;)V

    const-string v5, "\u5728 GitHub \u67e5\u770b\u6e90\u7801"

    const-string v6, "CHERWING/MiXspacePlusPlus"

    invoke-direct {p0, v5, v6, v3}, Lio/github/cherwing/mixspacepp/MainActivity;->menuRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 124
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->dividerView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 125
    new-instance v3, Lio/github/cherwing/mixspacepp/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v3, p0}, Lio/github/cherwing/mixspacepp/MainActivity$$ExternalSyntheticLambda3;-><init>(Lio/github/cherwing/mixspacepp/MainActivity;)V

    const-string v5, "\u53cd\u9988\u95ee\u9898"

    const-string v6, "GitHub Issues"

    invoke-direct {p0, v5, v6, v3}, Lio/github/cherwing/mixspacepp/MainActivity;->menuRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 127
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->dividerView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 128
    new-instance v3, Lio/github/cherwing/mixspacepp/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0}, Lio/github/cherwing/mixspacepp/MainActivity$$ExternalSyntheticLambda4;-><init>(Lio/github/cherwing/mixspacepp/MainActivity;)V

    const-string v5, "\u539f\u9879\u76ee\uff08\u4e0a\u6e38\uff09"

    const-string v6, "isxlan0/MiAppRepeatedlyPass"

    invoke-direct {p0, v5, v6, v3}, Lio/github/cherwing/mixspacepp/MainActivity;->menuRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 130
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 132
    const-string v1, "\u81f4\u8c22"

    invoke-direct {p0, v1}, Lio/github/cherwing/mixspacepp/MainActivity;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 133
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->cardBox()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 134
    const-string v3, "\u611f\u8c22 libxposed\u3001LSPosed\u3001KernelSU\u3001Magisk \u4e0e Android Open Source Project \u63d0\u4f9b\u7684\u63a5\u53e3\u3001\u8fd0\u884c\u6846\u67b6\u4e0e\u5b9e\u73b0\u53c2\u8003\u3002\u539f\u59cb\u8f6c\u53d1\u5e93\u6765\u81ea\u9002\u914d\u8bbe\u5907\u7684 HyperOS ROM\uff1b\u5c0f\u7c73 / HyperOS \u7cfb\u7edf\u7ec4\u4ef6\u5e76\u975e\u672c\u9879\u76ee\u539f\u521b\uff0c\u5176\u6743\u5229\u5f52\u76f8\u5e94\u6743\u5229\u4eba\u3002"

    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/MainActivity;->body(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 135
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 137
    const-string v1, "\u5378\u8f7d\u8bf4\u660e"

    invoke-direct {p0, v1}, Lio/github/cherwing/mixspacepp/MainActivity;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 138
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->cardBox()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 139
    const-string v3, "\u5378\u8f7d\u4e4b\u524d\u8bf7\u5148\u5728\u300c\u5e94\u7528\u8bbe\u7f6e \u2192 \u5e94\u7528\u53cc\u5f00 \u2192 \u8bbe\u7f6e\u300d\u4e2d\u9009\u62e9\u300c\u5220\u9664\u53cc\u5f00\u8d26\u6237\u300d\uff0c\u7136\u540e\u5378\u8f7d LSP \u6a21\u5757 APK\uff0c\u6700\u540e\u5378\u8f7d Magisk / KernelSU \u6a21\u5757\uff0c\u5426\u5219\u53ef\u80fd\u5bfc\u81f4\u7cfb\u7edf\u5f02\u5e38\u3002\u5220\u9664\u53cc\u5f00\u8d26\u6237\u4f1a\u6e05\u9664\u5206\u8eab\u6570\u636e\uff0c\u8bf7\u5148\u5907\u4efd\u3002\u6a21\u5757\u5378\u8f7d\u811a\u672c\u4e0d\u4f1a\u81ea\u52a8\u6e05\u7406\u5206\u8eab\u6216\u5378\u8f7d APK\u3002"

    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/MainActivity;->body(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 140
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 142
    const-string v1, "\u514d\u8d23\u58f0\u660e"

    invoke-direct {p0, v1}, Lio/github/cherwing/mixspacepp/MainActivity;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 143
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->cardBox()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 144
    const-string v3, "1. \u4ec5\u4f9b\u5b66\u4e60\u4ea4\u6d41\uff1a\u672c\u9879\u76ee\u7528\u4e8e Android \u7cfb\u7edf\u5206\u8eab\u673a\u5236\u4e0e Xposed \u6280\u672f\u7684\u5b66\u4e60\u3001\u4ea4\u6d41\u548c\u7814\u7a76\u3002\n\n2. \u98ce\u9669\u81ea\u62c5\uff1a\u4f7f\u7528\u672c\u6a21\u5757\u53ef\u80fd\u9020\u6210\u5206\u8eab\u6570\u636e\u4e22\u5931\u3001\u5e94\u7528\u5f02\u5e38\u3001\u7cfb\u7edf\u65e0\u6cd5\u542f\u52a8\u6216\u5176\u4ed6\u635f\u5931\u3002\u4f7f\u7528\u8005\u5e94\u81ea\u884c\u8bc4\u4f30\u5e76\u627f\u62c5\u98ce\u9669\uff1b\u5728\u9002\u7528\u6cd5\u5f8b\u5141\u8bb8\u7684\u8303\u56f4\u5185\uff0c\u5f00\u53d1\u8005\u4e0d\u5bf9\u4f7f\u7528\u672c\u6a21\u5757\u5bfc\u81f4\u7684\u6570\u636e\u4e22\u5931\u3001\u7cfb\u7edf\u5f02\u5e38\u6216\u5176\u4ed6\u76f4\u63a5\u3001\u95f4\u63a5\u635f\u5931\u627f\u62c5\u8d23\u4efb\u3002\n\n3. \u81ea\u884c\u5907\u4efd\uff1a\u5b89\u88c5\u3001\u5347\u7ea7\u3001\u4f7f\u7528\u548c\u5378\u8f7d\u524d\uff0c\u8bf7\u5907\u4efd\u91cd\u8981\u6570\u636e\u5e76\u786e\u8ba4\u6062\u590d\u65b9\u6cd5\u3002\u5220\u9664\u53cc\u5f00\u8d26\u6237\u4f1a\u5220\u9664\u5206\u8eab\u6570\u636e\uff0c\u5378\u8f7d\u6a21\u5757\u4e0d\u80fd\u6062\u590d\u5df2\u5220\u9664\u7684\u6570\u636e\u3002\n\n4. \u4e0d\u4f5c\u4fdd\u8bc1\uff1a\u9879\u76ee\u6309\u73b0\u72b6\u63d0\u4f9b\uff0c\u4e0d\u4fdd\u8bc1\u9002\u914d\u6240\u6709\u8bbe\u5907\u3001\u7cfb\u7edf\u7248\u672c\u6216\u5e94\u7528\u3002\u672c\u9879\u76ee\u4e0e\u5c0f\u7c73\u53ca\u4e0a\u8ff0\u53c2\u8003\u9879\u76ee\u4e0d\u5b58\u5728\u5b98\u65b9\u5408\u4f5c\u6216\u80cc\u4e66\u5173\u7cfb\u3002\n\n\u8bf7\u5728\u4e0b\u8f7d\u3001\u5b89\u88c5\u6216\u4f7f\u7528\u672c\u6a21\u5757\u524d\uff0c\u9605\u8bfb\u5e76\u7406\u89e3\u4e0a\u8ff0\u8bf4\u660e\uff1b\u65e0\u6cd5\u63a5\u53d7\u76f8\u5173\u98ce\u9669\u65f6\uff0c\u8bf7\u52ff\u4f7f\u7528\u3002\n\n\u672c\u9879\u76ee\u539f\u521b\u4ee3\u7801\u4f7f\u7528 MIT License\uff1b\u4f9d\u8d56\u9879\u76ee\u4e0e\u7cfb\u7edf\u7ec4\u4ef6\u9075\u5faa\u5404\u81ea\u8bb8\u53ef\u8bc1\u3002"

    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/MainActivity;->body(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 145
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 147
    const/16 v1, 0xc

    iget v3, p0, Lio/github/cherwing/mixspacepp/MainActivity;->muted:I

    const-string v5, "MiXspace++ \u00b7 \u5f00\u6e90\u9879\u76ee"

    invoke-direct {p0, v5, v1, v3, v4}, Lio/github/cherwing/mixspacepp/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 148
    const/16 v3, 0x11

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 149
    invoke-direct {p0, v2}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v4, v2, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 150
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 151
    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/MainActivity;->scrollWrap(Landroid/widget/LinearLayout;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method private body(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 287
    iget v0, p0, Lio/github/cherwing/mixspacepp/MainActivity;->ink:I

    const/4 v1, 0x0

    const/16 v2, 0xe

    invoke-direct {p0, p1, v2, v0, v1}, Lio/github/cherwing/mixspacepp/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 288
    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 289
    return-object p1
.end method

.method private cardBox()Landroid/widget/LinearLayout;
    .locals 6

    .line 299
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 300
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 301
    const/16 v1, 0x14

    invoke-direct {p0, v1}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x12

    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 302
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 303
    iget v3, p0, Lio/github/cherwing/mixspacepp/MainActivity;->card:I

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 304
    invoke-direct {p0, v1}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 305
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 306
    return-object v0
.end method

.method private checkStatus()V
    .locals 3

    .line 206
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/github/cherwing/mixspacepp/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lio/github/cherwing/mixspacepp/MainActivity$$ExternalSyntheticLambda1;-><init>(Lio/github/cherwing/mixspacepp/MainActivity;)V

    const-string v2, "MiApp-status"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 220
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 221
    return-void
.end method

.method private circle(I)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 345
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 346
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 347
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 348
    return-object v0
.end method

.method private clonesPage()Landroid/view/View;
    .locals 1

    .line 108
    new-instance v0, Lio/github/cherwing/mixspacepp/ManagementActivity;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;-><init>()V

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/MainActivity;->management:Lio/github/cherwing/mixspacepp/ManagementActivity;

    .line 109
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/MainActivity;->management:Lio/github/cherwing/mixspacepp/ManagementActivity;

    invoke-virtual {v0, p0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->embed(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method private dividerView()Landroid/view/View;
    .locals 4

    .line 310
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 311
    iget v1, p0, Lio/github/cherwing/mixspacepp/MainActivity;->divider:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 312
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 313
    const/4 v2, 0x1

    invoke-direct {p0, v2}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 314
    const/16 v2, 0xe

    invoke-direct {p0, v2}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 315
    invoke-direct {p0, v2}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 316
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 317
    return-object v0
.end method

.method private dp(I)I
    .locals 1

    .line 259
    int-to-float p1, p1

    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private homePage()Landroid/view/View;
    .locals 9

    .line 64
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->pageRoot()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 65
    iget v1, p0, Lio/github/cherwing/mixspacepp/MainActivity;->ink:I

    const-string v2, "MiXspace++"

    const/16 v3, 0x22

    const/4 v4, 0x1

    invoke-direct {p0, v2, v3, v1, v4}, Lio/github/cherwing/mixspacepp/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 66
    iget v1, p0, Lio/github/cherwing/mixspacepp/MainActivity;->muted:I

    const-string v2, "\u591a\u5206\u8eab\u6a21\u5757 \u00b7 1.2.39 \u00b7 HyperOS 3 / 4"

    const/16 v3, 0xe

    const/4 v5, 0x0

    invoke-direct {p0, v2, v3, v1, v5}, Lio/github/cherwing/mixspacepp/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 67
    const/4 v2, 0x2

    invoke-direct {p0, v2}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v2

    const/4 v3, 0x6

    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v3

    const/16 v6, 0x18

    invoke-direct {p0, v6}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v1, v2, v3, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 68
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 70
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->cardBox()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 71
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 72
    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 73
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lio/github/cherwing/mixspacepp/MainActivity;->statusDot:Landroid/widget/TextView;

    .line 74
    iget-object v3, p0, Lio/github/cherwing/mixspacepp/MainActivity;->statusDot:Landroid/widget/TextView;

    iget v6, p0, Lio/github/cherwing/mixspacepp/MainActivity;->green:I

    invoke-direct {p0, v6}, Lio/github/cherwing/mixspacepp/MainActivity;->circle(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 75
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0xa

    invoke-direct {p0, v6}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v6}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v3, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 76
    invoke-direct {p0, v6}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 77
    iget-object v6, p0, Lio/github/cherwing/mixspacepp/MainActivity;->statusDot:Landroid/widget/TextView;

    invoke-virtual {v2, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    const/16 v3, 0x11

    iget v6, p0, Lio/github/cherwing/mixspacepp/MainActivity;->ink:I

    const-string v7, "\u68c0\u6d4b\u4e2d\u2026"

    invoke-direct {p0, v7, v3, v6, v4}, Lio/github/cherwing/mixspacepp/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lio/github/cherwing/mixspacepp/MainActivity;->statusTitle:Landroid/widget/TextView;

    .line 79
    iget-object v3, p0, Lio/github/cherwing/mixspacepp/MainActivity;->statusTitle:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 80
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 81
    const/16 v2, 0xd

    iget v3, p0, Lio/github/cherwing/mixspacepp/MainActivity;->muted:I

    const-string v4, ""

    invoke-direct {p0, v4, v2, v3, v5}, Lio/github/cherwing/mixspacepp/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lio/github/cherwing/mixspacepp/MainActivity;->statusDetail:Landroid/widget/TextView;

    .line 82
    iget-object v2, p0, Lio/github/cherwing/mixspacepp/MainActivity;->statusDetail:Landroid/widget/TextView;

    const/16 v3, 0x14

    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v4

    const/16 v6, 0x8

    invoke-direct {p0, v6}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v2, v4, v6, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 83
    iget-object v2, p0, Lio/github/cherwing/mixspacepp/MainActivity;->statusDetail:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 84
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 86
    const-string v1, "\u529f\u80fd"

    invoke-direct {p0, v1}, Lio/github/cherwing/mixspacepp/MainActivity;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 87
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->cardBox()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 88
    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v2

    const/4 v4, 0x4

    invoke-direct {p0, v4}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v4}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v1, v2, v5, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 89
    new-instance v2, Lio/github/cherwing/mixspacepp/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0}, Lio/github/cherwing/mixspacepp/MainActivity$$ExternalSyntheticLambda5;-><init>(Lio/github/cherwing/mixspacepp/MainActivity;)V

    const-string v3, "\u5206\u8eab\u7ba1\u7406"

    const-string v4, "\u4e5d\u4e2a\u69fd\u4f4d \u00b7 \u521b\u5efa / \u5220\u9664\u5206\u8eab"

    invoke-direct {p0, v3, v4, v2}, Lio/github/cherwing/mixspacepp/MainActivity;->menuRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 90
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->dividerView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 91
    new-instance v2, Lio/github/cherwing/mixspacepp/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lio/github/cherwing/mixspacepp/MainActivity$$ExternalSyntheticLambda6;-><init>(Lio/github/cherwing/mixspacepp/MainActivity;)V

    const-string v3, "\u53cc\u5f00\u8bbe\u7f6e"

    const-string v4, "\u7cfb\u7edf\u8bbe\u7f6e \u2192 \u5e94\u7528\u53cc\u5f00\uff0c\u4e5d\u69fd\u4f4d\u6ce8\u5165"

    invoke-direct {p0, v3, v4, v2}, Lio/github/cherwing/mixspacepp/MainActivity;->menuRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 93
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 95
    const-string v1, "\u5173\u4e8e\u6a21\u5757"

    invoke-direct {p0, v1}, Lio/github/cherwing/mixspacepp/MainActivity;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 96
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->cardBox()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 97
    const-string v2, "\u6a21\u5757\u989d\u5916\u589e\u52a0\u7cfb\u7edf\u5206\u8eab\u6570\u91cf\uff0c\u4f7f\u7cfb\u7edf\u6700\u591a\u652f\u6301 9 \u4e2a\u5206\u8eab\uff08\u7cfb\u7edf\u81ea\u5e26\u4e00\u4e2a\uff0c\u6a21\u5757\u63d0\u4f9b\u516b\u4e2a\u4f4d\u7f6e\uff1a998 / 997 / 996 / 995 / 994 / 993 / 992 / 991\uff09\u3002\u652f\u6301 HyperOS 3 / HyperOS 4 \u53cc\u517c\u5bb9\u3002"

    invoke-direct {p0, v2}, Lio/github/cherwing/mixspacepp/MainActivity;->body(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 98
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->dividerView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 99
    const-string v2, "\u7248\u672c"

    const-string v3, "1.2.39\uff0810059\uff09"

    invoke-direct {p0, v2, v3}, Lio/github/cherwing/mixspacepp/MainActivity;->infoRow(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 100
    const-string v2, "\u4f5c\u8005"

    const-string v3, "CHERWIN"

    invoke-direct {p0, v2, v3}, Lio/github/cherwing/mixspacepp/MainActivity;->infoRow(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 101
    const-string v2, "\u6a21\u5757 ID"

    const-string v3, "mi_xspace_pp"

    invoke-direct {p0, v2, v3}, Lio/github/cherwing/mixspacepp/MainActivity;->infoRow(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 102
    const-string v2, "\u5305\u540d"

    const-string v3, "io.github.cherwing.mixspacepp"

    invoke-direct {p0, v2, v3}, Lio/github/cherwing/mixspacepp/MainActivity;->infoRow(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 103
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 104
    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/MainActivity;->scrollWrap(Landroid/widget/LinearLayout;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method private infoRow(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 6

    .line 321
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 322
    const/4 v1, 0x7

    invoke-direct {p0, v1}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v1}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v1

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2, v3, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 323
    iget v1, p0, Lio/github/cherwing/mixspacepp/MainActivity;->muted:I

    const/16 v2, 0xe

    invoke-direct {p0, p1, v2, v1, v3}, Lio/github/cherwing/mixspacepp/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x54

    invoke-direct {p0, v4}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v4

    const/4 v5, -0x2

    invoke-direct {v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 324
    iget p1, p0, Lio/github/cherwing/mixspacepp/MainActivity;->ink:I

    invoke-direct {p0, p2, v2, p1, v3}, Lio/github/cherwing/mixspacepp/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p2, v3, v5, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 325
    return-object v0
.end method

.method private synthetic lambda$aboutPage$2()V
    .locals 1

    .line 123
    const-string v0, "https://github.com/CHERWING/MiXspacePlusPlus"

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/MainActivity;->open(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$aboutPage$3()V
    .locals 1

    .line 126
    const-string v0, "https://github.com/CHERWING/MiXspacePlusPlus/issues"

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/MainActivity;->open(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$aboutPage$4()V
    .locals 1

    .line 129
    const-string v0, "https://github.com/isxlan0/MiAppRepeatedlyPass"

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/MainActivity;->open(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$checkStatus$6(Lio/github/cherwing/mixspacepp/ActivationStatus;)V
    .locals 0

    .line 212
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/MainActivity;->showStatus(Lio/github/cherwing/mixspacepp/ActivationStatus;)V

    return-void
.end method

.method private synthetic lambda$checkStatus$7(Lio/github/cherwing/mixspacepp/ActivationStatus;)V
    .locals 0

    .line 215
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/MainActivity;->showStatus(Lio/github/cherwing/mixspacepp/ActivationStatus;)V

    return-void
.end method

.method private synthetic lambda$checkStatus$8()V
    .locals 4

    .line 207
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 208
    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x14

    if-ge v1, v2, :cond_2

    .line 210
    :try_start_0
    invoke-static {}, Lio/github/cherwing/mixspacepp/ActivationStatus;->read()Lio/github/cherwing/mixspacepp/ActivationStatus;

    move-result-object v2

    .line 211
    if-eqz v2, :cond_0

    iget-boolean v3, v2, Lio/github/cherwing/mixspacepp/ActivationStatus;->problem:Z

    if-nez v3, :cond_0

    .line 212
    new-instance v3, Lio/github/cherwing/mixspacepp/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0, v2}, Lio/github/cherwing/mixspacepp/MainActivity$$ExternalSyntheticLambda7;-><init>(Lio/github/cherwing/mixspacepp/MainActivity;Lio/github/cherwing/mixspacepp/ActivationStatus;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 213
    return-void

    .line 215
    :cond_0
    const/16 v3, 0x13

    if-ne v1, v3, :cond_1

    new-instance v3, Lio/github/cherwing/mixspacepp/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v3, p0, v2}, Lio/github/cherwing/mixspacepp/MainActivity$$ExternalSyntheticLambda8;-><init>(Lio/github/cherwing/mixspacepp/MainActivity;Lio/github/cherwing/mixspacepp/ActivationStatus;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 217
    :cond_1
    goto :goto_1

    .line 216
    :catchall_0
    move-exception v2

    .line 218
    :goto_1
    const-wide/16 v2, 0x12c

    :try_start_1
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 208
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 218
    :catch_0
    move-exception v0

    return-void

    .line 220
    :cond_2
    return-void
.end method

.method private synthetic lambda$homePage$0()V
    .locals 1

    .line 89
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/MainActivity;->selectTab(I)V

    return-void
.end method

.method private synthetic lambda$homePage$1()V
    .locals 0

    .line 92
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->openSettings()V

    return-void
.end method

.method static synthetic lambda$menuRow$9(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 340
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private synthetic lambda$tabBar$5(ILandroid/view/View;)V
    .locals 0

    .line 180
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/MainActivity;->selectTab(I)V

    return-void
.end method

.method private menuRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;
    .locals 5

    .line 329
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 330
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 331
    const/16 v2, 0xe

    invoke-direct {p0, v2}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v3, v4, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 332
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 333
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 334
    iget v3, p0, Lio/github/cherwing/mixspacepp/MainActivity;->ink:I

    invoke-direct {p0, p1, v1, v3, v4}, Lio/github/cherwing/mixspacepp/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 335
    const/16 p1, 0xc

    iget v1, p0, Lio/github/cherwing/mixspacepp/MainActivity;->muted:I

    invoke-direct {p0, p2, p1, v1, v4}, Lio/github/cherwing/mixspacepp/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 336
    const/4 p2, 0x3

    invoke-direct {p0, p2}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result p2

    invoke-virtual {p1, v4, p2, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 337
    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 338
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p1, v4, p2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 339
    const/16 p1, 0x16

    iget p2, p0, Lio/github/cherwing/mixspacepp/MainActivity;->muted:I

    const-string v1, "\u203a"

    invoke-direct {p0, v1, p1, p2, v4}, Lio/github/cherwing/mixspacepp/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 340
    new-instance p1, Lio/github/cherwing/mixspacepp/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {p1, p3}, Lio/github/cherwing/mixspacepp/MainActivity$$ExternalSyntheticLambda9;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 341
    return-object v0
.end method

.method private open(Ljava/lang/String;)V
    .locals 2

    .line 239
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lio/github/cherwing/mixspacepp/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 242
    goto :goto_0

    .line 240
    :catchall_0
    move-exception p1

    .line 241
    const-string p1, "\u672a\u627e\u5230\u53ef\u6253\u5f00\u94fe\u63a5\u7684\u5e94\u7528"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 243
    :goto_0
    return-void
.end method

.method private openSettings()V
    .locals 3

    .line 247
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 248
    const-string v1, "com.miui.securitycore"

    const-string v2, "com.miui.xspace.ui.activity.XSpaceSettingActivity"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 250
    invoke-virtual {p0, v0}, Lio/github/cherwing/mixspacepp/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 253
    goto :goto_0

    .line 251
    :catchall_0
    move-exception v0

    .line 252
    const-string v0, "\u8bf7\u4ece\u7cfb\u7edf\u8bbe\u7f6e \u2192 \u5e94\u7528\u53cc\u5f00\u8fdb\u5165"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 254
    :goto_0
    return-void
.end method

.method private pageRoot()Landroid/widget/LinearLayout;
    .locals 5

    .line 263
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 264
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 265
    const/16 v1, 0x10

    invoke-direct {p0, v1}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x38

    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v1

    const/16 v4, 0x78

    invoke-direct {p0, v4}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 266
    return-object v0
.end method

.method private scrollWrap(Landroid/widget/LinearLayout;)Landroid/view/View;
    .locals 2

    .line 270
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 271
    iget v1, p0, Lio/github/cherwing/mixspacepp/MainActivity;->bg:I

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 272
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 273
    invoke-virtual {v0, p1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 274
    return-object v0
.end method

.method private sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 293
    iget v0, p0, Lio/github/cherwing/mixspacepp/MainActivity;->muted:I

    const/16 v1, 0xd

    const/4 v2, 0x0

    invoke-direct {p0, p1, v1, v0, v2}, Lio/github/cherwing/mixspacepp/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 294
    const/4 v0, 0x6

    invoke-direct {p0, v0}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v0

    const/16 v1, 0x16

    invoke-direct {p0, v1}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v1

    const/16 v3, 0x8

    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 295
    return-object p1
.end method

.method private selectTab(I)V
    .locals 5

    .line 188
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lio/github/cherwing/mixspacepp/MainActivity;->pages:[Landroid/view/View;

    array-length v2, v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_4

    .line 189
    iget-object v2, p0, Lio/github/cherwing/mixspacepp/MainActivity;->pages:[Landroid/view/View;

    aget-object v2, v2, v1

    if-ne v1, p1, :cond_0

    const/4 v4, 0x0

    goto :goto_1

    :cond_0
    const/16 v4, 0x8

    :goto_1
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 190
    if-ne v1, p1, :cond_1

    goto :goto_2

    :cond_1
    const/4 v3, 0x0

    .line 191
    :goto_2
    iget-object v2, p0, Lio/github/cherwing/mixspacepp/MainActivity;->tabLabels:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    if-eqz v3, :cond_2

    const/4 v4, -0x1

    goto :goto_3

    :cond_2
    iget v4, p0, Lio/github/cherwing/mixspacepp/MainActivity;->muted:I

    :goto_3
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 192
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 193
    if-eqz v3, :cond_3

    iget v3, p0, Lio/github/cherwing/mixspacepp/MainActivity;->accent:I

    goto :goto_4

    :cond_3
    const/4 v3, 0x0

    :goto_4
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 194
    const/16 v3, 0x1a

    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 195
    iget-object v3, p0, Lio/github/cherwing/mixspacepp/MainActivity;->tabLabels:[Landroid/widget/TextView;

    aget-object v3, v3, v1

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 188
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 197
    :cond_4
    if-ne p1, v3, :cond_5

    iget-object p1, p0, Lio/github/cherwing/mixspacepp/MainActivity;->management:Lio/github/cherwing/mixspacepp/ManagementActivity;

    if-eqz p1, :cond_5

    iget-object p1, p0, Lio/github/cherwing/mixspacepp/MainActivity;->management:Lio/github/cherwing/mixspacepp/ManagementActivity;

    invoke-virtual {p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->refreshFromTab()V

    .line 198
    :cond_5
    return-void
.end method

.method private showStatus(Lio/github/cherwing/mixspacepp/ActivationStatus;)V
    .locals 3

    .line 224
    if-eqz p1, :cond_7

    iget-object v0, p0, Lio/github/cherwing/mixspacepp/MainActivity;->statusTitle:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto :goto_3

    .line 225
    :cond_0
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/MainActivity;->statusTitle:Landroid/widget/TextView;

    iget-object v1, p1, Lio/github/cherwing/mixspacepp/ActivationStatus;->title:Ljava/lang/String;

    if-nez v1, :cond_1

    const-string v1, ""

    goto :goto_0

    :cond_1
    iget-object v1, p1, Lio/github/cherwing/mixspacepp/ActivationStatus;->title:Ljava/lang/String;

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 226
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 227
    iget-object v1, p1, Lio/github/cherwing/mixspacepp/ActivationStatus;->framework:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, p1, Lio/github/cherwing/mixspacepp/ActivationStatus;->framework:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p1, Lio/github/cherwing/mixspacepp/ActivationStatus;->framework:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 228
    :cond_2
    iget-object v1, p1, Lio/github/cherwing/mixspacepp/ActivationStatus;->detail:Ljava/lang/String;

    if-eqz v1, :cond_4

    iget-object v1, p1, Lio/github/cherwing/mixspacepp/ActivationStatus;->detail:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    .line 229
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_3

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 230
    :cond_3
    iget-object v1, p1, Lio/github/cherwing/mixspacepp/ActivationStatus;->detail:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 232
    :cond_4
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/MainActivity;->statusDetail:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 233
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/MainActivity;->statusDetail:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_5

    const/4 v0, 0x0

    goto :goto_1

    :cond_5
    const/16 v0, 0x8

    :goto_1
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 234
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/MainActivity;->statusDot:Landroid/widget/TextView;

    iget-boolean p1, p1, Lio/github/cherwing/mixspacepp/ActivationStatus;->problem:Z

    if-eqz p1, :cond_6

    iget p1, p0, Lio/github/cherwing/mixspacepp/MainActivity;->red:I

    goto :goto_2

    :cond_6
    iget p1, p0, Lio/github/cherwing/mixspacepp/MainActivity;->green:I

    :goto_2
    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/MainActivity;->circle(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 235
    return-void

    .line 224
    :cond_7
    :goto_3
    return-void
.end method

.method private tabBar()Landroid/view/View;
    .locals 10

    .line 164
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 165
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 166
    const/4 v2, 0x6

    invoke-direct {p0, v2}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v3, v4, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 167
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 168
    iget v3, p0, Lio/github/cherwing/mixspacepp/MainActivity;->card:I

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 169
    const/16 v3, 0x20

    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 170
    const/4 v3, 0x1

    invoke-direct {p0, v3}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v4

    const/4 v5, 0x2

    div-int/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    iget v6, p0, Lio/github/cherwing/mixspacepp/MainActivity;->divider:I

    invoke-virtual {v2, v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 171
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 172
    const/16 v2, 0x8

    invoke-direct {p0, v2}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 173
    const/4 v2, 0x3

    new-array v4, v2, [Ljava/lang/String;

    const-string v6, "\u4e3b\u9875"

    aput-object v6, v4, v1

    const-string v6, "\u5206\u8eab"

    aput-object v6, v4, v3

    const-string v6, "\u5173\u4e8e"

    aput-object v6, v4, v5

    .line 174
    new-array v5, v2, [Landroid/widget/TextView;

    iput-object v5, p0, Lio/github/cherwing/mixspacepp/MainActivity;->tabLabels:[Landroid/widget/TextView;

    .line 175
    nop

    :goto_0
    if-ge v1, v2, :cond_0

    .line 176
    nop

    .line 177
    aget-object v5, v4, v1

    const/16 v6, 0xf

    iget v7, p0, Lio/github/cherwing/mixspacepp/MainActivity;->muted:I

    invoke-direct {p0, v5, v6, v7, v3}, Lio/github/cherwing/mixspacepp/MainActivity;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 178
    const/16 v6, 0x11

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 179
    const/16 v6, 0x1c

    invoke-direct {p0, v6}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v7

    const/16 v8, 0xa

    invoke-direct {p0, v8}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {p0, v6}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v8}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v5, v7, v9, v6, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 180
    new-instance v6, Lio/github/cherwing/mixspacepp/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v6, p0, v1}, Lio/github/cherwing/mixspacepp/MainActivity$$ExternalSyntheticLambda0;-><init>(Lio/github/cherwing/mixspacepp/MainActivity;I)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 181
    iget-object v6, p0, Lio/github/cherwing/mixspacepp/MainActivity;->tabLabels:[Landroid/widget/TextView;

    aput-object v5, v6, v1

    .line 182
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 175
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 184
    :cond_0
    return-object v0
.end method

.method private tabBarParams()Landroid/widget/FrameLayout$LayoutParams;
    .locals 2

    .line 157
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 158
    const/16 v1, 0x51

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 159
    const/16 v1, 0x1c

    invoke-direct {p0, v1}, Lio/github/cherwing/mixspacepp/MainActivity;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 160
    return-object v0
.end method

.method private text(Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .locals 1

    .line 278
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 279
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 280
    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 281
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 282
    if-eqz p4, :cond_0

    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 283
    :cond_0
    return-object v0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7

    .line 30
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 31
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p1, p1, 0x30

    const/16 v0, 0x20

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 33
    :goto_0
    if-eqz p1, :cond_1

    const-string v0, "#161616"

    goto :goto_1

    :cond_1
    const-string v0, "#F7F7F7"

    :goto_1
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lio/github/cherwing/mixspacepp/MainActivity;->bg:I

    .line 34
    if-eqz p1, :cond_2

    const-string v0, "#262626"

    goto :goto_2

    :cond_2
    const-string v0, "#FFFFFF"

    :goto_2
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lio/github/cherwing/mixspacepp/MainActivity;->card:I

    .line 35
    if-eqz p1, :cond_3

    const-string v0, "#F2F2F2"

    goto :goto_3

    :cond_3
    const-string v0, "#1A1A1A"

    :goto_3
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lio/github/cherwing/mixspacepp/MainActivity;->ink:I

    .line 36
    if-eqz p1, :cond_4

    const-string v0, "#9A9A9A"

    goto :goto_4

    :cond_4
    const-string v0, "#8A8A8A"

    :goto_4
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lio/github/cherwing/mixspacepp/MainActivity;->muted:I

    .line 37
    if-eqz p1, :cond_5

    const-string v0, "#5B9BFF"

    goto :goto_5

    :cond_5
    const-string v0, "#3482FF"

    :goto_5
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lio/github/cherwing/mixspacepp/MainActivity;->accent:I

    .line 38
    if-eqz p1, :cond_6

    const-string v0, "#333333"

    goto :goto_6

    :cond_6
    const-string v0, "#EFEFEF"

    :goto_6
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lio/github/cherwing/mixspacepp/MainActivity;->divider:I

    .line 39
    const-string v0, "#34C759"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lio/github/cherwing/mixspacepp/MainActivity;->green:I

    .line 40
    const-string v0, "#FF3B30"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lio/github/cherwing/mixspacepp/MainActivity;->red:I

    .line 41
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_7

    const/4 p1, 0x0

    goto :goto_7

    .line 42
    :cond_7
    const/16 p1, 0x2010

    .line 41
    :goto_7
    invoke-virtual {v0, p1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 44
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 45
    iget v0, p0, Lio/github/cherwing/mixspacepp/MainActivity;->bg:I

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 46
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->homePage()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->clonesPage()Landroid/view/View;

    move-result-object v3

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->aboutPage()Landroid/view/View;

    move-result-object v4

    const/4 v5, 0x3

    new-array v5, v5, [Landroid/view/View;

    aput-object v0, v5, v2

    aput-object v3, v5, v1

    const/4 v0, 0x2

    aput-object v4, v5, v0

    iput-object v5, p0, Lio/github/cherwing/mixspacepp/MainActivity;->pages:[Landroid/view/View;

    .line 47
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/MainActivity;->pages:[Landroid/view/View;

    array-length v1, v0

    const/4 v3, 0x0

    :goto_8
    if-ge v3, v1, :cond_8

    aget-object v4, v0, v3

    .line 48
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v5, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 47
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 50
    :cond_8
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->tabBar()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->tabBarParams()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 51
    invoke-virtual {p0, p1}, Lio/github/cherwing/mixspacepp/MainActivity;->setContentView(Landroid/view/View;)V

    .line 52
    invoke-direct {p0, v2}, Lio/github/cherwing/mixspacepp/MainActivity;->selectTab(I)V

    .line 53
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->checkStatus()V

    .line 54
    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 57
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 58
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/MainActivity;->checkStatus()V

    .line 59
    return-void
.end method
