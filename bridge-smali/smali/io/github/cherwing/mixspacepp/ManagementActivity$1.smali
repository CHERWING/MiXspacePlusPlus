.class Lio/github/cherwing/mixspacepp/ManagementActivity$1;
.super Ljava/lang/Object;
.source "ManagementActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/ManagementActivity;->render()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;


# direct methods
.method constructor <init>(Lio/github/cherwing/mixspacepp/ManagementActivity;)V
    .locals 0

    .line 384
    iput-object p1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$1;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 388
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 389
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$1;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/ManagementActivity;->-$$Nest$fgetcloneQuery(Lio/github/cherwing/mixspacepp/ManagementActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$1;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    invoke-static {v0, p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->-$$Nest$fputcloneQuery(Lio/github/cherwing/mixspacepp/ManagementActivity;Ljava/lang/String;)V

    iget-object p1, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$1;->this$0:Lio/github/cherwing/mixspacepp/ManagementActivity;

    invoke-static {p1}, Lio/github/cherwing/mixspacepp/ManagementActivity;->-$$Nest$mrender(Lio/github/cherwing/mixspacepp/ManagementActivity;)V

    .line 390
    :cond_0
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 385
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 386
    return-void
.end method
