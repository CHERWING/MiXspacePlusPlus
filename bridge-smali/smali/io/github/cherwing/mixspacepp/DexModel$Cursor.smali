.class final Lio/github/cherwing/mixspacepp/DexModel$Cursor;
.super Ljava/lang/Object;
.source "DexModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cherwing/mixspacepp/DexModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Cursor"
.end annotation


# instance fields
.field final b:[B

.field p:I


# direct methods
.method constructor <init>([BI)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->b:[B

    iput p2, p0, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->p:I

    return-void
.end method


# virtual methods
.method leb()I
    .locals 9

    .line 20
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_0
    const/4 v3, 0x5

    const-string v4, "Invalid ULEB128"

    if-ge v1, v3, :cond_4

    iget-object v3, p0, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->b:[B

    iget v5, p0, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->p:I

    int-to-long v5, v5

    const-wide/16 v7, 0x1

    invoke-static {v3, v5, v6, v7, v8}, Lio/github/cherwing/mixspacepp/DexModel;->range([BJJ)V

    iget-object v3, p0, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->b:[B

    iget v5, p0, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->p:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->p:I

    aget-byte v3, v3, v5

    and-int/lit16 v3, v3, 0xff

    const/4 v5, 0x4

    const/4 v6, 0x1

    if-ne v1, v5, :cond_1

    and-int/lit16 v5, v3, 0xf0

    if-nez v5, :cond_0

    goto :goto_1

    :cond_0
    move v5, v0

    goto :goto_2

    :cond_1
    :goto_1
    move v5, v6

    :goto_2
    invoke-static {v5, v4}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    and-int/lit8 v4, v3, 0x7f

    mul-int/lit8 v5, v1, 0x7

    shl-int/2addr v4, v5

    or-int/2addr v2, v4

    and-int/lit16 v3, v3, 0x80

    if-nez v3, :cond_3

    if-ltz v2, :cond_2

    move v0, v6

    :cond_2
    const-string v1, "Oversized ULEB128"

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    return v2

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method sleb()I
    .locals 8

    .line 21
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :cond_0
    iget-object v3, p0, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->b:[B

    iget v4, p0, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->p:I

    int-to-long v4, v4

    const-wide/16 v6, 0x1

    invoke-static {v3, v4, v5, v6, v7}, Lio/github/cherwing/mixspacepp/DexModel;->range([BJJ)V

    iget-object v3, p0, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->b:[B

    iget v4, p0, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->p:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lio/github/cherwing/mixspacepp/DexModel$Cursor;->p:I

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    and-int/lit8 v4, v3, 0x7f

    shl-int/2addr v4, v2

    or-int/2addr v1, v4

    add-int/lit8 v2, v2, 0x7

    const/16 v4, 0x23

    if-gt v2, v4, :cond_1

    const/4 v4, 0x1

    goto :goto_0

    :cond_1
    move v4, v0

    :goto_0
    const-string v5, "Invalid SLEB128"

    invoke-static {v4, v5}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    and-int/lit16 v4, v3, 0x80

    if-nez v4, :cond_0

    const/16 v0, 0x20

    if-ge v2, v0, :cond_2

    and-int/lit8 v0, v3, 0x40

    if-eqz v0, :cond_2

    const/4 v0, -0x1

    shl-int/2addr v0, v2

    or-int/2addr v1, v0

    :cond_2
    return v1
.end method
