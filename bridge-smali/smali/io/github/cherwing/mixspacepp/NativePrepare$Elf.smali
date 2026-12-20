.class final Lio/github/cherwing/mixspacepp/NativePrepare$Elf;
.super Ljava/lang/Object;
.source "NativePrepare.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cherwing/mixspacepp/NativePrepare;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Elf"
.end annotation


# instance fields
.field final data:[B

.field dynamic:J

.field dynamicSize:J

.field final exports:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lio/github/cherwing/mixspacepp/NativePrepare$Symbol;",
            ">;"
        }
    .end annotation
.end field

.field final imports:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final segments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/github/cherwing/mixspacepp/NativePrepare$Segment;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>([B)V
    .locals 47

    .line 52
    move-object/from16 v0, p0

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 49
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->segments:Ljava/util/List;

    .line 50
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->exports:Ljava/util/Map;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->imports:Ljava/util/Map;

    .line 53
    move-object/from16 v1, p1

    iput-object v1, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    iget-object v1, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x40

    invoke-static {v1, v2, v3, v4, v5}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrange([BJJ)V

    .line 54
    iget-object v1, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    invoke-static {v1, v2, v3}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smword([BJ)I

    move-result v1

    const v6, 0x464c457f

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-ne v1, v6, :cond_0

    iget-object v1, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    const/4 v6, 0x4

    aget-byte v1, v1, v6

    const/4 v6, 0x2

    if-ne v1, v6, :cond_0

    iget-object v1, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    const/4 v6, 0x5

    aget-byte v1, v1, v6

    if-ne v1, v7, :cond_0

    iget-object v1, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    const-wide/16 v9, 0x12

    invoke-static {v1, v9, v10}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu16([BJ)I

    move-result v1

    const/16 v6, 0xb7

    if-ne v1, v6, :cond_0

    move v1, v7

    goto :goto_0

    :cond_0
    move v1, v8

    :goto_0
    const-string v6, "Expected AArch64 little-endian ELF64"

    invoke-static {v1, v6}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    .line 55
    iget-object v1, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    const-wide/16 v9, 0x10

    invoke-static {v1, v9, v10}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu16([BJ)I

    move-result v1

    const/4 v6, 0x3

    if-ne v1, v6, :cond_1

    move v1, v7

    goto :goto_1

    :cond_1
    move v1, v8

    :goto_1
    const-string v6, "Expected shared ELF library"

    invoke-static {v1, v6}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    .line 56
    iget-object v1, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    const-wide/16 v11, 0x20

    invoke-static {v1, v11, v12}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu64([BJ)J

    move-result-wide v13

    iget-object v1, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    move-wide v15, v2

    const-wide/16 v2, 0x38

    invoke-static {v1, v2, v3}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu16([BJ)I

    move-result v1

    iget-object v6, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    move-wide/from16 v17, v2

    const-wide/16 v2, 0x36

    invoke-static {v6, v2, v3}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu16([BJ)I

    move-result v2

    const/16 v3, 0x38

    if-ne v2, v3, :cond_2

    if-lez v1, :cond_2

    const/16 v2, 0x80

    if-ge v1, v2, :cond_2

    move v2, v7

    goto :goto_2

    :cond_2
    move v2, v8

    :goto_2
    const-string v3, "Bad ELF program table"

    invoke-static {v2, v3}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    .line 57
    iget-object v2, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    move-wide/from16 v19, v4

    int-to-long v4, v1

    mul-long v4, v4, v17

    invoke-static {v2, v13, v14, v4, v5}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrange([BJJ)V

    .line 58
    move v2, v8

    :goto_3
    const-wide/16 v3, 0x28

    const-wide/16 v21, 0x4

    if-ge v2, v1, :cond_6

    .line 59
    const-wide/16 v23, 0x8

    int-to-long v5, v2

    mul-long v5, v5, v17

    add-long/2addr v5, v13

    iget-object v7, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    invoke-static {v7, v5, v6}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu32([BJ)J

    move-result-wide v25

    iget-object v7, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    move-wide/from16 v27, v9

    add-long v9, v5, v23

    invoke-static {v7, v9, v10}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu64([BJ)J

    move-result-wide v9

    iget-object v7, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    move-wide/from16 v37, v11

    add-long v11, v5, v27

    invoke-static {v7, v11, v12}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu64([BJ)J

    move-result-wide v32

    iget-object v7, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    add-long v11, v5, v37

    invoke-static {v7, v11, v12}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu64([BJ)J

    move-result-wide v11

    .line 60
    iget-object v7, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    invoke-static {v7, v9, v10, v11, v12}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrange([BJJ)V

    .line 61
    const-wide/16 v23, 0x1

    cmp-long v7, v25, v23

    if-nez v7, :cond_4

    iget-object v7, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    add-long/2addr v3, v5

    invoke-static {v7, v3, v4}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu64([BJ)J

    move-result-wide v3

    cmp-long v3, v11, v3

    if-gtz v3, :cond_3

    const/4 v3, 0x1

    goto :goto_4

    :cond_3
    move v3, v8

    :goto_4
    const-string v4, "ELF load size mismatch"

    invoke-static {v3, v4}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    iget-object v3, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->segments:Ljava/util/List;

    new-instance v29, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;

    iget-object v4, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    add-long v5, v5, v21

    invoke-static {v4, v5, v6}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smword([BJ)I

    move-result v36

    move-wide/from16 v30, v9

    move-wide/from16 v34, v11

    invoke-direct/range {v29 .. v36}, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;-><init>(JJJI)V

    move-object/from16 v9, v29

    move-wide/from16 v4, v30

    move-wide/from16 v6, v34

    invoke-interface {v3, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_4
    move-wide v4, v9

    move-wide v6, v11

    .line 62
    :goto_5
    const-wide/16 v9, 0x2

    cmp-long v3, v25, v9

    if-nez v3, :cond_5

    iput-wide v4, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->dynamic:J

    iput-wide v6, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->dynamicSize:J

    .line 58
    :cond_5
    add-int/lit8 v2, v2, 0x1

    move-wide/from16 v9, v27

    move-wide/from16 v11, v37

    const/4 v7, 0x1

    goto :goto_3

    .line 64
    :cond_6
    move-wide/from16 v27, v9

    move-wide/from16 v37, v11

    const-wide/16 v23, 0x8

    iget-object v1, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->segments:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7

    iget-object v1, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->segments:Ljava/util/List;

    invoke-interface {v1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;

    iget-wide v1, v1, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;->file:J

    cmp-long v1, v1, v15

    if-nez v1, :cond_7

    iget-object v1, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->segments:Ljava/util/List;

    invoke-interface {v1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;

    iget-wide v1, v1, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;->address:J

    cmp-long v1, v1, v15

    if-nez v1, :cond_7

    const/4 v1, 0x1

    goto :goto_6

    :cond_7
    move v1, v8

    :goto_6
    const-string v2, "Unsupported ELF load bias"

    invoke-static {v1, v2}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    .line 65
    iget-object v1, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    invoke-static {v1, v3, v4}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu64([BJ)J

    move-result-wide v1

    iget-object v5, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    const-wide/16 v6, 0x3c

    invoke-static {v5, v6, v7}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu16([BJ)I

    move-result v5

    iget-object v6, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    const-wide/16 v9, 0x3a

    invoke-static {v6, v9, v10}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu16([BJ)I

    move-result v6

    const/16 v7, 0x40

    if-ne v6, v7, :cond_8

    if-lez v5, :cond_8

    const/4 v6, 0x1

    goto :goto_7

    :cond_8
    move v6, v8

    :goto_7
    const-string v7, "Missing ELF section table"

    invoke-static {v6, v7}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    iget-object v6, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    int-to-long v9, v5

    mul-long v11, v9, v19

    invoke-static {v6, v1, v2, v11, v12}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrange([BJJ)V

    .line 66
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 67
    const-wide/16 v11, -0x1

    move v7, v8

    :goto_8
    if-ge v7, v5, :cond_b

    iget-object v13, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    move-wide/from16 v25, v3

    int-to-long v3, v7

    mul-long v3, v3, v19

    add-long/2addr v3, v1

    move-wide/from16 v29, v9

    add-long v8, v3, v21

    invoke-static {v13, v8, v9}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu32([BJ)J

    move-result-wide v8

    const-wide/16 v31, 0xb

    cmp-long v8, v8, v31

    if-nez v8, :cond_a

    cmp-long v8, v11, v15

    if-gez v8, :cond_9

    const/4 v8, 0x1

    goto :goto_9

    :cond_9
    const/4 v8, 0x0

    :goto_9
    const-string v9, "Multiple dynamic symbol tables"

    invoke-static {v8, v9}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    move-wide v11, v3

    :cond_a
    add-int/lit8 v7, v7, 0x1

    move-wide/from16 v3, v25

    move-wide/from16 v9, v29

    const/4 v8, 0x0

    goto :goto_8

    .line 68
    :cond_b
    move-wide/from16 v25, v3

    move-wide/from16 v29, v9

    cmp-long v3, v11, v15

    if-ltz v3, :cond_c

    const/4 v3, 0x1

    goto :goto_a

    :cond_c
    const/4 v3, 0x0

    :goto_a
    const-string v4, "Missing dynamic symbols"

    invoke-static {v3, v4}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    .line 69
    iget-object v3, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    const-wide/16 v7, 0x18

    add-long v9, v11, v7

    invoke-static {v3, v9, v10}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu64([BJ)J

    move-result-wide v3

    iget-object v9, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    move-wide/from16 v31, v7

    add-long v7, v11, v37

    invoke-static {v9, v7, v8}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu64([BJ)J

    move-result-wide v7

    iget-object v9, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    move-wide/from16 v33, v15

    add-long v14, v11, v25

    invoke-static {v9, v14, v15}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu32([BJ)J

    move-result-wide v13

    .line 70
    cmp-long v9, v13, v29

    if-gez v9, :cond_d

    iget-object v9, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    add-long v11, v11, v17

    invoke-static {v9, v11, v12}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu64([BJ)J

    move-result-wide v11

    cmp-long v9, v11, v31

    if-nez v9, :cond_d

    rem-long v11, v7, v31

    cmp-long v9, v11, v33

    if-nez v9, :cond_d

    const/4 v9, 0x1

    goto :goto_b

    :cond_d
    const/4 v9, 0x0

    :goto_b
    const-string v11, "Bad dynamic symbols"

    invoke-static {v9, v11}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    iget-object v9, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    invoke-static {v9, v3, v4, v7, v8}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrange([BJJ)V

    .line 71
    mul-long v13, v13, v19

    add-long/2addr v13, v1

    iget-object v9, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    add-long v11, v13, v31

    invoke-static {v9, v11, v12}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu64([BJ)J

    move-result-wide v11

    iget-object v9, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    add-long v13, v13, v37

    invoke-static {v9, v13, v14}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu64([BJ)J

    move-result-wide v13

    iget-object v9, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    invoke-static {v9, v11, v12, v13, v14}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrange([BJJ)V

    .line 72
    const/4 v9, 0x0

    :goto_c
    move-wide/from16 v25, v11

    int-to-long v10, v9

    div-long v29, v7, v31

    cmp-long v12, v10, v29

    if-gez v12, :cond_10

    .line 73
    mul-long v10, v10, v31

    add-long/2addr v10, v3

    iget-object v12, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    invoke-static {v12, v10, v11}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu32([BJ)J

    move-result-wide v29

    cmp-long v12, v29, v13

    if-gez v12, :cond_e

    const/4 v12, 0x1

    goto :goto_d

    :cond_e
    const/4 v12, 0x0

    :goto_d
    const-string v15, "Bad symbol name"

    invoke-static {v12, v15}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    .line 74
    iget-object v12, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    move-wide/from16 v35, v1

    add-long v1, v25, v29

    move-wide/from16 v29, v3

    add-long v3, v25, v13

    invoke-static {v12, v1, v2, v3, v4}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smcstring([BJJ)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 75
    iget-object v2, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    const-wide/16 v3, 0x6

    add-long/2addr v3, v10

    invoke-static {v2, v3, v4}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu16([BJ)I

    move-result v2

    if-eqz v2, :cond_f

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_f

    iget-object v2, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->exports:Ljava/util/Map;

    new-instance v39, Lio/github/cherwing/mixspacepp/NativePrepare$Symbol;

    iget-object v3, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    move-wide/from16 v45, v7

    add-long v7, v10, v23

    invoke-static {v3, v7, v8}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu64([BJ)J

    move-result-wide v40

    iget-object v3, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    add-long v10, v10, v27

    invoke-static {v3, v10, v11}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu64([BJ)J

    move-result-wide v42

    move/from16 v44, v9

    invoke-direct/range {v39 .. v44}, Lio/github/cherwing/mixspacepp/NativePrepare$Symbol;-><init>(JJI)V

    move-object/from16 v3, v39

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_e

    :cond_f
    move-wide/from16 v45, v7

    move/from16 v44, v9

    .line 72
    :goto_e
    add-int/lit8 v9, v44, 0x1

    move-wide/from16 v11, v25

    move-wide/from16 v3, v29

    move-wide/from16 v1, v35

    move-wide/from16 v7, v45

    goto :goto_c

    .line 78
    :cond_10
    move-wide/from16 v35, v1

    const/4 v1, 0x0

    :goto_f
    if-ge v1, v5, :cond_16

    .line 79
    int-to-long v2, v1

    mul-long v2, v2, v19

    add-long v2, v35, v2

    iget-object v4, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    add-long v7, v2, v21

    invoke-static {v4, v7, v8}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu32([BJ)J

    move-result-wide v7

    cmp-long v4, v7, v21

    if-eqz v4, :cond_11

    goto/16 :goto_13

    .line 80
    :cond_11
    iget-object v4, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    add-long v7, v2, v31

    invoke-static {v4, v7, v8}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu64([BJ)J

    move-result-wide v7

    iget-object v4, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    add-long v11, v2, v37

    invoke-static {v4, v11, v12}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu64([BJ)J

    move-result-wide v9

    iget-object v4, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    add-long v2, v2, v17

    invoke-static {v4, v2, v3}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu64([BJ)J

    move-result-wide v2

    cmp-long v2, v2, v31

    if-nez v2, :cond_12

    rem-long v2, v9, v31

    cmp-long v2, v2, v33

    if-nez v2, :cond_12

    const/4 v2, 0x1

    goto :goto_10

    :cond_12
    const/4 v2, 0x0

    :goto_10
    const-string v3, "Bad RELA table"

    invoke-static {v2, v3}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    iget-object v2, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    invoke-static {v2, v7, v8, v9, v10}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrange([BJJ)V

    .line 81
    move-wide v2, v7

    :goto_11
    add-long v11, v7, v9

    cmp-long v4, v2, v11

    if-gez v4, :cond_15

    iget-object v4, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    add-long v11, v2, v23

    invoke-static {v4, v11, v12}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu64([BJ)J

    move-result-wide v11

    const-wide v13, 0xffffffffL

    and-long/2addr v13, v11

    const-wide/16 v25, 0x402

    cmp-long v4, v13, v25

    if-nez v4, :cond_14

    const/16 v4, 0x20

    ushr-long/2addr v11, v4

    invoke-static {v11, v12}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smoffset(J)I

    move-result v4

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v11

    if-ge v4, v11, :cond_13

    const/4 v11, 0x1

    goto :goto_12

    :cond_13
    const/4 v11, 0x0

    :goto_12
    const-string v12, "Bad relocation symbol"

    invoke-static {v11, v12}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    iget-object v11, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->imports:Ljava/util/Map;

    iget-object v12, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    invoke-static {v12, v2, v3}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu64([BJ)J

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-interface {v6, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v11, v12, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_14
    add-long v2, v2, v31

    goto :goto_11

    .line 78
    :cond_15
    :goto_13
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_f

    .line 83
    :cond_16
    return-void
.end method


# virtual methods
.method branchTarget(JZ)J
    .locals 2

    .line 107
    invoke-virtual {p0, p1, p2}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->instruction(J)I

    move-result v0

    const/high16 v1, -0x4000000

    and-int/2addr v1, v0

    if-eqz p3, :cond_0

    const/high16 p3, -0x6c000000

    goto :goto_0

    :cond_0
    const/high16 p3, 0x14000000

    :goto_0
    if-ne v1, p3, :cond_1

    const/4 p3, 0x1

    goto :goto_1

    :cond_1
    const/4 p3, 0x0

    :goto_1
    const-string v1, "Expected direct branch"

    invoke-static {p3, v1}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    shl-int/lit8 p3, v0, 0x6

    int-to-long v0, p3

    const/4 p3, 0x4

    shr-long/2addr v0, p3

    add-long/2addr p1, v0

    invoke-virtual {p0, p1, p2, p3}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->code(JI)V

    return-wide p1
.end method

.method code(JI)V
    .locals 4

    .line 87
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->executable()Lio/github/cherwing/mixspacepp/NativePrepare$Segment;

    move-result-object v0

    iget-wide v1, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;->address:J

    cmp-long v1, p1, v1

    if-ltz v1, :cond_0

    iget-wide v1, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;->address:J

    sub-long/2addr p1, v1

    iget-wide v0, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;->size:J

    int-to-long v2, p3

    sub-long/2addr v0, v2

    cmp-long p1, p1, v0

    if-gtz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const-string p2, "Code address outside executable segment"

    invoke-static {p1, p2}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    return-void
.end method

.method executable()Lio/github/cherwing/mixspacepp/NativePrepare$Segment;
    .locals 6

    .line 86
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->segments:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;

    iget v5, v2, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;->flags:I

    and-int/2addr v5, v4

    if-eqz v5, :cond_0

    if-nez v1, :cond_1

    move v3, v4

    :cond_1
    const-string v1, "Multiple executable segments are not supported"

    invoke-static {v3, v1}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    move-object v1, v2

    goto :goto_0

    :cond_2
    if-eqz v1, :cond_3

    move v3, v4

    :cond_3
    const-string v0, "No executable segment"

    invoke-static {v3, v0}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    return-object v1
.end method

.method file(JI)J
    .locals 8

    .line 84
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->segments:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;

    iget-wide v2, v1, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;->address:J

    cmp-long v2, p1, v2

    if-ltz v2, :cond_0

    if-ltz p3, :cond_0

    iget-wide v2, v1, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;->address:J

    sub-long v2, p1, v2

    iget-wide v4, v1, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;->size:J

    int-to-long v6, p3

    sub-long/2addr v4, v6

    cmp-long v2, v2, v4

    if-gtz v2, :cond_0

    iget-wide v2, v1, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;->file:J

    add-long/2addr v2, p1

    iget-wide p1, v1, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;->address:J

    sub-long/2addr v2, p1

    return-wide v2

    :cond_1
    new-instance p3, Ljava/lang/IllegalArgumentException;

    invoke-static {p1, p2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "ELF virtual address outside file: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p3
.end method

.method instruction(J)I
    .locals 2

    .line 85
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    const/4 v1, 0x4

    invoke-virtual {p0, p1, p2, v1}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->file(JI)J

    move-result-wide p1

    invoke-static {v0, p1, p2}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smword([BJ)I

    move-result p1

    return p1
.end method

.method matches(J[IZ)Z
    .locals 8

    .line 90
    const/4 v0, 0x0

    :try_start_0
    array-length v1, p3

    mul-int/lit8 v1, v1, 0x4

    invoke-virtual {p0, p1, p2, v1}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->code(JI)V

    array-length v1, p3

    mul-int/lit8 v1, v1, 0x4

    invoke-virtual {p0, p1, p2, v1}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->file(JI)J

    move-result-wide p1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 91
    move v1, v0

    :goto_0
    array-length v2, p3

    if-ge v1, v2, :cond_2

    if-eqz p4, :cond_0

    aget v2, p3, v1

    array-length v3, p3

    invoke-static {v2, v1, v3}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smmask(III)I

    move-result v2

    goto :goto_1

    :cond_0
    const/4 v2, -0x1

    :goto_1
    iget-object v3, p0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    const-wide/16 v4, 0x4

    int-to-long v6, v1

    mul-long/2addr v6, v4

    add-long/2addr v6, p1

    invoke-static {v3, v6, v7}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smword([BJ)I

    move-result v3

    and-int/2addr v3, v2

    aget v4, p3, v1

    and-int/2addr v2, v4

    if-eq v3, v2, :cond_1

    return v0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 92
    :cond_2
    const/4 p1, 0x1

    return p1

    .line 90
    :catch_0
    move-exception p1

    return v0
.end method

.method plt(Ljava/lang/String;)J
    .locals 20

    .line 109
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->executable()Lio/github/cherwing/mixspacepp/NativePrepare$Segment;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 110
    iget-wide v4, v2, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;->address:J

    :goto_0
    const-wide/16 v6, 0x10

    add-long/2addr v6, v4

    iget-wide v8, v2, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;->address:J

    iget-wide v10, v2, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;->size:J

    add-long/2addr v8, v10

    cmp-long v6, v6, v8

    if-gtz v6, :cond_2

    .line 111
    invoke-virtual {v0, v4, v5}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->instruction(J)I

    move-result v6

    const-wide/16 v7, 0x4

    add-long/2addr v7, v4

    invoke-virtual {v0, v7, v8}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->instruction(J)I

    move-result v9

    const-wide/16 v10, 0x8

    add-long v12, v4, v10

    invoke-virtual {v0, v12, v13}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->instruction(J)I

    move-result v12

    const-wide/16 v13, 0xc

    add-long/2addr v13, v4

    invoke-virtual {v0, v13, v14}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->instruction(J)I

    move-result v13

    .line 112
    const v14, -0x60ffffe1

    and-int/2addr v14, v6

    const v15, -0x6ffffff0

    if-ne v14, v15, :cond_1

    const v14, -0x3ffc01

    and-int v15, v9, v14

    move-wide/from16 v16, v10

    const v10, -0x6bffdef

    if-ne v15, v10, :cond_1

    and-int v10, v12, v14

    const v11, -0x6efffdf0

    if-ne v10, v11, :cond_1

    const v10, -0x29e0fde0

    if-eq v13, v10, :cond_0

    goto :goto_1

    .line 113
    :cond_0
    ushr-int/lit8 v10, v6, 0x1d

    and-int/lit8 v10, v10, 0x3

    int-to-long v10, v10

    ushr-int/lit8 v6, v6, 0x5

    int-to-long v13, v6

    const-wide/32 v18, 0x7ffff

    and-long v13, v13, v18

    const/4 v6, 0x2

    shl-long/2addr v13, v6

    or-long/2addr v10, v13

    const/16 v6, 0x2b

    shl-long/2addr v10, v6

    const/16 v6, 0x1f

    shr-long/2addr v10, v6

    .line 114
    const-wide/16 v13, -0x1000

    and-long/2addr v13, v4

    add-long/2addr v13, v10

    ushr-int/lit8 v6, v9, 0xa

    and-int/lit16 v6, v6, 0xfff

    int-to-long v9, v6

    mul-long v9, v9, v16

    add-long/2addr v13, v9

    .line 115
    iget-object v9, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->imports:Ljava/util/Map;

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    ushr-int/lit8 v9, v12, 0xa

    and-int/lit16 v9, v9, 0xfff

    mul-int/lit8 v6, v6, 0x8

    if-ne v9, v6, :cond_1

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 110
    :cond_1
    :goto_1
    move-wide v4, v7

    goto/16 :goto_0

    .line 117
    :cond_2
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v2

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v2, v5, :cond_3

    goto :goto_2

    :cond_3
    move v5, v4

    :goto_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "PLT relocation mismatch: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    return-wide v1
.end method

.method renamed(Ljava/lang/String;Ljava/lang/String;)[B
    .locals 23

    .line 120
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-wide v2, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->dynamic:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    const-wide/16 v6, 0x10

    const/4 v8, 0x0

    if-lez v2, :cond_0

    iget-wide v9, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->dynamicSize:J

    rem-long/2addr v9, v6

    cmp-long v2, v9, v4

    if-nez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    move v2, v8

    :goto_0
    const-string v9, "Missing dynamic table"

    invoke-static {v2, v9}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    .line 121
    iget-wide v9, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->dynamic:J

    const-wide/16 v11, -0x1

    move-wide v13, v11

    move-wide v15, v13

    :goto_1
    move-wide/from16 v17, v4

    const/4 v2, 0x1

    iget-wide v3, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->dynamic:J

    move v5, v2

    move-wide/from16 v19, v3

    iget-wide v2, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->dynamicSize:J

    add-long v3, v19, v2

    cmp-long v2, v9, v3

    if-gez v2, :cond_5

    iget-object v2, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    invoke-static {v2, v9, v10}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu64([BJ)J

    move-result-wide v2

    iget-object v4, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    const-wide/16 v19, 0x8

    move-wide/from16 v21, v6

    move v7, v5

    add-long v5, v9, v19

    invoke-static {v4, v5, v6}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smu64([BJ)J

    move-result-wide v4

    cmp-long v6, v2, v17

    if-nez v6, :cond_1

    goto :goto_2

    :cond_1
    const-wide/16 v19, 0x5

    cmp-long v6, v2, v19

    if-nez v6, :cond_2

    move-wide v11, v4

    :cond_2
    const-wide/16 v19, 0xa

    cmp-long v6, v2, v19

    if-nez v6, :cond_3

    move-wide v13, v4

    :cond_3
    const-wide/16 v19, 0xe

    cmp-long v2, v2, v19

    if-nez v2, :cond_4

    move-wide v15, v4

    :cond_4
    add-long v9, v9, v21

    move-wide/from16 v4, v17

    move-wide/from16 v6, v21

    goto :goto_1

    :cond_5
    move v7, v5

    .line 122
    :goto_2
    cmp-long v2, v11, v17

    if-ltz v2, :cond_6

    cmp-long v2, v13, v17

    if-lez v2, :cond_6

    cmp-long v2, v15, v17

    if-ltz v2, :cond_6

    cmp-long v2, v15, v13

    if-gez v2, :cond_6

    move v2, v7

    goto :goto_3

    :cond_6
    move v2, v8

    :goto_3
    const-string v3, "Missing ELF SONAME"

    invoke-static {v2, v3}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    invoke-static {v13, v14}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smoffset(J)I

    move-result v2

    invoke-virtual {v0, v11, v12, v2}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->file(JI)J

    move-result-wide v2

    add-long/2addr v2, v15

    .line 123
    iget-object v4, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    add-long/2addr v13, v2

    sub-long/2addr v13, v15

    invoke-static {v4, v2, v3, v13, v14}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smcstring([BJJ)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unexpected SONAME (possibly a mounted wrapper): "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    .line 124
    sget-object v4, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    move-object/from16 v5, p2

    invoke-virtual {v5, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    array-length v5, v4

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    if-gt v5, v6, :cond_7

    move v5, v7

    goto :goto_4

    :cond_7
    move v5, v8

    :goto_4
    const-string v6, "SONAME too long"

    invoke-static {v5, v6}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    .line 125
    iget-object v5, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    invoke-virtual {v5}, [B->clone()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-static {v2, v3}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smoffset(J)I

    move-result v6

    invoke-static {v2, v3}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smoffset(J)I

    move-result v9

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v9, v1

    add-int/2addr v9, v7

    invoke-static {v5, v6, v9, v8}, Ljava/util/Arrays;->fill([BIIB)V

    invoke-static {v2, v3}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smoffset(J)I

    move-result v1

    array-length v2, v4

    invoke-static {v4, v8, v5, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v5
.end method

.method symbol(Ljava/lang/String;)Lio/github/cherwing/mixspacepp/NativePrepare$Symbol;
    .locals 5

    .line 88
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->exports:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/github/cherwing/mixspacepp/NativePrepare$Symbol;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Missing export: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    iget-wide v1, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Symbol;->address:J

    iget-wide v3, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Symbol;->size:J

    invoke-static {v3, v4}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smoffset(J)I

    move-result p1

    invoke-virtual {p0, v1, v2, p1}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->code(JI)V

    return-object v0
.end method

.method varargs unique(Ljava/lang/String;[[I)J
    .locals 17

    .line 95
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-virtual {v0}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->executable()Lio/github/cherwing/mixspacepp/NativePrepare$Segment;

    move-result-object v3

    .line 96
    array-length v4, v1

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    const/4 v7, 0x1

    if-ge v6, v4, :cond_3

    aget-object v8, v1, v6

    .line 99
    iget-wide v9, v3, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;->address:J

    :goto_1
    iget-wide v11, v3, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;->address:J

    iget-wide v13, v3, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;->size:J

    add-long/2addr v11, v13

    array-length v13, v8

    int-to-long v13, v13

    const-wide/16 v15, 0x4

    mul-long/2addr v13, v15

    sub-long/2addr v11, v13

    cmp-long v11, v9, v11

    if-gtz v11, :cond_2

    .line 100
    iget-wide v11, v3, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;->file:J

    add-long/2addr v11, v9

    iget-wide v13, v3, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;->address:J

    sub-long/2addr v11, v13

    .line 101
    iget-object v13, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    invoke-static {v13, v11, v12}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smword([BJ)I

    move-result v13

    aget v14, v8, v5

    if-ne v13, v14, :cond_1

    iget-object v13, v0, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->data:[B

    add-long/2addr v11, v15

    invoke-static {v13, v11, v12}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smword([BJ)I

    move-result v11

    aget v12, v8, v7

    if-eq v11, v12, :cond_0

    goto :goto_2

    .line 102
    :cond_0
    invoke-virtual {v0, v9, v10, v8, v7}, Lio/github/cherwing/mixspacepp/NativePrepare$Elf;->matches(J[IZ)Z

    move-result v11

    if-eqz v11, :cond_1

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-interface {v2, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 99
    :cond_1
    :goto_2
    add-long/2addr v9, v15

    goto :goto_1

    .line 96
    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 105
    :cond_3
    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v1

    if-ne v1, v7, :cond_4

    move v5, v7

    :cond_4
    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v4, p1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ": expected one complete match, found "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Lio/github/cherwing/mixspacepp/NativePrepare;->-$$Nest$smrequire(ZLjava/lang/String;)V

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    return-wide v1
.end method
