.class final Lio/github/cherwing/mixspacepp/AccountResetUi;
.super Ljava/lang/Object;
.source "AccountResetUi.java"


# static fields
.field static final running:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 10
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lio/github/cherwing/mixspacepp/AccountResetUi;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static install(Ljava/lang/ClassLoader;)V
    .locals 1

    .line 12
    const-string p0, "dialog.messageId"

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/JavaBindings;->method(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-instance v0, Lio/github/cherwing/mixspacepp/AccountResetUi$1;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/AccountResetUi$1;-><init>()V

    invoke-static {p0, v0}, Lio/github/cherwing/mixspacepp/Hooks;->hookMethod(Ljava/lang/reflect/Executable;Lio/github/cherwing/mixspacepp/HookCallback;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    .line 20
    const-string p0, "reset.preferences"

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/JavaBindings;->method(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-instance v0, Lio/github/cherwing/mixspacepp/AccountResetUi$2;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/AccountResetUi$2;-><init>()V

    invoke-static {p0, v0}, Lio/github/cherwing/mixspacepp/Hooks;->hookMethod(Ljava/lang/reflect/Executable;Lio/github/cherwing/mixspacepp/HookCallback;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    .line 28
    const-string p0, "reset.click"

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/JavaBindings;->method(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-instance v0, Lio/github/cherwing/mixspacepp/AccountResetUi$3;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/AccountResetUi$3;-><init>()V

    invoke-static {p0, v0}, Lio/github/cherwing/mixspacepp/Hooks;->hookMethod(Ljava/lang/reflect/Executable;Lio/github/cherwing/mixspacepp/HookCallback;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    .line 46
    return-void
.end method
