.class final Lio/github/cherwing/mixspacepp/Os4SecurityUi;
.super Ljava/lang/Object;
.source "Os4SecurityUi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/cherwing/mixspacepp/Os4SecurityUi$Change;
    }
.end annotation


# static fields
.field private static final resetRunning:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method static bridge synthetic -$$Nest$smrefresh(Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->refresh(Ljava/lang/Object;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smresId(Landroid/content/Context;Ljava/lang/String;)I
    .locals 0

    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->resId(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smsetup(Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->setup(Ljava/lang/Object;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 43
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->resetRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static dropdown(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;[ILjava/lang/CharSequence;Landroid/os/Bundle;)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 246
    move-object/from16 v0, p1

    move-object/from16 v3, p2

    move-object/from16 v1, p3

    invoke-static/range {p0 .. p0}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->fragContext(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v6

    .line 247
    invoke-static/range {p0 .. p0}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->fragActivity(Ljava/lang/Object;)Landroid/app/Activity;

    move-result-object v2

    .line 248
    invoke-virtual {v2}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v4, "package_name"

    invoke-virtual {v2, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 249
    const-string v2, "miapp_xspace_defaults"

    const/4 v5, 0x0

    invoke-virtual {v6, v2, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 250
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "|"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 251
    const-string v8, "*"

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    const/4 v9, 0x1

    if-eqz v8, :cond_0

    invoke-interface {v2}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v8

    invoke-static {v8, v4}, Lio/github/cherwing/mixspacepp/ResolverDefaults;->hasOverrides(Ljava/util/Map;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_0

    move v8, v9

    goto :goto_0

    :cond_0
    move v8, v5

    .line 252
    :goto_0
    array-length v10, v1

    add-int/2addr v10, v9

    add-int/2addr v10, v8

    new-array v11, v10, [Ljava/lang/String;

    .line 253
    new-array v12, v10, [Ljava/lang/String;

    .line 254
    const-string v13, "\u6bcf\u6b21\u8be2\u95ee"

    aput-object v13, v11, v5

    const-string v13, "-1"

    aput-object v13, v12, v5

    .line 255
    move v13, v5

    :goto_1
    array-length v14, v1

    if-ge v13, v14, :cond_1

    .line 256
    add-int/lit8 v14, v13, 0x1

    aget v15, v1, v13

    move-object/from16 v9, p4

    move-object/from16 v5, p5

    invoke-static {v5, v9, v15}, Lio/github/cherwing/mixspacepp/CloneSlots;->display(Landroid/os/Bundle;Ljava/lang/CharSequence;I)Ljava/lang/String;

    move-result-object v15

    aput-object v15, v11, v14

    .line 257
    aget v13, v1, v13

    invoke-static {v13}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v13

    aput-object v13, v12, v14

    .line 255
    move v13, v14

    const/4 v5, 0x0

    const/4 v9, 0x1

    goto :goto_1

    .line 259
    :cond_1
    const/4 v5, -0x2

    if-eqz v8, :cond_2

    .line 260
    add-int/lit8 v9, v10, -0x1

    const-string v13, "\u6309\u5df2\u8bb0\u4f4f\u7684\u9009\u62e9"

    aput-object v13, v11, v9

    .line 261
    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v13

    aput-object v13, v12, v9

    .line 263
    :cond_2
    new-array v9, v10, [Ljava/lang/String;

    .line 264
    const-string v13, "\u6bcf\u6b21\u6253\u5f00\u65f6\u9009\u62e9"

    const/4 v14, 0x0

    aput-object v13, v9, v14

    .line 265
    const/4 v13, 0x0

    :goto_2
    array-length v14, v1

    if-ge v13, v14, :cond_3

    add-int/lit8 v14, v13, 0x1

    aget v13, v1, v13

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u7528\u6237ID "

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v9, v14

    move v13, v14

    const/4 v5, -0x2

    goto :goto_2

    .line 266
    :cond_3
    if-eqz v8, :cond_4

    const/4 v5, 0x1

    sub-int/2addr v10, v5

    const-string v5, "\u6cbf\u7528\u5df2\u8bb0\u4f4f\u7684\u9009\u62e9"

    aput-object v5, v9, v10

    .line 267
    :cond_4
    const-string v5, "h"

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v0, v5, v10}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 268
    const-string v5, "i"

    filled-new-array {v12}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v0, v5, v10}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 269
    const-string v5, "j"

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v0, v5, v9}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 270
    const/4 v5, -0x1

    invoke-interface {v2, v7, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v9

    .line 271
    if-ltz v9, :cond_5

    invoke-static {v1, v9}, Lio/github/cherwing/mixspacepp/CloneSlots;->contains([II)Z

    move-result v10

    if-nez v10, :cond_5

    .line 272
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    invoke-interface {v9, v7}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    invoke-interface {v9}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_3

    .line 274
    :cond_5
    move v5, v9

    :goto_3
    const/4 v9, 0x1

    new-array v10, v9, [Ljava/lang/Object;

    if-eqz v8, :cond_6

    const/4 v5, -0x2

    :cond_6
    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v8, 0x0

    aput-object v5, v10, v8

    const-string v5, "k"

    invoke-static {v0, v5, v10}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 275
    const/4 v5, 0x1

    new-array v8, v5, [Ljava/lang/Object;

    array-length v1, v1

    if-le v1, v5, :cond_7

    move v9, v5

    goto :goto_4

    :cond_7
    const/4 v9, 0x0

    :goto_4
    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v5, 0x0

    aput-object v1, v8, v5

    const-string v1, "setEnabled"

    invoke-static {v0, v1, v8}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    new-instance v8, Lio/github/cherwing/mixspacepp/Os4SecurityUi$$ExternalSyntheticLambda0;

    move-object v1, v8

    move-object/from16 v3, p2

    move-object v5, v7

    invoke-direct/range {v1 .. v6}, Lio/github/cherwing/mixspacepp/Os4SecurityUi$$ExternalSyntheticLambda0;-><init>(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)V

    const-string v1, "setOnPreferenceChangeListener"

    invoke-static {v0, v1, v8}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->listener(Ljava/lang/Object;Ljava/lang/String;Lio/github/cherwing/mixspacepp/Os4SecurityUi$Change;)V

    .line 289
    return-void
.end method

.method private static fieldOrNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    .line 148
    :try_start_0
    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 149
    :catchall_0
    move-exception p0

    .line 150
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MiAppXSpace: OS4 detail field "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " unreadable: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 151
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findPref(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 143
    const-string v0, "findPreference"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, v0, p1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static fragActivity(Ljava/lang/Object;)Landroid/app/Activity;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 137
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "getActivity"

    invoke-static {p0, v1, v0}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/Activity;

    return-object p0
.end method

.method private static fragContext(Ljava/lang/Object;)Landroid/content/Context;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 134
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "getContext"

    invoke-static {p0, v1, v0}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;

    return-object p0
.end method

.method static install(Ljava/lang/ClassLoader;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 48
    const-string v0, "com.miui.xspace.service.XSpaceService"

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->installDetail(Ljava/lang/ClassLoader;)V

    .line 51
    :try_start_0
    const-string v1, "K3.a"

    const-string v2, "p"

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Object;

    const-class v5, Landroid/os/UserManager;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    new-instance v5, Lio/github/cherwing/mixspacepp/Os4SecurityUi$1;

    invoke-direct {v5}, Lio/github/cherwing/mixspacepp/Os4SecurityUi$1;-><init>()V

    const/4 v7, 0x1

    aput-object v5, v4, v7

    invoke-static {v1, p0, v2, v4}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 57
    const-string v1, "a"

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Object;

    .line 58
    invoke-static {v0, p0}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v4

    aput-object v4, v2, v6

    const-class v4, Ljava/lang/String;

    aput-object v4, v2, v7

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    new-instance v3, Lio/github/cherwing/mixspacepp/Os4SecurityUi$2;

    invoke-direct {v3}, Lio/github/cherwing/mixspacepp/Os4SecurityUi$2;-><init>()V

    const/4 v4, 0x3

    aput-object v3, v2, v4

    .line 57
    invoke-static {v0, p0, v1, v2}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 76
    goto :goto_0

    .line 73
    :catchall_0
    move-exception p0

    .line 74
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MiAppXSpace: OS4 stock-service guard failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 75
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/Throwable;)V

    .line 77
    :goto_0
    const-string p0, "MiAppXSpace: OS4 security UI hooks ready"

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 78
    return-void
.end method

.method private static installDetail(Ljava/lang/ClassLoader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 86
    const-class v0, Landroid/os/Bundle;

    const-class v1, Ljava/lang/String;

    new-instance v2, Lio/github/cherwing/mixspacepp/Os4SecurityUi$3;

    invoke-direct {v2}, Lio/github/cherwing/mixspacepp/Os4SecurityUi$3;-><init>()V

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "l3.l"

    const-string v2, "onCreatePreferences"

    invoke-static {v1, p0, v2, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 101
    new-instance v0, Lio/github/cherwing/mixspacepp/Os4SecurityUi$4;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/Os4SecurityUi$4;-><init>()V

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "onResume"

    invoke-static {v1, p0, v2, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 112
    const-class v0, Landroid/os/Bundle;

    new-instance v1, Lio/github/cherwing/mixspacepp/Os4SecurityUi$5;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/Os4SecurityUi$5;-><init>()V

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "com.miui.xspace.ui.activity.XSpaceDefaultAppActivity"

    const-string v2, "onCreate"

    invoke-static {v1, p0, v2, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 131
    return-void
.end method

.method static synthetic lambda$dropdown$1(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Ljava/lang/Object;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 277
    invoke-virtual {p5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-static {p5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p5

    .line 278
    const/4 v0, -0x2

    const/4 v1, 0x0

    if-ne p5, v0, :cond_0

    return v1

    .line 279
    :cond_0
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 280
    const-string v2, "*"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 281
    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 282
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "|"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 283
    :cond_2
    invoke-interface {v0, p3, p5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 284
    const-string p0, "android.provider.MiuiSettings$XSpace"

    invoke-virtual {p4}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p2

    invoke-static {p0, p2}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 285
    const/4 p2, 0x3

    new-array p2, p2, [Ljava/lang/Object;

    aput-object p4, p2, v1

    const/4 p3, 0x1

    aput-object p1, p2, p3

    .line 286
    const/4 p1, 0x2

    if-nez p5, :cond_3

    move v1, p3

    goto :goto_1

    :cond_3
    const/16 p4, 0x3e7

    if-ne p5, p4, :cond_4

    move v1, p1

    :cond_4
    :goto_1
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    aput-object p4, p2, p1

    .line 285
    const-string p1, "setAskType"

    invoke-static {p0, p1, p2}, Lio/github/cherwing/mixspacepp/HookReflect;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 287
    return p3
.end method

.method static synthetic lambda$listener$0(Lio/github/cherwing/mixspacepp/Os4SecurityUi$Change;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 179
    invoke-virtual {p3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "toString"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "MiApp OS3 preference listener"

    return-object p0

    .line 180
    :cond_0
    invoke-virtual {p3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "hashCode"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 181
    :cond_1
    invoke-virtual {p3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p3

    const-string v0, "equals"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p3, :cond_3

    aget-object p0, p4, v1

    if-ne p2, p0, :cond_2

    goto :goto_0

    :cond_2
    move v0, v1

    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 182
    :cond_3
    :try_start_0
    array-length p2, p4

    if-le p2, v0, :cond_4

    aget-object p2, p4, v0

    goto :goto_1

    :cond_4
    aget-object p2, p4, v1

    :goto_1
    invoke-interface {p0, p2}, Lio/github/cherwing/mixspacepp/Os4SecurityUi$Change;->run(Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 183
    :catch_0
    move-exception p0

    .line 184
    const-string p2, "getContext"

    new-array p3, v1, [Ljava/lang/Object;

    invoke-static {p1, p2, p3}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Context;

    invoke-static {p1, p0}, Lio/github/cherwing/mixspacepp/SecurityUi;->message(Landroid/content/Context;Ljava/lang/Throwable;)V

    .line 185
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$refresh$10(Landroid/content/Context;Ljava/lang/String;ILjava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 370
    invoke-static {p0, p1, p2}, Lio/github/cherwing/mixspacepp/NativePages;->open(Landroid/content/Context;Ljava/lang/String;I)V

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$refresh$2(Landroid/content/Context;Ljava/lang/String;ILjava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 312
    invoke-static {p0, p1, p2}, Lio/github/cherwing/mixspacepp/SecurityUi;->start(Landroid/content/Context;Ljava/lang/String;I)V

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$refresh$3(Landroid/app/Activity;Landroid/content/Context;Ljava/lang/String;ILjava/lang/CharSequence;Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 317
    invoke-interface {p4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v5, p5

    invoke-static/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/SecurityUi;->renameClone(Landroid/app/Activity;Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Ljava/lang/Object;)V

    .line 318
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$refresh$4(Ljava/lang/String;ILandroid/content/Context;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 327
    const-string v0, "remove"

    invoke-static {v0, p0, p1}, Lio/github/cherwing/mixspacepp/ProfileRpc;->call(Ljava/lang/String;Ljava/lang/String;I)Landroid/os/Bundle;

    move-result-object p1

    .line 328
    const-string v0, "stock"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    invoke-static {p2, p0, p1}, Lio/github/cherwing/mixspacepp/StockClone;->change(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 329
    :cond_0
    return-void
.end method

.method static synthetic lambda$refresh$5(Landroid/content/Context;Ljava/lang/String;ILandroid/app/Activity;Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 326
    new-instance p4, Lio/github/cherwing/mixspacepp/Os4SecurityUi$$ExternalSyntheticLambda1;

    invoke-direct {p4, p1, p2, p0}, Lio/github/cherwing/mixspacepp/Os4SecurityUi$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;ILandroid/content/Context;)V

    .line 329
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda12;

    invoke-direct {p1, p3}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda12;-><init>(Landroid/app/Activity;)V

    .line 326
    const-string p2, "\u6b63\u5728\u5220\u9664\u5206\u8eab\u2026"

    invoke-static {p0, p2, p4, p1}, Lio/github/cherwing/mixspacepp/SecurityUi;->async(Landroid/content/Context;Ljava/lang/String;Lio/github/cherwing/mixspacepp/SecurityUi$Work;Ljava/lang/Runnable;)V

    .line 330
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$refresh$6(Ljava/lang/Object;Landroid/os/Bundle;Ljava/lang/CharSequence;ILandroid/content/Context;Ljava/lang/String;Landroid/app/Activity;Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 323
    invoke-static {p1, p2, p3}, Lio/github/cherwing/mixspacepp/CloneSlots;->display(Landroid/os/Bundle;Ljava/lang/CharSequence;I)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p7, "\u786e\u8ba4\u5220\u9664 "

    invoke-virtual {p2, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "setTitle"

    invoke-static {p0, p2, p1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 324
    const-string p1, "\u5220\u9664\u4f1a\u6e05\u9664\u8fd9\u4e2a\u5206\u8eab\u7684\u5168\u90e8\u5e94\u7528\u6570\u636e\uff0c\u518d\u6b21\u70b9\u51fb\u786e\u8ba4\u3002"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "setSummary"

    invoke-static {p0, p2, p1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 325
    new-instance p1, Lio/github/cherwing/mixspacepp/Os4SecurityUi$$ExternalSyntheticLambda2;

    invoke-direct {p1, p4, p5, p3, p6}, Lio/github/cherwing/mixspacepp/Os4SecurityUi$$ExternalSyntheticLambda2;-><init>(Landroid/content/Context;Ljava/lang/String;ILandroid/app/Activity;)V

    const-string p2, "setOnPreferenceClickListener"

    invoke-static {p0, p2, p1}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->listener(Ljava/lang/Object;Ljava/lang/String;Lio/github/cherwing/mixspacepp/Os4SecurityUi$Change;)V

    .line 332
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$refresh$7(Ljava/lang/String;Landroid/content/Context;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 356
    const-string v0, "add"

    const/4 v1, -0x1

    invoke-static {v0, p0, v1}, Lio/github/cherwing/mixspacepp/ProfileRpc;->call(Ljava/lang/String;Ljava/lang/String;I)Landroid/os/Bundle;

    move-result-object v0

    .line 357
    const-string v1, "stock"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    invoke-static {p1, p0, v0}, Lio/github/cherwing/mixspacepp/StockClone;->change(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_0

    .line 358
    :cond_0
    const-string p0, "user"

    invoke-virtual {v0, p0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/SecurityUi;->prepareClone(I)V

    .line 359
    :goto_0
    return-void
.end method

.method static synthetic lambda$refresh$8(Ljava/lang/Object;Landroid/content/Context;)V
    .locals 0

    .line 360
    :try_start_0
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->refresh(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-static {p1, p0}, Lio/github/cherwing/mixspacepp/SecurityUi;->message(Landroid/content/Context;Ljava/lang/Throwable;)V

    .line 361
    :goto_0
    return-void
.end method

.method static synthetic lambda$refresh$9(ZLandroid/content/Context;Ljava/lang/String;ILjava/lang/CharSequence;Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 354
    if-eqz p0, :cond_0

    invoke-static {p1, p2, p3}, Lio/github/cherwing/mixspacepp/NativePages;->open(Landroid/content/Context;Ljava/lang/String;I)V

    goto :goto_0

    .line 355
    :cond_0
    invoke-static {p4, p3}, Lio/github/cherwing/mixspacepp/CloneSlots;->label(Ljava/lang/CharSequence;I)Ljava/lang/String;

    move-result-object p0

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "\u6b63\u5728\u521b\u5efa "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p3, "\u2026"

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p3, Lio/github/cherwing/mixspacepp/Os4SecurityUi$$ExternalSyntheticLambda8;

    invoke-direct {p3, p2, p1}, Lio/github/cherwing/mixspacepp/Os4SecurityUi$$ExternalSyntheticLambda8;-><init>(Ljava/lang/String;Landroid/content/Context;)V

    new-instance p2, Lio/github/cherwing/mixspacepp/Os4SecurityUi$$ExternalSyntheticLambda9;

    invoke-direct {p2, p5, p1}, Lio/github/cherwing/mixspacepp/Os4SecurityUi$$ExternalSyntheticLambda9;-><init>(Ljava/lang/Object;Landroid/content/Context;)V

    invoke-static {p1, p0, p3, p2}, Lio/github/cherwing/mixspacepp/SecurityUi;->async(Landroid/content/Context;Ljava/lang/String;Lio/github/cherwing/mixspacepp/SecurityUi$Work;Ljava/lang/Runnable;)V

    .line 362
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method static listener(Ljava/lang/Object;Ljava/lang/String;Lio/github/cherwing/mixspacepp/Os4SecurityUi$Change;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 171
    nop

    .line 172
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_1

    aget-object v5, v0, v4

    .line 173
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    array-length v6, v6

    const/4 v7, 0x1

    if-ne v6, v7, :cond_0

    move-object v2, v5

    .line 172
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 174
    :cond_1
    if-eqz v2, :cond_2

    .line 176
    invoke-virtual {v2}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object p1

    aget-object p1, p1, v3

    .line 177
    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    filled-new-array {p1}, [Ljava/lang/Class;

    move-result-object p1

    new-instance v1, Lio/github/cherwing/mixspacepp/Os4SecurityUi$$ExternalSyntheticLambda10;

    invoke-direct {v1, p2, p0}, Lio/github/cherwing/mixspacepp/Os4SecurityUi$$ExternalSyntheticLambda10;-><init>(Lio/github/cherwing/mixspacepp/Os4SecurityUi$Change;Ljava/lang/Object;)V

    invoke-static {v0, p1, v1}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1

    .line 188
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 189
    return-void

    .line 175
    :cond_2
    new-instance p2, Ljava/lang/NoSuchMethodException;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method static pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 156
    invoke-virtual {p0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-static {p1, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 158
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_0
    new-array v0, v0, [Ljava/lang/Class;

    const-class v2, Landroid/content/Context;

    aput-object v2, v0, v1

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    .line 161
    goto :goto_0

    .line 159
    :catch_0
    move-exception v0

    .line 160
    const-class v0, Landroid/content/Context;

    const-class v2, Landroid/util/AttributeSet;

    filled-new-array {v0, v2}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    const/4 v0, 0x0

    filled-new-array {p0, v0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 162
    :goto_0
    const-string p1, "setKey"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 163
    const-string p1, "setTitle"

    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "setPersistent"

    invoke-static {p0, p2, p1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 165
    return-object p0
.end method

.method private static refresh(Ljava/lang/Object;)V
    .locals 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 292
    move-object/from16 v8, p0

    invoke-static/range {p0 .. p0}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->fragContext(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v9

    .line 293
    invoke-static/range {p0 .. p0}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->fragActivity(Ljava/lang/Object;)Landroid/app/Activity;

    move-result-object v0

    .line 294
    if-eqz v0, :cond_11

    invoke-static {v9}, Lio/github/cherwing/mixspacepp/SecurityUi;->valid(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_b

    .line 295
    :cond_0
    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "package_name"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 296
    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "io.github.cherwing.mixspacepp.instance_user"

    const/4 v3, -0x1

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v11

    .line 297
    const-string v1, "instances"

    invoke-static {v1, v10, v3}, Lio/github/cherwing/mixspacepp/ProfileRpc;->call(Ljava/lang/String;Ljava/lang/String;I)Landroid/os/Bundle;

    move-result-object v12

    .line 298
    const-string v1, "ids"

    invoke-virtual {v12, v1}, Landroid/os/Bundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v1

    .line 299
    const/4 v13, 0x0

    if-nez v1, :cond_1

    filled-new-array {v13}, [I

    move-result-object v1

    :cond_1
    move-object v14, v1

    .line 300
    invoke-virtual {v9}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 301
    invoke-virtual {v9}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, v10, v13}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v15

    .line 302
    const-string v1, "miapp.page"

    invoke-static {v8, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->getAdditionalInstanceField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 303
    if-nez v7, :cond_2

    .line 304
    const-string v0, "MiAppXSpace: OS4 detail refresh skipped, no miapp.page"

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 305
    return-void

    .line 307
    :cond_2
    const-string v1, "j"

    new-array v2, v13, [Ljava/lang/Object;

    invoke-static {v7, v1, v2}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 308
    const-string v6, "setSummary"

    const-string v5, "setOnPreferenceClickListener"

    const-string v4, "g"

    const-string v2, "miuix.preference.TextPreference"

    if-ltz v11, :cond_3

    .line 309
    nop

    .line 310
    invoke-static {v12, v15, v11}, Lio/github/cherwing/mixspacepp/CloneSlots;->display(Landroid/os/Bundle;Ljava/lang/CharSequence;I)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u542f\u52a8 "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 309
    const-string v3, "miapp.start"

    invoke-static {v9, v2, v3, v1}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 311
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v7, v4, v3}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 312
    new-instance v3, Lio/github/cherwing/mixspacepp/Os4SecurityUi$$ExternalSyntheticLambda3;

    invoke-direct {v3, v9, v10, v11}, Lio/github/cherwing/mixspacepp/Os4SecurityUi$$ExternalSyntheticLambda3;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    invoke-static {v1, v5, v3}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->listener(Ljava/lang/Object;Ljava/lang/String;Lio/github/cherwing/mixspacepp/Os4SecurityUi$Change;)V

    .line 313
    const-string v1, "miapp.rename"

    const-string v3, "\u91cd\u547d\u540d\u5206\u8eab"

    invoke-static {v9, v2, v1, v3}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .line 314
    const-string v1, "\u81ea\u5b9a\u4e49\u684c\u9762\u663e\u793a\u540d\u79f0\uff0c\u6e05\u7a7a\u6062\u590d\u9ed8\u8ba4"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v8, v6, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 315
    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v7, v4, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 316
    new-instance v13, Lio/github/cherwing/mixspacepp/Os4SecurityUi$$ExternalSyntheticLambda4;

    move-object v1, v13

    move-object v14, v2

    move-object v2, v0

    move-object v3, v9

    move-object v6, v4

    move-object v4, v10

    move-object/from16 v16, v10

    move-object v10, v5

    move v5, v11

    move/from16 v17, v11

    move-object v11, v6

    move-object v6, v15

    move-object/from16 v18, v7

    invoke-direct/range {v1 .. v7}, Lio/github/cherwing/mixspacepp/Os4SecurityUi$$ExternalSyntheticLambda4;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/lang/String;ILjava/lang/CharSequence;Ljava/lang/Object;)V

    invoke-static {v8, v10, v13}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->listener(Ljava/lang/Object;Ljava/lang/String;Lio/github/cherwing/mixspacepp/Os4SecurityUi$Change;)V

    .line 320
    const-string v1, "miapp.remove"

    const-string v2, "\u5220\u9664\u8fd9\u4e2a\u5206\u8eab"

    invoke-static {v9, v14, v1, v2}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    .line 321
    filled-new-array {v13}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v7, v11, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 322
    new-instance v11, Lio/github/cherwing/mixspacepp/Os4SecurityUi$$ExternalSyntheticLambda5;

    move-object v1, v11

    move-object v2, v13

    move-object v3, v12

    move-object v4, v15

    move/from16 v5, v17

    move-object v6, v9

    move-object/from16 v7, v16

    move-object v8, v0

    invoke-direct/range {v1 .. v8}, Lio/github/cherwing/mixspacepp/Os4SecurityUi$$ExternalSyntheticLambda5;-><init>(Ljava/lang/Object;Landroid/os/Bundle;Ljava/lang/CharSequence;ILandroid/content/Context;Ljava/lang/String;Landroid/app/Activity;)V

    invoke-static {v13, v10, v11}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->listener(Ljava/lang/Object;Ljava/lang/String;Lio/github/cherwing/mixspacepp/Os4SecurityUi$Change;)V

    .line 334
    return-void

    .line 336
    :cond_3
    move-object v11, v4

    move-object/from16 v16, v10

    move-object v10, v5

    move-object v5, v2

    .line 337
    :try_start_0
    invoke-static {v14}, Lio/github/cherwing/mixspacepp/CloneSlots;->next([I)I

    move-result v3
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    move v0, v3

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    .line 338
    :goto_1
    sget-object v4, Lio/github/cherwing/mixspacepp/CloneSlots;->USERS:[I

    array-length v3, v4

    move v2, v13

    :goto_2
    const-string v1, "setEnabled"

    if-ge v2, v3, :cond_7

    aget v13, v4, v2

    .line 339
    invoke-static {v14, v13}, Lio/github/cherwing/mixspacepp/CloneSlots;->contains([II)Z

    move-result v19

    .line 340
    move/from16 v20, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v21, v3

    const-string v3, "miapp.user."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 341
    invoke-static {v12, v15, v13}, Lio/github/cherwing/mixspacepp/CloneSlots;->display(Landroid/os/Bundle;Ljava/lang/CharSequence;I)Ljava/lang/String;

    move-result-object v3

    .line 340
    invoke-static {v9, v5, v2, v3}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 342
    invoke-virtual {v9}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    move-object/from16 v22, v12

    move-object/from16 v12, v16

    invoke-virtual {v2, v12}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 343
    move-object/from16 v16, v4

    const/16 v4, 0x28

    invoke-static {v9, v4}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v4

    .line 344
    move-object/from16 v23, v5

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 346
    move-object/from16 v24, v6

    const/4 v6, 0x0

    invoke-virtual {v2, v6, v6, v4, v4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 347
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 348
    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-direct {v2, v4, v5}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v4, "setIcon"

    invoke-static {v3, v4, v2}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 350
    const/4 v2, 0x1

    new-array v4, v2, [Ljava/lang/Object;

    if-eqz v19, :cond_4

    const-string v2, "\u5df2\u521b\u5efa"

    goto :goto_3

    :cond_4
    const-string v2, "\u70b9\u51fb\u521b\u5efa"

    :goto_3
    const/4 v5, 0x0

    aput-object v2, v4, v5

    const-string v2, "h"

    invoke-static {v3, v2, v4}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 351
    const/4 v2, 0x1

    new-array v4, v2, [Ljava/lang/Object;

    if-nez v19, :cond_6

    if-ne v13, v0, :cond_5

    goto :goto_4

    :cond_5
    const/16 v18, 0x0

    goto :goto_5

    :cond_6
    :goto_4
    const/16 v18, 0x1

    :goto_5
    invoke-static/range {v18 .. v18}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v5, 0x0

    aput-object v2, v4, v5

    invoke-static {v3, v1, v4}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 352
    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v7, v11, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 353
    new-instance v6, Lio/github/cherwing/mixspacepp/Os4SecurityUi$$ExternalSyntheticLambda6;

    move-object v1, v6

    move/from16 v18, v20

    move/from16 v2, v19

    move-object v5, v3

    move/from16 v19, v21

    move-object v3, v9

    move-object v4, v12

    move/from16 v20, v0

    move-object v0, v5

    move-object/from16 v8, v23

    move v5, v13

    move-object v13, v6

    move-object/from16 v21, v12

    move-object/from16 v12, v24

    move-object v6, v15

    move-object/from16 v25, v7

    move-object/from16 v7, p0

    invoke-direct/range {v1 .. v7}, Lio/github/cherwing/mixspacepp/Os4SecurityUi$$ExternalSyntheticLambda6;-><init>(ZLandroid/content/Context;Ljava/lang/String;ILjava/lang/CharSequence;Ljava/lang/Object;)V

    invoke-static {v0, v10, v13}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->listener(Ljava/lang/Object;Ljava/lang/String;Lio/github/cherwing/mixspacepp/Os4SecurityUi$Change;)V

    .line 338
    add-int/lit8 v2, v18, 0x1

    const/4 v13, 0x0

    move-object v5, v8

    move-object v6, v12

    move-object/from16 v4, v16

    move/from16 v3, v19

    move/from16 v0, v20

    move-object/from16 v16, v21

    move-object/from16 v12, v22

    move-object/from16 v7, v25

    move-object/from16 v8, p0

    goto/16 :goto_2

    .line 365
    :cond_7
    move-object v8, v5

    move-object/from16 v25, v7

    move-object/from16 v22, v12

    move-object/from16 v21, v16

    move-object v12, v6

    array-length v0, v14

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v0, :cond_9

    aget v3, v14, v2

    if-eqz v3, :cond_8

    invoke-static {v3}, Lio/github/cherwing/mixspacepp/CloneSlots;->allowed(I)Z

    move-result v4

    if-nez v4, :cond_8

    .line 366
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "miapp.legacy."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 367
    invoke-static {v15, v3}, Lio/github/cherwing/mixspacepp/CloneSlots;->label(Ljava/lang/CharSequence;I)Ljava/lang/String;

    move-result-object v5

    .line 366
    invoke-static {v9, v8, v4, v5}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 368
    const-string v5, "\u65e7\u7248\u672c\u5206\u8eab\uff0c\u53ef\u8fdb\u5165\u6e05\u7406"

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v12, v5}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 369
    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v6, v25

    invoke-static {v6, v11, v5}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 370
    new-instance v5, Lio/github/cherwing/mixspacepp/Os4SecurityUi$$ExternalSyntheticLambda7;

    move-object/from16 v7, v21

    invoke-direct {v5, v9, v7, v3}, Lio/github/cherwing/mixspacepp/Os4SecurityUi$$ExternalSyntheticLambda7;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    invoke-static {v4, v10, v5}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->listener(Ljava/lang/Object;Ljava/lang/String;Lio/github/cherwing/mixspacepp/Os4SecurityUi$Change;)V

    goto :goto_7

    .line 365
    :cond_8
    move-object/from16 v7, v21

    move-object/from16 v6, v25

    :goto_7
    add-int/lit8 v2, v2, 0x1

    move-object/from16 v25, v6

    move-object/from16 v21, v7

    goto :goto_6

    .line 372
    :cond_9
    const-string v0, "xspace_setting"

    move-object/from16 v7, p0

    invoke-static {v7, v0}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->findPref(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 373
    if-eqz v0, :cond_b

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    array-length v4, v14

    if-le v4, v2, :cond_a

    goto :goto_8

    :cond_a
    const/4 v2, 0x0

    :goto_8
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v4, 0x0

    aput-object v2, v3, v4

    invoke-static {v0, v1, v3}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 374
    :cond_b
    const-string v0, "miapp.default"

    invoke-static {v7, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->getAdditionalInstanceField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 375
    if-eqz v2, :cond_c

    const-string v3, "*"

    move-object/from16 v1, p0

    move-object v4, v14

    move-object v5, v15

    move-object/from16 v6, v22

    invoke-static/range {v1 .. v6}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->dropdown(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;[ILjava/lang/CharSequence;Landroid/os/Bundle;)V

    .line 376
    :cond_c
    const-string v0, "android.provider.MiuiSettings$XSpace"

    invoke-virtual {v9}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 377
    const-string v1, "e"

    const-string v2, "f"

    const-string v3, "d"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    :goto_9
    const/4 v1, 0x3

    if-ge v9, v1, :cond_f

    aget-object v1, v8, v9

    .line 378
    invoke-static {v7, v1}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->fieldOrNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 379
    if-nez v2, :cond_d

    const/4 v10, 0x0

    goto :goto_a

    .line 380
    :cond_d
    const-string v1, "getKey"

    const/4 v10, 0x0

    new-array v3, v10, [Ljava/lang/Object;

    invoke-static {v2, v1, v3}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 381
    const-string v3, "getSettingAppType"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v3, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Ljava/lang/String;

    .line 382
    if-eqz v3, :cond_e

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_e

    .line 383
    move-object/from16 v1, p0

    move-object v4, v14

    move-object v5, v15

    move-object/from16 v6, v22

    invoke-static/range {v1 .. v6}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->dropdown(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;[ILjava/lang/CharSequence;Landroid/os/Bundle;)V

    .line 377
    :cond_e
    :goto_a
    add-int/lit8 v9, v9, 0x1

    goto :goto_9

    .line 385
    :cond_f
    const-string v0, "checkbox"

    invoke-static {v7, v0}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->findPref(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 386
    if-eqz v0, :cond_10

    .line 387
    const/16 v1, 0x3e7

    invoke-static {v14, v1}, Lio/github/cherwing/mixspacepp/CloneSlots;->contains([II)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "setChecked"

    invoke-static {v0, v2, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 388
    :cond_10
    return-void

    .line 294
    :cond_11
    :goto_b
    return-void
.end method

.method private static resId(Landroid/content/Context;Ljava/lang/String;)I
    .locals 2

    .line 81
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string v0, "id"

    const-string v1, "com.miui.securitycore"

    invoke-virtual {p0, p1, v0, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static screen(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 140
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "getPreferenceScreen"

    invoke-static {p0, v1, v0}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static setup(Ljava/lang/Object;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 192
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->fragContext(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v0

    .line 193
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->fragActivity(Ljava/lang/Object;)Landroid/app/Activity;

    move-result-object v1

    .line 194
    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "package_name"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 195
    if-nez v2, :cond_0

    .line 196
    const-string p0, "MiAppXSpace: OS4 detail setup skipped, no package_name"

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 197
    return-void

    .line 199
    :cond_0
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->screen(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 200
    const-string v4, "checkbox"

    invoke-static {p0, v4}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->findPref(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 201
    const-string v5, "xspace_setting"

    invoke-static {p0, v5}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->findPref(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 202
    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v3, :cond_1

    move v8, v6

    goto :goto_0

    :cond_1
    move v8, v7

    :goto_0
    if-eqz v4, :cond_2

    move v9, v6

    goto :goto_1

    :cond_2
    move v9, v7

    :goto_1
    if-eqz v5, :cond_3

    goto :goto_2

    :cond_3
    move v6, v7

    :goto_2
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "MiAppXSpace: OS4 detail setup pkg="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " screen="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, " checkbox="

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " xspace_setting="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 205
    if-eqz v3, :cond_d

    .line 206
    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v6, "io.github.cherwing.mixspacepp.instance_user"

    const/4 v8, -0x1

    invoke-virtual {v1, v6, v8}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 207
    const-string v6, "setOrder"

    if-ltz v1, :cond_4

    .line 208
    const-string v4, "j"

    new-array v8, v7, [Ljava/lang/Object;

    invoke-static {v3, v4, v8}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 209
    :cond_4
    if-eqz v4, :cond_5

    if-eqz v5, :cond_5

    .line 210
    const-string v8, "\u7cfb\u7edf\u5206\u8eab"

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    const-string v9, "setTitle"

    invoke-static {v4, v9, v8}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 211
    const-string v8, "\u4f7f\u7528\u7cfb\u7edf\u63d0\u4f9b\u5206\u8eab,\u7528\u6237ID999,\u5e94\u7528\u4f4dID\u4e3a2"

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    const-string v9, "setSummary"

    invoke-static {v4, v9, v8}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v4, v6, v8}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 213
    const/16 v4, 0x14

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v5, v6, v4}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 215
    :cond_5
    :goto_3
    nop

    .line 216
    if-gez v1, :cond_6

    const-string v4, "\u5e94\u7528\u5206\u8eab"

    goto :goto_4

    :cond_6
    const-string v4, "\u5206\u8eab\u7ba1\u7406"

    .line 215
    :goto_4
    const-string v8, "miuix.preference.PreferenceCategory"

    const-string v9, "miapp.instances"

    invoke-static {v0, v8, v9, v4}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 217
    const/16 v9, 0xa

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v4, v6, v9}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 218
    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v9

    const-string v10, "g"

    invoke-static {v3, v10, v9}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 219
    const-string v9, "miapp.page"

    invoke-static {p0, v9, v4}, Lio/github/cherwing/mixspacepp/HookReflect;->setAdditionalInstanceField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 220
    if-gez v1, :cond_c

    .line 221
    const-string v1, "miapp.limit"

    const-string v4, "\u6700\u591a\u521b\u5efa 9 \u4e2a\u5206\u8eab(\u7cfb\u7edf\u63d0\u4f9b1\u4e2a+\u6a21\u5757\u989d\u5916\u63d0\u4f9b8\u4e2a)"

    invoke-static {v0, v8, v1, v4}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 223
    const/16 v4, 0xb

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v6, v4}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 224
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v3, v10, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 225
    const-string v1, "miuix.preference.DropDownPreference"

    const-string v4, "\u9ed8\u8ba4\u6253\u5f00\u5e94\u7528"

    const-string v6, "miapp.default"

    invoke-static {v0, v1, v6, v4}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 226
    if-eqz v5, :cond_7

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v5, v10, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    .line 227
    :cond_7
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v3, v10, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 228
    :goto_5
    invoke-static {p0, v6, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->setAdditionalInstanceField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 229
    const-string v0, "e"

    const-string v1, "f"

    const-string v3, "d"

    filled-new-array {v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    move v1, v7

    :goto_6
    const-string v3, "setVisible"

    const/4 v4, 0x3

    if-ge v1, v4, :cond_b

    aget-object v4, v0, v1

    .line 230
    invoke-static {p0, v4}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->fieldOrNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 231
    if-nez v4, :cond_8

    goto :goto_7

    .line 232
    :cond_8
    const-string v5, "getKey"

    new-array v6, v7, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 233
    const-string v6, "send"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_9

    const-string v6, "login"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_9

    const-string v6, "open"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 234
    :cond_9
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v3, v5}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 229
    :cond_a
    :goto_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 236
    :cond_b
    const-string v0, "com.tencent.mm"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 237
    invoke-static {p0, v10}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->fieldOrNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 238
    if-eqz v0, :cond_c

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v3, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 241
    :cond_c
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Os4SecurityUi;->refresh(Ljava/lang/Object;)V

    .line 242
    return-void

    .line 205
    :cond_d
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "getPreferenceScreen() null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
