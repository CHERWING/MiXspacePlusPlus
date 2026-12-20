.class public final Lio/github/cherwing/mixspacepp/NativePrepare;
.super Ljava/lang/Object;
.source "NativePrepare.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/cherwing/mixspacepp/NativePrepare$ApkLibrary;,
        Lio/github/cherwing/mixspacepp/NativePrepare$Elf;,
        Lio/github/cherwing/mixspacepp/NativePrepare$Symbol;,
        Lio/github/cherwing/mixspacepp/NativePrepare$Segment;
    }
.end annotation


# static fields
.field private static final BADGES:[[I

.field private static final LAYOUT_SIZE:I = 0xf0

.field private static final MAGIC:[B

.field private static final NAMES:[Ljava/lang/String;

.field private static final ORIGINALS:[Ljava/lang/String;

.field private static final PRIVATE:Ljava/lang/String; = "_RNvMs3_NtNtCsiG3ro2vDxVm_23hyper_os_bundle_private2pm15package_managerNtB5_14PackageManager20get_user_badged_icon"


# direct methods
.method static bridge synthetic -$$Nest$smcstring([BJJ)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lio/github/cherwing/mixspacepp/NativePrepare;->cstring([BJJ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smhash([BII)J
    .locals 0

    invoke-static {p0, p1, p2}, Lio/github/cherwing/mixspacepp/NativePrepare;->hash([BII)J

    move-result-wide p0

    return-wide p0
.end method

.method static bridge synthetic -$$Nest$smmask(III)I
    .locals 0

    invoke-static {p0, p1, p2}, Lio/github/cherwing/mixspacepp/NativePrepare;->mask(III)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smoffset(J)I
    .locals 0

    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/NativePrepare;->offset(J)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smrange([BJJ)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lio/github/cherwing/mixspacepp/NativePrepare;->range([BJJ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smread(Ljava/io/File;)[B
    .locals 0

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/NativePrepare;->read(Ljava/io/File;)[B

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smrequire(ZLjava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/NativePrepare;->require(ZLjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smu16([BJ)I
    .locals 0

    invoke-static {p0, p1, p2}, Lio/github/cherwing/mixspacepp/NativePrepare;->u16([BJ)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smu32([BJ)J
    .locals 0

    invoke-static {p0, p1, p2}, Lio/github/cherwing/mixspacepp/NativePrepare;->u32([BJ)J

    move-result-wide p0

    return-wide p0
.end method

.method static bridge synthetic -$$Nest$smu64([BJ)J
    .locals 0

    invoke-static {p0, p1, p2}, Lio/github/cherwing/mixspacepp/NativePrepare;->u64([BJ)J

    move-result-wide p0

    return-wide p0
.end method

.method static bridge synthetic -$$Nest$smword([BJ)I
    .locals 0

    invoke-static {p0, p1, p2}, Lio/github/cherwing/mixspacepp/NativePrepare;->word([BJ)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 9

    .line 17
    const-string v0, "libhyper_os_bundle_public.so"

    const-string v1, "libhyper_os_bundle_private.dylib.so"

    const-string v2, "libhyper_os_security_public.so"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/github/cherwing/mixspacepp/NativePrepare;->NAMES:[Ljava/lang/String;

    .line 18
    const-string v0, "libmiapp_bundle_original.so"

    const-string v1, "libmiapp_bundle_private_orig.so"

    const-string v2, "libmiapp_security_original.so"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/github/cherwing/mixspacepp/NativePrepare;->ORIGINALS:[Ljava/lang/String;

    .line 19
    const-string v0, "MIAPP_LAYOUT_V1!"

    sget-object v1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    sput-object v0, Lio/github/cherwing/mixspacepp/NativePrepare;->MAGIC:[B

    .line 21
    const v0, -0x47b3cffd

    const v1, -0x74e37f9d

    const v2, -0x7b8cfff

    const v3, -0xef063c1

    const v4, 0x54000160

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    const v1, -0x7a0fc5d

    const v4, -0x47b3cffe

    const v5, 0x54000381

    filled-new-array {v2, v3, v5, v1, v4}, [I

    move-result-object v1

    const v2, -0x656efe00

    const v4, -0x7b8cfde

    const v5, -0xef063a1

    const v6, -0x6eff7d30

    const v7, -0x6eff3d2f

    filled-new-array {v4, v5, v6, v7, v2}, [I

    move-result-object v2

    const v8, -0x656efdff

    filled-new-array {v4, v5, v6, v7, v8}, [I

    move-result-object v4

    const v5, -0x6eff7d40

    const v6, -0x55e2fc11

    const v7, 0x540000e0

    const v8, 0x540000a0

    filled-new-array {v7, v3, v8, v5, v6}, [I

    move-result-object v3

    filled-new-array {v0, v1, v2, v4, v3}, [[I

    move-result-object v0

    sput-object v0, Lio/github/cherwing/mixspacepp/NativePrepare;->BADGES:[[I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static cstring([BJJ)Ljava/lang/String;
    .locals 3

    .line 35
    sub-long v0, p3, p1

    invoke-static {p0, p1, p2, v0, v1}, Lio/github/cherwing/mixspacepp/NativePrepare;->range([BJJ)V

    invoke-static {p1, p2}, Lio/github/cherwing/mixspacepp/NativePrepare;->offset(J)I

    move-result v0

    :goto_0
    int-to-long v1, v0

    cmp-long v1, v1, p3

    if-gez v1, :cond_0

    aget-byte v2, p0, v0

    if-eqz v2, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    if-gez v1, :cond_1

    const/4 p3, 0x1

    goto :goto_1

    :cond_1
    const/4 p3, 0x0

    :goto_1
    const-string p4, "Unterminated string"

    invoke-static {p3, p4}, Lio/github/cherwing/mixspacepp/NativePrepare;->require(ZLjava/lang/String;)V

    new-instance p3, Ljava/lang/String;

    invoke-static {p1, p2}, Lio/github/cherwing/mixspacepp/NativePrepare;->offset(J)I

    move-result p4

    invoke-static {p1, p2}, Lio/github/cherwing/mixspacepp/NativePrepare;->offset(J)I

    move-result p1

    sub-int/2addr v0, p1

    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p3, p0, p4, v0, p1}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object p3
.end method

.method private static varargs function(Lio/github/cherwing/mixspacepp/NativePrepare$Elf;Ljava/lang/String;[[I)Z
    .locals 8

    .line 207
    invoke-virtual {p0, p1}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->symbol(Ljava/lang/String;)Lio/github/cherwing/mixspacepp/NativePrepare$Symbol;

    move-result-object p1

    array-length v0, p2

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p2, v2

    iget-wide v4, p1, Lio/github/cherwing/mixspacepp/NativePrepare$Symbol;->size:J

    array-length v6, v3

    mul-int/lit8 v6, v6, 0x4

    int-to-long v6, v6

    cmp-long v4, v4, v6

    if-nez v4, :cond_0

    iget-wide v4, p1, Lio/github/cherwing/mixspacepp/NativePrepare$Symbol;->address:J

    const/4 v6, 0x1

    invoke-virtual {p0, v4, v5, v3, v6}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->matches(J[IZ)Z

    move-result v3

    if-eqz v3, :cond_0

    return v6

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private static hash([BII)J
    .locals 5

    .line 38
    int-to-long v0, p1

    int-to-long v2, p2

    invoke-static {p0, v0, v1, v2, v3}, Lio/github/cherwing/mixspacepp/NativePrepare;->range([BJJ)V

    const-wide v0, -0x340d631b7bdddcdbL    # -7.302176725335867E57

    move v2, p1

    :goto_0
    add-int v3, p1, p2

    if-ge v2, v3, :cond_0

    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    int-to-long v3, v3

    xor-long/2addr v0, v3

    const-wide v3, 0x100000001b3L

    mul-long/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method private static log(Ljava/util/Properties;Ljava/lang/String;J)V
    .locals 3

    .line 158
    invoke-static {p2, p3}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {p2, p3}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "=0x"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .locals 7

    .line 232
    const/4 v0, 0x1

    :try_start_0
    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x4

    const/4 v4, 0x3

    if-eq v1, v4, :cond_1

    array-length v1, p0

    if-ne v1, v3, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    goto :goto_1

    :cond_1
    :goto_0
    move v1, v0

    :goto_1
    const-string v5, "Usage: NativePrepare <MiuiHome.apk> <original-lib64-dir> <report.properties> [staged-module-dir]"

    invoke-static {v1, v5}, Lio/github/cherwing/mixspacepp/NativePrepare;->require(ZLjava/lang/String;)V

    .line 233
    new-instance v1, Ljava/util/Properties;

    invoke-direct {v1}, Ljava/util/Properties;-><init>()V

    const-string v5, "format"

    const-string v6, "1"

    invoke-virtual {v1, v5, v6}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 234
    new-instance v5, Ljava/io/File;

    aget-object v2, p0, v2

    invoke-direct {v5, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/io/File;

    aget-object v6, p0, v0

    invoke-direct {v2, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v5, v2, v1}, Lio/github/cherwing/mixspacepp/NativePrepare;->scan(Ljava/io/File;Ljava/io/File;Ljava/util/Properties;)[B

    move-result-object v2

    .line 235
    array-length v5, p0

    if-ne v5, v3, :cond_2

    new-instance v3, Ljava/io/File;

    aget-object v4, p0, v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v4, Ljava/io/File;

    aget-object v5, p0, v0

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v3, v4, v2, v1}, Lio/github/cherwing/mixspacepp/NativePrepare;->publish(Ljava/io/File;Ljava/io/File;[BLjava/util/Properties;)V

    .line 236
    :cond_2
    new-instance v2, Ljava/io/FileOutputStream;

    const/4 v3, 0x2

    aget-object p0, p0, v3

    invoke-direct {v2, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    const-string p0, "Static native recognition; no runtime compatibility claim"

    invoke-virtual {v1, v2, p0}, Ljava/util/Properties;->store(Ljava/io/OutputStream;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    .line 237
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "PASS: unique native signatures, control flow, ELF ABI and ZIP mappings verified"

    invoke-virtual {p0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 238
    goto :goto_3

    .line 236
    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 238
    :catchall_2
    move-exception p0

    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Native adaptation refused: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 239
    :goto_3
    return-void
.end method

.method private static mask(III)I
    .locals 3

    .line 129
    const/high16 v0, 0x7c000000

    and-int/2addr v0, p0

    const/high16 v1, 0x14000000

    const/4 v2, -0x1

    if-ne v0, v1, :cond_1

    shl-int/lit8 p0, p0, 0x6

    shr-int/lit8 p0, p0, 0x6

    add-int/2addr p1, p0

    if-ltz p1, :cond_0

    if-ge p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const/high16 v2, -0x4000000

    :goto_0
    return v2

    .line 130
    :cond_1
    const/high16 p1, 0x1f000000

    and-int/2addr p1, p0

    const/high16 p2, 0x10000000

    if-ne p1, p2, :cond_2

    const p0, -0x60ffffe1

    return p0

    .line 131
    :cond_2
    const/high16 p1, 0x3b000000    # 0.001953125f

    and-int/2addr p0, p1

    const/high16 p1, 0x18000000

    if-ne p0, p1, :cond_3

    const p0, -0xffffe1

    return p0

    .line 132
    :cond_3
    return v2
.end method

.method private static offset(J)I
    .locals 2

    .line 29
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
    const-string v1, "Offset out of range"

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/NativePrepare;->require(ZLjava/lang/String;)V

    long-to-int p0, p0

    return p0
.end method

.method private static publish(Ljava/io/File;Ljava/io/File;[BLjava/util/Properties;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 210
    new-instance v0, Ljava/io/File;

    const-string v1, "system/system_ext/lib64"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    const-string v2, "Missing staged wrappers"

    invoke-static {v1, v2}, Lio/github/cherwing/mixspacepp/NativePrepare;->require(ZLjava/lang/String;)V

    .line 211
    new-instance v1, Ljava/io/File;

    sget-object v2, Lio/github/cherwing/mixspacepp/NativePrepare;->NAMES:[Ljava/lang/String;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lio/github/cherwing/mixspacepp/NativePrepare;->read(Ljava/io/File;)[B

    move-result-object v2

    .line 212
    const/4 v4, -0x1

    move v5, v3

    :goto_0
    array-length v6, v2

    sget-object v7, Lio/github/cherwing/mixspacepp/NativePrepare;->MAGIC:[B

    array-length v7, v7

    sub-int/2addr v6, v7

    const/4 v7, 0x1

    if-gt v5, v6, :cond_4

    aget-byte v6, v2, v5

    sget-object v8, Lio/github/cherwing/mixspacepp/NativePrepare;->MAGIC:[B

    aget-byte v8, v8, v3

    if-ne v6, v8, :cond_3

    .line 213
    move v6, v7

    move v8, v6

    :goto_1
    sget-object v9, Lio/github/cherwing/mixspacepp/NativePrepare;->MAGIC:[B

    array-length v9, v9

    if-ge v6, v9, :cond_1

    add-int v9, v5, v6

    aget-byte v9, v2, v9

    sget-object v10, Lio/github/cherwing/mixspacepp/NativePrepare;->MAGIC:[B

    aget-byte v10, v10, v6

    if-ne v9, v10, :cond_0

    move v9, v7

    goto :goto_2

    :cond_0
    move v9, v3

    :goto_2
    and-int/2addr v8, v9

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 214
    :cond_1
    if-eqz v8, :cond_3

    if-gez v4, :cond_2

    goto :goto_3

    :cond_2
    move v7, v3

    :goto_3
    const-string v4, "Duplicate native layout marker"

    invoke-static {v7, v4}, Lio/github/cherwing/mixspacepp/NativePrepare;->require(ZLjava/lang/String;)V

    move v4, v5

    .line 212
    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 216
    :cond_4
    if-ltz v4, :cond_5

    move v5, v7

    goto :goto_4

    :cond_5
    move v5, v3

    :goto_4
    const-string v6, "Wrapper has no install-time layout"

    invoke-static {v5, v6}, Lio/github/cherwing/mixspacepp/NativePrepare;->require(ZLjava/lang/String;)V

    int-to-long v5, v4

    const-wide/16 v8, 0xf0

    invoke-static {v2, v5, v6, v8, v9}, Lio/github/cherwing/mixspacepp/NativePrepare;->range([BJJ)V

    .line 217
    add-int/lit8 v5, v4, 0x10

    int-to-long v5, v5

    invoke-static {v2, v5, v6}, Lio/github/cherwing/mixspacepp/NativePrepare;->u64([BJ)J

    move-result-wide v5

    const-wide/16 v8, 0x1

    cmp-long v5, v5, v8

    if-nez v5, :cond_6

    add-int/lit8 v5, v4, 0x18

    int-to-long v5, v5

    invoke-static {v2, v5, v6}, Lio/github/cherwing/mixspacepp/NativePrepare;->u64([BJ)J

    move-result-wide v5

    const-wide/16 v8, 0x0

    cmp-long v5, v5, v8

    if-nez v5, :cond_6

    goto :goto_5

    :cond_6
    move v7, v3

    :goto_5
    const-string v5, "Wrapper already configured; use a fresh ZIP"

    invoke-static {v7, v5}, Lio/github/cherwing/mixspacepp/NativePrepare;->require(ZLjava/lang/String;)V

    .line 218
    sget-object v5, Lio/github/cherwing/mixspacepp/NativePrepare;->NAMES:[Ljava/lang/String;

    array-length v5, v5

    new-array v5, v5, [[B

    .line 219
    move v6, v3

    :goto_6
    sget-object v7, Lio/github/cherwing/mixspacepp/NativePrepare;->NAMES:[Ljava/lang/String;

    array-length v7, v7

    if-ge v6, v7, :cond_7

    .line 220
    new-instance v7, Ljava/io/File;

    sget-object v8, Lio/github/cherwing/mixspacepp/NativePrepare;->NAMES:[Ljava/lang/String;

    aget-object v8, v8, v6

    invoke-direct {v7, p1, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v7}, Lio/github/cherwing/mixspacepp/NativePrepare;->read(Ljava/io/File;)[B

    move-result-object v7

    .line 221
    invoke-static {v7}, Lio/github/cherwing/mixspacepp/NativePrepare;->sha([B)Ljava/lang/String;

    move-result-object v8

    sget-object v9, Lio/github/cherwing/mixspacepp/NativePrepare;->NAMES:[Ljava/lang/String;

    aget-object v9, v9, v6

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ".sha256"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p3, v9}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    const-string v9, "Original library changed during scan"

    invoke-static {v8, v9}, Lio/github/cherwing/mixspacepp/NativePrepare;->require(ZLjava/lang/String;)V

    .line 222
    new-instance v8, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;

    invoke-direct {v8, v7}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;-><init>([B)V

    sget-object v7, Lio/github/cherwing/mixspacepp/NativePrepare;->NAMES:[Ljava/lang/String;

    aget-object v7, v7, v6

    sget-object v9, Lio/github/cherwing/mixspacepp/NativePrepare;->ORIGINALS:[Ljava/lang/String;

    aget-object v9, v9, v6

    invoke-virtual {v8, v7, v9}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->renamed(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v7

    aput-object v7, v5, v6

    .line 219
    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    .line 225
    :cond_7
    array-length p1, p2

    invoke-static {p2, v3, v2, v4, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 226
    move p1, v3

    :goto_7
    sget-object p2, Lio/github/cherwing/mixspacepp/NativePrepare;->NAMES:[Ljava/lang/String;

    array-length p2, p2

    if-ge p1, p2, :cond_8

    new-instance p2, Ljava/io/File;

    sget-object v4, Lio/github/cherwing/mixspacepp/NativePrepare;->ORIGINALS:[Ljava/lang/String;

    aget-object v4, v4, p1

    invoke-direct {p2, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p2

    aget-object v4, v5, p1

    new-array v6, v3, [Ljava/nio/file/OpenOption;

    invoke-static {p2, v4, v6}, Ljava/nio/file/Files;->write(Ljava/nio/file/Path;[B[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;

    add-int/lit8 p1, p1, 0x1

    goto :goto_7

    .line 227
    :cond_8
    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    new-array p2, v3, [Ljava/nio/file/OpenOption;

    invoke-static {p1, v2, p2}, Ljava/nio/file/Files;->write(Ljava/nio/file/Path;[B[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;

    .line 228
    new-instance p1, Ljava/io/FileOutputStream;

    new-instance p2, Ljava/io/File;

    const-string v0, "native-layout.properties"

    invoke-direct {p2, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    :try_start_0
    const-string p0, "Generated from target ROM; static recognition is not a runtime test"

    invoke-virtual {p3, p1, p0}, Ljava/util/Properties;->store(Ljava/io/OutputStream;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    .line 229
    return-void

    .line 228
    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_8

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_8
    throw p0
.end method

.method private static range([BJJ)V
    .locals 3

    .line 30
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
    const-string p1, "Truncated binary"

    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/NativePrepare;->require(ZLjava/lang/String;)V

    return-void
.end method

.method private static read(Ljava/io/File;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 36
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/32 v2, 0x10000000

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Missing or oversized input: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/NativePrepare;->require(ZLjava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    invoke-static {p0}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object p0

    return-object p0
.end method

.method private static require(ZLjava/lang/String;)V
    .locals 0

    .line 28
    if-eqz p0, :cond_0

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static scan(Ljava/io/File;Ljava/io/File;Ljava/util/Properties;)[B
    .locals 31
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 161
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    new-instance v2, Lio/github/cherwing/mixspacepp/NativePrepare$ApkLibrary;

    const-string v3, "libapp.so"

    invoke-direct {v2, v0, v3}, Lio/github/cherwing/mixspacepp/NativePrepare$ApkLibrary;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v3, Lio/github/cherwing/mixspacepp/NativePrepare$ApkLibrary;

    const-string v4, "libapp_launcher.so"

    invoke-direct {v3, v0, v4}, Lio/github/cherwing/mixspacepp/NativePrepare$ApkLibrary;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 162
    iget-object v4, v2, Lio/github/cherwing/mixspacepp/NativePrepare$ApkLibrary;->elf:Lio/github/cherwing/mixspacepp/NativePrepare$Elf;

    iget-object v5, v3, Lio/github/cherwing/mixspacepp/NativePrepare$ApkLibrary;->elf:Lio/github/cherwing/mixspacepp/NativePrepare$Elf;

    .line 163
    const/16 v6, 0xf0

    invoke-static {v6}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v7

    sget-object v8, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v7, v8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 164
    sget-object v8, Lio/github/cherwing/mixspacepp/NativePrepare;->MAGIC:[B

    invoke-virtual {v7, v8}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v8

    const-wide/16 v9, 0x1

    invoke-virtual {v8, v9, v10}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    move-result-object v8

    invoke-virtual {v8, v9, v10}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v7}, Lio/github/cherwing/mixspacepp/NativePrepare$ApkLibrary;->layout(Ljava/nio/ByteBuffer;)V

    invoke-virtual {v3, v7}, Lio/github/cherwing/mixspacepp/NativePrepare$ApkLibrary;->layout(Ljava/nio/ByteBuffer;)V

    .line 165
    const/4 v8, 0x5

    new-array v9, v8, [J

    .line 166
    const/4 v10, 0x0

    move v11, v10

    :goto_0
    if-ge v11, v8, :cond_0

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Dart badge "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    sget-object v13, Lio/github/cherwing/mixspacepp/NativePrepare;->BADGES:[[I

    aget-object v13, v13, v11

    filled-new-array {v13}, [[I

    move-result-object v13

    invoke-virtual {v4, v12, v13}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->unique(Ljava/lang/String;[[I)J

    move-result-wide v12

    aput-wide v12, v9, v11

    aget-wide v12, v9, v11

    sget-object v14, Lio/github/cherwing/mixspacepp/NativePrepare;->BADGES:[[I

    aget-object v14, v14, v11

    invoke-virtual {v4, v12, v13, v14, v10}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->matches(J[IZ)Z

    move-result v12

    const-string v13, "Dart instruction mismatch"

    invoke-static {v12, v13}, Lio/github/cherwing/mixspacepp/NativePrepare;->require(ZLjava/lang/String;)V

    aget-wide v12, v9, v11

    invoke-virtual {v7, v12, v13}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "dart.badge."

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    aget-wide v13, v9, v11

    invoke-static {v1, v12, v13, v14}, Lio/github/cherwing/mixspacepp/NativePrepare;->log(Ljava/util/Properties;Ljava/lang/String;J)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    .line 167
    :cond_0
    aget-wide v11, v9, v10

    sget-object v13, Lio/github/cherwing/mixspacepp/NativePatterns;->BADGE_FIRST_BODY:[I

    const/4 v14, 0x1

    invoke-virtual {v4, v11, v12, v13, v14}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->matches(J[IZ)Z

    move-result v11

    const-wide/16 v12, 0x20

    if-eqz v11, :cond_1

    move v11, v8

    move-object v15, v9

    aget-wide v8, v15, v14

    move/from16 v16, v11

    sget-object v11, Lio/github/cherwing/mixspacepp/NativePatterns;->BADGE_SECOND_BODY:[I

    invoke-virtual {v4, v8, v9, v11, v14}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->matches(J[IZ)Z

    move-result v8

    if-eqz v8, :cond_2

    aget-wide v8, v15, v10

    add-long/2addr v8, v12

    .line 168
    invoke-virtual {v4, v8, v9, v14}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->branchTarget(JZ)J

    move-result-wide v8

    aget-wide v17, v15, v14

    const-wide/16 v19, 0x64

    move-wide/from16 v21, v12

    add-long v12, v17, v19

    invoke-virtual {v4, v12, v13, v14}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->branchTarget(JZ)J

    move-result-wide v11

    cmp-long v8, v8, v11

    if-nez v8, :cond_3

    aget-wide v8, v15, v10

    const-wide/16 v11, 0x30

    add-long/2addr v8, v11

    .line 169
    invoke-virtual {v4, v8, v9, v14}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->branchTarget(JZ)J

    move-result-wide v8

    aget-wide v11, v15, v14

    const-wide/16 v17, 0x74

    add-long v11, v11, v17

    invoke-virtual {v4, v11, v12, v14}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->branchTarget(JZ)J

    move-result-wide v11

    cmp-long v8, v8, v11

    if-nez v8, :cond_3

    move v8, v14

    goto :goto_1

    .line 167
    :cond_1
    move/from16 v16, v8

    :cond_2
    move-wide/from16 v21, v12

    .line 169
    :cond_3
    move v8, v10

    .line 167
    :goto_1
    const-string v9, "Dart paired predicate control flow changed"

    invoke-static {v8, v9}, Lio/github/cherwing/mixspacepp/NativePrepare;->require(ZLjava/lang/String;)V

    .line 170
    sget-object v8, Lio/github/cherwing/mixspacepp/NativePatterns;->LABEL_HEAD:[I

    filled-new-array {v8}, [[I

    move-result-object v8

    const-string v9, "Dart label"

    invoke-virtual {v4, v9, v8}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->unique(Ljava/lang/String;[[I)J

    move-result-wide v8

    .line 171
    const-wide/16 v11, 0x38

    add-long/2addr v11, v8

    invoke-virtual {v4, v11, v12, v10}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->branchTarget(JZ)J

    move-result-wide v11

    .line 172
    const-wide/16 v17, 0xb0

    add-long v17, v8, v17

    cmp-long v13, v11, v17

    if-nez v13, :cond_4

    sget-object v13, Lio/github/cherwing/mixspacepp/NativePatterns;->LABEL_TARGET:[I

    invoke-virtual {v4, v11, v12, v13, v10}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->matches(J[IZ)Z

    move-result v13

    if-eqz v13, :cond_4

    move v13, v14

    goto :goto_2

    :cond_4
    move v13, v10

    :goto_2
    const-string v15, "Dart fallback label control flow changed"

    invoke-static {v13, v15}, Lio/github/cherwing/mixspacepp/NativePrepare;->require(ZLjava/lang/String;)V

    .line 173
    invoke-virtual {v7, v8, v9}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    move-result-object v13

    invoke-virtual {v13, v11, v12}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    const-string v13, "dart.label"

    invoke-static {v1, v13, v8, v9}, Lio/github/cherwing/mixspacepp/NativePrepare;->log(Ljava/util/Properties;Ljava/lang/String;J)V

    const-string v8, "dart.label_target"

    invoke-static {v1, v8, v11, v12}, Lio/github/cherwing/mixspacepp/NativePrepare;->log(Ljava/util/Properties;Ljava/lang/String;J)V

    .line 174
    sget-object v8, Lio/github/cherwing/mixspacepp/NativePatterns;->TITLE_CALL:[I

    filled-new-array {v8}, [[I

    move-result-object v8

    const-string v9, "Activity label call"

    invoke-virtual {v5, v9, v8}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->unique(Ljava/lang/String;[[I)J

    move-result-wide v8

    const-wide/16 v11, 0x14

    add-long/2addr v8, v11

    .line 175
    invoke-virtual {v5, v8, v9, v14}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->branchTarget(JZ)J

    move-result-wide v11

    .line 176
    sget-object v13, Lio/github/cherwing/mixspacepp/NativePatterns;->TEXT_EARLY:[I

    invoke-virtual {v5, v11, v12, v13, v14}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->matches(J[IZ)Z

    move-result v13

    if-nez v13, :cond_6

    sget-object v13, Lio/github/cherwing/mixspacepp/NativePatterns;->TEXT_CURRENT:[I

    invoke-virtual {v5, v11, v12, v13, v14}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->matches(J[IZ)Z

    move-result v13

    if-eqz v13, :cond_5

    goto :goto_3

    :cond_5
    move v13, v10

    goto :goto_4

    :cond_6
    :goto_3
    move v13, v14

    :goto_4
    const-string v15, "get_text ABI changed"

    invoke-static {v13, v15}, Lio/github/cherwing/mixspacepp/NativePrepare;->require(ZLjava/lang/String;)V

    .line 177
    sget-object v13, Lio/github/cherwing/mixspacepp/NativePatterns;->SERIALIZER_EARLY:[I

    sget-object v15, Lio/github/cherwing/mixspacepp/NativePatterns;->SERIALIZER_CURRENT:[I

    filled-new-array {v13, v15}, [[I

    move-result-object v13

    const-string v15, "Item serializer"

    move/from16 v17, v14

    invoke-virtual {v5, v15, v13}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->unique(Ljava/lang/String;[[I)J

    move-result-wide v14

    .line 178
    const-string v13, "LauncherActivityInfoInternal_get_user"

    move/from16 v18, v10

    move-wide/from16 v19, v11

    invoke-virtual {v5, v13}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->plt(Ljava/lang/String;)J

    move-result-wide v10

    const-string v12, "UserHandle_get_handle"

    invoke-virtual {v5, v12}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->plt(Ljava/lang/String;)J

    move-result-wide v12

    .line 179
    invoke-virtual {v7, v8, v9}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    move-result-object v6

    move-object/from16 v23, v3

    move-object/from16 v24, v4

    move-wide/from16 v3, v19

    invoke-virtual {v6, v3, v4}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-virtual {v6, v14, v15}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-virtual {v6, v10, v11}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-virtual {v6, v12, v13}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 180
    const/4 v6, 0x2

    new-array v0, v6, [J

    aput-wide v8, v0, v18

    aput-wide v14, v0, v17

    move-object/from16 v19, v0

    move/from16 v0, v18

    :goto_5
    move-object/from16 v20, v2

    const/4 v2, 0x4

    if-ge v0, v6, :cond_8

    aget-wide v25, v19, v0

    move/from16 v27, v6

    move/from16 v6, v18

    :goto_6
    if-ge v6, v2, :cond_7

    move/from16 v28, v2

    mul-int/lit8 v2, v6, 0x4

    move-wide/from16 v29, v12

    int-to-long v12, v2

    add-long v12, v25, v12

    invoke-virtual {v5, v12, v13}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->instruction(J)I

    move-result v2

    invoke-virtual {v7, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    add-int/lit8 v6, v6, 0x1

    move/from16 v2, v28

    move-wide/from16 v12, v29

    goto :goto_6

    :cond_7
    move-wide/from16 v29, v12

    add-int/lit8 v0, v0, 0x1

    move-object/from16 v2, v20

    move/from16 v6, v27

    goto :goto_5

    .line 181
    :cond_8
    move/from16 v28, v2

    move/from16 v27, v6

    move-wide/from16 v29, v12

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    const/16 v2, 0xf0

    if-ne v0, v2, :cond_9

    move/from16 v0, v17

    goto :goto_7

    :cond_9
    move/from16 v0, v18

    :goto_7
    const-string v2, "Internal layout size mismatch"

    invoke-static {v0, v2}, Lio/github/cherwing/mixspacepp/NativePrepare;->require(ZLjava/lang/String;)V

    .line 182
    const-string v0, "native.title_call"

    invoke-static {v1, v0, v8, v9}, Lio/github/cherwing/mixspacepp/NativePrepare;->log(Ljava/util/Properties;Ljava/lang/String;J)V

    const-string v0, "native.get_text"

    invoke-static {v1, v0, v3, v4}, Lio/github/cherwing/mixspacepp/NativePrepare;->log(Ljava/util/Properties;Ljava/lang/String;J)V

    const-string v0, "native.serializer"

    invoke-static {v1, v0, v14, v15}, Lio/github/cherwing/mixspacepp/NativePrepare;->log(Ljava/util/Properties;Ljava/lang/String;J)V

    const-string v0, "native.get_user"

    invoke-static {v1, v0, v10, v11}, Lio/github/cherwing/mixspacepp/NativePrepare;->log(Ljava/util/Properties;Ljava/lang/String;J)V

    const-string v0, "native.get_id"

    move-wide/from16 v2, v29

    invoke-static {v1, v0, v2, v3}, Lio/github/cherwing/mixspacepp/NativePrepare;->log(Ljava/util/Properties;Ljava/lang/String;J)V

    .line 183
    const-string v0, "dart.zip_offset"

    move-object/from16 v2, v20

    iget-wide v2, v2, Lio/github/cherwing/mixspacepp/NativePrepare$ApkLibrary;->zipOffset:J

    invoke-static {v1, v0, v2, v3}, Lio/github/cherwing/mixspacepp/NativePrepare;->log(Ljava/util/Properties;Ljava/lang/String;J)V

    const-string v0, "native.zip_offset"

    move-object/from16 v2, v23

    iget-wide v2, v2, Lio/github/cherwing/mixspacepp/NativePrepare$ApkLibrary;->zipOffset:J

    invoke-static {v1, v0, v2, v3}, Lio/github/cherwing/mixspacepp/NativePrepare;->log(Ljava/util/Properties;Ljava/lang/String;J)V

    .line 184
    invoke-static/range {p0 .. p0}, Lio/github/cherwing/mixspacepp/NativePrepare;->read(Ljava/io/File;)[B

    move-result-object v0

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/NativePrepare;->sha([B)Ljava/lang/String;

    move-result-object v0

    const-string v2, "launcher.sha256"

    invoke-virtual {v1, v2, v0}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-object/from16 v0, v24

    iget-object v0, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/NativePrepare;->sha([B)Ljava/lang/String;

    move-result-object v0

    const-string v2, "dart.sha256"

    invoke-virtual {v1, v2, v0}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    iget-object v0, v5, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/NativePrepare;->sha([B)Ljava/lang/String;

    move-result-object v0

    const-string v2, "native.sha256"

    invoke-virtual {v1, v2, v0}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 185
    move/from16 v0, v18

    :goto_8
    sget-object v2, Lio/github/cherwing/mixspacepp/NativePrepare;->NAMES:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_12

    .line 186
    new-instance v2, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;

    new-instance v3, Ljava/io/File;

    sget-object v4, Lio/github/cherwing/mixspacepp/NativePrepare;->NAMES:[Ljava/lang/String;

    aget-object v4, v4, v0

    move-object/from16 v5, p1

    invoke-direct {v3, v5, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v3}, Lio/github/cherwing/mixspacepp/NativePrepare;->read(Ljava/io/File;)[B

    move-result-object v3

    invoke-direct {v2, v3}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;-><init>([B)V

    .line 188
    sget-object v3, Lio/github/cherwing/mixspacepp/NativePrepare;->NAMES:[Ljava/lang/String;

    aget-object v3, v3, v0

    sget-object v4, Lio/github/cherwing/mixspacepp/NativePrepare;->ORIGINALS:[Ljava/lang/String;

    aget-object v4, v4, v0

    invoke-virtual {v2, v3, v4}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->renamed(Ljava/lang/String;Ljava/lang/String;)[B

    .line 189
    if-nez v0, :cond_10

    .line 190
    const-string v3, "Security_is_xspace_user_id"

    invoke-virtual {v2, v3}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->symbol(Ljava/lang/String;)Lio/github/cherwing/mixspacepp/NativePrepare$Symbol;

    move-result-object v3

    const-string v4, "Security_is_xspace_user"

    invoke-virtual {v2, v4}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->symbol(Ljava/lang/String;)Lio/github/cherwing/mixspacepp/NativePrepare$Symbol;

    move-result-object v4

    .line 191
    const/16 v6, 0x8

    new-array v6, v6, [I

    fill-array-data v6, :array_0

    .line 192
    const/4 v8, 0x6

    new-array v9, v8, [I

    const v10, -0x2afcdcc1

    aput v10, v9, v18

    const v10, -0x56408403

    aput v10, v9, v17

    const v11, -0x6efffc03

    aput v11, v9, v27

    const/4 v12, 0x3

    const v13, -0x573e8403

    aput v13, v9, v12

    const v14, -0x2afcdc41

    aput v14, v9, v28

    const v14, 0x14000187

    aput v14, v9, v16

    .line 193
    new-array v8, v8, [I

    fill-array-data v8, :array_1

    .line 194
    move/from16 p0, v10

    move/from16 v15, v28

    new-array v10, v15, [I

    aput p0, v10, v18

    aput v11, v10, v17

    aput v13, v10, v27

    aput v14, v10, v12

    .line 195
    iget-wide v11, v3, Lio/github/cherwing/mixspacepp/NativePrepare$Symbol;->size:J

    cmp-long v11, v11, v21

    if-nez v11, :cond_a

    iget-wide v11, v3, Lio/github/cherwing/mixspacepp/NativePrepare$Symbol;->address:J

    move/from16 v13, v18

    invoke-virtual {v2, v11, v12, v6, v13}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->matches(J[IZ)Z

    move-result v6

    if-eqz v6, :cond_a

    move/from16 v6, v17

    goto :goto_9

    :cond_a
    const/4 v6, 0x0

    .line 196
    :goto_9
    if-nez v6, :cond_d

    iget-wide v11, v3, Lio/github/cherwing/mixspacepp/NativePrepare$Symbol;->size:J

    const-wide/16 v13, 0x18

    cmp-long v11, v11, v13

    if-nez v11, :cond_b

    iget-wide v11, v3, Lio/github/cherwing/mixspacepp/NativePrepare$Symbol;->address:J

    const/4 v13, 0x0

    invoke-virtual {v2, v11, v12, v8, v13}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->matches(J[IZ)Z

    move-result v3

    if-eqz v3, :cond_c

    goto :goto_a

    :cond_b
    const/4 v13, 0x0

    :cond_c
    move v3, v13

    goto :goto_b

    :cond_d
    const/4 v13, 0x0

    :goto_a
    move/from16 v3, v17

    :goto_b
    const-string v8, "Security user-id predicate ABI changed"

    invoke-static {v3, v8}, Lio/github/cherwing/mixspacepp/NativePrepare;->require(ZLjava/lang/String;)V

    .line 197
    const-string v3, "Security_get_current_user_id"

    invoke-virtual {v2, v3}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->symbol(Ljava/lang/String;)Lio/github/cherwing/mixspacepp/NativePrepare$Symbol;

    move-result-object v3

    .line 198
    if-eqz v6, :cond_e

    goto :goto_c

    :cond_e
    move-object v9, v10

    .line 199
    :goto_c
    iget-wide v10, v4, Lio/github/cherwing/mixspacepp/NativePrepare$Symbol;->size:J

    array-length v6, v9

    const/16 v28, 0x4

    mul-int/lit8 v6, v6, 0x4

    int-to-long v14, v6

    cmp-long v6, v10, v14

    if-nez v6, :cond_f

    iget-wide v10, v4, Lio/github/cherwing/mixspacepp/NativePrepare$Symbol;->address:J

    move/from16 v4, v17

    invoke-virtual {v2, v10, v11, v9, v4}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->matches(J[IZ)Z

    move-result v6

    if-eqz v6, :cond_f

    iget-wide v10, v3, Lio/github/cherwing/mixspacepp/NativePrepare$Symbol;->size:J

    array-length v6, v9

    mul-int/lit8 v6, v6, 0x4

    int-to-long v14, v6

    cmp-long v6, v10, v14

    if-nez v6, :cond_f

    iget-wide v10, v3, Lio/github/cherwing/mixspacepp/NativePrepare$Symbol;->address:J

    invoke-virtual {v2, v10, v11, v9, v4}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->matches(J[IZ)Z

    move-result v3

    if-eqz v3, :cond_f

    const/4 v3, 0x1

    goto :goto_d

    :cond_f
    move v3, v13

    :goto_d
    const-string v4, "Security user object ABI changed"

    invoke-static {v3, v4}, Lio/github/cherwing/mixspacepp/NativePrepare;->require(ZLjava/lang/String;)V

    .line 200
    const/4 v4, 0x1

    goto :goto_e

    :cond_10
    move/from16 v13, v18

    const/4 v4, 0x1

    if-ne v0, v4, :cond_11

    sget-object v3, Lio/github/cherwing/mixspacepp/NativePatterns;->PUBLIC_BADGE:[I

    sget-object v6, Lio/github/cherwing/mixspacepp/NativePatterns;->PUBLIC_BADGE_STACK:[I

    sget-object v8, Lio/github/cherwing/mixspacepp/NativePatterns;->PUBLIC_BADGE_OS3:[I

    filled-new-array {v3, v6, v8}, [[I

    move-result-object v3

    const-string v6, "PackageManager_get_user_badged_icon"

    invoke-static {v2, v6, v3}, Lio/github/cherwing/mixspacepp/NativePrepare;->function(Lio/github/cherwing/mixspacepp/NativePrepare$Elf;Ljava/lang/String;[[I)Z

    move-result v3

    const-string v6, "Public badge ABI changed"

    invoke-static {v3, v6}, Lio/github/cherwing/mixspacepp/NativePrepare;->require(ZLjava/lang/String;)V

    goto :goto_e

    .line 201
    :cond_11
    sget-object v3, Lio/github/cherwing/mixspacepp/NativePatterns;->RUST_EARLY:[I

    sget-object v6, Lio/github/cherwing/mixspacepp/NativePatterns;->RUST_CURRENT:[I

    sget-object v8, Lio/github/cherwing/mixspacepp/NativePatterns;->RUST_EARLY_STACK:[I

    sget-object v9, Lio/github/cherwing/mixspacepp/NativePatterns;->RUST_CURRENT_STACK:[I

    sget-object v10, Lio/github/cherwing/mixspacepp/NativePatterns;->RUST_OS3:[I

    filled-new-array {v3, v6, v8, v9, v10}, [[I

    move-result-object v3

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x25

    if-lt v6, v8, :os3_rust_symbol

    const-string v6, "_RNvMs4_NtNtCs2Z0Otu41e4o_23hyper_os_bundle_private2pm15package_managerNtB5_14PackageManager20get_user_badged_icon"

    goto :rust_symbol_chosen

    :os3_rust_symbol
    const-string v6, "_RNvMs3_NtNtCsiG3ro2vDxVm_23hyper_os_bundle_private2pm15package_managerNtB5_14PackageManager20get_user_badged_icon"

    :rust_symbol_chosen
    invoke-static {v2, v6, v3}, Lio/github/cherwing/mixspacepp/NativePrepare;->function(Lio/github/cherwing/mixspacepp/NativePrepare$Elf;Ljava/lang/String;[[I)Z

    move-result v3

    const-string v8, "Rust badge ABI changed"

    invoke-static {v3, v8}, Lio/github/cherwing/mixspacepp/NativePrepare;->require(ZLjava/lang/String;)V

    invoke-virtual {v2, v6}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->symbol(Ljava/lang/String;)Lio/github/cherwing/mixspacepp/NativePrepare$Symbol;

    move-result-object v3

    iget-wide v8, v3, Lio/github/cherwing/mixspacepp/NativePrepare$Symbol;->address:J

    const-string v3, "rust.badge"

    invoke-static {v1, v3, v8, v9}, Lio/github/cherwing/mixspacepp/NativePrepare;->log(Ljava/util/Properties;Ljava/lang/String;J)V

    .line 202
    :goto_e
    sget-object v3, Lio/github/cherwing/mixspacepp/NativePrepare;->NAMES:[Ljava/lang/String;

    aget-object v3, v3, v0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, ".sha256"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v2, v2, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    invoke-static {v2}, Lio/github/cherwing/mixspacepp/NativePrepare;->sha([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 185
    add-int/lit8 v0, v0, 0x1

    move/from16 v17, v4

    move/from16 v18, v13

    goto/16 :goto_8

    .line 204
    :cond_12
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    return-object v0

    nop

    :array_0
    .array-data 4
        -0x2afcdcc1
        -0x56408403
        -0x6efffc03
        0x710f9c1f
        0x1a9f17e0
        -0x573e8403
        -0x2afcdc41
        -0x29a0fc40
    .end array-data

    :array_1
    .array-data 4
        -0x56408403
        -0x6efffc03
        0x710f9c1f
        0x1a9f17e0
        -0x573e8403
        -0x29a0fc40
    .end array-data
.end method

.method private static sha([B)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 37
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

.method private static u16([BJ)I
    .locals 2

    .line 34
    const-wide/16 v0, 0x2

    invoke-static {p0, p1, p2, v0, v1}, Lio/github/cherwing/mixspacepp/NativePrepare;->range([BJJ)V

    long-to-int p1, p1

    aget-byte p2, p0, p1

    and-int/lit16 p2, p2, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, p2

    return p0
.end method

.method private static u32([BJ)J
    .locals 0

    .line 32
    invoke-static {p0, p1, p2}, Lio/github/cherwing/mixspacepp/NativePrepare;->word([BJ)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toUnsignedLong(I)J

    move-result-wide p0

    return-wide p0
.end method

.method private static u64([BJ)J
    .locals 2

    .line 33
    const-wide/16 v0, 0x8

    invoke-static {p0, p1, p2, v0, v1}, Lio/github/cherwing/mixspacepp/NativePrepare;->range([BJJ)V

    long-to-int p1, p1

    const/16 p2, 0x8

    invoke-static {p0, p1, p2}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p0

    sget-object p1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide p0

    const-wide/16 v0, 0x0

    cmp-long p2, p0, v0

    if-ltz p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    const-string v0, "Oversized ELF value"

    invoke-static {p2, v0}, Lio/github/cherwing/mixspacepp/NativePrepare;->require(ZLjava/lang/String;)V

    return-wide p0
.end method

.method private static word([BJ)I
    .locals 2

    .line 31
    const-wide/16 v0, 0x4

    invoke-static {p0, p1, p2, v0, v1}, Lio/github/cherwing/mixspacepp/NativePrepare;->range([BJJ)V

    long-to-int p1, p1

    aget-byte p2, p0, p1

    and-int/lit16 p2, p2, 0xff

    add-int/lit8 v0, p1, 0x1

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr p2, v0

    add-int/lit8 v0, p1, 0x2

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x10

    or-int/2addr p2, v0

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, p2

    return p0
.end method
