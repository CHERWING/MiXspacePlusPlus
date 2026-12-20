.class final Lio/github/cherwing/mixspacepp/ManagementHooks;
.super Ljava/lang/Object;
.source "ManagementHooks.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static cloneUser(I)Z
    .locals 1

    .line 35
    const/16 v0, 0x3e7

    if-eq p0, v0, :cond_1

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/ProfileRpc;->extra(I)Z

    move-result p0

    if-eqz p0, :cond_0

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

.method static copy(Landroid/content/pm/PackageInfo;)Landroid/content/pm/PackageInfo;
    .locals 2

    .line 47
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 48
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageInfo;->writeToParcel(Landroid/os/Parcel;I)V

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    sget-object p0, Landroid/content/pm/PackageInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p0, v0}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/pm/PackageInfo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 49
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 48
    return-object p0

    .line 49
    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p0
.end method

.method static install(Landroid/content/pm/ApplicationInfo;Ljava/lang/ClassLoader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 83
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    const v1, 0x186a0

    div-int/2addr v0, v1

    if-eqz v0, :cond_0

    return-void

    .line 85
    :cond_0
    new-instance v0, Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;

    invoke-direct {v0, p0, p1}, Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;-><init>(Landroid/content/pm/ApplicationInfo;Ljava/lang/ClassLoader;)V

    .line 86
    const-string p0, "packages"

    invoke-virtual {v0, p0}, Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;->method(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-instance p1, Lio/github/cherwing/mixspacepp/ManagementHooks$1;

    invoke-direct {p1}, Lio/github/cherwing/mixspacepp/ManagementHooks$1;-><init>()V

    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/Hooks;->hookMethod(Ljava/lang/reflect/Executable;Lio/github/cherwing/mixspacepp/HookCallback;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    .line 95
    const-string p0, "load"

    invoke-virtual {v0, p0}, Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;->method(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-instance p1, Lio/github/cherwing/mixspacepp/ManagementHooks$2;

    invoke-direct {p1, v0}, Lio/github/cherwing/mixspacepp/ManagementHooks$2;-><init>(Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;)V

    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/Hooks;->hookMethod(Ljava/lang/reflect/Executable;Lio/github/cherwing/mixspacepp/HookCallback;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    .line 102
    const-string p0, "MiAppXSpace: app management list/search hooks ready"

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 103
    return-void
.end method

.method static key(Landroid/content/pm/PackageInfo;)Ljava/lang/String;
    .locals 2

    .line 66
    iget-object v0, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static labeled(Landroid/content/pm/PackageInfo;Landroid/content/pm/PackageManager;)Landroid/content/pm/PackageInfo;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 38
    iget-object v0, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    const v1, 0x186a0

    div-int/2addr v0, v1

    .line 39
    invoke-static {v0}, Lio/github/cherwing/mixspacepp/ManagementHooks;->cloneUser(I)Z

    move-result v1

    if-nez v1, :cond_0

    return-object p0

    .line 40
    :cond_0
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/ManagementHooks;->copy(Landroid/content/pm/PackageInfo;)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 41
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {p0, v3, v2}, [Ljava/lang/Object;

    move-result-object p0

    const-string v2, "getApplicationInfoAsUser"

    invoke-static {p1, v2, p0}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/pm/ApplicationInfo;

    .line 42
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {p0, p1}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-static {p0, v0}, Lio/github/cherwing/mixspacepp/CloneSlots;->label(Ljava/lang/CharSequence;I)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v2, Landroid/content/pm/ApplicationInfo;->nonLocalizedLabel:Ljava/lang/CharSequence;

    .line 43
    return-object v1
.end method

.method static moveClones(Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 70
    invoke-virtual {p0, p2, p1}, Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;->get(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    invoke-virtual {p0, p3, p1}, Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;->get(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/List;

    .line 71
    const-string v0, "byUser"

    invoke-virtual {p0, v0, p1}, Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;->get(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/util/SparseArray;

    .line 72
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 73
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "row.info"

    invoke-virtual {p0, v1, v0}, Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;->get(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ApplicationInfo;

    .line 74
    iget v2, v1, Landroid/content/pm/ApplicationInfo;->uid:I

    const v3, 0x186a0

    div-int/2addr v2, v3

    invoke-static {v2}, Lio/github/cherwing/mixspacepp/ManagementHooks;->cloneUser(I)Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    .line 75
    :cond_0
    invoke-interface {p3, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    invoke-interface {p2}, Ljava/util/Iterator;->remove()V

    .line 76
    invoke-virtual {p1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    .line 77
    if-nez v3, :cond_2

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {p1, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 78
    :cond_2
    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-interface {v3, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    goto :goto_0

    .line 80
    :cond_3
    return-void
.end method

.method static packages(Ljava/util/List;Landroid/content/pm/PackageManager;[I)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;",
            "Landroid/content/pm/PackageManager;",
            "[I)",
            "Ljava/util/List<",
            "Landroid/content/pm/PackageInfo;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 53
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 54
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/PackageInfo;

    iget-object v2, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v2, :cond_0

    invoke-static {v1}, Lio/github/cherwing/mixspacepp/ManagementHooks;->key(Landroid/content/pm/PackageInfo;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, p1}, Lio/github/cherwing/mixspacepp/ManagementHooks;->labeled(Landroid/content/pm/PackageInfo;Landroid/content/pm/PackageManager;)Landroid/content/pm/PackageInfo;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 55
    :cond_1
    array-length p0, p2

    const/4 v1, 0x0

    :goto_1
    if-ge v1, p0, :cond_5

    aget v2, p2, v1

    .line 56
    const/16 v3, 0x40

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "getInstalledPackagesAsUser"

    invoke-static {p1, v4, v3}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 57
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 58
    check-cast v4, Landroid/content/pm/PackageInfo;

    iget-object v5, v4, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 59
    if-eqz v5, :cond_2

    iget v6, v5, Landroid/content/pm/ApplicationInfo;->uid:I

    const v7, 0x186a0

    div-int/2addr v6, v7

    if-ne v6, v2, :cond_2

    iget v6, v5, Landroid/content/pm/ApplicationInfo;->flags:I

    const/high16 v7, 0x800000

    and-int/2addr v6, v7

    if-eqz v6, :cond_2

    iget v5, v5, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v5, v5, 0x1

    if-eqz v5, :cond_3

    goto :goto_2

    .line 60
    :cond_3
    invoke-static {v4}, Lio/github/cherwing/mixspacepp/ManagementHooks;->key(Landroid/content/pm/PackageInfo;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, p1}, Lio/github/cherwing/mixspacepp/ManagementHooks;->labeled(Landroid/content/pm/PackageInfo;Landroid/content/pm/PackageManager;)Landroid/content/pm/PackageInfo;

    move-result-object v4

    invoke-virtual {v0, v5, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    goto :goto_2

    .line 55
    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 63
    :cond_5
    new-instance p0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method
