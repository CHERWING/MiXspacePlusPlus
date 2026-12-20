.class final Lio/github/cherwing/mixspacepp/ReturnRouteTokens$Route;
.super Ljava/lang/Object;
.source "ReturnRouteTokens.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cherwing/mixspacepp/ReturnRouteTokens;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Route"
.end annotation


# instance fields
.field final caller:Ljava/lang/String;

.field final callerUser:I

.field final target:Ljava/lang/String;

.field final targetUser:I

.field final time:J


# direct methods
.method constructor <init>(Ljava/lang/String;ILjava/lang/String;IJ)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lio/github/cherwing/mixspacepp/ReturnRouteTokens$Route;->caller:Ljava/lang/String;

    iput p2, p0, Lio/github/cherwing/mixspacepp/ReturnRouteTokens$Route;->callerUser:I

    iput-object p3, p0, Lio/github/cherwing/mixspacepp/ReturnRouteTokens$Route;->target:Ljava/lang/String;

    iput p4, p0, Lio/github/cherwing/mixspacepp/ReturnRouteTokens$Route;->targetUser:I

    iput-wide p5, p0, Lio/github/cherwing/mixspacepp/ReturnRouteTokens$Route;->time:J

    .line 12
    return-void
.end method
