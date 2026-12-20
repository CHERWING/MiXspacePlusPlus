.class final Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;
.super Ljava/lang/Object;
.source "ManagementHooks.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cherwing/mixspacepp/ManagementHooks;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Bindings"
.end annotation


# instance fields
.field final members:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/AccessibleObject;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$-_NgF67oghRnsvxOfSHcRTBM5qw(Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;Ljava/lang/ClassLoader;Ljava/util/Properties;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;->lambda$new$0(Ljava/lang/ClassLoader;Ljava/util/Properties;)V

    return-void
.end method

.method constructor <init>(Landroid/content/pm/ApplicationInfo;Ljava/lang/ClassLoader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 20
    invoke-static {p1}, Lio/github/cherwing/mixspacepp/JavaBindings;->apks(Landroid/content/pm/ApplicationInfo;)Ljava/util/List;

    move-result-object v0

    const-string v1, "management"

    invoke-static {p1, v1}, Lio/github/cherwing/mixspacepp/JavaBindings;->cache(Landroid/content/pm/ApplicationInfo;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-direct {p0, v0, p1, p2}, Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;-><init>(Ljava/util/List;Ljava/io/File;Ljava/lang/ClassLoader;)V

    .line 21
    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/ClassLoader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 17
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2}, Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;-><init>(Ljava/util/List;Ljava/io/File;Ljava/lang/ClassLoader;)V

    .line 18
    return-void
.end method

.method constructor <init>(Ljava/util/List;Ljava/io/File;Ljava/lang/ClassLoader;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;",
            "Ljava/io/File;",
            "Ljava/lang/ClassLoader;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;->members:Ljava/util/Map;

    .line 23
    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V

    .line 24
    const-class v1, Lio/github/cherwing/mixspacepp/ManagementHooks;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x25

    if-ge v3, v2, :os4_mgmt_patterns

    const-string v2, "assets/management-patterns.properties"

    goto :mgmt_patterns_chosen

    :os4_mgmt_patterns
    const-string v2, "assets/management-patterns-os4.properties"

    :mgmt_patterns_chosen

    invoke-virtual {v1, v2}, Ljava/lang/ClassLoader;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 25
    if-eqz v1, :cond_1

    :try_start_0
    invoke-virtual {v0, v1}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 26
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 27
    :cond_0
    invoke-static {}, Lio/github/cherwing/mixspacepp/JavaBindings;->runtime()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings$0;

    invoke-direct {v2, p0, p3}, Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings$0;-><init>(Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;Ljava/lang/ClassLoader;)V

    invoke-static {p1, v0, p2, v1, v2}, Lio/github/cherwing/mixspacepp/BindingCache;->resolve(Ljava/util/List;Ljava/util/Properties;Ljava/io/File;Ljava/lang/String;Lio/github/cherwing/mixspacepp/BindingCache$Validator;)Ljava/util/Properties;

    .line 30
    return-void

    .line 24
    :catchall_0
    move-exception p1

    goto :goto_0

    .line 25
    :cond_1
    :try_start_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Missing management patterns"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 24
    :goto_0
    if-eqz v1, :cond_2

    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p1
.end method

.method private synthetic lambda$new$0(Ljava/lang/ClassLoader;Ljava/util/Properties;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 28
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;->members:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    invoke-virtual {p2}, Ljava/util/Properties;->stringPropertyNames()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;->members:Ljava/util/Map;

    invoke-virtual {p2, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p1}, Lio/github/cherwing/mixspacepp/JavaBindings;->resolve(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/reflect/AccessibleObject;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 29
    :cond_0
    return-void
.end method


# virtual methods
.method get(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 32
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;->members:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/reflect/Field;

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method method(Ljava/lang/String;)Ljava/lang/reflect/Method;
    .locals 1

    .line 31
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;->members:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/reflect/Method;

    return-object p1
.end method
