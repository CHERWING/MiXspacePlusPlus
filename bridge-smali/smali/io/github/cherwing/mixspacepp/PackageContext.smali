.class final Lio/github/cherwing/mixspacepp/PackageContext;
.super Ljava/lang/Object;
.source "PackageContext.java"


# instance fields
.field final appInfo:Landroid/content/pm/ApplicationInfo;

.field final classLoader:Ljava/lang/ClassLoader;

.field final packageName:Ljava/lang/String;

.field final processName:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;Landroid/content/pm/ApplicationInfo;)V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput-object p1, p0, Lio/github/cherwing/mixspacepp/PackageContext;->packageName:Ljava/lang/String;

    iput-object p2, p0, Lio/github/cherwing/mixspacepp/PackageContext;->processName:Ljava/lang/String;

    iput-object p3, p0, Lio/github/cherwing/mixspacepp/PackageContext;->classLoader:Ljava/lang/ClassLoader;

    iput-object p4, p0, Lio/github/cherwing/mixspacepp/PackageContext;->appInfo:Landroid/content/pm/ApplicationInfo;

    .line 11
    return-void
.end method
