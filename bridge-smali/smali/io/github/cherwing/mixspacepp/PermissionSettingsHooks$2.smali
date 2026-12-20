.class Lio/github/cherwing/mixspacepp/PermissionSettingsHooks$2;
.super Lio/github/cherwing/mixspacepp/HookCallback;
.source "PermissionSettingsHooks.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/PermissionSettingsHooks;->install(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/HookCallback;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 1

    .line 34
    const-string v0, "previous"

    invoke-virtual {p1, v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->getObjectExtra(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    if-nez p1, :cond_0

    invoke-static {}, Lio/github/cherwing/mixspacepp/PermissionSettingsHooks;->-$$Nest$sfgetspaCaller()Ljava/lang/ThreadLocal;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ThreadLocal;->remove()V

    goto :goto_0

    :cond_0
    invoke-static {}, Lio/github/cherwing/mixspacepp/PermissionSettingsHooks;->-$$Nest$sfgetspaCaller()Ljava/lang/ThreadLocal;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method protected beforeHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 2

    .line 33
    invoke-static {}, Lio/github/cherwing/mixspacepp/PermissionSettingsHooks;->-$$Nest$sfgetspaCaller()Ljava/lang/ThreadLocal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "previous"

    invoke-virtual {p1, v1, v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setObjectExtra(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lio/github/cherwing/mixspacepp/PermissionSettingsHooks;->-$$Nest$sfgetspaCaller()Ljava/lang/ThreadLocal;

    move-result-object v0

    iget-object p1, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {v0, p1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    return-void
.end method
