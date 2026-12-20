.class final Lio/github/cherwing/mixspacepp/NativePrepare$ApkLibrary;
.super Ljava/lang/Object;
.source "NativePrepare.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cherwing/mixspacepp/NativePrepare;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ApkLibrary"
.end annotation


# instance fields
.field elf:Lio/github/cherwing/mixspacepp/NativePrepare$Elf;

.field zipOffset:J


# direct methods
.method constructor <init>(Ljava/io/File;Ljava/lang/String;)V
    .locals 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 136
    move-object/from16 v1, p0

    move-object/from16 v0, p2

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 137
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "lib/arm64-v8a/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 138
    invoke-static/range {p1 .. p1}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smread(Ljava/io/File;)[B

    move-result-object v3

    .line 141
    array-length v4, v3

    add-int/lit8 v4, v4, -0x16

    :goto_0
    array-length v5, v3

    const v6, 0x10015

    sub-int/2addr v5, v6

    const/4 v6, 0x0

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    if-lt v4, v5, :cond_1

    int-to-long v7, v4

    invoke-static {v3, v7, v8}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smword([BJ)I

    move-result v5

    const v7, 0x6054b50

    if-ne v5, v7, :cond_0

    add-int/lit8 v5, v4, 0x16

    add-int/lit8 v7, v4, 0x14

    int-to-long v7, v7

    invoke-static {v3, v7, v8}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu16([BJ)I

    move-result v7

    add-int/2addr v5, v7

    array-length v7, v3

    if-ne v5, v7, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v4, v4, -0x1

    goto :goto_0

    :cond_1
    const/4 v4, -0x1

    .line 142
    :goto_1
    if-ltz v4, :cond_2

    add-int/lit8 v7, v4, 0x4

    int-to-long v7, v7

    invoke-static {v3, v7, v8}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu16([BJ)I

    move-result v7

    if-nez v7, :cond_2

    add-int/lit8 v7, v4, 0x6

    int-to-long v7, v7

    invoke-static {v3, v7, v8}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu16([BJ)I

    move-result v7

    if-nez v7, :cond_2

    const/4 v7, 0x1

    goto :goto_2

    :cond_2
    move v7, v6

    :goto_2
    const-string v8, "Unsupported APK ZIP layout"

    invoke-static {v7, v8}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    .line 143
    add-int/lit8 v7, v4, 0x10

    int-to-long v7, v7

    invoke-static {v3, v7, v8}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu32([BJ)J

    move-result-wide v7

    add-int/lit8 v4, v4, 0xa

    int-to-long v9, v4

    invoke-static {v3, v9, v10}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu16([BJ)I

    move-result v4

    .line 144
    const-wide/16 v9, -0x1

    move v11, v6

    move v12, v11

    :goto_3
    const-wide/16 v15, 0x1c

    if-ge v11, v4, :cond_6

    .line 145
    const-wide/16 v17, 0x1e

    const-wide/16 v13, 0x2e

    invoke-static {v3, v7, v8, v13, v14}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrange([BJJ)V

    move-wide/from16 v19, v13

    invoke-static {v3, v7, v8}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smword([BJ)I

    move-result v13

    const v14, 0x2014b50

    if-ne v13, v14, :cond_3

    const/4 v13, 0x1

    goto :goto_4

    :cond_3
    move v13, v6

    :goto_4
    const-string v14, "Bad APK directory"

    invoke-static {v13, v14}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    add-long v13, v7, v15

    invoke-static {v3, v13, v14}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu16([BJ)I

    move-result v13

    add-long v14, v7, v17

    invoke-static {v3, v14, v15}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu16([BJ)I

    move-result v14

    const-wide/16 v15, 0x20

    move-wide/from16 v21, v7

    add-long v6, v21, v15

    invoke-static {v3, v6, v7}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu16([BJ)I

    move-result v6

    add-long v7, v21, v19

    add-int v15, v13, v14

    add-int/2addr v15, v6

    move/from16 v16, v6

    const/16 v19, 0x1

    int-to-long v5, v15

    invoke-static {v3, v7, v8, v5, v6}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrange([BJJ)V

    .line 146
    new-instance v5, Ljava/lang/String;

    invoke-static {v7, v8}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smoffset(J)I

    move-result v6

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v3, v6, v13, v7}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    add-int/lit8 v12, v12, 0x1

    const-wide/16 v5, 0x2a

    add-long v7, v21, v5

    invoke-static {v3, v7, v8}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu32([BJ)J

    move-result-wide v5

    const-wide/16 v7, 0xa

    add-long v7, v21, v7

    invoke-static {v3, v7, v8}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu16([BJ)I

    move-result v7

    if-nez v7, :cond_4

    const-wide/16 v7, 0x8

    add-long v7, v21, v7

    invoke-static {v3, v7, v8}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu16([BJ)I

    move-result v7

    and-int/lit8 v7, v7, 0x1

    if-nez v7, :cond_4

    move/from16 v7, v19

    goto :goto_5

    :cond_4
    const/4 v7, 0x0

    :goto_5
    const-string v8, "Launcher library must be uncompressed and unencrypted"

    invoke-static {v7, v8}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    move-wide v9, v5

    .line 147
    :cond_5
    add-int/lit8 v13, v13, 0x2e

    add-int/2addr v13, v14

    add-int v13, v13, v16

    int-to-long v5, v13

    add-long v7, v21, v5

    .line 144
    add-int/lit8 v11, v11, 0x1

    const/4 v6, 0x0

    goto/16 :goto_3

    .line 149
    :cond_6
    const-wide/16 v17, 0x1e

    const/16 v19, 0x1

    move/from16 v4, v19

    if-ne v12, v4, :cond_7

    move v5, v4

    goto :goto_6

    :cond_7
    const/4 v5, 0x0

    :goto_6
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Missing/duplicate APK library: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    move-wide/from16 v5, v17

    invoke-static {v3, v9, v10, v5, v6}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrange([BJJ)V

    invoke-static {v3, v9, v10}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smword([BJ)I

    move-result v0

    const v5, 0x4034b50

    if-ne v0, v5, :cond_8

    move v0, v4

    goto :goto_7

    :cond_8
    const/4 v0, 0x0

    :goto_7
    const-string v5, "Bad local APK header"

    invoke-static {v0, v5}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    .line 150
    const-wide/16 v17, 0x1e

    add-long v13, v9, v17

    const-wide/16 v5, 0x1a

    add-long/2addr v5, v9

    invoke-static {v3, v5, v6}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu16([BJ)I

    move-result v0

    int-to-long v5, v0

    add-long/2addr v13, v5

    add-long/2addr v9, v15

    invoke-static {v3, v9, v10}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu16([BJ)I

    move-result v0

    int-to-long v5, v0

    add-long/2addr v13, v5

    iput-wide v13, v1, Lio/github/cherwing/mixspacepp/NativePrepare$ApkLibrary;->zipOffset:J

    iget-wide v5, v1, Lio/github/cherwing/mixspacepp/NativePrepare$ApkLibrary;->zipOffset:J

    const-wide/16 v7, 0x1000

    rem-long/2addr v5, v7

    const-wide/16 v7, 0x0

    cmp-long v0, v5, v7

    if-nez v0, :cond_9

    move v0, v4

    goto :goto_8

    :cond_9
    const/4 v0, 0x0

    :goto_8
    const-string v5, "Unaligned APK library"

    invoke-static {v0, v5}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    .line 151
    new-instance v5, Ljava/util/zip/ZipFile;

    move-object/from16 v0, p1

    invoke-direct {v5, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    :try_start_0
    invoke-virtual {v5, v2}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 152
    :try_start_1
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/high16 v6, 0x10000

    new-array v6, v6, [B

    :goto_9
    invoke-virtual {v2, v6}, Ljava/io/InputStream;->read([B)I

    move-result v7

    if-ltz v7, :cond_b

    const/4 v8, 0x0

    invoke-virtual {v0, v6, v8, v7}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v7

    const/high16 v9, 0x8000000

    if-ge v7, v9, :cond_a

    move v7, v4

    goto :goto_a

    :cond_a
    move v7, v8

    :goto_a
    const-string v9, "Oversized APK library"

    invoke-static {v7, v9}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    goto :goto_9

    .line 153
    :cond_b
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    iget-wide v6, v1, Lio/github/cherwing/mixspacepp/NativePrepare$ApkLibrary;->zipOffset:J

    array-length v4, v0

    int-to-long v8, v4

    invoke-static {v3, v6, v7, v8, v9}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrange([BJJ)V

    iget-wide v6, v1, Lio/github/cherwing/mixspacepp/NativePrepare$ApkLibrary;->zipOffset:J

    invoke-static {v6, v7}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smoffset(J)I

    move-result v4

    iget-wide v6, v1, Lio/github/cherwing/mixspacepp/NativePrepare$ApkLibrary;->zipOffset:J

    invoke-static {v6, v7}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smoffset(J)I

    move-result v6

    array-length v7, v0

    add-int/2addr v6, v7

    invoke-static {v3, v4, v6}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    invoke-static {v0, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    const-string v4, "Local ZIP data mismatch"

    invoke-static {v3, v4}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    new-instance v3, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;

    invoke-direct {v3, v0}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;-><init>([B)V

    iput-object v3, v1, Lio/github/cherwing/mixspacepp/NativePrepare$ApkLibrary;->elf:Lio/github/cherwing/mixspacepp/NativePrepare$Elf;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 154
    if-eqz v2, :cond_c

    :try_start_2
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_c
    invoke-virtual {v5}, Ljava/util/zip/ZipFile;->close()V

    .line 155
    return-void

    .line 151
    :catchall_0
    move-exception v0

    move-object v3, v0

    if-eqz v2, :cond_d

    :try_start_3
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_b

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_d
    :goto_b
    throw v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v0

    move-object v2, v0

    :try_start_5
    invoke-virtual {v5}, Ljava/util/zip/ZipFile;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_c

    :catchall_3
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_c
    throw v2
.end method


# virtual methods
.method layout(Ljava/nio/ByteBuffer;)V
    .locals 5

    .line 156
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/NativePrepare$ApkLibrary;->elf:Lio/github/cherwing/mixspacepp/NativePrepare$Elf;

    invoke-virtual {v0}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->executable()Lio/github/cherwing/mixspacepp/NativePrepare$Segment;

    move-result-object v0

    iget-wide v1, p0, Lio/github/cherwing/mixspacepp/NativePrepare$ApkLibrary;->zipOffset:J

    invoke-virtual {p1, v1, v2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-wide v1, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;->address:J

    invoke-virtual {p1, v1, v2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-wide v1, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;->size:J

    invoke-virtual {p1, v1, v2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/NativePrepare$ApkLibrary;->elf:Lio/github/cherwing/mixspacepp/NativePrepare$Elf;

    iget-object v1, v1, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    iget-wide v2, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;->file:J

    invoke-static {v2, v3}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smoffset(J)I

    move-result v2

    iget-wide v3, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;->size:J

    invoke-static {v3, v4}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smoffset(J)I

    move-result v3

    invoke-static {v1, v2, v3}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smhash([BII)J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-wide v0, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;->file:J

    invoke-virtual {p1, v0, v1}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    return-void
.end method
