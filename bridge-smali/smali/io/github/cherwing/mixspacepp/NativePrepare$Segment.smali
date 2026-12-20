.class final Lio/github/cherwing/mixspacepp/NativePrepare$Segment;
.super Ljava/lang/Object;
.source "NativePrepare.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cherwing/mixspacepp/NativePrepare;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Segment"
.end annotation


# instance fields
.field address:J

.field file:J

.field flags:I

.field size:J


# direct methods
.method constructor <init>(JJJI)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;->file:J

    iput-wide p3, p0, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;->address:J

    iput-wide p5, p0, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;->size:J

    iput p7, p0, Lio/github/cherwing/mixspacepp/NativePrepare$Segment;->flags:I

    return-void
.end method
