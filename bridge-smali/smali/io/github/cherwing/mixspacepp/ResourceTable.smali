.class final Lio/github/cherwing/mixspacepp/ResourceTable;
.super Ljava/lang/Object;
.source "ResourceTable.java"


# instance fields
.field final ids:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final names:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/ResourceTable;->names:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/ResourceTable;->ids:Ljava/util/Map;

    .line 10
    return-void
.end method

.method constructor <init>([B)V
    .locals 28

    .line 19
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 9
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, v0, Lio/github/cherwing/mixspacepp/ResourceTable;->names:Ljava/util/Map;

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, v0, Lio/github/cherwing/mixspacepp/ResourceTable;->ids:Ljava/util/Map;

    .line 20
    const-wide/16 v2, 0x0

    const-wide/16 v4, 0xc

    invoke-static {v1, v2, v3, v4, v5}, Lio/github/cherwing/mixspacepp/DexModel;->range([BJJ)V

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v3

    const/4 v4, 0x4

    const/4 v6, 0x2

    if-ne v3, v6, :cond_0

    invoke-static {v1, v4}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v3

    array-length v7, v1

    if-ne v3, v7, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    const-string v7, "Invalid resource table"

    invoke-static {v3, v7}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    .line 21
    invoke-static {v1, v6}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v3

    :goto_1
    array-length v7, v1

    if-ge v3, v7, :cond_1d

    add-int/lit8 v7, v3, 0x4

    invoke-static {v1, v7}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v7

    add-int/lit8 v8, v3, 0x2

    invoke-static {v1, v8}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v9

    const/16 v10, 0x8

    if-lt v7, v9, :cond_1

    if-lt v7, v10, :cond_1

    const/4 v9, 0x1

    goto :goto_2

    :cond_1
    move v9, v2

    :goto_2
    const-string v11, "Invalid resource chunk"

    invoke-static {v9, v11}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    int-to-long v11, v3

    int-to-long v13, v7

    invoke-static {v1, v11, v12, v13, v14}, Lio/github/cherwing/mixspacepp/DexModel;->range([BJJ)V

    .line 22
    invoke-static {v1, v3}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v9

    const/16 v11, 0x200

    if-ne v9, v11, :cond_1c

    invoke-static {v1, v8}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v9

    const/16 v11, 0x11c

    if-lt v9, v11, :cond_2

    const/4 v9, 0x1

    goto :goto_3

    :cond_2
    move v9, v2

    :goto_3
    const-string v11, "Invalid resource package"

    invoke-static {v9, v11}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    add-int/lit8 v9, v3, 0x8

    invoke-static {v1, v9}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v9

    const/16 v11, 0x100

    if-lez v9, :cond_3

    if-ge v9, v11, :cond_3

    const/4 v12, 0x1

    goto :goto_4

    :cond_3
    move v12, v2

    :goto_4
    const-string v13, "Bad resource package ID"

    invoke-static {v12, v13}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    move v12, v2

    :goto_5
    const/16 v13, 0x80

    if-ge v12, v13, :cond_4

    add-int/lit8 v13, v3, 0xc

    mul-int/lit8 v14, v12, 0x2

    add-int/2addr v13, v14

    invoke-static {v1, v13}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v13

    if-eqz v13, :cond_4

    add-int/lit8 v12, v12, 0x1

    goto :goto_5

    :cond_4
    new-instance v13, Ljava/lang/String;

    add-int/lit8 v14, v3, 0xc

    mul-int/lit8 v12, v12, 0x2

    sget-object v15, Ljava/nio/charset/StandardCharsets;->UTF_16LE:Ljava/nio/charset/Charset;

    invoke-direct {v13, v1, v14, v12, v15}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 23
    add-int/lit16 v12, v3, 0x10c

    invoke-static {v1, v12}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v12

    add-int/2addr v12, v3

    invoke-static {v1, v12}, Lio/github/cherwing/mixspacepp/ResourceTable;->pool([BI)Ljava/util/List;

    move-result-object v12

    add-int/lit16 v14, v3, 0x114

    invoke-static {v1, v14}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v14

    add-int/2addr v14, v3

    invoke-static {v1, v14}, Lio/github/cherwing/mixspacepp/ResourceTable;->pool([BI)Ljava/util/List;

    move-result-object v14

    invoke-static {v1, v8}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v15

    const/16 v2, 0x120

    if-lt v15, v2, :cond_5

    add-int/lit16 v2, v3, 0x11c

    invoke-static {v1, v2}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v2

    goto :goto_6

    :cond_5
    const/4 v2, 0x0

    .line 24
    :goto_6
    invoke-static {v1, v8}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v8

    add-int/2addr v8, v3

    :goto_7
    add-int v15, v3, v7

    if-ge v8, v15, :cond_1b

    add-int/lit8 v5, v8, 0x4

    invoke-static {v1, v5}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v5

    move/from16 v16, v6

    add-int/lit8 v6, v8, 0x2

    invoke-static {v1, v6}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v6

    if-lt v5, v6, :cond_6

    if-lt v6, v10, :cond_6

    sub-int/2addr v15, v8

    if-gt v5, v15, :cond_6

    const/4 v15, 0x1

    goto :goto_8

    :cond_6
    const/4 v15, 0x0

    :goto_8
    const-string v10, "Bad package chunk"

    invoke-static {v15, v10}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    .line 25
    invoke-static {v1, v8}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v10

    const/16 v15, 0x201

    if-ne v10, v15, :cond_1a

    const/16 v10, 0x14

    if-lt v6, v10, :cond_7

    const/4 v10, 0x1

    goto :goto_9

    :cond_7
    const/4 v10, 0x0

    :goto_9
    const-string v15, "Bad resource type"

    invoke-static {v10, v15}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    add-int/lit8 v10, v8, 0x8

    aget-byte v10, v1, v10

    and-int/lit16 v10, v10, 0xff

    add-int/lit8 v15, v8, 0x9

    aget-byte v15, v1, v15

    and-int/lit16 v15, v15, 0xff

    add-int/lit8 v4, v8, 0xc

    invoke-static {v1, v4}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v4

    add-int/lit8 v11, v8, 0x10

    invoke-static {v1, v11}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v11

    if-lez v10, :cond_8

    move/from16 v18, v2

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v2

    if-gt v10, v2, :cond_9

    add-int v2, v10, v18

    move/from16 v19, v3

    const/16 v3, 0x100

    if-ge v2, v3, :cond_a

    const/high16 v2, 0x10000

    if-gt v4, v2, :cond_a

    const/4 v2, 0x1

    goto :goto_a

    :cond_8
    move/from16 v18, v2

    :cond_9
    move/from16 v19, v3

    const/16 v3, 0x100

    :cond_a
    const/4 v2, 0x0

    :goto_a
    const-string v3, "Bad resource entry table"

    invoke-static {v2, v3}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    .line 26
    and-int/lit8 v2, v15, 0x2

    if-eqz v2, :cond_b

    move/from16 v2, v16

    goto :goto_b

    :cond_b
    const/4 v2, 0x4

    :goto_b
    add-int v3, v8, v6

    move/from16 v20, v9

    move/from16 v21, v10

    int-to-long v9, v3

    move-object/from16 v22, v13

    move-object/from16 v23, v14

    int-to-long v13, v4

    move-wide/from16 v24, v13

    int-to-long v13, v2

    mul-long v13, v13, v24

    invoke-static {v1, v9, v10, v13, v14}, Lio/github/cherwing/mixspacepp/DexModel;->range([BJJ)V

    int-to-long v9, v6

    add-long/2addr v9, v13

    int-to-long v13, v11

    cmp-long v6, v9, v13

    if-gtz v6, :cond_c

    if-gt v11, v5, :cond_c

    const/4 v6, 0x1

    goto :goto_c

    :cond_c
    const/4 v6, 0x0

    :goto_c
    const-string v9, "Overlapping resource entries"

    invoke-static {v6, v9}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    .line 27
    const/4 v6, 0x0

    :goto_d
    if-ge v6, v4, :cond_19

    and-int/lit8 v9, v15, 0x1

    if-eqz v9, :cond_e

    const/4 v9, 0x4

    if-ne v2, v9, :cond_d

    const/4 v9, 0x1

    goto :goto_e

    :cond_d
    const/4 v9, 0x0

    :goto_e
    const-string v10, "Unsupported sparse resource offsets"

    invoke-static {v9, v10}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    mul-int/lit8 v9, v6, 0x4

    add-int/2addr v9, v3

    invoke-static {v1, v9}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v10

    add-int/lit8 v9, v9, 0x2

    invoke-static {v1, v9}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v9

    const/16 v17, 0x4

    mul-int/lit8 v9, v9, 0x4

    goto :goto_12

    :cond_e
    const/16 v17, 0x4

    move/from16 v9, v16

    if-ne v2, v9, :cond_10

    mul-int/lit8 v10, v6, 0x2

    add-int/2addr v10, v3

    invoke-static {v1, v10}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v10

    const v11, 0xffff

    if-ne v10, v11, :cond_f

    goto :goto_10

    :cond_f
    mul-int/lit8 v10, v10, 0x4

    :goto_f
    move v9, v10

    move v10, v6

    goto :goto_12

    :cond_10
    mul-int/lit8 v10, v6, 0x4

    add-int/2addr v10, v3

    invoke-static {v1, v10}, Lio/github/cherwing/mixspacepp/DexModel;->i4([BI)I

    move-result v10

    const/4 v11, -0x1

    if-ne v10, v11, :cond_11

    :goto_10
    move v11, v2

    move/from16 v24, v3

    move v9, v4

    goto/16 :goto_19

    :cond_11
    if-ltz v10, :cond_12

    const/4 v11, 0x1

    goto :goto_11

    :cond_12
    const/4 v11, 0x0

    :goto_11
    const-string v9, "Bad resource offset"

    invoke-static {v11, v9}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    goto :goto_f

    .line 28
    :goto_12
    move v11, v2

    move/from16 v24, v3

    int-to-long v2, v8

    add-long/2addr v2, v13

    move-wide/from16 v25, v2

    int-to-long v2, v9

    add-long v2, v25, v2

    invoke-static {v2, v3}, Lio/github/cherwing/mixspacepp/DexModel;->at(J)I

    move-result v2

    move v9, v4

    int-to-long v3, v2

    const-wide/16 v25, 0x8

    add-long v3, v3, v25

    move/from16 v25, v2

    add-int v2, v8, v5

    move-wide/from16 v26, v3

    int-to-long v2, v2

    cmp-long v2, v26, v2

    if-gtz v2, :cond_13

    const/4 v2, 0x1

    goto :goto_13

    :cond_13
    const/4 v2, 0x0

    :goto_13
    const-string v3, "Truncated resource entry"

    invoke-static {v2, v3}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    add-int/lit8 v2, v25, 0x4

    invoke-static {v1, v2}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v2

    invoke-interface/range {v23 .. v23}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_14

    const/4 v3, 0x1

    goto :goto_14

    :cond_14
    const/4 v3, 0x0

    :goto_14
    const-string v4, "Bad resource name"

    invoke-static {v3, v4}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    add-int/lit8 v3, v21, -0x1

    invoke-interface {v12, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    move-object/from16 v4, v23

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v4, v22

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ":"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    shl-int/lit8 v2, v20, 0x18

    add-int v3, v21, v18

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v2, v3

    or-int/2addr v2, v10

    .line 29
    iget-object v3, v0, Lio/github/cherwing/mixspacepp/ResourceTable;->names:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_16

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_15

    goto :goto_15

    :cond_15
    const/4 v3, 0x0

    goto :goto_16

    :cond_16
    :goto_15
    const/4 v3, 0x1

    :goto_16
    const-string v4, "Ambiguous resource ID"

    invoke-static {v3, v4}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    iget-object v3, v0, Lio/github/cherwing/mixspacepp/ResourceTable;->ids:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-eqz v1, :cond_18

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v2, :cond_17

    goto :goto_17

    :cond_17
    const/4 v1, 0x0

    goto :goto_18

    :cond_18
    :goto_17
    const/4 v1, 0x1

    :goto_18
    const-string v2, "Ambiguous resource name"

    invoke-static {v1, v2}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    .line 27
    :goto_19
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v1, p1

    move v4, v9

    move v2, v11

    move/from16 v3, v24

    const/16 v16, 0x2

    goto/16 :goto_d

    :cond_19
    const/16 v17, 0x4

    goto :goto_1a

    .line 25
    :cond_1a
    move/from16 v18, v2

    move/from16 v19, v3

    move/from16 v17, v4

    move/from16 v20, v9

    move-object/from16 v22, v13

    move-object/from16 v23, v14

    .line 31
    :goto_1a
    add-int/2addr v8, v5

    .line 32
    move-object/from16 v1, p1

    move/from16 v4, v17

    move/from16 v2, v18

    move/from16 v3, v19

    move/from16 v9, v20

    move-object/from16 v13, v22

    move-object/from16 v14, v23

    const/4 v6, 0x2

    const/16 v10, 0x8

    const/16 v11, 0x100

    goto/16 :goto_7

    .line 24
    :cond_1b
    move/from16 v19, v3

    move/from16 v17, v4

    goto :goto_1b

    .line 22
    :cond_1c
    move/from16 v19, v3

    move/from16 v17, v4

    .line 33
    :goto_1b
    add-int v3, v19, v7

    .line 34
    move-object/from16 v1, p1

    move/from16 v4, v17

    const/4 v2, 0x0

    const/4 v6, 0x2

    goto/16 :goto_1

    .line 35
    :cond_1d
    return-void
.end method

.method static length8([B[I)I
    .locals 7

    .line 18
    const/4 v0, 0x0

    aget v1, p1, v0

    int-to-long v1, v1

    const-wide/16 v3, 0x1

    invoke-static {p0, v1, v2, v3, v4}, Lio/github/cherwing/mixspacepp/DexModel;->range([BJJ)V

    aget v1, p1, v0

    add-int/lit8 v2, v1, 0x1

    aput v2, p1, v0

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 v2, v1, 0x80

    if-eqz v2, :cond_0

    aget v2, p1, v0

    int-to-long v5, v2

    invoke-static {p0, v5, v6, v3, v4}, Lio/github/cherwing/mixspacepp/DexModel;->range([BJJ)V

    and-int/lit8 v1, v1, 0x7f

    shl-int/lit8 v1, v1, 0x8

    aget v2, p1, v0

    add-int/lit8 v3, v2, 0x1

    aput v3, p1, v0

    aget-byte p0, p0, v2

    and-int/lit16 p0, p0, 0xff

    or-int/2addr v1, p0

    :cond_0
    return v1
.end method

.method static pool([BI)Ljava/util/List;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 12
    move-object/from16 v0, p0

    move/from16 v1, p1

    invoke-static/range {p0 .. p1}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_0

    add-int/lit8 v2, v1, 0x2

    invoke-static {v0, v2}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v2

    const/16 v5, 0x1c

    if-lt v2, v5, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const-string v5, "Invalid resource string pool"

    invoke-static {v2, v5}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    add-int/lit8 v2, v1, 0x8

    invoke-static {v0, v2}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v2

    add-int/lit8 v5, v1, 0x10

    invoke-static {v0, v5}, Lio/github/cherwing/mixspacepp/DexModel;->i4([BI)I

    move-result v5

    add-int/lit8 v6, v1, 0x14

    invoke-static {v0, v6}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v6

    int-to-long v7, v1

    add-int/lit8 v9, v1, 0x4

    invoke-static {v0, v9}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v9

    int-to-long v9, v9

    add-long/2addr v9, v7

    invoke-static {v9, v10}, Lio/github/cherwing/mixspacepp/DexModel;->at(J)I

    move-result v9

    add-int/lit8 v10, v1, 0x2

    invoke-static {v0, v10}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v11

    add-int/2addr v11, v1

    int-to-long v11, v11

    int-to-long v13, v2

    const-wide/16 v15, 0x4

    mul-long/2addr v13, v15

    invoke-static {v0, v11, v12, v13, v14}, Lio/github/cherwing/mixspacepp/DexModel;->range([BJJ)V

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 13
    const/4 v12, 0x0

    :goto_1
    if-ge v12, v2, :cond_6

    int-to-long v13, v6

    add-long/2addr v13, v7

    invoke-static {v0, v10}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v15

    add-int/2addr v15, v1

    mul-int/lit8 v16, v12, 0x4

    add-int v15, v15, v16

    invoke-static {v0, v15}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v15

    const/16 v16, 0x0

    int-to-long v3, v15

    add-long/2addr v13, v3

    invoke-static {v13, v14}, Lio/github/cherwing/mixspacepp/DexModel;->at(J)I

    move-result v3

    if-ge v3, v9, :cond_1

    const/4 v4, 0x1

    goto :goto_2

    :cond_1
    move/from16 v4, v16

    :goto_2
    const-string v13, "Bad pool offset"

    invoke-static {v4, v13}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    .line 14
    and-int/lit16 v4, v5, 0x100

    if-eqz v4, :cond_3

    filled-new-array {v3}, [I

    move-result-object v3

    invoke-static {v0, v3}, Lio/github/cherwing/mixspacepp/ResourceTable;->length8([B[I)I

    invoke-static {v0, v3}, Lio/github/cherwing/mixspacepp/ResourceTable;->length8([B[I)I

    move-result v4

    aget v13, v3, v16

    int-to-long v13, v13

    move v15, v2

    int-to-long v1, v4

    add-long/2addr v13, v1

    int-to-long v1, v9

    cmp-long v1, v13, v1

    if-gez v1, :cond_2

    aget v1, v3, v16

    add-int/2addr v1, v4

    aget-byte v1, v0, v1

    if-nez v1, :cond_2

    const/4 v1, 0x1

    goto :goto_3

    :cond_2
    move/from16 v1, v16

    :goto_3
    const-string v2, "Bad UTF8 resource string"

    invoke-static {v1, v2}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    new-instance v1, Ljava/lang/String;

    aget v2, v3, v16

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v0, v2, v4, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-interface {v11, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v2, v5

    goto :goto_5

    .line 15
    :cond_3
    move v15, v2

    invoke-static {v0, v3}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v1

    add-int/lit8 v3, v3, 0x2

    const v2, 0x8000

    and-int/2addr v2, v1

    if-eqz v2, :cond_4

    and-int/lit16 v1, v1, 0x7fff

    shl-int/lit8 v1, v1, 0x10

    invoke-static {v0, v3}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v2

    or-int/2addr v1, v2

    add-int/lit8 v3, v3, 0x2

    :cond_4
    int-to-long v13, v3

    move v2, v5

    int-to-long v4, v1

    const-wide/16 v17, 0x2

    mul-long v4, v4, v17

    add-long/2addr v13, v4

    add-long v13, v13, v17

    int-to-long v4, v9

    cmp-long v4, v13, v4

    if-gtz v4, :cond_5

    mul-int/lit8 v4, v1, 0x2

    add-int/2addr v4, v3

    invoke-static {v0, v4}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v4

    if-nez v4, :cond_5

    const/4 v4, 0x1

    goto :goto_4

    :cond_5
    move/from16 v4, v16

    :goto_4
    const-string v5, "Bad UTF16 resource string"

    invoke-static {v4, v5}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    new-instance v4, Ljava/lang/String;

    mul-int/lit8 v1, v1, 0x2

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_16LE:Ljava/nio/charset/Charset;

    invoke-direct {v4, v0, v3, v1, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-interface {v11, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 13
    :goto_5
    add-int/lit8 v12, v12, 0x1

    move/from16 v1, p1

    move v5, v2

    move v2, v15

    const/4 v4, 0x1

    goto/16 :goto_1

    .line 16
    :cond_6
    return-object v11
.end method
