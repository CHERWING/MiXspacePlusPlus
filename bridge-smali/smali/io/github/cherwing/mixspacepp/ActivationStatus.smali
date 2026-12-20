.class final Lio/github/cherwing/mixspacepp/ActivationStatus;
.super Ljava/lang/Object;
.source "ActivationStatus.java"


# instance fields
.field detail:Ljava/lang/String;

.field framework:Ljava/lang/String;

.field healthy:Z

.field problem:Z

.field title:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    const-string v0, "\u672a\u8fde\u63a5 LSPosed"

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/ActivationStatus;->title:Ljava/lang/String;

    .line 8
    const-string v0, "\u8bf7\u5728 LSPosed \u4e2d\u542f\u7528\u6a21\u5757\u3002"

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/ActivationStatus;->detail:Ljava/lang/String;

    .line 9
    const-string v0, "\u6846\u67b6\uff1a\u672a\u8fde\u63a5"

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/ActivationStatus;->framework:Ljava/lang/String;

    return-void
.end method

.method static evaluate(Z)Lio/github/cherwing/mixspacepp/ActivationStatus;
    .locals 2

    .line 13
    new-instance v0, Lio/github/cherwing/mixspacepp/ActivationStatus;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/ActivationStatus;-><init>()V

    .line 14
    iput-boolean p0, v0, Lio/github/cherwing/mixspacepp/ActivationStatus;->healthy:Z

    xor-int/lit8 v1, p0, 0x1

    iput-boolean v1, v0, Lio/github/cherwing/mixspacepp/ActivationStatus;->problem:Z

    .line 15
    if-eqz p0, :cond_0

    const-string p0, "\u2713 \u6b63\u5e38\u8fd0\u884c\u4e2d"

    iput-object p0, v0, Lio/github/cherwing/mixspacepp/ActivationStatus;->title:Ljava/lang/String;

    const-string p0, ""

    iput-object p0, v0, Lio/github/cherwing/mixspacepp/ActivationStatus;->detail:Ljava/lang/String;

    const-string p0, "\u6846\u67b6\uff1a\u5df2\u8fde\u63a5"

    iput-object p0, v0, Lio/github/cherwing/mixspacepp/ActivationStatus;->framework:Ljava/lang/String;

    .line 16
    :cond_0
    return-object v0
.end method

.method static read()Lio/github/cherwing/mixspacepp/ActivationStatus;
    .locals 11

    .line 19
    sget-object v0, Lio/github/cherwing/mixspacepp/ModuleApplication;->services:Ljava/util/Set;

    const/4 v1, 0x0

    new-array v2, v1, [Lio/github/libxposed/service/XposedService;

    invoke-interface {v0, v2}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/github/libxposed/service/XposedService;

    .line 20
    array-length v2, v0

    if-lez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    invoke-static {v2}, Lio/github/cherwing/mixspacepp/ActivationStatus;->evaluate(Z)Lio/github/cherwing/mixspacepp/ActivationStatus;

    move-result-object v2

    .line 21
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 22
    array-length v4, v0

    :goto_1
    if-ge v1, v4, :cond_2

    aget-object v5, v0, v1

    .line 23
    :try_start_0
    invoke-virtual {v5}, Lio/github/libxposed/service/XposedService;->getFrameworkName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5}, Lio/github/libxposed/service/XposedService;->getFrameworkVersion()Ljava/lang/String;

    move-result-object v7

    .line 24
    invoke-virtual {v5}, Lio/github/libxposed/service/XposedService;->getFrameworkVersionCode()J

    move-result-wide v8

    invoke-virtual {v5}, Lio/github/libxposed/service/XposedService;->getApiVersion()I

    move-result v5

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v10, " "

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " ("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "), API "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 25
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_1

    const/16 v6, 0xa

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 26
    :cond_1
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 27
    :catch_0
    move-exception v5

    :goto_2
    nop

    .line 22
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 28
    :cond_2
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6846\u67b6\uff1a"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lio/github/cherwing/mixspacepp/ActivationStatus;->framework:Ljava/lang/String;

    .line 29
    :cond_3
    return-object v2
.end method
