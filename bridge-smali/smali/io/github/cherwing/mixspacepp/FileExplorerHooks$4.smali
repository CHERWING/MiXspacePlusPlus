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

    .line 129
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/HookCallback;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 131
    invoke-virtual/range {p1 .. p1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->hasThrowable()Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual/range {p1 .. p1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->getResult()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 132
    :cond_0
    move-object/from16 v0, p1

    iget-object v1, v0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 133
    invoke-static {v1}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->-$$Nest$smcategoryExts(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v4

    .line 134
    if-nez v4, :cond_1

    return-void

    .line 135
    :cond_1
    invoke-virtual {v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->getResult()Ljava/lang/Object;

    move-result-object v0

    .line 136
    const-string v3, "files"

    invoke-static {v0, v3}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 137
    instance-of v5, v3, Ljava/util/List;

    if-nez v5, :cond_2

    return-void

    .line 139
    :cond_2
    move-object v6, v3

    check-cast v6, Ljava/util/List;

    .line 140
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 141
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 142
    const-string v8, "filePath"

    invoke-static {v7, v8}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 143
    if-eqz v7, :cond_3

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 144
    :cond_3
    goto :goto_0

    .line 145
    :cond_4
    const-string v3, "com.android.fileexplorer.model.FileInfo"

    invoke-static {}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->-$$Nest$sfgetloader()Ljava/lang/ClassLoader;

    move-result-object v7

    invoke-static {v3, v7}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v7

    .line 147
    nop

    .line 148
    const/16 v3, 0x3e7

    const/4 v3, 0x0

    const/16 v10, 0x3e7

    :goto_1
    const/16 v8, 0x3df

    if-lt v10, v8, :cond_8

    const/16 v11, 0x1f4

    if-ge v3, v11, :cond_8

    .line 149
    invoke-static {v10, v2}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->-$$Nest$smstorageDir(IZ)Ljava/io/File;

    move-result-object v12

    .line 150
    if-nez v12, :cond_5

    goto :goto_3

    .line 151
    :cond_5
    const/4 v13, 0x6

    new-array v14, v13, [Ljava/lang/String;

    const-string v8, "DCIM"

    aput-object v8, v14, v2

    const-string v8, "Pictures"

    const/4 v9, 0x1

    aput-object v8, v14, v9

    const-string v8, "Movies"

    const/4 v9, 0x2

    aput-object v8, v14, v9

    const-string v8, "Download"

    const/4 v9, 0x3

    aput-object v8, v14, v9

    const-string v8, "Documents"

    const/4 v9, 0x4

    aput-object v8, v14, v9

    const-string v8, "Music"

    const/4 v9, 0x5

    aput-object v8, v14, v9

    move v15, v3

    const/4 v3, 0x0

    :goto_2
    if-ge v3, v13, :cond_7

    aget-object v8, v14, v3

    .line 153
    move v9, v3

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v12, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    rsub-int v8, v15, 0x1f4

    move/from16 v16, v9

    const/4 v9, 0x0

    invoke-static/range {v3 .. v9}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->-$$Nest$smscanCategory(Ljava/io/File;Ljava/util/Set;Ljava/util/Set;Ljava/util/List;Ljava/lang/Class;II)I

    move-result v3

    add-int/2addr v15, v3

    .line 155
    if-lt v15, v11, :cond_6

    move v3, v15

    goto :goto_3

    .line 151
    :cond_6
    add-int/lit8 v3, v16, 0x1

    goto :goto_2

    :cond_7
    move v3, v15

    .line 148
    :goto_3
    add-int/lit8 v10, v10, -0x1

    goto :goto_1

    .line 158
    :cond_8
    if-lez v3, :cond_9

    .line 159
    nop

    .line 160
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v2

    int-to-long v4, v2

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    .line 159
    const-string v4, "count"

    invoke-static {v0, v4, v2}, Lio/github/cherwing/mixspacepp/HookReflect;->setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 161
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MiXspace: OS3 file-explorer category "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " aggregated +"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " clone files"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 164
    :cond_9
    return-void

    .line 131
    :cond_a
    :goto_4
    return-void
.end method
