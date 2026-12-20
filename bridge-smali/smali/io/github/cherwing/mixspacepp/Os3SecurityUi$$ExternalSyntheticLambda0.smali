.class public final synthetic Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/CheckBox;

.field public final synthetic f$1:Landroid/content/SharedPreferences;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:I

.field public final synthetic f$4:Ljava/lang/Object;

.field public final synthetic f$5:Landroid/content/Intent;

.field public final synthetic f$6:Landroid/content/Intent;

.field public final synthetic f$7:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/CheckBox;Landroid/content/SharedPreferences;Ljava/lang/String;ILjava/lang/Object;Landroid/content/Intent;Landroid/content/Intent;Landroid/content/Context;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda0;->f$0:Landroid/widget/CheckBox;

    iput-object p2, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda0;->f$1:Landroid/content/SharedPreferences;

    iput-object p3, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iput p4, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda0;->f$3:I

    iput-object p5, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda0;->f$4:Ljava/lang/Object;

    iput-object p6, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda0;->f$5:Landroid/content/Intent;

    iput-object p7, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda0;->f$6:Landroid/content/Intent;

    iput-object p8, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda0;->f$7:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 9

    .line 0
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda0;->f$0:Landroid/widget/CheckBox;

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda0;->f$1:Landroid/content/SharedPreferences;

    iget-object v2, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iget v3, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda0;->f$3:I

    iget-object v4, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda0;->f$4:Ljava/lang/Object;

    iget-object v5, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda0;->f$5:Landroid/content/Intent;

    iget-object v6, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda0;->f$6:Landroid/content/Intent;

    iget-object v7, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda0;->f$7:Landroid/content/Context;

    move-object v8, p1

    invoke-static/range {v0 .. v8}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->lambda$chooser$11(Landroid/widget/CheckBox;Landroid/content/SharedPreferences;Ljava/lang/String;ILjava/lang/Object;Landroid/content/Intent;Landroid/content/Intent;Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method
