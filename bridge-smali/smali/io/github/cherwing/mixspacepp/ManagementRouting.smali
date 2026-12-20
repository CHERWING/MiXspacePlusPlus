.class final Lio/github/cherwing/mixspacepp/ManagementRouting;
.super Ljava/lang/Object;
.source "ManagementRouting.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static install(Ljava/lang/ClassLoader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 28
    const-string v0, "com.android.server.wm.ActivityTaskSupervisor"

    invoke-static {v0, p0}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 29
    new-instance v1, Lio/github/cherwing/mixspacepp/ManagementRouting$1;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/ManagementRouting$1;-><init>()V

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "com.android.server.wm.ActivityStarter$Request"

    const-string v2, "resolveActivity"

    invoke-static {v1, p0, v2, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 57
    return-void
.end method

.method static normalize(Landroid/content/Intent;I)Landroid/content/Intent;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 12
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/ManagementIntent;->supported(Landroid/content/Intent;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 13
    :cond_0
    if-eqz p1, :cond_1

    invoke-static {p1}, Lio/github/cherwing/mixspacepp/DisplayHooks;->isClone(I)Z

    move-result v0

    if-nez v0, :cond_1

    return-object v1

    .line 14
    :cond_1
    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/ManagementIntent;->user(Landroid/content/Intent;I)I

    move-result p1

    .line 15
    invoke-static {p1}, Lio/github/cherwing/mixspacepp/DisplayHooks;->isClone(I)Z

    move-result v0

    if-nez v0, :cond_2

    return-object v1

    .line 16
    :cond_2
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/ManagementIntent;->packageName(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v0

    .line 17
    if-eqz v0, :cond_6

    sget-object v1, Lio/github/cherwing/mixspacepp/Registry;->PACKAGE:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 18
    sget-object v1, Lio/github/cherwing/mixspacepp/ProfileBackend;->pm:Ljava/lang/Object;

    if-nez v1, :cond_3

    const-string v1, "package"

    const-string v2, "android.content.pm.IPackageManager"

    invoke-static {v1, v2}, Lio/github/cherwing/mixspacepp/ProfileBackend;->service(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, Lio/github/cherwing/mixspacepp/ProfileBackend;->pm:Ljava/lang/Object;

    .line 19
    :cond_3
    sget-object v1, Lio/github/cherwing/mixspacepp/ProfileBackend;->ums:Ljava/lang/Object;

    if-nez v1, :cond_4

    const-string v1, "user"

    const-string v2, "android.os.IUserManager"

    invoke-static {v1, v2}, Lio/github/cherwing/mixspacepp/ProfileBackend;->service(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, Lio/github/cherwing/mixspacepp/ProfileBackend;->ums:Ljava/lang/Object;

    .line 20
    :cond_4
    invoke-static {}, Lio/github/cherwing/mixspacepp/CloneRegistry;->read()Ljava/util/Properties;

    move-result-object v1

    invoke-static {p1, v1}, Lio/github/cherwing/mixspacepp/ProfileBackend;->verify(ILjava/util/Properties;)V

    .line 21
    sget-object v1, Lio/github/cherwing/mixspacepp/ProfileBackend;->pm:Ljava/lang/Object;

    const-wide/16 v2, 0x0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v0, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "getApplicationInfo"

    invoke-static {v1, v2, v0}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ApplicationInfo;

    .line 22
    if-eqz v0, :cond_5

    iget v1, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    const/high16 v2, 0x800000

    and-int/2addr v1, v2

    if-eqz v1, :cond_5

    .line 24
    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-static {p0, p1, v0}, Lio/github/cherwing/mixspacepp/ManagementIntent;->withIdentity(Landroid/content/Intent;II)Landroid/content/Intent;

    move-result-object p0

    return-object p0

    .line 23
    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Application is not installed for user "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 17
    :cond_6
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Missing managed package"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
