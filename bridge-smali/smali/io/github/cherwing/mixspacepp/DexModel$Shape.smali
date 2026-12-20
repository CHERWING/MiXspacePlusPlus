.class final Lio/github/cherwing/mixspacepp/DexModel$Shape;
.super Ljava/lang/Object;
.source "DexModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cherwing/mixspacepp/DexModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Shape"
.end annotation


# instance fields
.field final archive:Lio/github/cherwing/mixspacepp/DexModel$Archive;

.field final hash:Ljava/lang/String;

.field final obfuscated:Z

.field final refs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final text:Ljava/lang/StringBuilder;


# direct methods
.method constructor <init>(Lio/github/cherwing/mixspacepp/DexModel$Archive;Lio/github/cherwing/mixspacepp/DexModel$Method;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 114
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lio/github/cherwing/mixspacepp/DexModel$Shape;-><init>(Lio/github/cherwing/mixspacepp/DexModel$Archive;Lio/github/cherwing/mixspacepp/DexModel$Method;ZZ)V

    return-void
.end method

.method constructor <init>(Lio/github/cherwing/mixspacepp/DexModel$Archive;Lio/github/cherwing/mixspacepp/DexModel$Method;ZZ)V
    .locals 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 115
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move-object/from16 v1, p2

    move/from16 v8, p3

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 110
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->refs:Ljava/util/List;

    .line 111
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v2, v0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->text:Ljava/lang/StringBuilder;

    .line 116
    iput-object v7, v0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->archive:Lio/github/cherwing/mixspacepp/DexModel$Archive;

    iput-boolean v8, v0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->obfuscated:Z

    iget-object v2, v1, Lio/github/cherwing/mixspacepp/DexModel$Method;->dex:Lio/github/cherwing/mixspacepp/DexModel$Dex;

    iget-object v9, v2, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    .line 117
    iget-object v3, v0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->text:Ljava/lang/StringBuilder;

    iget v4, v1, Lio/github/cherwing/mixspacepp/DexModel$Method;->flags:I

    and-int/lit16 v4, v4, -0x1041

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x2f

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, v1, Lio/github/cherwing/mixspacepp/DexModel$Method;->proto:Ljava/lang/String;

    invoke-virtual {v7, v5, v8}, Lio/github/cherwing/mixspacepp/DexModel$Archive;->normalizedType(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 119
    iget-object v3, v1, Lio/github/cherwing/mixspacepp/DexModel$Method;->owner:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "T:"

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lio/github/cherwing/mixspacepp/DexModel$Shape;->ref(Ljava/lang/String;)V

    iget-object v3, v1, Lio/github/cherwing/mixspacepp/DexModel$Method;->proto:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lio/github/cherwing/mixspacepp/DexModel$Shape;->descriptorRefs(Ljava/lang/String;)V

    .line 120
    iget v3, v1, Lio/github/cherwing/mixspacepp/DexModel$Method;->code:I

    if-eqz v3, :cond_26

    .line 121
    iget v3, v1, Lio/github/cherwing/mixspacepp/DexModel$Method;->code:I

    int-to-long v5, v3

    const-wide/16 v11, 0x10

    invoke-static {v9, v5, v6, v11, v12}, Lio/github/cherwing/mixspacepp/DexModel;->range([BJJ)V

    iget v3, v1, Lio/github/cherwing/mixspacepp/DexModel$Method;->code:I

    add-int/lit8 v11, v3, 0x10

    iget v3, v1, Lio/github/cherwing/mixspacepp/DexModel$Method;->code:I

    add-int/lit8 v3, v3, 0xc

    invoke-static {v9, v3}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v12

    iget v3, v1, Lio/github/cherwing/mixspacepp/DexModel$Method;->code:I

    add-int/lit8 v3, v3, 0x6

    invoke-static {v9, v3}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v13

    int-to-long v5, v11

    int-to-long v14, v12

    const-wide/16 v16, 0x2

    mul-long v14, v14, v16

    invoke-static {v9, v5, v6, v14, v15}, Lio/github/cherwing/mixspacepp/DexModel;->range([BJJ)V

    .line 122
    if-eqz p4, :cond_0

    new-instance v3, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;

    invoke-direct {v3, v9, v11, v12}, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;-><init>([BII)V

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    move-object v6, v3

    .line 123
    iget-object v3, v0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->text:Ljava/lang/StringBuilder;

    iget v5, v1, Lio/github/cherwing/mixspacepp/DexModel$Method;->code:I

    invoke-static {v9, v5}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v5, v1, Lio/github/cherwing/mixspacepp/DexModel$Method;->code:I

    const/4 v14, 0x2

    add-int/2addr v5, v14

    invoke-static {v9, v5}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v1, v1, Lio/github/cherwing/mixspacepp/DexModel$Method;->code:I

    add-int/lit8 v1, v1, 0x4

    invoke-static {v9, v1}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 124
    const/4 v3, 0x0

    :goto_1
    const/16 v4, 0x3a

    const/16 v18, 0x1

    if-ge v3, v12, :cond_15

    mul-int/lit8 v5, v3, 0x2

    add-int/2addr v5, v11

    move/from16 v19, v4

    invoke-static {v9, v5}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v4

    and-int/lit16 v14, v4, 0xff

    invoke-static {v14}, Lio/github/cherwing/mixspacepp/DexModel;->width(I)I

    move-result v21

    .line 125
    if-nez v14, :cond_4

    if-eqz v4, :cond_4

    .line 126
    add-int/lit8 v1, v5, 0x2

    invoke-static {v9, v1}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v1

    const/16 v15, 0x100

    const-wide/16 v22, 0x4

    if-ne v4, v15, :cond_1

    int-to-long v0, v1

    mul-long v0, v0, v16

    add-long v0, v0, v22

    :goto_2
    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/DexModel;->at(J)I

    move-result v21

    move/from16 v0, v21

    goto :goto_3

    :cond_1
    const/16 v0, 0x200

    if-ne v4, v0, :cond_2

    int-to-long v0, v1

    mul-long v0, v0, v22

    add-long v0, v0, v16

    goto :goto_2

    .line 127
    :cond_2
    const/16 v0, 0x300

    if-ne v4, v0, :cond_3

    add-int/lit8 v0, v5, 0x4

    invoke-static {v9, v0}, Lio/github/cherwing/mixspacepp/DexModel;->i4([BI)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toUnsignedLong(I)J

    move-result-wide v24

    int-to-long v0, v1

    mul-long v24, v24, v0

    const-wide/16 v0, 0x1

    add-long v24, v24, v0

    div-long v24, v24, v16

    add-long v24, v24, v22

    invoke-static/range {v24 .. v25}, Lio/github/cherwing/mixspacepp/DexModel;->at(J)I

    move-result v21

    move/from16 v0, v21

    goto :goto_3

    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unknown DEX payload"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 129
    :cond_4
    move/from16 v0, v21

    :goto_3
    if-lez v0, :cond_5

    sub-int v1, v12, v3

    if-gt v0, v1, :cond_5

    move/from16 v1, v18

    goto :goto_4

    :cond_5
    const/4 v1, 0x0

    :goto_4
    const-string v15, "Unknown/truncated DEX instruction"

    invoke-static {v1, v15}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    .line 130
    if-eqz p4, :cond_6

    const/16 v15, 0x3b

    move-object v1, v2

    move v2, v5

    move v5, v0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lio/github/cherwing/mixspacepp/DexModel$Shape;->canonicalInstruction(Lio/github/cherwing/mixspacepp/DexModel$Dex;IIIILio/github/cherwing/mixspacepp/DexModel$CodePositions;)Z

    move-result v19

    if-eqz v19, :cond_7

    iget-object v2, v0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->text:Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/2addr v3, v5

    move-object v2, v1

    const/4 v14, 0x2

    goto/16 :goto_1

    :cond_6
    move-object v1, v2

    move v2, v5

    const/16 v15, 0x3b

    move v5, v0

    move-object/from16 v0, p0

    .line 131
    :cond_7
    iget-object v15, v0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->text:Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v15, 0x3a

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 132
    const/16 v4, 0x1a

    if-eq v14, v4, :cond_12

    const/16 v15, 0x1b

    if-ne v14, v15, :cond_8

    goto/16 :goto_a

    .line 133
    :cond_8
    const/16 v4, 0x1c

    if-eq v14, v4, :cond_11

    const/16 v4, 0x1f

    if-eq v14, v4, :cond_11

    const/16 v4, 0x20

    if-eq v14, v4, :cond_11

    const/16 v4, 0x22

    if-eq v14, v4, :cond_11

    const/16 v4, 0x23

    if-eq v14, v4, :cond_11

    const/16 v4, 0x24

    if-eq v14, v4, :cond_11

    const/16 v4, 0x25

    if-ne v14, v4, :cond_9

    goto/16 :goto_8

    .line 134
    :cond_9
    const/16 v4, 0x52

    if-lt v14, v4, :cond_a

    const/16 v4, 0x6d

    if-gt v14, v4, :cond_a

    add-int/lit8 v2, v2, 0x2

    invoke-static {v9, v2}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v2

    invoke-virtual {v1, v2}, Lio/github/cherwing/mixspacepp/DexModel$Dex;->field(I)Lio/github/cherwing/mixspacepp/DexModel$Field;

    move-result-object v2

    invoke-virtual {v2}, Lio/github/cherwing/mixspacepp/DexModel$Field;->id()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "F:"

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lio/github/cherwing/mixspacepp/DexModel$Shape;->ref(Ljava/lang/String;)V

    goto/16 :goto_c

    .line 135
    :cond_a
    const/16 v4, 0x6e

    if-lt v14, v4, :cond_b

    const/16 v4, 0x72

    if-le v14, v4, :cond_c

    :cond_b
    const/16 v4, 0x74

    if-lt v14, v4, :cond_d

    const/16 v4, 0x78

    if-gt v14, v4, :cond_d

    :cond_c
    add-int/lit8 v4, v2, 0x2

    invoke-static {v9, v4}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v4

    invoke-virtual {v1, v4}, Lio/github/cherwing/mixspacepp/DexModel$Dex;->method(I)Lio/github/cherwing/mixspacepp/DexModel$Method;

    move-result-object v4

    invoke-virtual {v4}, Lio/github/cherwing/mixspacepp/DexModel$Method;->id()Ljava/lang/String;

    move-result-object v4

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "M:"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lio/github/cherwing/mixspacepp/DexModel$Shape;->ref(Ljava/lang/String;)V

    const/4 v4, 0x2

    :goto_5
    if-ge v4, v5, :cond_14

    mul-int/lit8 v14, v4, 0x2

    add-int/2addr v14, v2

    invoke-static {v9, v14}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v14

    invoke-virtual {v0, v14}, Lio/github/cherwing/mixspacepp/DexModel$Shape;->value(I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 136
    :cond_d
    const/16 v4, 0x14

    if-ne v14, v4, :cond_e

    add-int/lit8 v2, v2, 0x2

    invoke-static {v9, v2}, Lio/github/cherwing/mixspacepp/DexModel;->i4([BI)I

    move-result v2

    invoke-virtual {v0, v2}, Lio/github/cherwing/mixspacepp/DexModel$Shape;->value(I)V

    goto/16 :goto_c

    .line 137
    :cond_e
    const/16 v4, 0x15

    if-ne v14, v4, :cond_f

    add-int/lit8 v2, v2, 0x2

    invoke-static {v9, v2}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v2

    shl-int/lit8 v2, v2, 0x10

    invoke-virtual {v0, v2}, Lio/github/cherwing/mixspacepp/DexModel$Shape;->value(I)V

    goto/16 :goto_c

    .line 138
    :cond_f
    const/16 v4, 0xfa

    if-ge v14, v4, :cond_10

    move/from16 v4, v18

    goto :goto_6

    :cond_10
    const/4 v4, 0x0

    :goto_6
    const-string v14, "Unsupported DEX dynamic invocation"

    invoke-static {v4, v14}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    move/from16 v4, v18

    :goto_7
    if-ge v4, v5, :cond_14

    mul-int/lit8 v14, v4, 0x2

    add-int/2addr v14, v2

    invoke-static {v9, v14}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v14

    invoke-virtual {v0, v14}, Lio/github/cherwing/mixspacepp/DexModel$Shape;->value(I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    .line 133
    :cond_11
    :goto_8
    add-int/lit8 v4, v2, 0x2

    invoke-static {v9, v4}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v4

    invoke-virtual {v1, v4}, Lio/github/cherwing/mixspacepp/DexModel$Dex;->type(I)Ljava/lang/String;

    move-result-object v4

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lio/github/cherwing/mixspacepp/DexModel$Shape;->ref(Ljava/lang/String;)V

    const/4 v4, 0x2

    :goto_9
    if-ge v4, v5, :cond_14

    mul-int/lit8 v14, v4, 0x2

    add-int/2addr v14, v2

    invoke-static {v9, v14}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v14

    invoke-virtual {v0, v14}, Lio/github/cherwing/mixspacepp/DexModel$Shape;->value(I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    .line 132
    :cond_12
    :goto_a
    add-int/lit8 v2, v2, 0x2

    if-ne v14, v4, :cond_13

    invoke-static {v9, v2}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v2

    goto :goto_b

    :cond_13
    invoke-static {v9, v2}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v2

    :goto_b
    invoke-virtual {v1, v2}, Lio/github/cherwing/mixspacepp/DexModel$Dex;->string(I)Ljava/lang/String;

    move-result-object v2

    iget-object v4, v0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->text:Ljava/lang/StringBuilder;

    const/16 v14, 0x73

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v14

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v15, 0x3a

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 139
    :cond_14
    :goto_c
    iget-object v2, v0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->text:Ljava/lang/StringBuilder;

    const/16 v15, 0x3b

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/2addr v3, v5

    .line 140
    move-object v2, v1

    const/4 v14, 0x2

    goto/16 :goto_1

    .line 141
    :cond_15
    move-object v1, v2

    mul-int/lit8 v2, v12, 0x2

    add-int/2addr v11, v2

    if-lez v13, :cond_16

    and-int/lit8 v2, v12, 0x1

    if-eqz v2, :cond_16

    const/4 v14, 0x2

    goto :goto_d

    :cond_16
    const/4 v14, 0x0

    :goto_d
    add-int/2addr v11, v14

    int-to-long v2, v11

    int-to-long v4, v13

    const-wide/16 v14, 0x8

    mul-long/2addr v4, v14

    invoke-static {v9, v2, v3, v4, v5}, Lio/github/cherwing/mixspacepp/DexModel;->range([BJJ)V

    iget-object v2, v0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->text:Ljava/lang/StringBuilder;

    const-string v3, "tries:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v15, 0x3a

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 142
    mul-int/lit8 v2, v13, 0x8

    add-int/2addr v2, v11

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 143
    if-lez v13, :cond_20

    new-instance v4, Lio/github/cherwing/mixspacepp/DexModel$Cursor;

    invoke-direct {v4, v9, v2}, Lio/github/cherwing/mixspacepp/DexModel$Cursor;-><init>([BI)V

    invoke-virtual {v4}, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->leb()I

    move-result v5

    array-length v14, v9

    if-gt v5, v14, :cond_17

    move/from16 v14, v18

    goto :goto_e

    :cond_17
    const/4 v14, 0x0

    :goto_e
    const-string v15, "Invalid catch handlers"

    invoke-static {v14, v15}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    const/4 v14, 0x0

    :goto_f
    if-ge v14, v5, :cond_20

    .line 144
    iget v15, v4, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->p:I

    sub-int/2addr v15, v2

    move/from16 v16, v2

    invoke-virtual {v4}, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->sleb()I

    move-result v2

    move-object/from16 v17, v4

    const/high16 v4, -0x80000000

    if-eq v2, v4, :cond_18

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v4

    move/from16 v19, v2

    array-length v2, v9

    if-gt v4, v2, :cond_19

    move/from16 v2, v18

    goto :goto_10

    :cond_18
    move/from16 v19, v2

    :cond_19
    const/4 v2, 0x0

    :goto_10
    const-string v4, "Invalid catch count"

    invoke-static {v2, v4}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 145
    const/4 v4, 0x0

    :goto_11
    move/from16 v20, v5

    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-ge v4, v5, :cond_1c

    invoke-virtual/range {v17 .. v17}, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->leb()I

    move-result v5

    invoke-virtual {v1, v5}, Lio/github/cherwing/mixspacepp/DexModel$Dex;->type(I)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v21, v1

    invoke-virtual/range {v17 .. v17}, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->leb()I

    move-result v1

    move/from16 v22, v4

    if-ge v1, v12, :cond_1a

    move/from16 v4, v18

    goto :goto_12

    :cond_1a
    const/4 v4, 0x0

    :goto_12
    move/from16 v23, v11

    const-string v11, "Catch target outside code"

    invoke-static {v4, v11}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lio/github/cherwing/mixspacepp/DexModel$Shape;->ref(Ljava/lang/String;)V

    invoke-virtual {v7, v5, v8}, Lio/github/cherwing/mixspacepp/DexModel$Archive;->normalizedType(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0x40

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz p4, :cond_1b

    int-to-long v7, v1

    invoke-virtual {v6, v7, v8}, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->target(J)I

    move-result v1

    :cond_1b
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v4, 0x2c

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v22, 0x1

    move-object/from16 v7, p1

    move/from16 v8, p3

    move/from16 v5, v20

    move-object/from16 v1, v21

    move/from16 v11, v23

    goto :goto_11

    .line 146
    :cond_1c
    move-object/from16 v21, v1

    move/from16 v23, v11

    if-gtz v19, :cond_1f

    invoke-virtual/range {v17 .. v17}, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->leb()I

    move-result v1

    if-ge v1, v12, :cond_1d

    move/from16 v4, v18

    goto :goto_13

    :cond_1d
    const/4 v4, 0x0

    :goto_13
    const-string v5, "Catch-all outside code"

    invoke-static {v4, v5}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    const/16 v4, 0x2a

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz p4, :cond_1e

    int-to-long v7, v1

    invoke-virtual {v6, v7, v8}, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->target(J)I

    move-result v1

    :cond_1e
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_1f
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 143
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v7, p1

    move/from16 v8, p3

    move/from16 v2, v16

    move-object/from16 v4, v17

    move/from16 v5, v20

    move-object/from16 v1, v21

    move/from16 v11, v23

    goto/16 :goto_f

    :cond_20
    move/from16 v23, v11

    .line 148
    const/4 v1, 0x0

    :goto_14
    if-ge v1, v13, :cond_25

    mul-int/lit8 v2, v1, 0x8

    add-int v11, v23, v2

    invoke-static {v9, v11}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v2

    add-int/lit8 v4, v11, 0x4

    invoke-static {v9, v4}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v4

    if-gt v2, v12, :cond_21

    sub-int v5, v12, v2

    if-gt v4, v5, :cond_21

    move/from16 v5, v18

    goto :goto_15

    :cond_21
    const/4 v5, 0x0

    :goto_15
    const-string v7, "Invalid try range"

    invoke-static {v5, v7}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    add-int/lit8 v11, v11, 0x6

    invoke-static {v9, v11}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_22

    move/from16 v7, v18

    goto :goto_16

    :cond_22
    const/4 v7, 0x0

    :goto_16
    const-string v8, "Invalid catch offset"

    invoke-static {v7, v8}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    iget-object v7, v0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->text:Ljava/lang/StringBuilder;

    if-eqz p4, :cond_23

    int-to-long v10, v2

    invoke-virtual {v6, v10, v11}, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->target(J)I

    move-result v8

    goto :goto_17

    :cond_23
    move v8, v2

    :goto_17
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const/16 v8, 0x2b

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    if-eqz p4, :cond_24

    add-int/2addr v4, v2

    int-to-long v10, v4

    invoke-virtual {v6, v10, v11}, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->boundary(J)I

    move-result v4

    int-to-long v10, v2

    invoke-virtual {v6, v10, v11}, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->target(J)I

    move-result v2

    sub-int/2addr v4, v2

    :cond_24
    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v4, 0x3d

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v15, 0x3b

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 149
    :cond_25
    goto :goto_18

    :cond_26
    iget-object v1, v0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->text:Ljava/lang/StringBuilder;

    const-string v2, "no-code"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 150
    :goto_18
    iget-object v1, v0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->text:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-static {v1}, Lio/github/cherwing/mixspacepp/DexModel;->sha([B)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->hash:Ljava/lang/String;

    .line 151
    return-void
.end method


# virtual methods
.method canonicalInstruction(Lio/github/cherwing/mixspacepp/DexModel$Dex;IIIILio/github/cherwing/mixspacepp/DexModel$CodePositions;)Z
    .locals 16

    .line 156
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    move/from16 v3, p4

    move-object/from16 v4, p6

    iget-object v5, v1, Lio/github/cherwing/mixspacepp/DexModel$Dex;->b:[B

    and-int/lit16 v6, v3, 0xff

    .line 157
    const/16 v7, 0x3a

    const/4 v8, 0x1

    const/4 v9, 0x2

    const/16 v10, 0x1a

    if-eq v6, v10, :cond_23

    const/16 v11, 0x1b

    if-ne v6, v11, :cond_0

    move/from16 p5, v8

    goto/16 :goto_13

    .line 158
    :cond_0
    const/16 v10, 0x2c

    const/4 v11, 0x4

    if-lt v6, v8, :cond_5

    const/16 v12, 0x9

    if-gt v6, v12, :cond_5

    sub-int/2addr v6, v8

    div-int/lit8 v1, v6, 0x3

    rem-int/lit8 v6, v6, 0x3

    if-nez v6, :cond_1

    shr-int/lit8 v2, v3, 0x8

    and-int/lit8 v2, v2, 0xf

    goto :goto_0

    :cond_1
    if-ne v6, v8, :cond_2

    ushr-int/lit8 v2, v3, 0x8

    goto :goto_0

    :cond_2
    add-int/lit8 v2, p2, 0x2

    invoke-static {v5, v2}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v2

    :goto_0
    if-nez v6, :cond_3

    ushr-int/lit8 v3, v3, 0xc

    goto :goto_2

    :cond_3
    if-ne v6, v8, :cond_4

    goto :goto_1

    :cond_4
    move v9, v11

    :goto_1
    add-int v3, p2, v9

    invoke-static {v5, v3}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v3

    :goto_2
    iget-object v4, v0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->text:Ljava/lang/StringBuilder;

    const-string v5, "move"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move/from16 p5, v8

    goto/16 :goto_15

    .line 159
    :cond_5
    const/16 v12, 0x12

    if-lt v6, v12, :cond_a

    const/16 v13, 0x15

    if-gt v6, v13, :cond_a

    if-ne v6, v12, :cond_6

    shr-int/lit8 v1, v3, 0x8

    and-int/lit8 v1, v1, 0xf

    goto :goto_3

    :cond_6
    ushr-int/lit8 v1, v3, 0x8

    :goto_3
    if-ne v6, v12, :cond_7

    int-to-short v2, v3

    shr-int/lit8 v2, v2, 0xc

    goto :goto_4

    :cond_7
    const/16 v2, 0x13

    if-ne v6, v2, :cond_8

    add-int/lit8 v2, p2, 0x2

    invoke-static {v5, v2}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v2

    int-to-short v2, v2

    goto :goto_4

    :cond_8
    const/16 v2, 0x14

    if-ne v6, v2, :cond_9

    add-int/lit8 v2, p2, 0x2

    invoke-static {v5, v2}, Lio/github/cherwing/mixspacepp/DexModel;->i4([BI)I

    move-result v2

    goto :goto_4

    :cond_9
    add-int/lit8 v2, p2, 0x2

    invoke-static {v5, v2}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v2

    shl-int/lit8 v2, v2, 0x10

    :goto_4
    iget-object v3, v0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->text:Ljava/lang/StringBuilder;

    const-string v4, "const:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Lio/github/cherwing/mixspacepp/DexModel$Shape;->value(I)V

    move/from16 p5, v8

    goto/16 :goto_15

    .line 160
    :cond_a
    const/16 v12, 0x28

    if-lt v6, v12, :cond_d

    const/16 v13, 0x2a

    if-gt v6, v13, :cond_d

    if-ne v6, v12, :cond_b

    ushr-int/lit8 v1, v3, 0x8

    int-to-byte v1, v1

    goto :goto_5

    :cond_b
    const/16 v1, 0x29

    if-ne v6, v1, :cond_c

    add-int/lit8 v1, p2, 0x2

    invoke-static {v5, v1}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v1

    int-to-short v1, v1

    goto :goto_5

    :cond_c
    add-int/lit8 v1, p2, 0x2

    invoke-static {v5, v1}, Lio/github/cherwing/mixspacepp/DexModel;->i4([BI)I

    move-result v1

    :goto_5
    iget-object v3, v0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->text:Ljava/lang/StringBuilder;

    const-string v5, "goto:"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    int-to-long v5, v2

    int-to-long v1, v1

    add-long/2addr v5, v1

    invoke-virtual {v4, v5, v6}, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->target(J)I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move/from16 p5, v8

    goto/16 :goto_15

    .line 161
    :cond_d
    const/16 v12, 0x32

    if-lt v6, v12, :cond_e

    const/16 v12, 0x3d

    if-gt v6, v12, :cond_e

    iget-object v1, v0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->text:Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ":target="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    int-to-long v2, v2

    add-int/lit8 v6, p2, 0x2

    invoke-static {v5, v6}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v5

    int-to-short v5, v5

    int-to-long v5, v5

    add-long/2addr v2, v5

    invoke-virtual {v4, v2, v3}, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->target(J)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move/from16 p5, v8

    goto/16 :goto_15

    .line 162
    :cond_e
    const/16 v12, 0x200

    const/16 v13, 0x2b

    const/16 v14, 0x26

    const/16 v15, 0x100

    if-eq v6, v14, :cond_20

    if-eq v6, v13, :cond_20

    if-ne v6, v10, :cond_f

    move/from16 p5, v8

    goto/16 :goto_11

    .line 163
    :cond_f
    const/4 v9, 0x0

    if-eq v3, v15, :cond_1c

    if-ne v3, v12, :cond_10

    goto/16 :goto_d

    .line 165
    :cond_10
    const/16 v2, 0x6e

    const/16 v4, 0x74

    if-lt v6, v2, :cond_11

    const/16 v2, 0x72

    if-le v6, v2, :cond_12

    :cond_11
    if-lt v6, v4, :cond_1b

    const/16 v2, 0x78

    if-gt v6, v2, :cond_1b

    .line 166
    :cond_12
    if-lt v6, v4, :cond_13

    move v2, v8

    goto :goto_6

    :cond_13
    move v2, v9

    :goto_6
    if-eqz v2, :cond_14

    ushr-int/lit8 v4, v3, 0x8

    goto :goto_7

    :cond_14
    ushr-int/lit8 v4, v3, 0xc

    :goto_7
    if-nez v2, :cond_16

    const/4 v12, 0x5

    if-gt v4, v12, :cond_15

    goto :goto_8

    :cond_15
    move v12, v9

    goto :goto_9

    :cond_16
    :goto_8
    move v12, v8

    :goto_9
    const-string v13, "Invalid invoke register count"

    invoke-static {v12, v13}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    .line 167
    iget-object v12, v0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->text:Ljava/lang/StringBuilder;

    const-string v13, "invoke:"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    if-eqz v2, :cond_17

    add-int/lit8 v6, v6, -0x6

    :cond_17
    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v6, p2, 0x2

    invoke-static {v5, v6}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v6

    invoke-virtual {v1, v6}, Lio/github/cherwing/mixspacepp/DexModel$Dex;->method(I)Lio/github/cherwing/mixspacepp/DexModel$Method;

    move-result-object v1

    invoke-virtual {v1}, Lio/github/cherwing/mixspacepp/DexModel$Method;->id()Ljava/lang/String;

    move-result-object v1

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "M:"

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/github/cherwing/mixspacepp/DexModel$Shape;->ref(Ljava/lang/String;)V

    iget-object v1, v0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->text:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 168
    add-int/lit8 v1, p2, 0x4

    invoke-static {v5, v1}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v1

    :goto_a
    if-ge v9, v4, :cond_1a

    iget-object v5, v0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->text:Ljava/lang/StringBuilder;

    if-eqz v2, :cond_18

    add-int v6, v1, v9

    goto :goto_c

    :cond_18
    if-ne v9, v11, :cond_19

    shr-int/lit8 v6, v3, 0x8

    goto :goto_b

    :cond_19
    mul-int/lit8 v6, v9, 0x4

    shr-int v6, v1, v6

    :goto_b
    and-int/lit8 v6, v6, 0xf

    :goto_c
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v9, v9, 0x1

    goto :goto_a

    .line 169
    :cond_1a
    move/from16 p5, v8

    goto/16 :goto_15

    :cond_1b
    return v9

    .line 163
    :cond_1c
    :goto_d
    add-int/lit8 v1, p2, 0x2

    invoke-static {v5, v1}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v1

    invoke-virtual {v4, v2}, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->owner(I)I

    move-result v2

    iget-object v6, v0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->text:Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 164
    nop

    :goto_e
    if-ge v9, v1, :cond_1f

    add-int/lit8 v6, p2, 0x4

    if-ne v3, v15, :cond_1d

    invoke-static {v5, v6}, Lio/github/cherwing/mixspacepp/DexModel;->i4([BI)I

    move-result v6

    add-int/2addr v6, v9

    goto :goto_f

    :cond_1d
    mul-int/lit8 v7, v9, 0x4

    add-int/2addr v6, v7

    invoke-static {v5, v6}, Lio/github/cherwing/mixspacepp/DexModel;->i4([BI)I

    move-result v6

    :goto_f
    if-ne v3, v15, :cond_1e

    mul-int/lit8 v7, v9, 0x4

    add-int/lit8 v7, v7, 0x8

    goto :goto_10

    :cond_1e
    mul-int/lit8 v7, v1, 0x4

    add-int/2addr v7, v11

    mul-int/lit8 v12, v9, 0x4

    add-int/2addr v7, v12

    :goto_10
    add-int v7, p2, v7

    invoke-static {v5, v7}, Lio/github/cherwing/mixspacepp/DexModel;->i4([BI)I

    move-result v7

    iget-object v12, v0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->text:Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const/16 v12, 0x40

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    int-to-long v12, v2

    move/from16 p5, v8

    move v14, v9

    int-to-long v8, v7

    add-long/2addr v12, v8

    invoke-virtual {v4, v12, v13}, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->target(J)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v9, v14, 0x1

    move/from16 v8, p5

    goto :goto_e

    .line 165
    :cond_1f
    move/from16 p5, v8

    goto :goto_15

    .line 162
    :cond_20
    move/from16 p5, v8

    :goto_11
    int-to-long v1, v2

    add-int/lit8 v7, p2, 0x2

    invoke-static {v5, v7}, Lio/github/cherwing/mixspacepp/DexModel;->i4([BI)I

    move-result v5

    int-to-long v7, v5

    add-long/2addr v1, v7

    if-ne v6, v14, :cond_21

    const/16 v12, 0x300

    goto :goto_12

    :cond_21
    if-ne v6, v13, :cond_22

    move v12, v15

    :cond_22
    :goto_12
    invoke-virtual {v4, v1, v2, v12}, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->payload(JI)V

    iget-object v5, v0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->text:Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ":payload="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v4, v1, v2}, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->boundary(J)I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_15

    .line 157
    :cond_23
    move/from16 p5, v8

    :goto_13
    add-int/lit8 v2, p2, 0x2

    if-ne v6, v10, :cond_24

    invoke-static {v5, v2}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v2

    goto :goto_14

    :cond_24
    invoke-static {v5, v2}, Lio/github/cherwing/mixspacepp/DexModel;->u4([BI)I

    move-result v2

    :goto_14
    invoke-virtual {v1, v2}, Lio/github/cherwing/mixspacepp/DexModel$Dex;->string(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->text:Ljava/lang/StringBuilder;

    const-string v4, "string:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    ushr-int/lit8 v3, v3, 0x8

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    :goto_15
    return p5
.end method

.method descriptorRefs(Ljava/lang/String;)V
    .locals 6

    .line 152
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x4c

    const/4 v4, 0x1

    if-ne v2, v3, :cond_1

    const/16 v2, 0x3b

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    if-ltz v2, :cond_0

    move v3, v4

    goto :goto_1

    :cond_0
    move v3, v0

    :goto_1
    const-string v5, "Invalid type"

    invoke-static {v3, v5}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    add-int/lit8 v3, v2, 0x1

    invoke-virtual {p1, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "T:"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lio/github/cherwing/mixspacepp/DexModel$Shape;->ref(Ljava/lang/String;)V

    move v1, v2

    :cond_1
    add-int/2addr v1, v4

    goto :goto_0

    :cond_2
    return-void
.end method

.method ref(Ljava/lang/String;)V
    .locals 3

    .line 112
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->refs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->text:Ljava/lang/StringBuilder;

    const/16 v1, 0x7b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->archive:Lio/github/cherwing/mixspacepp/DexModel$Archive;

    iget-boolean v2, p0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->obfuscated:Z

    invoke-virtual {v1, p1, v2}, Lio/github/cherwing/mixspacepp/DexModel$Archive;->normalizeReference(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v0, 0x7d

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void
.end method

.method value(I)V
    .locals 3

    .line 113
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->archive:Lio/github/cherwing/mixspacepp/DexModel$Archive;

    iget-object v0, v0, Lio/github/cherwing/mixspacepp/DexModel$Archive;->resources:Lio/github/cherwing/mixspacepp/ResourceTable;

    iget-object v0, v0, Lio/github/cherwing/mixspacepp/ResourceTable;->names:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/DexModel$Shape;->text:Ljava/lang/StringBuilder;

    if-nez v0, :cond_0

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "@"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v0, 0x2c

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void
.end method
