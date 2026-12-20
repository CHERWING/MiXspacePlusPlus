.class Lio/github/cherwing/mixspacepp/NotificationHooks$3;
.super Lio/github/cherwing/mixspacepp/HookCallback;
.source "NotificationHooks.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/NotificationHooks;->install(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$perUid:Ljava/lang/reflect/Method;


# direct methods
.method constructor <init>(Ljava/lang/reflect/Method;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lio/github/cherwing/mixspacepp/NotificationHooks$3;->val$perUid:Ljava/lang/reflect/Method;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/HookCallback;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 7

    .line 65
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/NotificationHooks;->activity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v2

    .line 66
    if-nez v2, :cond_0

    return-void

    .line 67
    :cond_0
    invoke-virtual {v2}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    if-nez v2, :cond_1

    return-void

    .line 68
    :cond_1
    iget-object v3, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v4, 0x1

    aget-object v3, v3, v4

    check-cast v3, Ljava/lang/String;

    .line 69
    invoke-static {v2}, Lio/github/cherwing/mixspacepp/ManagementIntent;->packageName(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    return-void

    .line 70
    :cond_2
    invoke-static {v2, v1}, Lio/github/cherwing/mixspacepp/ManagementIntent;->user(Landroid/content/Intent;I)I

    move-result v1

    .line 71
    invoke-static {v1}, Lio/github/cherwing/mixspacepp/ManagementHooks;->cloneUser(I)Z

    move-result v2

    if-nez v2, :cond_3

    return-void

    .line 72
    :cond_3
    invoke-static {}, Lio/github/cherwing/mixspacepp/NotificationHooks;->-$$Nest$sfgetsingleInstance()Ljava/lang/ThreadLocal;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-static {}, Lio/github/cherwing/mixspacepp/NotificationHooks;->-$$Nest$sfgetsingleInstance()Ljava/lang/ThreadLocal;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 74
    :try_start_0
    invoke-static {v0, v3, v1}, Lio/github/cherwing/mixspacepp/NotificationHooks;->uid(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    .line 75
    iget-object v4, p0, Lio/github/cherwing/mixspacepp/NotificationHooks$3;->val$perUid:Ljava/lang/reflect/Method;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v5, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v6, 0x2

    aget-object v5, v5, v6

    filled-new-array {v0, v3, v1, v5}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v4, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    invoke-virtual {p1, v1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 78
    if-nez v2, :cond_4

    goto :goto_0

    .line 77
    :catchall_0
    move-exception v0

    :try_start_1
    invoke-virtual {p1, v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setThrowable(Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 78
    if-nez v2, :cond_4

    :goto_0
    invoke-static {}, Lio/github/cherwing/mixspacepp/NotificationHooks;->-$$Nest$sfgetsingleInstance()Ljava/lang/ThreadLocal;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ThreadLocal;->remove()V

    goto :goto_1

    :cond_4
    invoke-static {}, Lio/github/cherwing/mixspacepp/NotificationHooks;->-$$Nest$sfgetsingleInstance()Ljava/lang/ThreadLocal;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 79
    :goto_1
    return-void

    .line 78
    :catchall_1
    move-exception p1

    invoke-static {}, Lio/github/cherwing/mixspacepp/NotificationHooks;->-$$Nest$sfgetsingleInstance()Ljava/lang/ThreadLocal;

    move-result-object v0

    if-nez v2, :cond_5

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    goto :goto_2

    :cond_5
    invoke-virtual {v0, v2}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :goto_2
    throw p1
.end method
