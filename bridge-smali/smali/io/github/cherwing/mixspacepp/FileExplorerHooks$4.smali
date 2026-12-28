.class Lio/github/cherwing/mixspacepp/FileExplorerHooks$4;
.super Lio/github/cherwing/mixspacepp/HookCallback;
.source "FileExplorerHooks.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/FileExplorerHooks;->install(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 142
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/HookCallback;-><init>()V

    return-void
.end method

.method static synthetic lambda$beforeHookedMethod$0(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 158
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

    .line 144
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    .line 145
    if-nez v0, :cond_0

    return-void

    .line 146
    :cond_0
    const-string v2, "getIndex"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {v0, v2, v3}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 147
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "MiAppXSpace: file-explorer route=source click index="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 149
    const-string v2, "xspace"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 150
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 151
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 152
    invoke-static {v0, v2}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->-$$Nest$smcollectSpaces(Ljava/util/List;Ljava/util/List;)V

    .line 153
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-gt v3, v4, :cond_2

    return-void

    .line 154
    :cond_2
    iget-object v3, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    const-string v4, "getActivity"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v3, v4, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 155
    instance-of v3, v1, Landroid/app/Activity;

    if-nez v3, :cond_3

    return-void

    .line 156
    :cond_3
    check-cast v1, Landroid/app/Activity;

    .line 157
    const/4 v3, 0x0

    invoke-virtual {p1, v3}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    .line 158
    new-instance p1, Lio/github/cherwing/mixspacepp/FileExplorerHooks$4$$ExternalSyntheticLambda0;

    invoke-direct {p1, v1}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$4$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;)V

    invoke-static {v1, v0, v2, p1}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->-$$Nest$smpicker(Landroid/app/Activity;Ljava/util/List;Ljava/util/List;Lio/github/cherwing/mixspacepp/FileExplorerHooks$Opener;)V

    .line 159
    return-void
.end method
