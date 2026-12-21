.class Lio/github/cherwing/mixspacepp/ManagementActivity$1;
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

    .line 419
    iput-object p1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$1;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    iput-object p2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$1;->val$shown:Ljava/util/List;

    iput-object p3, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$1;->val$pm:Landroid/content/pm/PackageManager;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 420
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$1;->val$shown:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 421
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$1;->val$shown:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 422
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 5

    .line 424
    iget-object p2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$1;->val$shown:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/pm/ApplicationInfo;

    .line 425
    new-instance p2, Landroid/widget/LinearLayout;

    iget-object p3, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$1;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    invoke-direct {p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 426
    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 427
    const/16 v0, 0x10

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 428
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$1;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    const/4 v1, 0x4

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->-$$Nest$mdp(Lio/github/cherwing/mixspacepp/ManagementActivity;I)I

    move-result v0

    iget-object v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$1;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    const/16 v3, 0x8

    invoke-static {v2, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->-$$Nest$mdp(Lio/github/cherwing/mixspacepp/ManagementActivity;I)I

    move-result v2

    iget-object v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$1;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    invoke-static {v4, v1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->-$$Nest$mdp(Lio/github/cherwing/mixspacepp/ManagementActivity;I)I

    move-result v1

    iget-object v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$1;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    invoke-static {v4, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->-$$Nest$mdp(Lio/github/cherwing/mixspacepp/ManagementActivity;I)I

    move-result v3

    invoke-virtual {p2, v0, v2, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 429
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$1;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 430
    :try_start_0
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$1;->val$pm:Landroid/content/pm/PackageManager;

    invoke-virtual {p1, v1}, Landroid/content/pm/ApplicationInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 431
    :goto_0
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$1;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    const/16 v3, 0x28

    invoke-static {v2, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->-$$Nest$mdp(Lio/github/cherwing/mixspacepp/ManagementActivity;I)I

    move-result v2

    iget-object v4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$1;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    invoke-static {v4, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->-$$Nest$mdp(Lio/github/cherwing/mixspacepp/ManagementActivity;I)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 432
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$1;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->-$$Nest$mcolumn(Lio/github/cherwing/mixspacepp/ManagementActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 433
    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$1;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    const/16 v2, 0xc

    invoke-static {v1, v2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->-$$Nest$mdp(Lio/github/cherwing/mixspacepp/ManagementActivity;I)I

    move-result v1

    invoke-virtual {v0, v1, p3, p3, p3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 434
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$1;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 435
    iget-object v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$1;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    iget-object v3, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-static {v2, v3}, Lio/github/cherwing/mixspacepp/ManagementActivity;->-$$Nest$mlabel(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 436
    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 437
    iget-object v2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$1;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    invoke-static {v2}, Lio/github/cherwing/mixspacepp/ManagementActivity;->-$$Nest$fgetink(Lio/github/cherwing/mixspacepp/ManagementActivity;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 438
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 439
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 440
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 441
    new-instance v1, Landroid/widget/TextView;

    iget-object v3, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$1;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    invoke-direct {v1, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 442
    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 443
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 444
    iget-object p1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$1;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    invoke-static {p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->-$$Nest$fgetmuted(Lio/github/cherwing/mixspacepp/ManagementActivity;)I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 445
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 446
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 447
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 448
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p1, p3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p2, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 449
    return-object p2
.end method
