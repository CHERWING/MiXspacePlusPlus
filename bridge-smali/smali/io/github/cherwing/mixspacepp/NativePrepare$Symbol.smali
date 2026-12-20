.class final Lio/github/cherwing/mixspacepp/NativePrepare$Symbol;
.super Ljava/lang/Object;
.source "NativePrepare.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cherwing/mixspacepp/NativePrepare;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Symbol"
.end annotation


# instance fields
.field address:J

.field index:I

.field size:J


# direct methods
.method constructor <init>(JJI)V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lio/github/cherwing/mixspacepp/NativePrepare$Symbol;->address:J

    iput-wide p3, p0, Lio/github/cherwing/mixspacepp/NativePrepare$Symbol;->size:J

    iput p5, p0, Lio/github/cherwing/mixspacepp/NativePrepare$Symbol;->index:I

    return-void
.end method
