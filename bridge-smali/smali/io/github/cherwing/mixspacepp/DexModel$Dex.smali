.class final Lio/github/cherwing/mixspacepp/DexModel$Dex;
.super Ljava/lang/Object;
.source "DexModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cherwing/mixspacepp/DexModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Dex"
.end annotation


# instance fields
.field final b:[B

.field classes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/github/cherwing/mixspacepp/DexModel$Cls;",
            ">;"
        }
    .end annotation
.end field

.field fields:[Lio/github/cherwing/mixspacepp/DexModel$Field;

.field methods:[Lio/github/cherwing/mixspacepp/DexModel$Method;

.field protos:[Ljava/lang/String;

.field strings:[Ljava/lang/String;

.field types:[Ljava/lang/String;


# direct methods
.method constructor <init>([B)V
    .locals 19

    .line 40
    move-object/from16 v0, p0

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 33
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->classes:Ljava/util/List;

    .line 41
    move-object/from16 v1, p1

    iput-object v1, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    iget-object v1, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x70

    invoke-static {v1, v2, v3, v4, v5}, Lio/github/cherwing/mixspacepp/DexModel;->range([BJJ)V

    new-instance v1, Ljava/lang/String;

    iget-object v2, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    sget-object v3, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    const/4 v4, 0x0

    const/16 v5, 0x8

    invoke-direct {v1, v2, v4, v5, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 42
    const-string v2, "dex\\n0(3[5-9]|4[01])\u0000"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "Unsupported standard DEX version"

    invoke-static {v1, v2}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    .line 43
    iget-object v1, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    const/16 v2, 0x20

    invoke-static {v1, v2}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v1

    iget-object v3, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    array-length v3, v3

    if-ne v1, v3, :cond_0

    iget-object v1, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    const/16 v3, 0x24

    invoke-static {v1, v3}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v1

    const/16 v3, 0x70

    if-ne v1, v3, :cond_0

    iget-object v1, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    const/16 v3, 0x28

    invoke-static {v1, v3}, Lio/github/cherwing/mixspacepp/DexModel;->i4([BI)I

    move-result v1

    const v3, 0x12345678

    if-ne v1, v3, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    const-string v3, "Invalid DEX header"

    invoke-static {v1, v3}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    .line 44
    const/16 v1, 0x38

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v3}, Lio/github/cherwing/mixspacepp/DexModel$Dex;->count(II)I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    iput-object v1, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->strings:[Ljava/lang/String;

    move v1, v4

    :goto_1
    iget-object v7, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->strings:[Ljava/lang/String;

    array-length v7, v7

    if-ge v1, v7, :cond_a

    .line 45
    new-instance v7, Lio/github/cherwing/mixspacepp/DexModel$Cursor;

    iget-object v11, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    iget-object v12, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    iget-object v13, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    const/16 v14, 0x3c

    invoke-static {v13, v14}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v13

    mul-int/lit8 v14, v1, 0x4

    add-int/2addr v13, v14

    invoke-static {v12, v13}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v12

    invoke-direct {v7, v11, v12}, Lio/github/cherwing/mixspacepp/DexModel$Cursor;-><init>([BI)V

    invoke-virtual {v7}, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->leb()I

    move-result v11

    iget-object v12, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    array-length v12, v12

    if-gt v11, v12, :cond_1

    const/4 v12, 0x1

    goto :goto_2

    :cond_1
    move v12, v4

    :goto_2
    const-string v13, "Oversized DEX string"

    invoke-static {v12, v13}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    .line 46
    :goto_3
    iget-object v13, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    iget v14, v7, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->p:I

    int-to-long v14, v14

    const-wide/16 v4, 0x1

    invoke-static {v13, v14, v15, v4, v5}, Lio/github/cherwing/mixspacepp/DexModel;->range([BJJ)V

    iget-object v13, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    iget v14, v7, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->p:I

    add-int/lit8 v15, v14, 0x1

    iput v15, v7, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->p:I

    aget-byte v13, v13, v14

    and-int/lit16 v13, v13, 0xff

    const-string v14, "Invalid DEX string length"

    if-nez v13, :cond_3

    .line 51
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-ne v4, v11, :cond_2

    const/4 v4, 0x1

    goto :goto_4

    :cond_2
    const/4 v4, 0x0

    :goto_4
    invoke-static {v4, v14}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    iget-object v4, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->strings:[Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v1

    .line 44
    add-int/lit8 v1, v1, 0x1

    const/4 v4, 0x0

    const/16 v5, 0x8

    goto :goto_1

    .line 47
    :cond_3
    const/16 v15, 0x80

    if-ge v13, v15, :cond_4

    int-to-char v4, v13

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v16, 0xc

    goto/16 :goto_8

    .line 48
    :cond_4
    and-int/lit16 v6, v13, 0xe0

    const-string v2, "Invalid MUTF8"

    const/16 v16, 0xc

    const/16 v10, 0xc0

    if-ne v6, v10, :cond_6

    iget-object v6, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    iget v10, v7, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->p:I

    int-to-long v8, v10

    invoke-static {v6, v8, v9, v4, v5}, Lio/github/cherwing/mixspacepp/DexModel;->range([BJJ)V

    iget-object v4, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    iget v5, v7, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->p:I

    add-int/lit8 v6, v5, 0x1

    iput v6, v7, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->p:I

    aget-byte v4, v4, v5

    and-int/lit16 v4, v4, 0xff

    and-int/lit16 v5, v4, 0xc0

    if-ne v5, v15, :cond_5

    const/4 v5, 0x1

    goto :goto_5

    :cond_5
    const/4 v5, 0x0

    :goto_5
    invoke-static {v5, v2}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    and-int/lit8 v2, v13, 0x1f

    shl-int/lit8 v2, v2, 0x6

    and-int/lit8 v4, v4, 0x3f

    or-int/2addr v2, v4

    int-to-char v2, v2

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_8

    .line 49
    :cond_6
    and-int/lit16 v4, v13, 0xf0

    const/16 v5, 0xe0

    if-ne v4, v5, :cond_7

    const/4 v4, 0x1

    goto :goto_6

    :cond_7
    const/4 v4, 0x0

    :goto_6
    invoke-static {v4, v2}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    iget-object v4, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    iget v5, v7, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->p:I

    int-to-long v5, v5

    const-wide/16 v8, 0x2

    invoke-static {v4, v5, v6, v8, v9}, Lio/github/cherwing/mixspacepp/DexModel;->range([BJJ)V

    iget-object v4, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    iget v5, v7, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->p:I

    add-int/lit8 v6, v5, 0x1

    iput v6, v7, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->p:I

    aget-byte v4, v4, v5

    and-int/lit16 v4, v4, 0xff

    iget-object v5, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    iget v6, v7, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->p:I

    add-int/lit8 v8, v6, 0x1

    iput v8, v7, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->p:I

    aget-byte v5, v5, v6

    and-int/lit16 v5, v5, 0xff

    and-int/lit16 v6, v4, 0xc0

    if-ne v6, v15, :cond_8

    and-int/lit16 v6, v5, 0xc0

    if-ne v6, v15, :cond_8

    const/4 v6, 0x1

    goto :goto_7

    :cond_8
    const/4 v6, 0x0

    :goto_7
    invoke-static {v6, v2}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    and-int/lit8 v2, v13, 0xf

    shl-int/lit8 v2, v2, 0xc

    and-int/lit8 v4, v4, 0x3f

    shl-int/lit8 v4, v4, 0x6

    or-int/2addr v2, v4

    and-int/lit8 v4, v5, 0x3f

    or-int/2addr v2, v4

    int-to-char v2, v2

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 50
    :goto_8
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-gt v2, v11, :cond_9

    const/4 v2, 0x1

    goto :goto_9

    :cond_9
    const/4 v2, 0x0

    :goto_9
    invoke-static {v2, v14}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    .line 51
    const/16 v2, 0x20

    const/4 v4, 0x0

    const/16 v5, 0x8

    goto/16 :goto_3

    .line 53
    :cond_a
    const/16 v16, 0xc

    const/16 v1, 0x40

    invoke-virtual {v0, v1, v3}, Lio/github/cherwing/mixspacepp/DexModel$Dex;->count(II)I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    iput-object v1, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->types:[Ljava/lang/String;

    const/4 v1, 0x0

    :goto_a
    iget-object v2, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->types:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_b

    iget-object v2, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->types:[Ljava/lang/String;

    iget-object v4, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    iget-object v5, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    const/16 v6, 0x44

    invoke-static {v5, v6}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v5

    mul-int/lit8 v6, v1, 0x4

    add-int/2addr v5, v6

    invoke-static {v4, v5}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v4

    invoke-virtual {v0, v4}, Lio/github/cherwing/mixspacepp/DexModel$Dex;->string(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 54
    :cond_b
    const/16 v1, 0x48

    move/from16 v2, v16

    invoke-virtual {v0, v1, v2}, Lio/github/cherwing/mixspacepp/DexModel$Dex;->count(II)I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    iput-object v1, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->protos:[Ljava/lang/String;

    const/4 v1, 0x0

    :goto_b
    iget-object v2, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->protos:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_d

    .line 55
    iget-object v2, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    const/16 v4, 0x4c

    invoke-static {v2, v4}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v2

    mul-int/lit8 v4, v1, 0xc

    add-int/2addr v2, v4

    iget-object v4, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    add-int/lit8 v5, v2, 0x8

    invoke-static {v4, v5}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "("

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 56
    if-eqz v4, :cond_c

    iget-object v6, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    invoke-static {v6, v4}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v6

    iget-object v7, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    add-int/lit8 v4, v4, 0x4

    int-to-long v8, v4

    int-to-long v10, v6

    const-wide/16 v17, 0x2

    mul-long v10, v10, v17

    invoke-static {v7, v8, v9, v10, v11}, Lio/github/cherwing/mixspacepp/DexModel;->range([BJJ)V

    const/4 v7, 0x0

    :goto_c
    if-ge v7, v6, :cond_c

    iget-object v8, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    mul-int/lit8 v9, v7, 0x2

    add-int/2addr v9, v4

    invoke-static {v8, v9}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v8

    invoke-virtual {v0, v8}, Lio/github/cherwing/mixspacepp/DexModel$Dex;->type(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v7, 0x1

    goto :goto_c

    :cond_c
    iget-object v4, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->protos:[Ljava/lang/String;

    const/16 v6, 0x29

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    add-int/lit8 v2, v2, 0x4

    invoke-static {v6, v2}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v2

    invoke-virtual {v0, v2}, Lio/github/cherwing/mixspacepp/DexModel$Dex;->type(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v4, v1

    .line 54
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 58
    :cond_d
    const/16 v1, 0x50

    const/16 v2, 0x8

    invoke-virtual {v0, v1, v2}, Lio/github/cherwing/mixspacepp/DexModel$Dex;->count(II)I

    move-result v1

    new-array v1, v1, [Lio/github/cherwing/mixspacepp/DexModel$Field;

    iput-object v1, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->fields:[Lio/github/cherwing/mixspacepp/DexModel$Field;

    const/4 v1, 0x0

    :goto_d
    iget-object v2, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->fields:[Lio/github/cherwing/mixspacepp/DexModel$Field;

    array-length v2, v2

    if-ge v1, v2, :cond_e

    iget-object v2, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    const/16 v4, 0x54

    invoke-static {v2, v4}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v2

    mul-int/lit8 v4, v1, 0x8

    add-int/2addr v2, v4

    new-instance v4, Lio/github/cherwing/mixspacepp/DexModel$Field;

    invoke-direct {v4}, Lio/github/cherwing/mixspacepp/DexModel$Field;-><init>()V

    iget-object v5, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    invoke-static {v5, v2}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v5

    invoke-virtual {v0, v5}, Lio/github/cherwing/mixspacepp/DexModel$Dex;->type(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lio/github/cherwing/mixspacepp/DexModel$Field;->owner:Ljava/lang/String;

    iget-object v5, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    add-int/lit8 v6, v2, 0x2

    invoke-static {v5, v6}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v5

    invoke-virtual {v0, v5}, Lio/github/cherwing/mixspacepp/DexModel$Dex;->type(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lio/github/cherwing/mixspacepp/DexModel$Field;->type:Ljava/lang/String;

    iget-object v5, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    add-int/2addr v2, v3

    invoke-static {v5, v2}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v2

    invoke-virtual {v0, v2}, Lio/github/cherwing/mixspacepp/DexModel$Dex;->string(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v4, Lio/github/cherwing/mixspacepp/DexModel$Field;->name:Ljava/lang/String;

    iget-object v2, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->fields:[Lio/github/cherwing/mixspacepp/DexModel$Field;

    aput-object v4, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 59
    :cond_e
    const/16 v1, 0x58

    const/16 v2, 0x8

    invoke-virtual {v0, v1, v2}, Lio/github/cherwing/mixspacepp/DexModel$Dex;->count(II)I

    move-result v1

    new-array v1, v1, [Lio/github/cherwing/mixspacepp/DexModel$Method;

    iput-object v1, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->methods:[Lio/github/cherwing/mixspacepp/DexModel$Method;

    const/4 v1, 0x0

    :goto_e
    iget-object v2, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->methods:[Lio/github/cherwing/mixspacepp/DexModel$Method;

    array-length v2, v2

    if-ge v1, v2, :cond_f

    iget-object v2, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    const/16 v4, 0x5c

    invoke-static {v2, v4}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v2

    mul-int/lit8 v4, v1, 0x8

    add-int/2addr v2, v4

    new-instance v4, Lio/github/cherwing/mixspacepp/DexModel$Method;

    invoke-direct {v4}, Lio/github/cherwing/mixspacepp/DexModel$Method;-><init>()V

    iput-object v0, v4, Lio/github/cherwing/mixspacepp/DexModel$Method;->dex:Lio/github/cherwing/mixspacepp/DexModel$Dex;

    iget-object v5, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    invoke-static {v5, v2}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v5

    invoke-virtual {v0, v5}, Lio/github/cherwing/mixspacepp/DexModel$Dex;->type(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lio/github/cherwing/mixspacepp/DexModel$Method;->owner:Ljava/lang/String;

    iget-object v5, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    add-int/lit8 v6, v2, 0x2

    invoke-static {v5, v6}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v5

    invoke-virtual {v0, v5}, Lio/github/cherwing/mixspacepp/DexModel$Dex;->proto(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lio/github/cherwing/mixspacepp/DexModel$Method;->proto:Ljava/lang/String;

    iget-object v5, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    add-int/2addr v2, v3

    invoke-static {v5, v2}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v2

    invoke-virtual {v0, v2}, Lio/github/cherwing/mixspacepp/DexModel$Dex;->string(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v4, Lio/github/cherwing/mixspacepp/DexModel$Method;->name:Ljava/lang/String;

    iget-object v2, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->methods:[Lio/github/cherwing/mixspacepp/DexModel$Method;

    aput-object v4, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    .line 60
    :cond_f
    const/16 v1, 0x60

    const/16 v2, 0x20

    invoke-virtual {v0, v1, v2}, Lio/github/cherwing/mixspacepp/DexModel$Dex;->count(II)I

    move-result v1

    const/4 v2, 0x0

    :goto_f
    if-ge v2, v1, :cond_1b

    .line 61
    iget-object v4, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    const/16 v5, 0x64

    invoke-static {v4, v5}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v4

    mul-int/lit8 v5, v2, 0x20

    add-int/2addr v4, v5

    new-instance v5, Lio/github/cherwing/mixspacepp/DexModel$Cls;

    invoke-direct {v5}, Lio/github/cherwing/mixspacepp/DexModel$Cls;-><init>()V

    iget-object v6, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    invoke-static {v6, v4}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v6

    invoke-virtual {v0, v6}, Lio/github/cherwing/mixspacepp/DexModel$Dex;->type(I)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lio/github/cherwing/mixspacepp/DexModel$Cls;->name:Ljava/lang/String;

    iget-object v6, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    add-int/lit8 v7, v4, 0x4

    invoke-static {v6, v7}, Lio/github/cherwing/mixspacepp/DexModel;->i4([BI)I

    move-result v6

    iput v6, v5, Lio/github/cherwing/mixspacepp/DexModel$Cls;->flags:I

    iget-object v6, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    add-int/lit8 v7, v4, 0x8

    invoke-static {v6, v7}, Lio/github/cherwing/mixspacepp/DexModel;->i4([BI)I

    move-result v6

    const/4 v8, -0x1

    if-ne v6, v8, :cond_10

    const-string v6, ""

    goto :goto_10

    :cond_10
    iget-object v6, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    invoke-static {v6, v7}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v6

    invoke-virtual {v0, v6}, Lio/github/cherwing/mixspacepp/DexModel$Dex;->type(I)Ljava/lang/String;

    move-result-object v6

    :goto_10
    iput-object v6, v5, Lio/github/cherwing/mixspacepp/DexModel$Cls;->parent:Ljava/lang/String;

    iget-object v6, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->classes:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 62
    iget-object v6, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    add-int/lit8 v7, v4, 0xc

    invoke-static {v6, v7}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v6

    if-eqz v6, :cond_11

    iget-object v7, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    invoke-static {v7, v6}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v7

    iget-object v8, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    add-int/lit8 v6, v6, 0x4

    int-to-long v9, v6

    int-to-long v11, v7

    const-wide/16 v17, 0x2

    mul-long v11, v11, v17

    invoke-static {v8, v9, v10, v11, v12}, Lio/github/cherwing/mixspacepp/DexModel;->range([BJJ)V

    const/4 v8, 0x0

    :goto_11
    if-ge v8, v7, :cond_12

    iget-object v9, v5, Lio/github/cherwing/mixspacepp/DexModel$Cls;->interfaces:Ljava/util/List;

    iget-object v10, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    mul-int/lit8 v11, v8, 0x2

    add-int/2addr v11, v6

    invoke-static {v10, v11}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v10

    invoke-virtual {v0, v10}, Lio/github/cherwing/mixspacepp/DexModel$Dex;->type(I)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_11

    :cond_11
    const-wide/16 v17, 0x2

    .line 63
    :cond_12
    iget-object v6, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    add-int/lit8 v4, v4, 0x18

    invoke-static {v6, v4}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v4

    if-nez v4, :cond_13

    const/4 v10, 0x1

    goto/16 :goto_19

    :cond_13
    new-instance v6, Lio/github/cherwing/mixspacepp/DexModel$Cursor;

    iget-object v7, v0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    invoke-direct {v6, v7, v4}, Lio/github/cherwing/mixspacepp/DexModel$Cursor;-><init>([BI)V

    invoke-virtual {v6}, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->leb()I

    move-result v4

    invoke-virtual {v6}, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->leb()I

    move-result v7

    invoke-virtual {v6}, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->leb()I

    move-result v8

    invoke-virtual {v6}, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->leb()I

    move-result v9

    filled-new-array {v4, v7, v8, v9}, [I

    move-result-object v4

    .line 64
    const/4 v7, 0x0

    :goto_12
    if-ge v7, v3, :cond_1a

    aget v8, v4, v7

    const v9, 0x1e8480

    if-ge v8, v9, :cond_14

    const/4 v8, 0x1

    goto :goto_13

    :cond_14
    const/4 v8, 0x0

    :goto_13
    const-string v9, "Oversized class data"

    invoke-static {v8, v9}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_14
    aget v10, v4, v7

    if-ge v8, v10, :cond_19

    .line 65
    invoke-virtual {v6}, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->leb()I

    move-result v10

    const v11, 0x7fffffff

    sub-int/2addr v11, v9

    if-gt v10, v11, :cond_15

    const/4 v11, 0x1

    goto :goto_15

    :cond_15
    const/4 v11, 0x0

    :goto_15
    const-string v12, "Class index overflow"

    invoke-static {v11, v12}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    add-int/2addr v9, v10

    invoke-virtual {v6}, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->leb()I

    move-result v10

    .line 66
    const/4 v11, 0x2

    if-ge v7, v11, :cond_17

    invoke-virtual {v0, v9}, Lio/github/cherwing/mixspacepp/DexModel$Dex;->field(I)Lio/github/cherwing/mixspacepp/DexModel$Field;

    move-result-object v11

    iget-object v12, v11, Lio/github/cherwing/mixspacepp/DexModel$Field;->owner:Ljava/lang/String;

    iget-object v13, v5, Lio/github/cherwing/mixspacepp/DexModel$Cls;->name:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_16

    iget-boolean v12, v11, Lio/github/cherwing/mixspacepp/DexModel$Field;->defined:Z

    if-nez v12, :cond_16

    const/4 v12, 0x1

    goto :goto_16

    :cond_16
    const/4 v12, 0x0

    :goto_16
    const-string v13, "Duplicate/misowned DEX field"

    invoke-static {v12, v13}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    iput v10, v11, Lio/github/cherwing/mixspacepp/DexModel$Field;->flags:I

    const/4 v10, 0x1

    iput-boolean v10, v11, Lio/github/cherwing/mixspacepp/DexModel$Field;->defined:Z

    iget-object v10, v5, Lio/github/cherwing/mixspacepp/DexModel$Cls;->fields:Ljava/util/List;

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v10, 0x1

    goto :goto_18

    .line 67
    :cond_17
    invoke-virtual {v0, v9}, Lio/github/cherwing/mixspacepp/DexModel$Dex;->method(I)Lio/github/cherwing/mixspacepp/DexModel$Method;

    move-result-object v11

    iget-object v12, v11, Lio/github/cherwing/mixspacepp/DexModel$Method;->owner:Ljava/lang/String;

    iget-object v13, v5, Lio/github/cherwing/mixspacepp/DexModel$Cls;->name:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_18

    iget-boolean v12, v11, Lio/github/cherwing/mixspacepp/DexModel$Method;->defined:Z

    if-nez v12, :cond_18

    const/4 v12, 0x1

    goto :goto_17

    :cond_18
    const/4 v12, 0x0

    :goto_17
    const-string v13, "Duplicate/misowned DEX method"

    invoke-static {v12, v13}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    iput v10, v11, Lio/github/cherwing/mixspacepp/DexModel$Method;->flags:I

    const/4 v10, 0x1

    iput-boolean v10, v11, Lio/github/cherwing/mixspacepp/DexModel$Method;->defined:Z

    invoke-virtual {v6}, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->leb()I

    move-result v12

    iput v12, v11, Lio/github/cherwing/mixspacepp/DexModel$Method;->code:I

    iget-object v12, v5, Lio/github/cherwing/mixspacepp/DexModel$Cls;->methods:Ljava/util/List;

    invoke-interface {v12, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 64
    :goto_18
    add-int/lit8 v8, v8, 0x1

    goto :goto_14

    :cond_19
    const/4 v10, 0x1

    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_12

    :cond_1a
    const/4 v10, 0x1

    .line 60
    :goto_19
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_f

    .line 70
    :cond_1b
    return-void
.end method


# virtual methods
.method count(II)I
    .locals 6

    .line 34
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    invoke-static {v0, p1}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v0

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    add-int/lit8 p1, p1, 0x4

    invoke-static {v1, p1}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result p1

    const v1, 0x1e8480

    if-ge v0, v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const-string v2, "Oversized DEX table"

    invoke-static {v1, v2}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    int-to-long v2, p1

    int-to-long v4, v0

    int-to-long p1, p2

    mul-long/2addr v4, p1

    invoke-static {v1, v2, v3, v4, v5}, Lio/github/cherwing/mixspacepp/DexModel;->range([BJJ)V

    return v0
.end method

.method field(I)Lio/github/cherwing/mixspacepp/DexModel$Field;
    .locals 2

    .line 38
    if-ltz p1, :cond_0

    iget-object v0, p0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->fields:[Lio/github/cherwing/mixspacepp/DexModel$Field;

    array-length v0, v0

    if-ge p1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "Invalid DEX field index"

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    iget-object v0, p0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->fields:[Lio/github/cherwing/mixspacepp/DexModel$Field;

    aget-object p1, v0, p1

    return-object p1
.end method

.method method(I)Lio/github/cherwing/mixspacepp/DexModel$Method;
    .locals 2

    .line 39
    if-ltz p1, :cond_0

    iget-object v0, p0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->methods:[Lio/github/cherwing/mixspacepp/DexModel$Method;

    array-length v0, v0

    if-ge p1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "Invalid DEX method index"

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    iget-object v0, p0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->methods:[Lio/github/cherwing/mixspacepp/DexModel$Method;

    aget-object p1, v0, p1

    return-object p1
.end method

.method proto(I)Ljava/lang/String;
    .locals 2

    .line 37
    if-ltz p1, :cond_0

    iget-object v0, p0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->protos:[Ljava/lang/String;

    array-length v0, v0

    if-ge p1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "Invalid DEX proto index"

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    iget-object v0, p0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->protos:[Ljava/lang/String;

    aget-object p1, v0, p1

    return-object p1
.end method

.method string(I)Ljava/lang/String;
    .locals 2

    .line 35
    if-ltz p1, :cond_0

    iget-object v0, p0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->strings:[Ljava/lang/String;

    array-length v0, v0

    if-ge p1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "Invalid DEX string index"

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    iget-object v0, p0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->strings:[Ljava/lang/String;

    aget-object p1, v0, p1

    return-object p1
.end method

.method type(I)Ljava/lang/String;
    .locals 2

    .line 36
    if-ltz p1, :cond_0

    iget-object v0, p0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->types:[Ljava/lang/String;

    array-length v0, v0

    if-ge p1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "Invalid DEX type index"

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    iget-object v0, p0, Lio/github/cherwing/mixspacepp/DexModel$Dex;->types:[Ljava/lang/String;

    aget-object p1, v0, p1

    return-object p1
.end method
