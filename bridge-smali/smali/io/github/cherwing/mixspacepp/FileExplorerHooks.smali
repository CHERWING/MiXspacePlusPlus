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

    .line 44
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->PICKER_SHOWING:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static activityOf(Landroid/content/Context;)Landroid/app/Activity;
    .locals 1

    .line 588
    nop

    :goto_0
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_1

    .line 589
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 590
    :cond_0
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    .line 592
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

    .line 606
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

    .line 620
    const/4 p0, 0x0

    return-object p0

    .line 618
    :pswitch_0
    const-string p0, "zip rar 7z tar gz"

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->extSet(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p0

    return-object p0

    .line 616
    :pswitch_1
    const-string p0, "apk"

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->extSet(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p0

    return-object p0

    .line 614
    :pswitch_2
    const-string p0, "pdf doc docx xls xlsx ppt pptx txt md"

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->extSet(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p0

    return-object p0

    .line 612
    :pswitch_3
    const-string p0, "mp3 flac wav aac ogg m4a"

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->extSet(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p0

    return-object p0

    .line 610
    :pswitch_4
    const-string p0, "mp4 mkv mov avi webm 3gp"

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->extSet(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p0

    return-object p0

    .line 608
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

    .line 359
    invoke-static {}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->extraSpaces()[I

    move-result-object v0

    .line 360
    const/16 v1, 0x3e7

    .line 361
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 360
    const/4 v3, 0x0

    invoke-static {v1, v3}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->storageDir(IZ)Ljava/io/File;

    move-result-object v1

    .line 361
    if-eqz v1, :cond_0

    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 362
    :cond_0
    array-length v1, v0

    if-lez v1, :cond_1

    .line 365
    const-string v1, "MiAppXSpace: OS3 file-explorer 999 dir not stat-able, including anyway"

    invoke-static {v1}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 367
    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "/storage/emulated/999"

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 369
    :cond_1
    :goto_0
    array-length v1, v0

    move v2, v3

    :goto_1
    if-ge v2, v1, :cond_3

    aget v4, v0, v2

    .line 370
    invoke-static {v4, v3}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->storageDir(IZ)Ljava/io/File;

    move-result-object v5

    .line 371
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {p0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 372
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

    .line 369
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 374
    :cond_3
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MiAppXSpace: OS3 file-explorer collectSpaces ids="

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

    .line 376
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

    .line 625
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

    .line 536
    :try_start_0
    const-string v0, "spaces"

    const/4 v1, 0x0

    const/4 v2, -0x1

    invoke-static {v0, v1, v2}, Lio/github/cherwing/mixspacepp/ProfileRpc;->call(Ljava/lang/String;Ljava/lang/String;I)Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "ids"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v0

    .line 537
    nop

    .line 538
    invoke-static {v0}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MiAppXSpace: OS3 file-explorer spaces RPC ids="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 537
    invoke-static {v1}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 539
    if-eqz v0, :cond_0

    array-length v1, v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v1, :cond_0

    return-object v0

    .line 543
    :cond_0
    goto :goto_0

    .line 540
    :catchall_0
    move-exception v0

    .line 541
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MiAppXSpace: file explorer spaces RPC failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 542
    invoke-static {v0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/Throwable;)V

    .line 544
    :goto_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 545
    const/16 v1, 0x3e6

    :goto_1
    const/16 v2, 0x3df

    if-lt v1, v2, :cond_2

    .line 546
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

    .line 547
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    .line 548
    nop

    .line 549
    invoke-virtual {v2}, Ljava/io/File;->canRead()Z

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "MiAppXSpace: OS3 file-explorer probe user="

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

    .line 548
    invoke-static {v2}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 550
    if-eqz v3, :cond_1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 545
    :cond_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_1

    .line 552
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v2, v1, [I

    .line 553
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

    .line 554
    :cond_3
    nop

    .line 555
    invoke-static {v2}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MiAppXSpace: OS3 file-explorer spaces fallback ids="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 554
    invoke-static {v0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 556
    return-object v2
.end method

.method private static hookCategoryClick(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 214
    sget-object v0, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    .line 217
    const-string v1, "com.android.fileexplorer.model.category.FileCategoryEntity"

    invoke-static {v1, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    new-instance v2, Lio/github/cherwing/mixspacepp/FileExplorerHooks$6;

    invoke-direct {v2}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$6;-><init>()V

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    .line 214
    const-string v2, "onClickEntry"

    invoke-static {p0, v0, v2, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 248
    return-void
.end method

.method static install(Ljava/lang/ClassLoader;)V
    .locals 2

    .line 49
    sput-object p0, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    .line 50
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MiAppXSpace: OS3 file-explorer install start loader="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 51
    new-instance p0, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda3;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda3;-><init>()V

    const-string v0, "volumes"

    invoke-static {v0, p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->stage(Ljava/lang/String;Lio/github/cherwing/mixspacepp/FileExplorerHooks$Stage;)V

    .line 79
    new-instance p0, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda4;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda4;-><init>()V

    const-string v0, "entry-gate"

    invoke-static {v0, p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->stage(Ljava/lang/String;Lio/github/cherwing/mixspacepp/FileExplorerHooks$Stage;)V

    .line 89
    new-instance p0, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda5;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda5;-><init>()V

    const-string v0, "category-click"

    invoke-static {v0, p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->stage(Ljava/lang/String;Lio/github/cherwing/mixspacepp/FileExplorerHooks$Stage;)V

    .line 107
    new-instance p0, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda6;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda6;-><init>()V

    const-string v0, "category-click-generic"

    invoke-static {v0, p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->stage(Ljava/lang/String;Lio/github/cherwing/mixspacepp/FileExplorerHooks$Stage;)V

    .line 137
    new-instance p0, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda7;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda7;-><init>()V

    const-string v0, "source-click"

    invoke-static {v0, p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->stage(Ljava/lang/String;Lio/github/cherwing/mixspacepp/FileExplorerHooks$Stage;)V

    .line 161
    new-instance p0, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda8;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda8;-><init>()V

    const-string v0, "volume-click"

    invoke-static {v0, p0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->stage(Ljava/lang/String;Lio/github/cherwing/mixspacepp/FileExplorerHooks$Stage;)V

    .line 210
    invoke-static {}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->installAggregate()V

    .line 211
    return-void
.end method

.method private static installAggregate()V
    .locals 2

    .line 253
    new-instance v0, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda0;-><init>()V

    const-string v1, "category-aggregate"

    invoke-static {v1, v0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->stage(Ljava/lang/String;Lio/github/cherwing/mixspacepp/FileExplorerHooks$Stage;)V

    .line 299
    new-instance v0, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda1;-><init>()V

    const-string v1, "route"

    invoke-static {v1, v0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->stage(Ljava/lang/String;Lio/github/cherwing/mixspacepp/FileExplorerHooks$Stage;)V

    .line 320
    new-instance v0, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda2;-><init>()V

    const-string v1, "path-check"

    invoke-static {v1, v0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->stage(Ljava/lang/String;Lio/github/cherwing/mixspacepp/FileExplorerHooks$Stage;)V

    .line 336
    const-string v0, "MiAppXSpace: OS3 file explorer hooks ready"

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 337
    return-void
.end method

.method static synthetic lambda$install$0()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 51
    sget-object v0, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    new-instance v1, Lio/github/cherwing/mixspacepp/FileExplorerHooks$1;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$1;-><init>()V

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "com.android.fileexplorer.model.StorageUtil"

    const-string v3, "listAvailableStorage"

    invoke-static {v2, v0, v3, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$install$1()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 79
    sget-object v0, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    new-instance v1, Lio/github/cherwing/mixspacepp/FileExplorerHooks$2;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$2;-><init>()V

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "com.android.fileexplorer.model.StorageHelper"

    const-string v3, "isXSpaceEnable"

    invoke-static {v2, v0, v3, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$install$2()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 94
    :try_start_0
    const-string v0, "com.android.fileexplorer.fragment.file.home.HomeFileFragment$4"

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->hookCategoryClick(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 101
    goto :goto_0

    .line 96
    :catchall_0
    move-exception v0

    .line 97
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MiAppXSpace: OS3 file-explorer $4 click hook failed ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "), trying $3"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 99
    const-string v0, "com.android.fileexplorer.fragment.file.home.HomeFileFragment$3"

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->hookCategoryClick(Ljava/lang/String;)V

    .line 102
    :goto_0
    return-void
.end method

.method static synthetic lambda$install$3()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 107
    sget-object v0, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    const-class v1, Landroid/view/View;

    new-instance v2, Lio/github/cherwing/mixspacepp/FileExplorerHooks$3;

    invoke-direct {v2}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$3;-><init>()V

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "com.android.fileexplorer.model.category.CategoryEntryClickListener"

    const-string v3, "onClick"

    invoke-static {v2, v0, v3, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$install$4()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 137
    sget-object v0, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    .line 140
    const-string v1, "com.android.fileexplorer.model.category.FileCategoryEntity"

    invoke-static {v1, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    new-instance v2, Lio/github/cherwing/mixspacepp/FileExplorerHooks$4;

    invoke-direct {v2}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$4;-><init>()V

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    .line 137
    const-string v2, "com.android.fileexplorer.fragment.file.home.HomeFileFragment"

    const-string v3, "lambda$initSourceListView$4"

    invoke-static {v2, v0, v3, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$install$5()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 161
    sget-object v0, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    const-class v1, Landroid/view/View;

    new-instance v2, Lio/github/cherwing/mixspacepp/FileExplorerHooks$5;

    invoke-direct {v2}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$5;-><init>()V

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "com.android.fileexplorer.adapter.recycle.viewholder.VHStorageVolumeView$1"

    const-string v3, "onClick"

    invoke-static {v2, v0, v3, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$installAggregate$6()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 253
    sget-object v0, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    .line 256
    const-string v1, "com.android.fileexplorer.controller.FileCategoryHelper$FileCategory"

    invoke-static {v1, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    sget-object v1, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    .line 258
    const-string v3, "com.android.fileexplorer.model.FileSortHelper$SortMethod"

    invoke-static {v3, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    const-class v4, Landroid/os/Bundle;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    new-instance v8, Lio/github/cherwing/mixspacepp/FileExplorerHooks$7;

    invoke-direct {v8}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$7;-><init>()V

    filled-new-array/range {v2 .. v8}, [Ljava/lang/Object;

    move-result-object v1

    .line 253
    const-string v2, "com.android.fileexplorer.controller.BaseFileCategoryQuery"

    const-string v3, "query"

    invoke-static {v2, v0, v3, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$installAggregate$7()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 299
    sget-object v0, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    const-class v1, Landroid/content/Context;

    new-instance v2, Lio/github/cherwing/mixspacepp/FileExplorerHooks$8;

    invoke-direct {v2}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$8;-><init>()V

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "com.android.fileexplorer.util.PageRouter"

    const-string v3, "routeToXspace"

    invoke-static {v2, v0, v3, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$installAggregate$8()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 320
    sget-object v0, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    const-class v1, Ljava/lang/String;

    new-instance v2, Lio/github/cherwing/mixspacepp/FileExplorerHooks$9;

    invoke-direct {v2}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$9;-><init>()V

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "com.android.fileexplorer.util.ScopeStorageUtils"

    const-string v3, "isXSpacePath"

    invoke-static {v2, v0, v3, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$picker$10(Landroid/app/AlertDialog;Lio/github/cherwing/mixspacepp/FileExplorerHooks$Opener;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 461
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    invoke-interface {p1, p2}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$Opener;->open(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$picker$11(Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 481
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$picker$9(Landroid/content/DialogInterface;)V
    .locals 1

    .line 433
    sget-object p0, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->PICKER_SHOWING:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method private static navigate(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 11

    .line 495
    const-string v0, "current_directory"

    :try_start_0
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 496
    const-string v2, "bundle_key_istobackstack"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 497
    invoke-virtual {v1, v0, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 498
    const-string v2, "com.android.fileexplorer.pad.fragment.PadFileDetailFragment"

    sget-object v4, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    invoke-static {v2, v4}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 502
    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x3

    const/16 v7, 0x5200

    :try_start_1
    const-string v8, "com.android.fileexplorer.fragment.NavInfo.FragmentMethodAddNavInfo"

    sget-object v9, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    .line 503
    invoke-static {v8, v9}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v8

    new-array v9, v6, [Ljava/lang/Object;

    .line 506
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v9, v5

    aput-object v2, v9, v3

    aput-object v1, v9, v4

    .line 502
    invoke-static {v8, v9}, Lio/github/cherwing/mixspacepp/HookReflect;->newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 517
    goto :goto_0

    .line 507
    :catchall_0
    move-exception v1

    .line 508
    :try_start_2
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 509
    const-string v8, "bundle_key_page_is_navigator"

    invoke-virtual {v1, v8, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 510
    const-string v8, "bundle_key_page_navigator_id"

    invoke-virtual {v1, v8, v7}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 511
    invoke-virtual {v1, v0, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 512
    const-string v0, "com.android.fileexplorer.fragment.NavInfo.HomeCategoryFragmentNavInfo"

    sget-object v8, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    .line 513
    invoke-static {v0, v8}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    const/4 v8, 0x4

    new-array v8, v8, [Ljava/lang/Object;

    .line 516
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v8, v5

    aput-object p0, v8, v3

    aput-object v2, v8, v4

    aput-object v1, v8, v6

    .line 512
    invoke-static {v0, v8}, Lio/github/cherwing/mixspacepp/HookReflect;->newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 518
    :goto_0
    const-string v1, "miuix.navigator.Navigator"

    sget-object v2, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    invoke-static {v1, v2}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 519
    const-string v2, "get"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v1, v2, p0}, Lio/github/cherwing/mixspacepp/HookReflect;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 520
    const-string v1, "navigate"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v1, v0}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 521
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "MiAppXSpace: OS3 file-explorer navigated path="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 526
    goto :goto_1

    .line 522
    :catchall_1
    move-exception p0

    .line 523
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MiAppXSpace: file explorer navigate failed path="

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

    .line 525
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/Throwable;)V

    .line 527
    :goto_1
    return-void
.end method

.method private static open(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 3

    .line 597
    :try_start_0
    const-string v0, "com.android.fileexplorer.model.Util"

    sget-object v1, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 598
    const-string v1, "scrollToSdcardTab"

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, v1, p0}, Lio/github/cherwing/mixspacepp/HookReflect;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 602
    goto :goto_0

    .line 599
    :catchall_0
    move-exception p0

    .line 600
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MiAppXSpace: file explorer open failed path="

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

    .line 601
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/Throwable;)V

    .line 603
    :goto_0
    return-void
.end method

.method private static picker(Landroid/app/Activity;Ljava/util/List;Ljava/util/List;Lio/github/cherwing/mixspacepp/FileExplorerHooks$Opener;)V
    .locals 22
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

    .line 380
    move-object/from16 v0, p0

    sget-object v1, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->PICKER_SHOWING:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-nez v1, :cond_0

    .line 381
    invoke-static/range {p1 .. p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MiAppXSpace: OS3 file-explorer space picker suppressed (already showing) spaces="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 383
    return-void

    .line 385
    :cond_0
    invoke-static/range {p1 .. p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "MiAppXSpace: OS3 file-explorer space picker shown spaces="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 386
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 387
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget v4, v4, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v4, v4, 0x30

    const/16 v5, 0x20

    if-ne v4, v5, :cond_1

    move v4, v3

    goto :goto_0

    :cond_1
    move v4, v2

    .line 390
    :goto_0
    if-eqz v4, :cond_2

    const-string v5, "#272727"

    goto :goto_1

    :cond_2
    const-string v5, "#FFFFFF"

    :goto_1
    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    .line 391
    if-eqz v4, :cond_3

    const-string v6, "#F5F5F5"

    goto :goto_2

    :cond_3
    const-string v6, "#172132"

    :goto_2
    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    .line 392
    if-eqz v4, :cond_4

    const-string v7, "#B8BDC7"

    goto :goto_3

    :cond_4
    const-string v7, "#5D687A"

    :goto_3
    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    .line 393
    if-eqz v4, :cond_5

    const-string v4, "#404040"

    goto :goto_4

    :cond_5
    const-string v4, "#E2E7F0"

    :goto_4
    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    .line 394
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 395
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 396
    const/high16 v9, 0x41a00000    # 20.0f

    mul-float/2addr v9, v1

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v10

    .line 397
    const/high16 v11, 0x41800000    # 16.0f

    mul-float v12, v1, v11

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    const/high16 v13, 0x41000000    # 8.0f

    mul-float/2addr v13, v1

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-virtual {v8, v10, v12, v10, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 398
    new-instance v10, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v10}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 399
    invoke-virtual {v10, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 400
    invoke-virtual {v10, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 401
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-virtual {v10, v5, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 402
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 403
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 404
    const-string v9, "\u9009\u62e9\u8981\u8fdb\u5165\u7684\u53cc\u5f00\u7a7a\u95f4"

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 405
    const/high16 v9, 0x41900000    # 18.0f

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 406
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 407
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v5, v9, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 408
    const/high16 v9, 0x40800000    # 4.0f

    mul-float/2addr v9, v1

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-virtual {v5, v2, v2, v2, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 409
    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 410
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 411
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v10

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\u5171 "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, " \u4e2a\u53cc\u5f00\u7a7a\u95f4\uff0c\u70b9\u6309\u8fdb\u5165\u5bf9\u5e94\u7a7a\u95f4\u7684\u6587\u4ef6"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 412
    const/high16 v10, 0x41500000    # 13.0f

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 413
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 414
    const/high16 v12, 0x41200000    # 10.0f

    mul-float/2addr v12, v1

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-virtual {v5, v2, v2, v2, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 415
    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 416
    new-instance v5, Landroid/widget/ScrollView;

    invoke-direct {v5, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 417
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 418
    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 419
    invoke-virtual {v5, v13}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 420
    const/high16 v14, 0x43d20000    # 420.0f

    mul-float/2addr v14, v1

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    .line 421
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v15

    invoke-static {v3, v15}, Ljava/lang/Math;->max(II)I

    move-result v15

    const/high16 v16, 0x42840000    # 66.0f

    mul-float v16, v16, v1

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v16

    mul-int v15, v15, v16

    .line 420
    invoke-static {v14, v15}, Ljava/lang/Math;->min(II)I

    move-result v14

    .line 422
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v15, v10, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v5, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 427
    new-instance v5, Landroid/app/AlertDialog$Builder;

    invoke-direct {v5, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 428
    invoke-virtual {v5, v8}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    .line 429
    invoke-virtual {v5}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v5

    .line 430
    invoke-virtual {v5}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v14

    if-eqz v14, :cond_6

    .line 431
    invoke-virtual {v5}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v14

    new-instance v15, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v15, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v14, v15}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 433
    :cond_6
    new-instance v14, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda9;

    invoke-direct {v14}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda9;-><init>()V

    invoke-virtual {v5, v14}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 434
    move v14, v2

    :goto_5
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v15

    if-ge v14, v15, :cond_9

    .line 435
    move-object/from16 v15, p1

    invoke-interface {v15, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/Integer;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Integer;->intValue()I

    move-result v10

    .line 436
    move-object/from16 v11, p2

    invoke-interface {v11, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v3, v18

    check-cast v3, Ljava/lang/String;

    .line 437
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 438
    const/4 v11, 0x0

    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 439
    const/16 v11, 0x10

    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 440
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v11

    const/high16 v19, 0x41300000    # 11.0f

    mul-float v19, v19, v1

    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->round(F)I

    move-result v15

    .line 441
    move/from16 v20, v12

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v12

    move/from16 v21, v9

    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 440
    invoke-virtual {v2, v11, v15, v12, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 442
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 443
    const/4 v11, 0x1

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 444
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 445
    const/16 v12, 0x3e7

    if-ne v10, v12, :cond_7

    const-string v12, "\u7cfb\u7edf\u53cc\u5f00"

    move-object/from16 v19, v8

    goto :goto_6

    :cond_7
    rsub-int v12, v10, 0x3e9

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v19, v8

    const-string v8, "\u5206\u8eab "

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    :goto_6
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 446
    const/high16 v8, 0x41800000    # 16.0f

    invoke-virtual {v11, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 447
    invoke-virtual {v11, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 448
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 449
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 450
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "\u7528\u6237ID "

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, " \u00b7 "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 451
    const/high16 v10, 0x41400000    # 12.0f

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 452
    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 453
    const/high16 v10, 0x40000000    # 2.0f

    mul-float/2addr v10, v1

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    const/4 v12, 0x0

    invoke-virtual {v11, v12, v10, v12, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 454
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 455
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v15, -0x2

    invoke-direct {v10, v12, v15, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 456
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 457
    const-string v10, "\u203a"

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 458
    const/high16 v10, 0x41b00000    # 22.0f

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 459
    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 460
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 461
    new-instance v9, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda10;

    move-object/from16 v10, p3

    invoke-direct {v9, v5, v10, v3}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda10;-><init>(Landroid/app/AlertDialog;Lio/github/cherwing/mixspacepp/FileExplorerHooks$Opener;Ljava/lang/String;)V

    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 462
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/4 v11, -0x1

    invoke-direct {v3, v11, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 463
    add-int/lit8 v14, v14, 0x1

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v14, v2, :cond_8

    .line 464
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 465
    invoke-virtual {v2, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 466
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 467
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v9

    const/4 v11, 0x1

    invoke-static {v11, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    const/4 v11, -0x1

    invoke-direct {v3, v11, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 466
    invoke-virtual {v13, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 434
    :cond_8
    move v11, v8

    move-object/from16 v8, v19

    move/from16 v12, v20

    move/from16 v9, v21

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v10, -0x1

    goto/16 :goto_5

    .line 470
    :cond_9
    move-object/from16 v19, v8

    move/from16 v21, v9

    move/from16 v20, v12

    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 471
    invoke-virtual {v2, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 472
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 473
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/4 v6, 0x1

    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    const/4 v6, -0x1

    invoke-direct {v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 472
    move-object/from16 v4, v19

    invoke-virtual {v4, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 474
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 475
    const-string v0, "\u53d6\u6d88"

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 476
    const/high16 v0, 0x41700000    # 15.0f

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 477
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 478
    const/16 v0, 0x11

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 479
    invoke-static/range {v21 .. v21}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/high16 v3, 0x41500000    # 13.0f

    mul-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 480
    invoke-static/range {v21 .. v21}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 479
    invoke-virtual {v2, v0, v1, v3, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 481
    new-instance v0, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda11;

    invoke-direct {v0, v5}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$$ExternalSyntheticLambda11;-><init>(Landroid/app/AlertDialog;)V

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 482
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/4 v3, -0x1

    invoke-direct {v0, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 484
    :try_start_0
    invoke-virtual {v5}, Landroid/app/AlertDialog;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 489
    goto :goto_7

    .line 485
    :catchall_0
    move-exception v0

    move-object v1, v0

    .line 486
    sget-object v0, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->PICKER_SHOWING:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 487
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MiAppXSpace: OS3 file-explorer picker show failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 488
    invoke-static {v1}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/Throwable;)V

    .line 490
    :goto_7
    return-void
.end method

.method private static scanCategory(Ljava/io/File;Ljava/util/Set;Ljava/util/Set;Ljava/util/List;Ljava/lang/Class;II)I
    .locals 19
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

    .line 631
    move/from16 v0, p5

    move/from16 v1, p6

    const/4 v2, 0x0

    if-lez v0, :cond_9

    const/4 v3, 0x4

    if-gt v1, v3, :cond_9

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_4

    .line 632
    :cond_0
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    .line 633
    if-nez v3, :cond_1

    return v2

    .line 634
    :cond_1
    nop

    .line 635
    array-length v4, v3

    move v5, v2

    move v6, v5

    :goto_0
    if-ge v5, v4, :cond_8

    aget-object v7, v3, v5

    .line 636
    if-lt v6, v0, :cond_2

    goto/16 :goto_3

    .line 637
    :cond_2
    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v8

    const/4 v9, 0x1

    if-eqz v8, :cond_4

    .line 638
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v10, "."

    invoke-virtual {v8, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_3

    .line 639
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

    move-object/from16 v7, p3

    move-object/from16 v14, p4

    goto/16 :goto_2

    .line 638
    :cond_3
    move-object/from16 v12, p1

    move-object/from16 v13, p2

    goto :goto_1

    .line 643
    :cond_4
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    .line 644
    const/16 v10, 0x2e

    invoke-virtual {v8, v10}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v10

    .line 645
    if-gez v10, :cond_5

    move-object/from16 v12, p1

    move-object/from16 v13, p2

    goto :goto_1

    .line 646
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

    .line 647
    :cond_6
    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v11

    move-object/from16 v13, p2

    invoke-interface {v13, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_7

    .line 635
    :goto_1
    move-object/from16 v7, p3

    move-object/from16 v14, p4

    goto :goto_2

    .line 649
    :cond_7
    :try_start_0
    new-array v11, v2, [Ljava/lang/Class;

    move-object/from16 v14, p4

    invoke-virtual {v14, v11}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v11

    new-array v15, v2, [Ljava/lang/Object;

    invoke-virtual {v11, v15}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    .line 650
    const-string v15, "fileName"

    invoke-static {v11, v15, v8}, Lio/github/cherwing/mixspacepp/HookReflect;->setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 651
    const-string v15, "filePath"

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-static {v11, v15, v9}, Lio/github/cherwing/mixspacepp/HookReflect;->setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 652
    const-string v9, "fileSize"

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-static {v11, v9, v15}, Lio/github/cherwing/mixspacepp/HookReflect;->setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 653
    const-string v9, "modifiedDate"

    invoke-virtual {v7}, Ljava/io/File;->lastModified()J

    move-result-wide v15

    const-wide/16 v17, 0x3e8

    div-long v15, v15, v17

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-static {v11, v9, v7}, Lio/github/cherwing/mixspacepp/HookReflect;->setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 654
    const-string v7, "isDirectory"

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    invoke-static {v11, v7, v9}, Lio/github/cherwing/mixspacepp/HookReflect;->setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 655
    const-string v7, "canRead"

    const/4 v9, 0x1

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    invoke-static {v11, v7, v9}, Lio/github/cherwing/mixspacepp/HookReflect;->setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 656
    const-string v7, "suffix"

    .line 657
    invoke-virtual {v8, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    .line 656
    invoke-static {v11, v7, v8}, Lio/github/cherwing/mixspacepp/HookReflect;->setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 658
    move-object/from16 v7, p3

    invoke-interface {v7, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 659
    add-int/lit8 v6, v6, 0x1

    .line 663
    nop

    .line 635
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 660
    :catchall_0
    move-exception v0

    .line 661
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MiAppXSpace: OS3 file-explorer aggregate skip "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 662
    nop

    .line 665
    :cond_8
    :goto_3
    return v6

    .line 631
    :cond_9
    :goto_4
    return v2
.end method

.method private static stage(Ljava/lang/String;Lio/github/cherwing/mixspacepp/FileExplorerHooks$Stage;)V
    .locals 3

    .line 343
    const-string v0, "MiAppXSpace: OS3 file-explorer stage="

    :try_start_0
    invoke-interface {p1}, Lio/github/cherwing/mixspacepp/FileExplorerHooks$Stage;->run()V

    .line 344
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

    .line 348
    goto :goto_0

    .line 345
    :catchall_0
    move-exception p1

    .line 346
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

    .line 347
    invoke-static {p1}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/Throwable;)V

    .line 349
    :goto_0
    return-void
.end method

.method private static storageDir(IZ)Ljava/io/File;
    .locals 6

    .line 566
    nop

    .line 568
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.android.fileexplorer.model.StorageHelper"

    sget-object v2, Lio/github/cherwing/mixspacepp/FileExplorerHooks;->loader:Ljava/lang/ClassLoader;

    invoke-static {v1, v2}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 570
    const-string v2, "getExternalStorageDirectory"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v1, v2, v3}, Lio/github/cherwing/mixspacepp/HookReflect;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 571
    instance-of v2, v1, Ljava/io/File;

    if-eqz v2, :cond_0

    check-cast v1, Ljava/io/File;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    move-object v1, v0

    .line 572
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception v1

    move-object v1, v0

    .line 573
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

    .line 574
    :cond_2
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    const-string v3, "MiAppXSpace: OS3 file-explorer space user="

    if-nez v2, :cond_3

    .line 575
    nop

    .line 576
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

    .line 575
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 577
    return-object v0

    .line 579
    :cond_3
    invoke-virtual {v1}, Ljava/io/File;->canRead()Z

    move-result v2

    if-nez v2, :cond_4

    .line 580
    nop

    .line 581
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

    .line 580
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 582
    if-eqz p1, :cond_4

    return-object v0

    .line 584
    :cond_4
    return-object v1
.end method
