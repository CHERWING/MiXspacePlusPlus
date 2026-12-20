.class Lio/github/cherwing/mixspacepp/ProfileHook$2;
.super Lio/github/cherwing/mixspacepp/HookCallback;
.source "ProfileHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/ProfileHook;->handleLoadPackage(Lio/github/cherwing/mixspacepp/PackageContext;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/cherwing/mixspacepp/ProfileHook;

.field final synthetic val$ums:Ljava/lang/Class;


# direct methods
.method constructor <init>(Lio/github/cherwing/mixspacepp/ProfileHook;Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 113
    iput-object p1, p0, Lio/github/cherwing/mixspacepp/ProfileHook$2;->this$0:Lio/github/cherwing/mixspacepp/ProfileHook;

    iput-object p2, p0, Lio/github/cherwing/mixspacepp/ProfileHook$2;->val$ums:Ljava/lang/Class;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/HookCallback;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 115
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "getName"

    invoke-static {v0, v3, v2}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v2, "android.os.usertype.profile.CLONE"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 117
    invoke-static {}, Lio/github/cherwing/mixspacepp/CloneRegistry;->read()Ljava/util/Properties;

    move-result-object v0

    .line 118
    const/16 v3, 0x384

    move v4, v1

    :goto_0
    const/16 v5, 0x3e6

    if-gt v3, v5, :cond_1

    invoke-static {v3}, Lio/github/cherwing/mixspacepp/CloneSlots;->allowed(I)Z

    move-result v5

    if-nez v5, :cond_0

    invoke-static {v3, v0}, Lio/github/cherwing/mixspacepp/CloneRegistry;->extra(ILjava/util/Properties;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 119
    iget-object v5, p0, Lio/github/cherwing/mixspacepp/ProfileHook$2;->val$ums:Ljava/lang/Class;

    const-string v6, "sInstance"

    invoke-static {v5, v6}, Lio/github/cherwing/mixspacepp/HookReflect;->getStaticObjectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    const-string v7, "getUserInfo"

    invoke-static {v5, v7, v6}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 120
    if-eqz v5, :cond_0

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "userType"

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    const-string v8, "profileGroupId"

    invoke-virtual {v7, v8}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    add-int/lit8 v4, v4, 0x1

    .line 118
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 122
    :cond_1
    add-int/lit8 v4, v4, 0x9

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    .line 124
    :cond_2
    return-void
.end method
