.class final Lio/github/cherwing/mixspacepp/ReturnRouteTokens;
.super Ljava/lang/Object;
.source "ReturnRouteTokens.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/cherwing/mixspacepp/ReturnRouteTokens$Route;
    }
.end annotation


# static fields
.field private static final TTL:J = 0x1d4c0L


# instance fields
.field private final routes:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lio/github/cherwing/mixspacepp/ReturnRouteTokens$Route;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/ReturnRouteTokens;->routes:Ljava/util/LinkedHashMap;

    return-void
.end method

.method static synthetic lambda$prune$0(JLio/github/cherwing/mixspacepp/ReturnRouteTokens$Route;)Z
    .locals 2

    .line 24
    iget-wide v0, p2, Lio/github/cherwing/mixspacepp/ReturnRouteTokens$Route;->time:J

    cmp-long v0, p0, v0

    if-ltz v0, :cond_1

    iget-wide v0, p2, Lio/github/cherwing/mixspacepp/ReturnRouteTokens$Route;->time:J

    sub-long/2addr p0, v0

    const-wide/32 v0, 0x1d4c0

    cmp-long p0, p0, v0

    if-ltz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private prune(J)V
    .locals 2

    .line 24
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ReturnRouteTokens;->routes:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    new-instance v1, Lio/github/cherwing/mixspacepp/ReturnRouteTokens$0;

    invoke-direct {v1, p1, p2}, Lio/github/cherwing/mixspacepp/ReturnRouteTokens$0;-><init>(J)V

    invoke-interface {v0, v1}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    return-void
.end method


# virtual methods
.method declared-synchronized issue(Ljava/lang/String;ILjava/lang/String;IJ)Ljava/lang/String;
    .locals 9

    monitor-enter p0

    .line 16
    :try_start_0
    invoke-direct {p0, p5, p6}, Lio/github/cherwing/mixspacepp/ReturnRouteTokens;->prune(J)V

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ReturnRouteTokens;->routes:Ljava/util/LinkedHashMap;

    new-instance v2, Lio/github/cherwing/mixspacepp/ReturnRouteTokens$Route;

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    move v6, p4

    move-wide v7, p5

    invoke-direct/range {v2 .. v8}, Lio/github/cherwing/mixspacepp/ReturnRouteTokens$Route;-><init>(Ljava/lang/String;ILjava/lang/String;IJ)V

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    :goto_0
    iget-object p1, p0, Lio/github/cherwing/mixspacepp/ReturnRouteTokens;->routes:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->size()I

    move-result p1

    const/16 p2, 0x100

    if-le p1, p2, :cond_0

    iget-object p1, p0, Lio/github/cherwing/mixspacepp/ReturnRouteTokens;->routes:Ljava/util/LinkedHashMap;

    iget-object p2, p0, Lio/github/cherwing/mixspacepp/ReturnRouteTokens;->routes:Ljava/util/LinkedHashMap;

    invoke-virtual {p2}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    monitor-exit p0

    return-object v0

    .line 15
    :catchall_0
    move-exception v0

    move-object p1, v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method declared-synchronized lookup(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;J)I
    .locals 0

    monitor-enter p0

    .line 20
    :try_start_0
    invoke-direct {p0, p5, p6}, Lio/github/cherwing/mixspacepp/ReturnRouteTokens;->prune(J)V

    iget-object p5, p0, Lio/github/cherwing/mixspacepp/ReturnRouteTokens;->routes:Ljava/util/LinkedHashMap;

    invoke-virtual {p5, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/github/cherwing/mixspacepp/ReturnRouteTokens$Route;

    .line 21
    if-eqz p1, :cond_0

    iget p5, p1, Lio/github/cherwing/mixspacepp/ReturnRouteTokens$Route;->callerUser:I

    if-ne p5, p3, :cond_0

    iget-object p3, p1, Lio/github/cherwing/mixspacepp/ReturnRouteTokens$Route;->caller:Ljava/lang/String;

    invoke-static {p3, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p2, p1, Lio/github/cherwing/mixspacepp/ReturnRouteTokens$Route;->target:Ljava/lang/String;

    invoke-static {p2, p4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 22
    iget p1, p1, Lio/github/cherwing/mixspacepp/ReturnRouteTokens$Route;->targetUser:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    const/16 p1, -0x2710

    .line 21
    :goto_0
    monitor-exit p0

    return p1

    .line 19
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
