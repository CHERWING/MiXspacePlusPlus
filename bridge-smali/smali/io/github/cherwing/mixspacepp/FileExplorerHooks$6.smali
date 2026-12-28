.class Lio/github/cherwing/mixspacepp/FileExplorerHooks$6;
.super Lio/github/cherwing/mixspacepp/HookCallback;
.source "FileExplorerHooks.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/FileExplorerHooks;->hookCategoryClick(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 219
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/HookCallback;-><init>()V

    return-void
.end method

.method static synthetic lambda$beforeHookedMethod$0(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 0

    .line 245
    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->-$$Nest$smnavigate(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 221
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    .line 222
    if-nez v0, :cond_0

    return-void

    .line 223
    :cond_0
    const-string v2, "getIndex"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {v0, v2, v3}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 224
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "MiAppXSpace: OS3 file-explorer category click index="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 226
    const-string v2, "xspace"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 227
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 228
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 229
    invoke-static {v0, v2}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->-$$Nest$smcollectSpaces(Ljava/util/List;Ljava/util/List;)V

    .line 230
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "MiAppXSpace: OS3 file-explorer xspace tile click spaces="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 232
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-gt v3, v4, :cond_2

    .line 233
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MiAppXSpace: OS3 file-explorer tile click not intercepted, spaces="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 235
    return-void

    .line 237
    :cond_2
    nop

    .line 238
    :try_start_0
    iget-object v3, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    const-string v4, "this$0"

    invoke-static {v3, v4}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 239
    goto :goto_0

    :catchall_0
    move-exception v3

    iget-object v3, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    const-string v4, "a"

    invoke-static {v3, v4}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 240
    :goto_0
    nop

    .line 241
    const-string v4, "getActivity"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v3, v4, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 242
    instance-of v4, v1, Landroid/app/Activity;

    if-nez v4, :cond_3

    return-void

    .line 243
    :cond_3
    const/4 v4, 0x0

    invoke-virtual {p1, v4}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    .line 244
    check-cast v1, Landroid/app/Activity;

    new-instance p1, Lio/github/cherwing/mixspacepp/FileExplorerHooks$6$$ExternalSyntheticLambda0;

    invoke-direct {p1, v3}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$6$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Object;)V

    invoke-static {v1, v0, v2, p1}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->-$$Nest$smpicker(Landroid/app/Activity;Ljava/util/List;Ljava/util/List;Lio/github/cherwing/mixspacepp/FileExplorerHooks$Opener;)V

    .line 246
    return-void
.end method
