.class Lio/github/cherwing/mixspacepp/RuntimeHealth$1;
.super Lio/github/cherwing/mixspacepp/HookCallback;
.source "RuntimeHealth.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/RuntimeHealth;->installEndpoint(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 75
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/HookCallback;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 77
    const v0, 0x4d584302    # 2.2676688E8f

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 78
    :cond_0
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    check-cast v0, Landroid/os/Parcel;

    iget-object v2, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v3, 0x2

    aget-object v2, v2, v3

    check-cast v2, Landroid/os/Parcel;

    .line 79
    if-nez v2, :cond_1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    return-void

    .line 81
    :cond_1
    :try_start_0
    const-string v3, "io.github.cherwing.mixspacepp.health.v1"

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    const-class v3, Lio/github/cherwing/mixspacepp/RuntimeHealth;

    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->readBundle(Ljava/lang/ClassLoader;)Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v0}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 82
    if-eqz v3, :cond_2

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v4

    invoke-static {v3, v0, v4}, Lio/github/cherwing/mixspacepp/RuntimeHealth;->-$$Nest$smaccept(Landroid/os/Bundle;II)V

    .line 83
    :cond_2
    invoke-virtual {v2}, Landroid/os/Parcel;->writeNoException()V

    invoke-static {}, Lio/github/cherwing/mixspacepp/RuntimeHealth;->snapshot()Ljava/util/Properties;

    move-result-object v0

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/HealthRpc;->bundle(Ljava/util/Properties;)Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 84
    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v3, Ljava/lang/SecurityException;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Parcel;->writeException(Ljava/lang/Exception;)V

    .line 85
    :goto_0
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    .line 86
    return-void
.end method
