.class public final synthetic Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/github/cherwing/mixspacepp/Os3SecurityUi$Change;


# instance fields
.field public final synthetic f$0:Landroid/content/SharedPreferences;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda10;->f$0:Landroid/content/SharedPreferences;

    iput-object p2, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda10;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda10;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda10;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda10;->f$4:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run(Ljava/lang/Object;)Z
    .locals 6

    .line 0
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda10;->f$0:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda10;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda10;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda10;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda10;->f$4:Landroid/content/Context;

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->lambda$dropdown$1(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
