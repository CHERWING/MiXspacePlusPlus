.class final Lio/github/cherwing/mixspacepp/FileExplorerHooks;
.super Ljava/lang/Object;
.source "FileExplorerHooks.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/cherwing/mixspacepp/FileExplorerHooks$Stage;,
        Lio/github/cherwing/mixspacepp/FileExplorerHooks$Opener;
    }
.end annotation


# static fields
.field private static final PICKER_SHOWING:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static loader:Ljava/lang/ClassLoader;


# direct methods
.method static bridge synthetic -$$Nest$sfgetloader()Ljava/lang/ClassLoader;
    .locals 1

    sget-object v0, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smactivityOf(Landroid/content/Context;)Landroid/app/Activity;
    .locals 0

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->activityOf(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smcategoryExts(Ljava/lang/String;)Ljava/util/Set;
    .locals 0

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->categoryExts(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smcollectSpaces(Ljava/util/List;Ljava/util/List;)V
    .locals 0

    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->collectSpaces(Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smextraSpaces()[I
    .locals 1

    invoke-static {}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->extraSpaces()[I

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smnavigate(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->navigate(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smopen(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->open(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smpicker(Landroid/app/Activity;Ljava/util/List;Ljava/util/List;Lio/github/cherwing/mixspacepp/FileExplorerHooks$Opener;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->picker(Landroid/app/Activity;Ljava/util/List;Ljava/util/List;Lio/github/cherwing/mixspacepp/FileExplorerHooks$Opener;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smscanCategory(Ljava/io/File;Ljava/util/Set;Ljava/util/Set;Ljava/util/List;Ljava/lang/Class;II)I
    .locals 0

    invoke-static/range {p0 .. p6}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->scanCategory(Ljava/io/File;Ljava/util/Set;Ljava/util/Set;Ljava/util/List;Ljava/lang/Class;II)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smstorageDir(IZ)Ljava/io/File;
    .locals 0

    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->storageDir(IZ)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 43
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->PICKER_SHOWING:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static activityOf(Landroid/content/Context;)Landroid/app/Activity;
    .locals 1

    .line 424
    nop

    :goto_0
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_1

    .line 425
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 426
    :cond_0
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    .line 428
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static categoryExts(Ljava/lang/String;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 442
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto/16 :goto_0

    :sswitch_0
    const-string v0, "Picture"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "Document"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x8

    goto :goto_1

    :sswitch_2
    const-string v0, "Video"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x3

    goto :goto_1

    :sswitch_3
    const-string v0, "Photo"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x2

    goto :goto_1

    :sswitch_4
    const-string v0, "Music"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x5

    goto :goto_1

    :sswitch_5
    const-string v0, "Movie"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x4

    goto :goto_1

    :sswitch_6
    const-string v0, "Image"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_1

    :sswitch_7
    const-string v0, "Audio"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x6

    goto :goto_1

    :sswitch_8
    const-string v0, "Zip"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0xa

    goto :goto_1

    :sswitch_9
    const-string v0, "Doc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x7

    goto :goto_1

    :sswitch_a
    const-string v0, "Apk"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x9

    goto :goto_1

    :goto_0
    const/4 p0, -0x1

    :goto_1
    packed-switch p0, :pswitch_data_0

    .line 456
    const/4 p0, 0x0

    return-object p0

    .line 454
    :pswitch_0
    const-string p0, "zip rar 7z tar gz"

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->extSet(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p0

    return-object p0

    .line 452
    :pswitch_1
    const-string p0, "apk"

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->extSet(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p0

    return-object p0

    .line 450
    :pswitch_2
    const-string p0, "pdf doc docx xls xlsx ppt pptx txt md"

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->extSet(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p0

    return-object p0

    .line 448
    :pswitch_3
    const-string p0, "mp3 flac wav aac ogg m4a"

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->extSet(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p0

    return-object p0

    .line 446
    :pswitch_4
    const-string p0, "mp4 mkv mov avi webm 3gp"

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->extSet(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p0

    return-object p0

    .line 444
    :pswitch_5
    const-string p0, "jpg jpeg png gif webp bmp heic heif"

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->extSet(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x101fc -> :sswitch_a
        0x10d18 -> :sswitch_9
        0x15f01 -> :sswitch_8
        0x3caabb6 -> :sswitch_7
        0x437b93b -> :sswitch_6
        0x4714f10 -> :sswitch_5
        0x473fe05 -> :sswitch_4
        0x4984e12 -> :sswitch_3
        0x4ed245b -> :sswitch_2
        0x3737353b -> :sswitch_1
        0x40c8f4de -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static collectSpaces(Ljava/util/List;Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 227
    invoke-static {}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->extraSpaces()[I

    move-result-object v0

    .line 228
    const/16 v1, 0x3e7

    .line 229
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 228
    const/4 v3, 0x0

    invoke-static {v1, v3}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->storageDir(IZ)Ljava/io/File;

    move-result-object v1

    .line 229
    if-eqz v1, :cond_0

    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 230
    :cond_0
    array-length v1, v0

    if-lez v1, :cond_1

    .line 233
    const-string v1, "MiXspace: OS3 file-explorer 999 dir not stat-able, including anyway"

    invoke-static {v1}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 235
    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "/storage/emulated/999"

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 237
    :cond_1
    :goto_0
    array-length v1, v0

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_3

    aget v4, v0, v2

    .line 238
    invoke-static {v4, v3}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->storageDir(IZ)Ljava/io/File;

    move-result-object v5

    .line 239
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {p0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 240
    if-eqz v5, :cond_2

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    :cond_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "/storage/emulated/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_2
    invoke-interface {p1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 237
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 242
    :cond_3
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MiXspace: OS3 file-explorer collectSpaces ids="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " paths="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 244
    return-void
.end method

.method private static extSet(Ljava/lang/String;)Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 461
    new-instance v0, Ljava/util/HashSet;

    const-string v1, " "

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method private static extraSpaces()[I
    .locals 6

    .line 372
    :try_start_0
    const-string v0, "spaces"

    const/4 v1, 0x0

    const/4 v2, -0x1

    invoke-static {v0, v1, v2}, Lio/github/cherwing/mixspacepp/ProfileRpc;->call(Ljava/lang/String;Ljava/lang/String;I)Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "ids"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v0

    .line 373
    nop

    .line 374
    invoke-static {v0}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MiXspace: OS3 file-explorer spaces RPC ids="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 373
    invoke-static {v1}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 375
    if-eqz v0, :cond_0

    array-length v1, v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v1, :cond_0

    return-object v0

    .line 379
    :cond_0
    goto :goto_0

    .line 376
    :catchall_0
    move-exception v0

    .line 377
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MiXspace: file explorer spaces RPC failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 378
    invoke-static {v0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/Throwable;)V

    .line 380
    :goto_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 381
    const/16 v1, 0x3e6

    :goto_1
    const/16 v2, 0x3df

    if-lt v1, v2, :cond_2

    .line 382
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/storage/emulated/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 383
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    .line 384
    nop

    .line 385
    invoke-virtual {v2}, Ljava/io/File;->canRead()Z

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "MiXspace: OS3 file-explorer probe user="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " exists="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " readable="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 384
    invoke-static {v2}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 386
    if-eqz v3, :cond_1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 381
    :cond_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_1

    .line 388
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v2, v1, [I

    .line 389
    const/4 v3, 0x0

    :goto_2
    if-ge v3, v1, :cond_3

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aput v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 390
    :cond_3
    nop

    .line 391
    invoke-static {v2}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MiXspace: OS3 file-explorer spaces fallback ids="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 390
    invoke-static {v0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 392
    return-object v2
.end method

.method static install(Ljava/lang/ClassLoader;)V
    .locals 2

    .line 48
    sput-object p0, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    .line 49
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MiXspace: OS3 file-explorer install start loader="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 50
    new-instance p0, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda0;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda0;-><init>()V

    const-string v0, "volumes"

    invoke-static {v0, p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->stage(Ljava/lang/String;Lio/github/cherwing/mixspacepp/FileExplorerHooks$Stage;)V

    .line 78
    new-instance p0, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda1;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda1;-><init>()V

    const-string v0, "entry-gate"

    invoke-static {v0, p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->stage(Ljava/lang/String;Lio/github/cherwing/mixspacepp/FileExplorerHooks$Stage;)V

    .line 88
    new-instance p0, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda2;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda2;-><init>()V

    const-string v0, "category-click"

    invoke-static {v0, p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->stage(Ljava/lang/String;Lio/github/cherwing/mixspacepp/FileExplorerHooks$Stage;)V

    .line 121
    new-instance p0, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda3;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda3;-><init>()V

    const-string v0, "category-aggregate"

    invoke-static {v0, p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->stage(Ljava/lang/String;Lio/github/cherwing/mixspacepp/FileExplorerHooks$Stage;)V

    .line 167
    new-instance p0, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda4;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda4;-><init>()V

    const-string v0, "route"

    invoke-static {v0, p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->stage(Ljava/lang/String;Lio/github/cherwing/mixspacepp/FileExplorerHooks$Stage;)V

    .line 188
    new-instance p0, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda5;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda5;-><init>()V

    const-string v0, "path-check"

    invoke-static {v0, p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->stage(Ljava/lang/String;Lio/github/cherwing/mixspacepp/FileExplorerHooks$Stage;)V

    .line 204
    const-string p0, "MiXspace: OS3 file explorer hooks ready"

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 205
    return-void
.end method

.method static synthetic lambda$install$0()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 50
    sget-object v0, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    new-instance v1, Lio/github/cherwing/mixspacepp/FileExplorerHooks$1;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$1;-><init>()V

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "com.android.fileexplorer.model.StorageUtil"

    const-string v3, "listAvailableStorage"

    invoke-static {v1, v0, v3, v2}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$install$1()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 78
    sget-object v0, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    new-instance v1, Lio/github/cherwing/mixspacepp/FileExplorerHooks$2;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$2;-><init>()V

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "com.android.fileexplorer.model.StorageHelper"

    const-string v3, "isXSpaceEnable"

    invoke-static {v1, v0, v3, v2}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$install$2()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 88
    sget-object v0, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    sget-object v1, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    .line 91
    const-string v2, "com.android.fileexplorer.model.category.FileCategoryEntity"

    invoke-static {v2, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    new-instance v2, Lio/github/cherwing/mixspacepp/FileExplorerHooks$3;

    invoke-direct {v2}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$3;-><init>()V

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const/4 v1, 0x1

    aput-object v2, v3, v1

    .line 88
    const-string v1, "com.android.fileexplorer.fragment.file.home.HomeFileFragment$4"

    const-string v2, "onClickEntry"

    invoke-static {v1, v0, v2, v3}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$install$3()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 121
    sget-object v0, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    sget-object v1, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    .line 124
    const-string v2, "com.android.fileexplorer.controller.FileCategoryHelper$FileCategory"

    invoke-static {v2, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    sget-object v2, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    .line 126
    const-string v3, "com.android.fileexplorer.model.FileSortHelper$SortMethod"

    invoke-static {v3, v2}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    new-instance v3, Lio/github/cherwing/mixspacepp/FileExplorerHooks$4;

    invoke-direct {v3}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$4;-><init>()V

    const/4 v4, 0x7

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    const/4 v1, 0x1

    aput-object v2, v4, v1

    const-class v1, Landroid/os/Bundle;

    const/4 v2, 0x2

    aput-object v1, v4, v2

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x3

    aput-object v1, v4, v2

    const/4 v2, 0x4

    aput-object v1, v4, v2

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v2, 0x5

    aput-object v1, v4, v2

    const/4 v1, 0x6

    aput-object v3, v4, v1

    .line 121
    const-string v1, "com.android.fileexplorer.controller.BaseFileCategoryQuery"

    const-string v2, "query"

    invoke-static {v1, v0, v2, v4}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$install$4()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 167
    sget-object v0, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    new-instance v1, Lio/github/cherwing/mixspacepp/FileExplorerHooks$5;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$5;-><init>()V

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const-class v3, Landroid/content/Context;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v3, 0x1

    aput-object v1, v2, v3

    const-string v1, "com.android.fileexplorer.util.PageRouter"

    const-string v3, "routeToXspace"

    invoke-static {v1, v0, v3, v2}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$install$5()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 188
    sget-object v0, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    new-instance v1, Lio/github/cherwing/mixspacepp/FileExplorerHooks$6;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$6;-><init>()V

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v3, 0x1

    aput-object v1, v2, v3

    const-string v1, "com.android.fileexplorer.util.ScopeStorageUtils"

    const-string v3, "isXSpacePath"

    invoke-static {v1, v0, v3, v2}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$picker$6(Landroid/content/DialogInterface;)V
    .locals 1

    .line 295
    sget-object p0, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->PICKER_SHOWING:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method static synthetic lambda$picker$7(Landroid/app/AlertDialog;Lio/github/cherwing/mixspacepp/FileExplorerHooks$Opener;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 314
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    invoke-interface {p1, p2}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$Opener;->open(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$picker$8(Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 330
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method

.method private static navigate(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 7

    .line 344
    :try_start_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 345
    const-string v1, "bundle_key_istobackstack"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 346
    const-string v1, "current_directory"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 347
    const-string v1, "com.android.fileexplorer.pad.fragment.PadFileDetailFragment"

    sget-object v3, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    invoke-static {v1, v3}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 349
    const-string v3, "com.android.fileexplorer.fragment.NavInfo.FragmentMethodAddNavInfo"

    sget-object v4, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    .line 350
    invoke-static {v3, v4}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 353
    const/16 v4, 0x5200

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v4, v5, v6

    aput-object v1, v5, v2

    const/4 v1, 0x2

    aput-object v0, v5, v1

    .line 349
    invoke-static {v3, v5}, Lio/github/cherwing/mixspacepp/HookReflect;->newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 354
    const-string v1, "miuix.navigator.Navigator"

    sget-object v3, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    invoke-static {v1, v3}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 355
    const-string v3, "get"

    new-array v4, v2, [Ljava/lang/Object;

    aput-object p0, v4, v6

    invoke-static {v1, v3, v4}, Lio/github/cherwing/mixspacepp/HookReflect;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 356
    const-string v1, "navigate"

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v6

    invoke-static {p0, v1, v2}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 357
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "MiXspace: OS3 file-explorer navigated path="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 362
    goto :goto_0

    .line 358
    :catchall_0
    move-exception p0

    .line 359
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MiXspace: file explorer navigate failed path="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " err="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 361
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/Throwable;)V

    .line 363
    :goto_0
    return-void
.end method

.method private static open(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 4

    .line 433
    :try_start_0
    const-string v0, "com.android.fileexplorer.model.Util"

    sget-object v1, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 434
    const-string v1, "scrollToSdcardTab"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 p0, 0x1

    aput-object p1, v2, p0

    invoke-static {v0, v1, v2}, Lio/github/cherwing/mixspacepp/HookReflect;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 438
    goto :goto_0

    .line 435
    :catchall_0
    move-exception p0

    .line 436
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MiXspace: file explorer open failed path="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " err="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 437
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/Throwable;)V

    .line 439
    :goto_0
    return-void
.end method

.method private static picker(Landroid/app/Activity;Ljava/util/List;Ljava/util/List;Lio/github/cherwing/mixspacepp/FileExplorerHooks$Opener;)V
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lio/github/cherwing/mixspacepp/FileExplorerHooks$Opener;",
            ")V"
        }
    .end annotation

    .line 248
    move-object/from16 v0, p0

    sget-object v1, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->PICKER_SHOWING:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-nez v1, :cond_0

    .line 249
    invoke-static/range {p1 .. p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MiXspace: OS3 file-explorer space picker suppressed (already showing) spaces="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 251
    return-void

    .line 253
    :cond_0
    invoke-static/range {p1 .. p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "MiXspace: OS3 file-explorer space picker shown spaces="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 254
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 255
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget v4, v4, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v4, v4, 0x30

    const/16 v5, 0x20

    if-ne v4, v5, :cond_1

    const/4 v4, 0x1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    .line 258
    :goto_0
    if-eqz v4, :cond_2

    const-string v5, "#272727"

    goto :goto_1

    :cond_2
    const-string v5, "#FFFFFF"

    :goto_1
    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    .line 259
    if-eqz v4, :cond_3

    const-string v6, "#F5F5F5"

    goto :goto_2

    :cond_3
    const-string v6, "#172132"

    :goto_2
    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    .line 260
    if-eqz v4, :cond_4

    const-string v7, "#B8BDC7"

    goto :goto_3

    :cond_4
    const-string v7, "#5D687A"

    :goto_3
    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    .line 261
    if-eqz v4, :cond_5

    const-string v4, "#404040"

    goto :goto_4

    :cond_5
    const-string v4, "#E2E7F0"

    :goto_4
    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    .line 262
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 263
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 264
    const/high16 v9, 0x41a00000    # 20.0f

    mul-float v9, v9, v1

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 265
    const/high16 v10, 0x41800000    # 16.0f

    mul-float v11, v1, v10

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v12

    const/high16 v13, 0x41000000    # 8.0f

    mul-float v13, v13, v1

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v14

    invoke-virtual {v8, v9, v12, v9, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 266
    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v9}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 267
    invoke-virtual {v9, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 268
    invoke-virtual {v9, v11}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 269
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-virtual {v9, v5, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 270
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 271
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 272
    const-string v9, "\u9009\u62e9\u8981\u8fdb\u5165\u7684\u53cc\u5f00\u7a7a\u95f4"

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 273
    const/high16 v9, 0x41900000    # 18.0f

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 274
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 275
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v5, v9, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 276
    const/high16 v9, 0x41400000    # 12.0f

    mul-float v11, v1, v9

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-virtual {v5, v2, v2, v2, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 277
    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 278
    new-instance v5, Landroid/widget/ScrollView;

    invoke-direct {v5, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 279
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 280
    invoke-virtual {v12, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 281
    invoke-virtual {v5, v12}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 282
    const/high16 v14, 0x43d20000    # 420.0f

    mul-float v14, v14, v1

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    .line 283
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v15

    invoke-static {v3, v15}, Ljava/lang/Math;->max(II)I

    move-result v15

    const/high16 v16, 0x42800000    # 64.0f

    mul-float v16, v16, v1

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v16

    mul-int v15, v15, v16

    .line 282
    invoke-static {v14, v15}, Ljava/lang/Math;->min(II)I

    move-result v14

    .line 284
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v15, v9, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v5, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 289
    new-instance v5, Landroid/app/AlertDialog$Builder;

    invoke-direct {v5, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 290
    invoke-virtual {v5, v8}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    .line 291
    invoke-virtual {v5}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v5

    .line 292
    invoke-virtual {v5}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v14

    if-eqz v14, :cond_6

    .line 293
    invoke-virtual {v5}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v14

    new-instance v15, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v15, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v14, v15}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 295
    :cond_6
    new-instance v14, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda6;

    invoke-direct {v14}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda6;-><init>()V

    invoke-virtual {v5, v14}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 296
    const/4 v14, 0x0

    :goto_5
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v15

    const/high16 v17, 0x40800000    # 4.0f

    if-ge v14, v15, :cond_9

    .line 297
    move-object/from16 v15, p1

    invoke-interface {v15, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Ljava/lang/Integer;

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 298
    move-object/from16 v9, p2

    invoke-interface {v9, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v10, v19

    check-cast v10, Ljava/lang/String;

    .line 299
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 300
    move/from16 v20, v1

    const/4 v1, 0x1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 301
    const/16 v1, 0x10

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 302
    mul-float v1, v20, v17

    move/from16 v17, v1

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/high16 v21, 0x41200000    # 10.0f

    mul-float v21, v21, v20

    invoke-static/range {v21 .. v21}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 303
    move/from16 v22, v11

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v11

    move/from16 v23, v13

    invoke-static/range {v21 .. v21}, Ljava/lang/Math;->round(F)I

    move-result v13

    .line 302
    invoke-virtual {v3, v1, v9, v11, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 304
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 305
    const/16 v9, 0x3e7

    if-ne v2, v9, :cond_7

    const-string v9, "\u7cfb\u7edf\u53cc\u5f00"

    goto :goto_6

    :cond_7
    rsub-int v9, v2, 0x3e9

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\u5206\u8eab "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    :goto_6
    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 306
    const/high16 v9, 0x41800000    # 16.0f

    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 307
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 308
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 309
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 310
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\u7528\u6237ID "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v11, " \u00b7 "

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 311
    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 312
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 313
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 314
    new-instance v1, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda7;

    move-object/from16 v11, p3

    invoke-direct {v1, v5, v11, v10}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda7;-><init>(Landroid/app/AlertDialog;Lio/github/cherwing/mixspacepp/FileExplorerHooks$Opener;Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 315
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    const/4 v13, -0x1

    invoke-direct {v1, v13, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 316
    add-int/lit8 v14, v14, 0x1

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v1

    if-ge v14, v1, :cond_8

    .line 317
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 318
    invoke-virtual {v1, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 319
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 320
    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->round(F)I

    move-result v10

    const/4 v13, 0x1

    invoke-static {v13, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    const/4 v2, -0x1

    invoke-direct {v3, v2, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 319
    invoke-virtual {v12, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_7

    .line 316
    :cond_8
    const/4 v13, 0x1

    .line 296
    :goto_7
    move/from16 v1, v20

    move/from16 v11, v22

    move/from16 v13, v23

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v9, -0x1

    const/high16 v10, 0x41800000    # 16.0f

    goto/16 :goto_5

    .line 323
    :cond_9
    move/from16 v20, v1

    move/from16 v22, v11

    move/from16 v23, v13

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 324
    const-string v0, "\u53d6\u6d88"

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 325
    const/high16 v0, 0x41700000    # 15.0f

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 326
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 327
    const v0, 0x800005

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 328
    mul-float v0, v20, v17

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static/range {v22 .. v22}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 329
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static/range {v23 .. v23}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 328
    invoke-virtual {v1, v2, v3, v0, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 330
    new-instance v0, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda8;

    invoke-direct {v0, v5}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda8;-><init>(Landroid/app/AlertDialog;)V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 331
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    const/4 v13, -0x1

    invoke-direct {v0, v13, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 333
    :try_start_0
    invoke-virtual {v5}, Landroid/app/AlertDialog;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 338
    goto :goto_8

    .line 334
    :catchall_0
    move-exception v0

    .line 335
    sget-object v1, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->PICKER_SHOWING:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 336
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MiXspace: OS3 file-explorer picker show failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 337
    invoke-static {v0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/Throwable;)V

    .line 339
    :goto_8
    return-void
.end method

.method private static scanCategory(Ljava/io/File;Ljava/util/Set;Ljava/util/Set;Ljava/util/List;Ljava/lang/Class;II)I
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/Class<",
            "*>;II)I"
        }
    .end annotation

    .line 467
    move/from16 v0, p5

    move/from16 v1, p6

    const/4 v2, 0x0

    if-lez v0, :cond_9

    const/4 v3, 0x4

    if-gt v1, v3, :cond_9

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_0

    const/16 v16, 0x0

    goto/16 :goto_4

    .line 468
    :cond_0
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    .line 469
    if-nez v3, :cond_1

    return v2

    .line 470
    :cond_1
    nop

    .line 471
    array-length v4, v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    if-ge v5, v4, :cond_8

    aget-object v7, v3, v5

    .line 472
    if-lt v6, v0, :cond_2

    goto/16 :goto_3

    .line 473
    :cond_2
    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v8

    const/4 v9, 0x1

    if-eqz v8, :cond_4

    .line 474
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v10, "."

    invoke-virtual {v8, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_3

    .line 475
    sub-int v12, v0, v6

    add-int/lit8 v13, v1, 0x1

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    move-object/from16 v11, p4

    invoke-static/range {v7 .. v13}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->scanCategory(Ljava/io/File;Ljava/util/Set;Ljava/util/Set;Ljava/util/List;Ljava/lang/Class;II)I

    move-result v7

    add-int/2addr v6, v7

    move-object/from16 v12, p1

    move-object/from16 v13, p2

    move-object/from16 v14, p4

    const/16 v16, 0x0

    goto/16 :goto_2

    .line 474
    :cond_3
    move-object/from16 v12, p1

    move-object/from16 v13, p2

    goto :goto_1

    .line 479
    :cond_4
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    .line 480
    const/16 v10, 0x2e

    invoke-virtual {v8, v10}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v10

    .line 481
    if-gez v10, :cond_5

    move-object/from16 v12, p1

    move-object/from16 v13, p2

    goto :goto_1

    .line 482
    :cond_5
    add-int/lit8 v10, v10, 0x1

    invoke-virtual {v8, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v11

    move-object/from16 v12, p1

    invoke-interface {v12, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_6

    move-object/from16 v13, p2

    goto :goto_1

    .line 483
    :cond_6
    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v11

    move-object/from16 v13, p2

    invoke-interface {v13, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_7

    .line 471
    :goto_1
    move-object/from16 v10, p3

    move-object/from16 v14, p4

    const/16 v16, 0x0

    goto :goto_2

    .line 485
    :cond_7
    :try_start_0
    new-array v11, v2, [Ljava/lang/Class;

    move-object/from16 v14, p4

    invoke-virtual {v14, v11}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v11

    new-array v15, v2, [Ljava/lang/Object;

    invoke-virtual {v11, v15}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    .line 486
    const-string v15, "fileName"

    invoke-static {v11, v15, v8}, Lio/github/cherwing/mixspacepp/HookReflect;->setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 487
    const-string v15, "filePath"

    const/16 v16, 0x0

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v15, v2}, Lio/github/cherwing/mixspacepp/HookReflect;->setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 488
    const-string v2, "fileSize"

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v17

    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-static {v11, v2, v15}, Lio/github/cherwing/mixspacepp/HookReflect;->setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 489
    const-string v2, "modifiedDate"

    invoke-virtual {v7}, Ljava/io/File;->lastModified()J

    move-result-wide v17

    const-wide/16 v19, 0x3e8

    div-long v17, v17, v19

    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-static {v11, v2, v7}, Lio/github/cherwing/mixspacepp/HookReflect;->setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 490
    const-string v2, "isDirectory"

    invoke-static/range {v16 .. v16}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-static {v11, v2, v7}, Lio/github/cherwing/mixspacepp/HookReflect;->setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 491
    const-string v2, "canRead"

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-static {v11, v2, v7}, Lio/github/cherwing/mixspacepp/HookReflect;->setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 492
    const-string v2, "suffix"

    .line 493
    invoke-virtual {v8, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    .line 492
    invoke-static {v11, v2, v7}, Lio/github/cherwing/mixspacepp/HookReflect;->setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 494
    move-object/from16 v10, p3

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 495
    add-int/lit8 v6, v6, 0x1

    .line 499
    nop

    .line 471
    :goto_2
    add-int/lit8 v5, v5, 0x1

    const/4 v2, 0x0

    goto/16 :goto_0

    .line 496
    :catchall_0
    move-exception v0

    .line 497
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MiXspace: OS3 file-explorer aggregate skip "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 498
    nop

    .line 501
    :cond_8
    :goto_3
    return v6

    .line 467
    :cond_9
    const/16 v16, 0x0

    :goto_4
    return v16
.end method

.method private static stage(Ljava/lang/String;Lio/github/cherwing/mixspacepp/FileExplorerHooks$Stage;)V
    .locals 3

    .line 211
    const-string v0, "MiXspace: OS3 file-explorer stage="

    :try_start_0
    invoke-interface {p1}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$Stage;->run()V

    .line 212
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " ok"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 216
    goto :goto_0

    .line 213
    :catchall_0
    move-exception p1

    .line 214
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " failed: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 215
    invoke-static {p1}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/Throwable;)V

    .line 217
    :goto_0
    return-void
.end method

.method private static storageDir(IZ)Ljava/io/File;
    .locals 6

    .line 402
    nop

    .line 404
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.android.fileexplorer.model.StorageHelper"

    sget-object v2, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    invoke-static {v1, v2}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 406
    const-string v2, "getExternalStorageDirectory"

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    invoke-static {v1, v2, v4}, Lio/github/cherwing/mixspacepp/HookReflect;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 407
    instance-of v2, v1, Ljava/io/File;

    if-eqz v2, :cond_0

    check-cast v1, Ljava/io/File;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    move-object v1, v0

    .line 408
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception v1

    move-object v1, v0

    .line 409
    :goto_1
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_2

    :cond_1
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "/storage/emulated/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 410
    :cond_2
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    const-string v3, "MiXspace: OS3 file-explorer space user="

    if-nez v2, :cond_3

    .line 411
    nop

    .line 412
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " dir missing path="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 411
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 413
    return-object v0

    .line 415
    :cond_3
    invoke-virtual {v1}, Ljava/io/File;->canRead()Z

    move-result v2

    if-nez v2, :cond_4

    .line 416
    nop

    .line 417
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, " dir not readable path="

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 416
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 418
    if-eqz p1, :cond_4

    return-object v0

    .line 420
    :cond_4
    return-object v1
.end method
