.class Lio/github/cherwing/mixspacepp/PermissionSettingsHooks$1;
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

    .line 24
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/HookCallback;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 26
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    check-cast v0, Landroid/content/Intent;

    .line 27
    invoke-virtual {p1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->hasThrowable()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    check-cast v1, Landroid/app/Activity;

    .line 28
    invoke-static {v1, v0}, Lio/github/cherwing/mixspacepp/PermissionSettingsHooks;->-$$Nest$smselfManagedUser(Landroid/app/Activity;Landroid/content/Intent;)I

    move-result v0

    if-ltz v0, :cond_0

    .line 29
    const-string v0, "com.android.settings.applications.appinfo.DrawOverlayDetails"

    invoke-virtual {p1, v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    .line 30
    :cond_0
    return-void
.end method
