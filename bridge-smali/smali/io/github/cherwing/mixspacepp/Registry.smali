.class final Lio/github/cherwing/mixspacepp/Registry;
.super Ljava/lang/Object;
.source "Registry.java"


# static fields
.field static final DIR:Ljava/io/File;

.field static final PACKAGE:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 8
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/system/miapp_xspace"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    const-string v2, "/data/system/miapp_instances"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/Registry;->directory(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    sput-object v0, Lio/github/cherwing/mixspacepp/Registry;->DIR:Ljava/io/File;

    .line 10
    const-string v0, "[a-zA-Z][a-zA-Z0-9_]*(?:\\.[a-zA-Z][a-zA-Z0-9_]*)+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lio/github/cherwing/mixspacepp/Registry;->PACKAGE:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static directory(Ljava/io/File;Ljava/io/File;)Ljava/io/File;
    .locals 1

    .line 9
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_0

    move-object p0, p1

    :cond_0
    return-object p0
.end method
