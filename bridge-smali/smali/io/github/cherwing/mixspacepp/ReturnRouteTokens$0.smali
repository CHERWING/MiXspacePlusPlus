.class public final synthetic Lio/github/cherwing/mixspacepp/ReturnRouteTokens$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lio/github/cherwing/mixspacepp/ReturnRouteTokens;"
    method = "lambda$prune$0"
    proto = "(JLio/github/cherwing/mixspacepp/ReturnRouteTokens$Route;)Z"
.end annotation


# instance fields
.field public final synthetic f$0:J


# direct methods
.method public synthetic constructor <init>(J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lio/github/cherwing/mixspacepp/ReturnRouteTokens$0;->f$0:J

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 2

    .line 0
    iget-wide v0, p0, Lio/github/cherwing/mixspacepp/ReturnRouteTokens$0;->f$0:J

    check-cast p1, Lio/github/cherwing/mixspacepp/ReturnRouteTokens$Route;

    invoke-static {v0, v1, p1}, Lio/github/cherwing/mixspacepp/ReturnRouteTokens;->lambda$prune$0(JLio/github/cherwing/mixspacepp/ReturnRouteTokens$Route;)Z

    move-result p1

    return p1
.end method
