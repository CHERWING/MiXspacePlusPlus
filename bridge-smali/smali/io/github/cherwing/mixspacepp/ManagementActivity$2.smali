.class Lio/github/cherwing/mixspacepp/ManagementActivity$2;
.super Ljava/lang/Object;
.source "ManagementActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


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

.field final synthetic val$adapter:Landroid/widget/BaseAdapter;

.field final synthetic val$apps:Ljava/util/List;

.field final synthetic val$shown:Ljava/util/List;


# direct methods
.method constructor <init>(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/util/List;Ljava/util/List;Landroid/widget/BaseAdapter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 463
    iput-object p1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    iput-object p2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->val$shown:Ljava/util/List;

    iput-object p3, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->val$apps:Ljava/util/List;

    iput-object p4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->val$adapter:Landroid/widget/BaseAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    .line 474
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 464
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 1

    .line 466
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 467
    iget-object p2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->val$shown:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->clear()V

    .line 468
    iget-object p2, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->val$apps:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/content/pm/ApplicationInfo;

    .line 469
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p4

    if-nez p4, :cond_0

    iget-object p4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    iget-object v0, p3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-static {p4, v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->-$$Nest$mlabel(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p4, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p4, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p4

    if-nez p4, :cond_0

    iget-object p4, p3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 470
    invoke-virtual {p4, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p4, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p4

    if-eqz p4, :cond_1

    .line 471
    :cond_0
    iget-object p4, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->val$shown:Ljava/util/List;

    invoke-interface {p4, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 469
    :cond_1
    goto :goto_0

    .line 472
    :cond_2
    iget-object p1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$2;->val$adapter:Landroid/widget/BaseAdapter;

    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 473
    return-void
.end method
