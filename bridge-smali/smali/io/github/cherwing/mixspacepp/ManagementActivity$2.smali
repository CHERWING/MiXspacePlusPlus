.class Lio/github/cherwing/mixspacepp/ManagementActivity$2;
.super Landroid/widget/BaseAdapter;
.source "ManagementActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/ManagementActivity;->pickApp(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

.field final synthetic val$pm:Landroid/content/pm/PackageManager;

.field final synthetic val$shown:Ljava/util/List;


# direct methods
.method constructor <init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;Landroid/content/pm/PackageManager;)V
    .locals 0

    .line 494
    iput-object p1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    iput-object p2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->val$shown:Ljava/util/List;

    iput-object p3, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->val$pm:Landroid/content/pm/PackageManager;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 495
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->val$shown:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 496
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->val$shown:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 497
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 5

    .line 499
    iget-object p2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->val$shown:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/pm/ApplicationInfo;

    .line 500
    new-instance p2, Landroid/widget/LinearLayout;

    iget-object p3, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    invoke-direct {p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 501
    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 502
    const/16 v0, 0x10

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 503
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    const/4 v1, 0x4

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->-$$Nest$mdp(Lio/github/cherwing/mixspacepp/ManagementActivity;I)I

    move-result v0

    iget-object v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    const/16 v3, 0x8

    invoke-static {v2, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->-$$Nest$mdp(Lio/github/cherwing/mixspacepp/ManagementActivity;I)I

    move-result v2

    iget-object v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    invoke-static {v4, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->-$$Nest$mdp(Lio/github/cherwing/mixspacepp/ManagementActivity;I)I

    move-result v1

    iget-object v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    invoke-static {v4, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->-$$Nest$mdp(Lio/github/cherwing/mixspacepp/ManagementActivity;I)I

    move-result v3

    invoke-virtual {p2, v0, v2, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 504
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 505
    :try_start_0
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->val$pm:Landroid/content/pm/PackageManager;

    invoke-virtual {p1, v1}, Landroid/content/pm/ApplicationInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 506
    :goto_0
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    const/16 v3, 0x28

    invoke-static {v2, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->-$$Nest$mdp(Lio/github/cherwing/mixspacepp/ManagementActivity;I)I

    move-result v2

    iget-object v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    invoke-static {v4, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->-$$Nest$mdp(Lio/github/cherwing/mixspacepp/ManagementActivity;I)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 507
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->-$$Nest$mcolumn(Lio/github/cherwing/mixspacepp/ManagementActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 508
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    const/16 v2, 0xc

    invoke-static {v1, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->-$$Nest$mdp(Lio/github/cherwing/mixspacepp/ManagementActivity;I)I

    move-result v1

    invoke-virtual {v0, v1, p3, p3, p3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 509
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 510
    iget-object v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    iget-object v3, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-static {v2, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->-$$Nest$mlabel(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 511
    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 512
    iget-object v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    invoke-static {v2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->-$$Nest$fgetink(Lio/github/cherwing/mixspacepp/ManagementActivity;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 513
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 514
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 515
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 516
    new-instance v1, Landroid/widget/TextView;

    iget-object v3, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    invoke-direct {v1, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 517
    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 518
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 519
    iget-object p1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    invoke-static {p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->-$$Nest$fgetmuted(Lio/github/cherwing/mixspacepp/ManagementActivity;)I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 520
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 521
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 522
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 523
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p1, p3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p2, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 524
    return-object p2
.end method
