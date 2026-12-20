.class final Lio/github/cherwing/mixspacepp/Hooks;
.super Ljava/lang/Object;
.source "Hooks.java"


# static fields
.field static api:Lio/github/libxposed/api/XposedInterface;

.field private static final installing:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/util/List<",
            "Lio/github/libxposed/api/XposedInterface$HookHandle;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 12
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lio/github/cherwing/mixspacepp/Hooks;->installing:Ljava/lang/ThreadLocal;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static begin()V
    .locals 2

    .line 13
    sget-object v0, Lio/github/cherwing/mixspacepp/Hooks;->installing:Ljava/lang/ThreadLocal;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    return-void
.end method

.method static commit()I
    .locals 2

    .line 15
    sget-object v0, Lio/github/cherwing/mixspacepp/Hooks;->installing:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 16
    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 17
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sget-object v1, Lio/github/cherwing/mixspacepp/Hooks;->installing:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->remove()V

    return v0

    .line 16
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "No functional hooks installed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lio/github/cherwing/mixspacepp/HookCallback;)Ljava/util/Set;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "Lio/github/cherwing/mixspacepp/HookCallback;",
            ")",
            "Ljava/util/Set<",
            "Lio/github/libxposed/api/XposedInterface$HookHandle;",
            ">;"
        }
    .end annotation

    .line 56
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 57
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-static {v3, p2}, Lio/github/cherwing/mixspacepp/Hooks;->hookMethod(Ljava/lang/reflect/Executable;Lio/github/cherwing/mixspacepp/HookCallback;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 58
    :cond_1
    return-object v0
.end method

.method static hookMethod(Ljava/lang/reflect/Executable;Lio/github/cherwing/mixspacepp/HookCallback;)Lio/github/libxposed/api/XposedInterface$HookHandle;
    .locals 1

    .line 51
    sget-object v0, Lio/github/cherwing/mixspacepp/Hooks;->api:Lio/github/libxposed/api/XposedInterface;

    invoke-interface {v0, p0}, Lio/github/libxposed/api/XposedInterface;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object p0

    sget-object v0, Lio/github/libxposed/api/XposedInterface$ExceptionMode;->PASSTHROUGH:Lio/github/libxposed/api/XposedInterface$ExceptionMode;

    invoke-interface {p0, v0}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->setExceptionMode(Lio/github/libxposed/api/XposedInterface$ExceptionMode;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object p0

    new-instance v0, Lio/github/cherwing/mixspacepp/Hooks$0;

    invoke-direct {v0, p1}, Lio/github/cherwing/mixspacepp/Hooks$0;-><init>(Lio/github/cherwing/mixspacepp/HookCallback;)V

    .line 52
    invoke-interface {p0, v0}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    move-result-object p0

    .line 53
    sget-object p1, Lio/github/cherwing/mixspacepp/Hooks;->installing:Ljava/lang/ThreadLocal;

    invoke-virtual {p1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    sget-object p1, Lio/github/cherwing/mixspacepp/Hooks;->installing:Ljava/lang/ThreadLocal;

    invoke-virtual {p1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-object p0
.end method

.method static intercept(Lio/github/libxposed/api/XposedInterface$Chain;Lio/github/cherwing/mixspacepp/HookCallback;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 27
    new-instance v0, Lio/github/cherwing/mixspacepp/HookCallback$Param;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;-><init>()V

    .line 28
    invoke-interface {p0}, Lio/github/libxposed/api/XposedInterface$Chain;->getExecutable()Ljava/lang/reflect/Executable;

    move-result-object v1

    iput-object v1, v0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->method:Ljava/lang/reflect/Executable;

    invoke-interface {p0}, Lio/github/libxposed/api/XposedInterface$Chain;->getThisObject()Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    invoke-interface {p0}, Lio/github/libxposed/api/XposedInterface$Chain;->getArgs()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    .line 29
    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p1, v0}, Lio/github/cherwing/mixspacepp/HookCallback;->beforeHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 33
    goto :goto_0

    .line 30
    :catchall_0
    move-exception v3

    .line 31
    iget-object v4, v0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->method:Ljava/lang/reflect/Executable;

    invoke-static {v4, v3}, Lio/github/cherwing/mixspacepp/RuntimeHealth;->callbackFailure(Ljava/lang/reflect/Executable;Ljava/lang/Throwable;)V

    .line 32
    invoke-virtual {v0, v2, v2, v1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->restore(Ljava/lang/Object;Ljava/lang/Throwable;Z)V

    .line 34
    :goto_0
    iget-boolean v3, v0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->skip:Z

    if-nez v3, :cond_0

    .line 35
    :try_start_1
    iget-object v3, v0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    invoke-interface {p0, v3}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0, v2, v1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->restore(Ljava/lang/Object;Ljava/lang/Throwable;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 36
    goto :goto_1

    :catchall_1
    move-exception p0

    invoke-virtual {v0, v2, p0, v1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->restore(Ljava/lang/Object;Ljava/lang/Throwable;Z)V

    .line 38
    :cond_0
    :goto_1
    invoke-virtual {v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->getResult()Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->getThrowable()Ljava/lang/Throwable;

    move-result-object v1

    iget-boolean v2, v0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->skip:Z

    .line 39
    :try_start_2
    invoke-virtual {p1, v0}, Lio/github/cherwing/mixspacepp/HookCallback;->afterHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 43
    goto :goto_2

    .line 40
    :catchall_2
    move-exception p1

    .line 41
    iget-object v3, v0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->method:Ljava/lang/reflect/Executable;

    invoke-static {v3, p1}, Lio/github/cherwing/mixspacepp/RuntimeHealth;->callbackFailure(Ljava/lang/reflect/Executable;Ljava/lang/Throwable;)V

    .line 42
    invoke-virtual {v0, p0, v1, v2}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->restore(Ljava/lang/Object;Ljava/lang/Throwable;Z)V

    .line 44
    :goto_2
    invoke-virtual {v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->hasThrowable()Z

    move-result p0

    if-nez p0, :cond_1

    .line 45
    invoke-virtual {v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->getResult()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 44
    :cond_1
    invoke-virtual {v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->getThrowable()Ljava/lang/Throwable;

    move-result-object p0

    throw p0
.end method

.method static synthetic lambda$hookMethod$0(Lio/github/cherwing/mixspacepp/HookCallback;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 52
    invoke-static {p1, p0}, Lio/github/cherwing/mixspacepp/Hooks;->intercept(Lio/github/libxposed/api/XposedInterface$Chain;Lio/github/cherwing/mixspacepp/HookCallback;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static log(Ljava/lang/String;)V
    .locals 3

    .line 23
    sget-object v0, Lio/github/cherwing/mixspacepp/Hooks;->api:Lio/github/libxposed/api/XposedInterface;

    const/4 v1, 0x4

    const-string v2, "MiAppXSpace"

    invoke-interface {v0, v1, v2, p0}, Lio/github/libxposed/api/XposedInterface;->log(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static log(Ljava/lang/Throwable;)V
    .locals 4

    .line 24
    sget-object v0, Lio/github/cherwing/mixspacepp/Hooks;->api:Lio/github/libxposed/api/XposedInterface;

    const-string v1, "MiAppXSpace"

    const-string v2, "Hook failure"

    const/4 v3, 0x6

    invoke-interface {v0, v3, v1, v2, p0}, Lio/github/libxposed/api/XposedInterface;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method static rollback()V
    .locals 3

    .line 20
    sget-object v0, Lio/github/cherwing/mixspacepp/Hooks;->installing:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    sget-object v1, Lio/github/cherwing/mixspacepp/Hooks;->installing:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->remove()V

    .line 21
    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_0

    :try_start_0
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/github/libxposed/api/XposedInterface$HookHandle;

    invoke-interface {v2}, Lio/github/libxposed/api/XposedInterface$HookHandle;->unhook()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v2

    invoke-static {v2}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/Throwable;)V

    :goto_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 22
    :cond_0
    return-void
.end method
