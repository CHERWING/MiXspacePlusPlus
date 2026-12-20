.class final Lio/github/cherwing/mixspacepp/DexModel$Archive;
.super Ljava/lang/Object;
.source "DexModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cherwing/mixspacepp/DexModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Archive"
.end annotation


# instance fields
.field final classes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lio/github/cherwing/mixspacepp/DexModel$Cls;",
            ">;"
        }
    .end annotation
.end field

.field final fields:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lio/github/cherwing/mixspacepp/DexModel$Field;",
            ">;"
        }
    .end annotation
.end field

.field final file:Ljava/io/File;

.field final methods:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lio/github/cherwing/mixspacepp/DexModel$Method;",
            ">;"
        }
    .end annotation
.end field

.field final resources:Lio/github/cherwing/mixspacepp/ResourceTable;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/DexModel$Archive;->classes:Ljava/util/Map;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/DexModel$Archive;->methods:Ljava/util/Map;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/DexModel$Archive;->fields:Ljava/util/Map;

    .line 75
    new-instance v0, Lio/github/cherwing/mixspacepp/ResourceTable;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/ResourceTable;-><init>()V

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/DexModel$Archive;->resources:Lio/github/cherwing/mixspacepp/ResourceTable;

    const/4 v0, 0x0

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/DexModel$Archive;->file:Ljava/io/File;

    return-void
.end method

.method constructor <init>(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 76
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/github/cherwing/mixspacepp/DexModel$Archive;-><init>(Ljava/util/List;)V

    return-void
.end method

.method constructor <init>(Ljava/util/List;)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/DexModel$Archive;->classes:Ljava/util/Map;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/DexModel$Archive;->methods:Ljava/util/Map;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/DexModel$Archive;->fields:Ljava/util/Map;

    .line 78
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    const-string v2, "Missing APK inputs"

    invoke-static {v0, v2}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    iput-object v2, p0, Lio/github/cherwing/mixspacepp/DexModel$Archive;->file:Ljava/io/File;

    new-instance v2, Lio/github/cherwing/mixspacepp/ResourceTable;

    invoke-direct {v2}, Lio/github/cherwing/mixspacepp/ResourceTable;-><init>()V

    .line 79
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move v3, v0

    move v4, v3

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_10

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/io/File;

    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 80
    new-instance v7, Ljava/util/zip/ZipFile;

    invoke-direct {v7, v5}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    :try_start_0
    invoke-virtual {v7}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v8

    if-eqz v8, :cond_f

    .line 81
    invoke-interface {v5}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/zip/ZipEntry;

    invoke-virtual {v8}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v9

    const-string v10, "classes(?:[2-9]|[1-9][0-9]+)?\\.dex"

    invoke-virtual {v9, v10}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const-string v10, "resources.arsc"

    if-nez v9, :cond_0

    :try_start_1
    invoke-virtual {v8}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_0

    goto :goto_1

    .line 82
    :cond_0
    invoke-virtual {v8}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v9

    const-string v11, "Duplicate DEX/resource entry"

    invoke-static {v9, v11}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    invoke-virtual {v7, v8}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/high16 v11, 0x4000000

    :try_start_2
    invoke-static {v9, v11}, Lio/github/cherwing/mixspacepp/DexModel;->bytes(Ljava/io/InputStream;I)[B

    move-result-object v11
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v9, :cond_1

    :try_start_3
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V

    :cond_1
    array-length v9, v11

    add-int/2addr v4, v9

    const/high16 v9, 0x10000000

    if-ge v4, v9, :cond_2

    move v9, v1

    goto :goto_2

    :cond_2
    move v9, v0

    :goto_2
    const-string v12, "Archive DEX budget exceeded"

    invoke-static {v9, v12}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    .line 83
    invoke-virtual {v8}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_9

    .line 84
    new-instance v8, Lio/github/cherwing/mixspacepp/ResourceTable;

    invoke-direct {v8, v11}, Lio/github/cherwing/mixspacepp/ResourceTable;-><init>([B)V

    .line 85
    iget-object v9, v8, Lio/github/cherwing/mixspacepp/ResourceTable;->names:Ljava/util/Map;

    invoke-interface {v9}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_3
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_5

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map$Entry;

    .line 86
    iget-object v11, v2, Lio/github/cherwing/mixspacepp/ResourceTable;->names:Ljava/util/Map;

    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-interface {v11, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    if-eqz v11, :cond_4

    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    goto :goto_4

    :cond_3
    move v10, v0

    goto :goto_5

    :cond_4
    :goto_4
    move v10, v1

    :goto_5
    const-string v11, "Conflicting split resource ID"

    invoke-static {v10, v11}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    .line 87
    goto :goto_3

    .line 88
    :cond_5
    iget-object v8, v8, Lio/github/cherwing/mixspacepp/ResourceTable;->ids:Ljava/util/Map;

    invoke-interface {v8}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_6
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_8

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    .line 89
    iget-object v10, v2, Lio/github/cherwing/mixspacepp/ResourceTable;->ids:Ljava/util/Map;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-interface {v10, v11, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    if-eqz v10, :cond_7

    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6

    goto :goto_7

    :cond_6
    move v9, v0

    goto :goto_8

    :cond_7
    :goto_7
    move v9, v1

    :goto_8
    const-string v10, "Conflicting split resource name"

    invoke-static {v9, v10}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    .line 90
    goto :goto_6

    :cond_8
    goto/16 :goto_1

    .line 91
    :cond_9
    add-int/lit8 v3, v3, 0x1

    .line 92
    new-instance v8, Lio/github/cherwing/mixspacepp/DexModel$Dex;

    invoke-direct {v8, v11}, Lio/github/cherwing/mixspacepp/DexModel$Dex;-><init>([B)V

    iget-object v8, v8, Lio/github/cherwing/mixspacepp/DexModel$Dex;->classes:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_a
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_d

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lio/github/cherwing/mixspacepp/DexModel$Cls;

    iget-object v10, p0, Lio/github/cherwing/mixspacepp/DexModel$Archive;->classes:Ljava/util/Map;

    iget-object v11, v9, Lio/github/cherwing/mixspacepp/DexModel$Cls;->name:Ljava/lang/String;

    invoke-interface {v10, v11, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-nez v10, :cond_b

    move v10, v1

    goto :goto_9

    :cond_b
    move v10, v0

    :goto_9
    iget-object v11, v9, Lio/github/cherwing/mixspacepp/DexModel$Cls;->name:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Duplicate DEX class: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    iget-object v10, v9, Lio/github/cherwing/mixspacepp/DexModel$Cls;->methods:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_a
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_c

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lio/github/cherwing/mixspacepp/DexModel$Method;

    iget-object v12, p0, Lio/github/cherwing/mixspacepp/DexModel$Archive;->methods:Ljava/util/Map;

    invoke-virtual {v11}, Lio/github/cherwing/mixspacepp/DexModel$Method;->id()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v12, v13, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a

    :cond_c
    iget-object v9, v9, Lio/github/cherwing/mixspacepp/DexModel$Cls;->fields:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_b
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_a

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lio/github/cherwing/mixspacepp/DexModel$Field;

    iget-object v11, p0, Lio/github/cherwing/mixspacepp/DexModel$Archive;->fields:Ljava/util/Map;

    invoke-virtual {v10}, Lio/github/cherwing/mixspacepp/DexModel$Field;->id()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v11, v12, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_b

    .line 93
    :cond_d
    goto/16 :goto_1

    .line 82
    :catchall_0
    move-exception p1

    if-eqz v9, :cond_e

    :try_start_4
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_c

    :catchall_1
    move-exception v0

    :try_start_5
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_e
    :goto_c
    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 93
    :cond_f
    invoke-virtual {v7}, Ljava/util/zip/ZipFile;->close()V

    goto/16 :goto_0

    .line 80
    :catchall_2
    move-exception p1

    :try_start_6
    invoke-virtual {v7}, Ljava/util/zip/ZipFile;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_d

    :catchall_3
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_d
    throw p1

    .line 93
    :cond_10
    if-lez v3, :cond_11

    goto :goto_e

    :cond_11
    move v1, v0

    :goto_e
    iget-object p1, p0, Lio/github/cherwing/mixspacepp/DexModel$Archive;->file:Ljava/io/File;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "No standard DEX in "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    iput-object v2, p0, Lio/github/cherwing/mixspacepp/DexModel$Archive;->resources:Lio/github/cherwing/mixspacepp/ResourceTable;

    .line 94
    return-void
.end method


# virtual methods
.method canonicalShape(Lio/github/cherwing/mixspacepp/DexModel$Method;Z)Lio/github/cherwing/mixspacepp/DexModel$Shape;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 107
    new-instance v0, Lio/github/cherwing/mixspacepp/DexModel$Shape;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, p2, v1}, Lio/github/cherwing/mixspacepp/DexModel$Shape;-><init>(Lio/github/cherwing/mixspacepp/DexModel$Archive;Lio/github/cherwing/mixspacepp/DexModel$Method;ZZ)V

    return-object v0
.end method

.method normalizeReference(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 7

    .line 101
    const-string v0, "T:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x2

    if-eqz v1, :cond_0

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lio/github/cherwing/mixspacepp/DexModel$Archive;->normalizedType(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 102
    :cond_0
    const-string v0, "->"

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const-string v4, "M:"

    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/16 v4, 0x28

    goto :goto_0

    :cond_1
    const/16 v4, 0x3a

    :goto_0
    invoke-virtual {p1, v4, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    .line 103
    add-int/2addr v1, v2

    invoke-virtual {p1, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x0

    if-eqz p2, :cond_2

    iget-object v6, p0, Lio/github/cherwing/mixspacepp/DexModel$Archive;->classes:Ljava/util/Map;

    invoke-interface {v6, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    const/4 v6, 0x1

    goto :goto_1

    :cond_2
    move v6, v5

    .line 104
    :goto_1
    invoke-virtual {p1, v5, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v3, p2}, Lio/github/cherwing/mixspacepp/DexModel$Archive;->normalizedType(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v3

    if-eqz v6, :cond_3

    const-string v5, "<"

    invoke-virtual {v1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_3

    const-string v1, "*"

    :cond_3
    invoke-virtual {p1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lio/github/cherwing/mixspacepp/DexModel$Archive;->normalizedType(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method normalizedType(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 5

    .line 96
    if-nez p2, :cond_0

    return-object p1

    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 97
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x4c

    if-ne v2, v3, :cond_3

    const/16 v2, 0x3b

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    if-lt v2, v1, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    move v3, v0

    :goto_1
    const-string v4, "Invalid descriptor"

    invoke-static {v3, v4}, Lio/github/cherwing/mixspacepp/DexModel;->need(ZLjava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lio/github/cherwing/mixspacepp/DexModel$Archive;->classes:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v1, "L@;"

    :cond_2
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_3
    add-int/lit8 v2, v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_2
    move v1, v2

    goto :goto_0

    .line 98
    :cond_4
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method shape(Lio/github/cherwing/mixspacepp/DexModel$Method;Z)Lio/github/cherwing/mixspacepp/DexModel$Shape;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 106
    new-instance v0, Lio/github/cherwing/mixspacepp/DexModel$Shape;

    invoke-direct {v0, p0, p1, p2}, Lio/github/cherwing/mixspacepp/DexModel$Shape;-><init>(Lio/github/cherwing/mixspacepp/DexModel$Archive;Lio/github/cherwing/mixspacepp/DexModel$Method;Z)V

    return-object v0
.end method
