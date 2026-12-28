.class Lio/github/cherwing/mixspacepp/FileExplorerHooks$7;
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

    .line 261
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/HookCallback;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 263
    invoke-virtual/range {p1 .. p1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->hasThrowable()Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual/range {p1 .. p1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->getResult()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 264
    :cond_0
    move-object/from16 v0, p1

    iget-object v1, v0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 265
    invoke-static {v1}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->-$$Nest$smcategoryExts(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v10

    .line 266
    if-nez v10, :cond_1

    return-void

    .line 267
    :cond_1
    invoke-virtual/range {p1 .. p1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->getResult()Ljava/lang/Object;

    move-result-object v0

    .line 268
    const-string v3, "files"

    invoke-static {v0, v3}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 269
    instance-of v4, v3, Ljava/util/List;

    if-nez v4, :cond_2

    return-void

    .line 271
    :cond_2
    move-object v11, v3

    check-cast v11, Ljava/util/List;

    .line 272
    new-instance v12, Ljava/util/HashSet;

    invoke-direct {v12}, Ljava/util/HashSet;-><init>()V

    .line 273
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 274
    const-string v5, "filePath"

    invoke-static {v4, v5}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 275
    if-eqz v4, :cond_3

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v12, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 276
    :cond_3
    goto :goto_0

    .line 277
    :cond_4
    const-string v3, "com.android.fileexplorer.model.FileInfo"

    invoke-static {}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->-$$Nest$sfgetloader()Ljava/lang/ClassLoader;

    move-result-object v4

    invoke-static {v3, v4}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v13

    .line 279
    nop

    .line 280
    const/16 v3, 0x3e7

    move v14, v3

    move v3, v2

    :goto_1
    const/16 v4, 0x3df

    if-lt v14, v4, :cond_8

    const/16 v15, 0x1f4

    if-ge v3, v15, :cond_8

    .line 281
    invoke-static {v14, v2}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->-$$Nest$smstorageDir(IZ)Ljava/io/File;

    move-result-object v9

    .line 282
    if-nez v9, :cond_5

    goto :goto_3

    .line 283
    :cond_5
    const-string v16, "DCIM"

    const-string v17, "Pictures"

    const-string v18, "Movies"

    const-string v19, "Download"

    const-string v20, "Documents"

    const-string v21, "Music"

    filled-new-array/range {v16 .. v21}, [Ljava/lang/String;

    move-result-object v16

    move v7, v2

    move v8, v3

    :goto_2
    const/4 v3, 0x6

    if-ge v7, v3, :cond_7

    aget-object v3, v16, v7

    .line 285
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v9, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    rsub-int v6, v8, 0x1f4

    const/16 v17, 0x0

    move-object v3, v4

    move-object v4, v10

    move-object v5, v12

    move/from16 v18, v6

    move-object v6, v11

    move/from16 v19, v7

    move-object v7, v13

    move/from16 v20, v8

    move/from16 v8, v18

    move-object/from16 v18, v9

    move/from16 v9, v17

    invoke-static/range {v3 .. v9}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->-$$Nest$smscanCategory(Ljava/io/File;Ljava/util/Set;Ljava/util/Set;Ljava/util/List;Ljava/lang/Class;II)I

    move-result v3

    add-int v8, v20, v3

    .line 287
    if-lt v8, v15, :cond_6

    move v3, v8

    goto :goto_3

    .line 283
    :cond_6
    add-int/lit8 v7, v19, 0x1

    move-object/from16 v9, v18

    goto :goto_2

    :cond_7
    move/from16 v20, v8

    move/from16 v3, v20

    .line 280
    :goto_3
    add-int/lit8 v14, v14, -0x1

    goto :goto_1

    .line 290
    :cond_8
    if-lez v3, :cond_9

    .line 291
    nop

    .line 292
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v2

    int-to-long v4, v2

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    .line 291
    const-string v4, "count"

    invoke-static {v0, v4, v2}, Lio/github/cherwing/mixspacepp/HookReflect;->setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 293
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MiAppXSpace: OS3 file-explorer category "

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

    .line 296
    :cond_9
    return-void

    .line 263
    :cond_a
    :goto_4
    return-void
.end method
