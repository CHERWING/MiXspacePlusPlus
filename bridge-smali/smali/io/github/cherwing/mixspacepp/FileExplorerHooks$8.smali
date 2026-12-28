.class Lio/github/cherwing/mixspacepp/FileExplorerHooks$8;
.super Lio/github/cherwing/mixspacepp/HookCallback;
.source "FileExplorerHooks.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/FileExplorerHooks;->installAggregate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 301
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/HookCallback;-><init>()V

    return-void
.end method

.method static synthetic lambda$beforeHookedMethod$0(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 317
    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->-$$Nest$smopen(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 303
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 304
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 305
    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->-$$Nest$smcollectSpaces(Ljava/util/List;Ljava/util/List;)V

    .line 306
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "MiAppXSpace: OS3 file-explorer routeToXspace spaces="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 308
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 310
    invoke-virtual {p1, v3}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    .line 311
    return-void

    .line 313
    :cond_0
    iget-object v2, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v4, 0x0

    aget-object v2, v2, v4

    check-cast v2, Landroid/content/Context;

    invoke-static {v2}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->-$$Nest$smactivityOf(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v2

    .line 314
    if-nez v2, :cond_1

    return-void

    .line 315
    :cond_1
    invoke-virtual {p1, v3}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    .line 316
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    const/4 v3, 0x1

    if-ne p1, v3, :cond_2

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {v2, p1}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->-$$Nest$smopen(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 317
    :cond_2
    new-instance p1, Lio/github/cherwing/mixspacepp/FileExplorerHooks$8$$ExternalSyntheticLambda0;

    invoke-direct {p1, v2}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$8$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;)V

    invoke-static {v2, v0, v1, p1}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->-$$Nest$smpicker(Landroid/app/Activity;Ljava/util/List;Ljava/util/List;Lio/github/cherwing/mixspacepp/FileExplorerHooks$Opener;)V

    .line 318
    return-void
.end method
