.class final Lio/github/cherwing/mixspacepp/DexModel$CodePositions;
.super Ljava/lang/Object;
.source "DexModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cherwing/mixspacepp/DexModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "CodePositions"
.end annotation


# instance fields
.field final owners:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final payloads:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final positions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final size:I


# direct methods
.method constructor <init>([BII)V
    .locals 22

    .line 175
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 174
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, v0, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->positions:Ljava/util/Map;

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, v0, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->payloads:Ljava/util/Map;

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, v0, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->owners:Ljava/util/Map;

    .line 175
    iput v2, v0, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->size:I

    .line 176
    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    const/16 v8, 0x200

    const/16 v9, 0x100

    const-wide/16 v13, 0x4

    if-ge v4, v2, :cond_5

    mul-int/lit8 v15, v4, 0x2

    add-int v15, p2, v15

    invoke-static {v1, v15}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v3

    const-wide/16 v16, 0x1

    and-int/lit16 v6, v3, 0xff

    invoke-static {v6}, Lio/github/cherwing/mixspacepp/DexModel;->width(I)I

    move-result v7

    iget-object v10, v0, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->positions:Ljava/util/Map;

    const-wide/16 v18, 0x2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    add-int/lit8 v12, v5, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v10, v11, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 177
    if-nez v6, :cond_3

    if-eqz v3, :cond_3

    add-int/lit8 v5, v15, 0x2

    invoke-static {v1, v5}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v5

    iget-object v6, v0, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->payloads:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v6, v7, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    if-ne v3, v9, :cond_0

    int-to-long v5, v5

    mul-long v5, v5, v18

    add-long/2addr v5, v13

    :goto_1
    invoke-static {v5, v6}, Lio/github/cherwing/mixspacepp/DexModel;->at(J)I

    move-result v7

    goto :goto_2

    :cond_0
    if-ne v3, v8, :cond_1

    int-to-long v5, v5

    mul-long/2addr v5, v13

    add-long v5, v5, v18

    goto :goto_1

    :cond_1
    const/16 v6, 0x300

    if-ne v3, v6, :cond_2

    add-int/lit8 v15, v15, 0x4

    invoke-static {v1, v15}, Lio/github/cherwing/mixspacepp/DexModel;->i4([BI)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->toUnsignedLong(I)J

    move-result-wide v6

    int-to-long v8, v5

    mul-long/2addr v6, v8

    add-long v6, v6, v16

    div-long v6, v6, v18

    add-long/2addr v6, v13

    invoke-static {v6, v7}, Lio/github/cherwing/mixspacepp/DexModel;->at(J)I

    move-result v7

    goto :goto_2

    :cond_2
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Unknown DEX payload"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 180
    :cond_3
    :goto_2
    if-lez v7, :cond_4

    sub-int v3, v2, v4

    if-gt v7, v3, :cond_4

    const/4 v10, 0x1

    goto :goto_3

    :cond_4
    const/4 v10, 0x0

    :goto_3
    const-string v3, "Unknown/truncated DEX instruction"

    invoke-static {v10, v3}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    add-int/2addr v4, v7

    .line 181
    move v5, v12

    goto/16 :goto_0

    :cond_5
    const-wide/16 v16, 0x1

    const-wide/16 v18, 0x2

    iget-object v3, v0, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->positions:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 182
    const/4 v3, 0x0

    :goto_4
    if-ge v3, v2, :cond_d

    mul-int/lit8 v4, v3, 0x2

    add-int v4, p2, v4

    invoke-static {v1, v4}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v5

    and-int/lit16 v6, v5, 0xff

    .line 183
    const/16 v7, 0x2b

    if-eq v6, v7, :cond_7

    const/16 v10, 0x2c

    if-ne v6, v10, :cond_6

    goto :goto_5

    :cond_6
    move-wide/from16 v20, v13

    goto :goto_8

    :cond_7
    :goto_5
    int-to-long v10, v3

    add-int/lit8 v12, v4, 0x2

    invoke-static {v1, v12}, Lio/github/cherwing/mixspacepp/DexModel;->i4([BI)I

    move-result v12

    move-wide/from16 v20, v13

    int-to-long v13, v12

    add-long/2addr v10, v13

    invoke-static {v10, v11}, Lio/github/cherwing/mixspacepp/DexModel;->at(J)I

    move-result v10

    int-to-long v11, v10

    if-ne v6, v7, :cond_8

    move v7, v9

    goto :goto_6

    :cond_8
    move v7, v8

    :goto_6
    invoke-virtual {v0, v11, v12, v7}, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->payload(JI)V

    iget-object v7, v0, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->owners:Ljava/util/Map;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v7, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-nez v7, :cond_9

    const/4 v7, 0x1

    goto :goto_7

    :cond_9
    const/4 v7, 0x0

    :goto_7
    const-string v10, "Shared switch payload is unsupported"

    invoke-static {v7, v10}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    .line 185
    :goto_8
    invoke-static {v6}, Lio/github/cherwing/mixspacepp/DexModel;->width(I)I

    move-result v6

    iget-object v7, v0, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->payloads:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v7, v10}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c

    add-int/lit8 v6, v4, 0x2

    invoke-static {v1, v6}, Lio/github/cherwing/mixspacepp/DexModel;->u2([BI)I

    move-result v6

    if-ne v5, v9, :cond_a

    int-to-long v4, v6

    mul-long v4, v4, v18

    :goto_9
    add-long v4, v4, v20

    :goto_a
    invoke-static {v4, v5}, Lio/github/cherwing/mixspacepp/DexModel;->at(J)I

    move-result v4

    move v6, v4

    goto :goto_b

    :cond_a
    if-ne v5, v8, :cond_b

    int-to-long v4, v6

    mul-long v4, v4, v20

    add-long v4, v4, v18

    goto :goto_a

    :cond_b
    add-int/lit8 v4, v4, 0x4

    invoke-static {v1, v4}, Lio/github/cherwing/mixspacepp/DexModel;->i4([BI)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toUnsignedLong(I)J

    move-result-wide v4

    int-to-long v6, v6

    mul-long/2addr v4, v6

    add-long v4, v4, v16

    div-long v4, v4, v18

    goto :goto_9

    :cond_c
    :goto_b
    add-int/2addr v3, v6

    .line 186
    move-wide/from16 v13, v20

    goto/16 :goto_4

    .line 187
    :cond_d
    return-void
.end method


# virtual methods
.method boundary(J)I
    .locals 2

    .line 188
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    iget v0, p0, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->size:I

    int-to-long v0, v0

    cmp-long v0, p1, v0

    if-gtz v0, :cond_0

    iget-object v0, p0, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->positions:Ljava/util/Map;

    long-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    const/4 p2, 0x1

    goto :goto_1

    :cond_1
    const/4 p2, 0x0

    :goto_1
    const-string v0, "DEX target is not an instruction boundary"

    invoke-static {p2, v0}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method owner(I)I
    .locals 2

    .line 191
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->owners:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "Orphaned switch payload"

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method payload(JI)V
    .locals 2

    .line 190
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    iget v0, p0, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->size:I

    int-to-long v0, v0

    cmp-long v0, p1, v0

    if-gez v0, :cond_0

    iget-object v0, p0, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->payloads:Ljava/util/Map;

    long-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const-string p2, "Wrong DEX payload target"

    invoke-static {p1, p2}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    return-void
.end method

.method target(J)I
    .locals 2

    .line 189
    iget v0, p0, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->size:I

    int-to-long v0, v0

    cmp-long v0, p1, v0

    if-gez v0, :cond_0

    iget-object v0, p0, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->payloads:Ljava/util/Map;

    long-to-int v1, p1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "DEX branch/catch targets data or end"

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Lio/github/cherwing/mixspacepp/DexModel$CodePositions;->boundary(J)I

    move-result p1

    return p1
.end method
