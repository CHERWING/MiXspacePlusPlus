.class final Lio/github/cherwing/mixspacepp/LauncherCleanupPolicy;
.super Ljava/lang/Object;
.source "LauncherCleanupPolicy.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static stale(IJLjava/lang/Long;ZZ)Z
    .locals 2

    .line 6
    const/16 v0, 0x384

    const/4 v1, 0x0

    if-lt p0, v0, :cond_5

    const/16 v0, 0x3e7

    if-le p0, v0, :cond_0

    goto :goto_0

    .line 7
    :cond_0
    const/4 p0, 0x1

    if-nez p3, :cond_1

    return p0

    .line 8
    :cond_1
    if-nez p4, :cond_2

    return v1

    .line 9
    :cond_2
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide p3

    cmp-long p1, p1, p3

    if-nez p1, :cond_3

    if-nez p5, :cond_4

    :cond_3
    move v1, p0

    :cond_4
    return v1

    .line 6
    :cond_5
    :goto_0
    return v1
.end method
