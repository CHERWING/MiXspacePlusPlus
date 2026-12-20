.class final Lio/github/cherwing/mixspacepp/LauncherCleanup$Row;
.super Ljava/lang/Object;
.source "LauncherCleanup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cherwing/mixspacepp/LauncherCleanup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Row"
.end annotation


# instance fields
.field final id:J

.field final intent:Ljava/lang/String;

.field final serial:J

.field final user:I


# direct methods
.method constructor <init>(JJILjava/lang/String;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lio/github/cherwing/mixspacepp/LauncherCleanup$Row;->id:J

    iput-wide p3, p0, Lio/github/cherwing/mixspacepp/LauncherCleanup$Row;->serial:J

    iput p5, p0, Lio/github/cherwing/mixspacepp/LauncherCleanup$Row;->user:I

    iput-object p6, p0, Lio/github/cherwing/mixspacepp/LauncherCleanup$Row;->intent:Ljava/lang/String;

    return-void
.end method
