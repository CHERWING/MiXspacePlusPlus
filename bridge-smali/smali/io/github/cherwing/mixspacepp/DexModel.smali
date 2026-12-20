.class final Lio/github/cherwing/mixspacepp/DexModel;
.super Ljava/lang/Object;
.source "DexModel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/cherwing/mixspacepp/DexModel$CodePositions;,
        Lio/github/cherwing/mixspacepp/DexModel$Shape;,
        Lio/github/cherwing/mixspacepp/DexModel$Archive;,
        Lio/github/cherwing/mixspacepp/DexModel$Dex;,
        Lio/github/cherwing/mixspacepp/DexModel$Cls;,
        Lio/github/cherwing/mixspacepp/DexModel$Method;,
        Lio/github/cherwing/mixspacepp/DexModel$Field;,
        Lio/github/cherwing/mixspacepp/DexModel$Cursor;
    }
.end annotation


# static fields
.field static final DEX_NAME:Ljava/lang/String; = "classes(?:[2-9]|[1-9][0-9]+)?\\.dex"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static at(J)I
    .locals 2

    .line 13
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    const-wide/32 v0, 0x7fffffff

    cmp-long v0, p0, v0

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "DEX offset overflow"

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    long-to-int p0, p0

    return p0
.end method

.method static bytes(Ljava/io/InputStream;I)[B
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 23
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/high16 v1, 0x10000

    new-array v1, v1, [B

    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    sub-int v3, p1, v3

    const/4 v4, 0x0

    if-gt v2, v3, :cond_0

    const/4 v3, 0x1

    goto :goto_1

    :cond_0
    move v3, v4

    :goto_1
    const-string v5, "Input too large"

    invoke-static {v3, v5}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    invoke-virtual {v0, v1, v4, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method static i4([BI)I
    .locals 4

    .line 16
    int-to-long v0, p1

    const-wide/16 v2, 0x4

    invoke-static {p0, v0, v1, v2, v3}, Lio/github/cherwing/mixspacepp/DexModel;->range([BJJ)V

    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr p0, v0

    return p0
.end method

.method static need(ZLjava/lang/String;)V
    .locals 0

    .line 12
    if-eqz p0, :cond_0

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static range([BJJ)V
    .locals 3

    .line 14
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_0

    cmp-long v0, p3, v0

    if-ltz v0, :cond_0

    array-length v0, p0

    int-to-long v0, v0

    cmp-long v0, p1, v0

    if-gtz v0, :cond_0

    array-length p0, p0

    int-to-long v0, p0

    sub-long/2addr v0, p1

    cmp-long p0, p3, v0

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    const-string p1, "Truncated DEX/resource data"

    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    return-void
.end method

.method static sha([B)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 24
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "%02x"

    invoke-static {v4, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static shaFile(Ljava/io/File;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 25
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 p0, 0x10000

    :try_start_0
    new-array p0, p0, [B

    :goto_0
    invoke-virtual {v1, p0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-eq v2, v3, :cond_0

    invoke-virtual {v0, p0, v4, v2}, Ljava/security/MessageDigest;->update([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    array-length v1, v0

    :goto_1
    if-ge v4, v1, :cond_1

    aget-byte v2, v0, v4

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    and-int/lit16 v2, v2, 0xff

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v5, "%02x"

    invoke-static {v3, v5, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
.end method

.method static u2([BI)I
    .locals 4

    .line 15
    int-to-long v0, p1

    const-wide/16 v2, 0x2

    invoke-static {p0, v0, v1, v2, v3}, Lio/github/cherwing/mixspacepp/DexModel;->range([BJJ)V

    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method static u4([BI)I
    .locals 1

    .line 17
    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/DexModel;->i4([BI)I

    move-result p0

    if-ltz p0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const-string v0, "Oversized DEX value"

    invoke-static {p1, v0}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    return p0
.end method

.method static width(I)I
    .locals 3

    .line 194
    const/16 v0, 0x18

    const/4 v1, 0x5

    if-ne p0, v0, :cond_0

    return v1

    .line 195
    :cond_0
    const/16 v0, 0xfa

    if-eq p0, v0, :cond_f

    const/16 v0, 0xfb

    if-ne p0, v0, :cond_1

    goto/16 :goto_3

    .line 196
    :cond_1
    const/4 v0, 0x3

    if-eq p0, v0, :cond_e

    const/4 v2, 0x6

    if-eq p0, v2, :cond_e

    const/16 v2, 0x9

    if-eq p0, v2, :cond_e

    const/16 v2, 0x14

    if-eq p0, v2, :cond_e

    const/16 v2, 0x17

    if-eq p0, v2, :cond_e

    const/16 v2, 0x1b

    if-eq p0, v2, :cond_e

    const/16 v2, 0x24

    if-eq p0, v2, :cond_e

    const/16 v2, 0x25

    if-eq p0, v2, :cond_e

    const/16 v2, 0x26

    if-eq p0, v2, :cond_e

    const/16 v2, 0x2a

    if-eq p0, v2, :cond_e

    const/16 v2, 0x2b

    if-eq p0, v2, :cond_e

    const/16 v2, 0x2c

    if-eq p0, v2, :cond_e

    const/16 v2, 0x6e

    if-lt p0, v2, :cond_2

    const/16 v2, 0x72

    if-le p0, v2, :cond_e

    :cond_2
    const/16 v2, 0x74

    if-lt p0, v2, :cond_3

    const/16 v2, 0x78

    if-le p0, v2, :cond_e

    :cond_3
    const/16 v2, 0xfc

    if-eq p0, v2, :cond_e

    const/16 v2, 0xfd

    if-ne p0, v2, :cond_4

    goto/16 :goto_2

    .line 197
    :cond_4
    const/4 v0, 0x2

    if-eq p0, v0, :cond_d

    if-eq p0, v1, :cond_d

    const/16 v1, 0x8

    if-eq p0, v1, :cond_d

    const/16 v1, 0x13

    if-eq p0, v1, :cond_d

    const/16 v1, 0x15

    if-eq p0, v1, :cond_d

    const/16 v1, 0x16

    if-eq p0, v1, :cond_d

    const/16 v1, 0x19

    if-eq p0, v1, :cond_d

    const/16 v1, 0x1a

    if-eq p0, v1, :cond_d

    const/16 v1, 0x1c

    if-eq p0, v1, :cond_d

    const/16 v1, 0x1f

    if-eq p0, v1, :cond_d

    const/16 v1, 0x20

    if-eq p0, v1, :cond_d

    const/16 v1, 0x22

    if-eq p0, v1, :cond_d

    const/16 v1, 0x23

    if-eq p0, v1, :cond_d

    const/16 v1, 0x29

    if-eq p0, v1, :cond_d

    const/16 v1, 0x2d

    if-lt p0, v1, :cond_5

    const/16 v1, 0x3d

    if-le p0, v1, :cond_d

    :cond_5
    const/16 v1, 0x44

    if-lt p0, v1, :cond_6

    const/16 v1, 0x6d

    if-le p0, v1, :cond_d

    :cond_6
    const/16 v1, 0x90

    if-lt p0, v1, :cond_7

    const/16 v1, 0xaf

    if-le p0, v1, :cond_d

    :cond_7
    const/16 v1, 0xd0

    if-lt p0, v1, :cond_8

    const/16 v1, 0xe2

    if-le p0, v1, :cond_d

    :cond_8
    const/16 v1, 0xfe

    if-eq p0, v1, :cond_d

    const/16 v1, 0xff

    if-ne p0, v1, :cond_9

    goto :goto_1

    .line 198
    :cond_9
    const/16 v0, 0x12

    if-le p0, v0, :cond_c

    const/16 v0, 0x1d

    if-eq p0, v0, :cond_c

    const/16 v0, 0x1e

    if-eq p0, v0, :cond_c

    const/16 v0, 0x21

    if-eq p0, v0, :cond_c

    const/16 v0, 0x27

    if-eq p0, v0, :cond_c

    const/16 v0, 0x28

    if-eq p0, v0, :cond_c

    const/16 v0, 0x7b

    if-lt p0, v0, :cond_a

    const/16 v0, 0x8f

    if-le p0, v0, :cond_c

    :cond_a
    const/16 v0, 0xb0

    if-lt p0, v0, :cond_b

    const/16 v0, 0xcf

    if-gt p0, v0, :cond_b

    goto :goto_0

    .line 199
    :cond_b
    const/4 p0, 0x0

    return p0

    .line 198
    :cond_c
    :goto_0
    const/4 p0, 0x1

    return p0

    .line 197
    :cond_d
    :goto_1
    return v0

    .line 196
    :cond_e
    :goto_2
    return v0

    .line 195
    :cond_f
    :goto_3
    const/4 p0, 0x4

    return p0
.end method
