.class final Lio/github/cherwing/mixspacepp/NativePages;
.super Ljava/lang/Object;
.source "NativePages.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/cherwing/mixspacepp/NativePages$Change;
    }
.end annotation


# static fields
.field static final DETAIL:Ljava/lang/String; = "com.miui.xspace.ui.activity.XSpaceDefaultAppActivity"

.field static final STOCK:Ljava/lang/String; = "io.github.cherwing.mixspacepp.stock_enable"

.field static final USER:Ljava/lang/String; = "io.github.cherwing.mixspacepp.instance_user"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static dropdown(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;[ILjava/lang/CharSequence;Landroid/os/Bundle;)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 85
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v4, p2

    move-object/from16 v2, p3

    const/4 v3, 0x0

    new-array v5, v3, [Ljava/lang/Object;

    const-string v6, "getContext"

    invoke-static {v0, v6, v5}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Landroid/content/Context;

    const-string v5, "getActivity"

    new-array v6, v3, [Ljava/lang/Object;

    invoke-static {v0, v5, v6}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v5, "package_name"

    invoke-virtual {v0, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 86
    const-string v0, "miapp_xspace_defaults"

    invoke-virtual {v7, v0, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "|"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 87
    const-string v8, "*"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    const/4 v9, 0x1

    if-eqz v8, :cond_0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v8

    invoke-static {v8, v5}, Lio/github/cherwing/mixspacepp/ResolverDefaults;->hasOverrides(Ljava/util/Map;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_0

    move v8, v9

    goto :goto_0

    :cond_0
    move v8, v3

    .line 88
    :goto_0
    array-length v10, v2

    add-int/2addr v10, v9

    add-int/2addr v10, v8

    new-array v11, v10, [Ljava/lang/String;

    new-array v12, v10, [Ljava/lang/String;

    const-string v13, "\u6bcf\u6b21\u8be2\u95ee"

    aput-object v13, v11, v3

    const-string v13, "-1"

    aput-object v13, v12, v3

    .line 89
    move v13, v3

    :goto_1
    array-length v14, v2

    if-ge v13, v14, :cond_1

    add-int/lit8 v14, v13, 0x1

    aget v15, v2, v13

    move-object/from16 v3, p4

    move/from16 p0, v9

    move-object/from16 v9, p5

    invoke-static {v9, v3, v15}, Lio/github/cherwing/mixspacepp/CloneSlots;->display(Landroid/os/Bundle;Ljava/lang/CharSequence;I)Ljava/lang/String;

    move-result-object v15

    aput-object v15, v11, v14

    aget v13, v2, v13

    invoke-static {v13}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v13

    aput-object v13, v12, v14

    move/from16 v9, p0

    move v13, v14

    const/4 v3, 0x0

    goto :goto_1

    .line 90
    :cond_1
    move/from16 p0, v9

    const/4 v3, -0x2

    if-eqz v8, :cond_2

    add-int/lit8 v10, v10, -0x1

    const-string v9, "\u6309\u5df2\u8bb0\u4f4f\u7684\u9009\u62e9"

    aput-object v9, v11, v10

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v12, v10

    .line 91
    :cond_2
    const-string v9, "dropdown.entries"

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v9, v1, v10}, Lio/github/cherwing/mixspacepp/JavaBindings;->call(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string v9, "dropdown.values"

    filled-new-array {v12}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v9, v1, v10}, Lio/github/cherwing/mixspacepp/JavaBindings;->call(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    const-string v9, "dropdown.field"

    invoke-static {v9, v1, v12}, Lio/github/cherwing/mixspacepp/JavaBindings;->set(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 93
    const/4 v9, -0x1

    invoke-interface {v0, v6, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v10

    .line 94
    if-ltz v10, :cond_3

    invoke-static {v2, v10}, Lio/github/cherwing/mixspacepp/CloneSlots;->contains([II)Z

    move-result v11

    if-nez v11, :cond_3

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v10

    invoke-interface {v10, v6}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v10

    invoke-interface {v10}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_2

    .line 95
    :cond_3
    move v9, v10

    :goto_2
    if-eqz v8, :cond_4

    goto :goto_3

    :cond_4
    move v3, v9

    :goto_3
    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v8, "dropdown.select"

    invoke-static {v8, v1, v3}, Lio/github/cherwing/mixspacepp/JavaBindings;->call(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    array-length v2, v2

    move/from16 v3, p0

    if-le v2, v3, :cond_5

    goto :goto_4

    :cond_5
    const/4 v3, 0x0

    :goto_4
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "setEnabled"

    invoke-static {v1, v3, v2}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    new-instance v2, Lio/github/cherwing/mixspacepp/NativePages$0;

    move-object v3, v0

    invoke-direct/range {v2 .. v7}, Lio/github/cherwing/mixspacepp/NativePages$0;-><init>(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)V

    const-string v0, "setOnPreferenceChangeListener"

    invoke-static {v1, v0, v2}, Lio/github/cherwing/mixspacepp/NativePages;->listener(Ljava/lang/Object;Ljava/lang/String;Lio/github/cherwing/mixspacepp/NativePages$Change;)V

    .line 107
    return-void
.end method

.method static install(Ljava/lang/ClassLoader;)V
    .locals 1

    .line 19
    const-string p0, "ui.detail.create"

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/JavaBindings;->method(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-instance v0, Lio/github/cherwing/mixspacepp/NativePages$1;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/NativePages$1;-><init>()V

    invoke-static {p0, v0}, Lio/github/cherwing/mixspacepp/Hooks;->hookMethod(Ljava/lang/reflect/Executable;Lio/github/cherwing/mixspacepp/HookCallback;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    .line 22
    const-string p0, "ui.detail.resume"

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/JavaBindings;->method(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-instance v0, Lio/github/cherwing/mixspacepp/NativePages$2;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/NativePages$2;-><init>()V

    invoke-static {p0, v0}, Lio/github/cherwing/mixspacepp/Hooks;->hookMethod(Ljava/lang/reflect/Executable;Lio/github/cherwing/mixspacepp/HookCallback;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    .line 25
    const-string p0, "contract.detail.activity"

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/JavaBindings;->method(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-instance v0, Lio/github/cherwing/mixspacepp/NativePages$3;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/NativePages$3;-><init>()V

    invoke-static {p0, v0}, Lio/github/cherwing/mixspacepp/Hooks;->hookMethod(Ljava/lang/reflect/Executable;Lio/github/cherwing/mixspacepp/HookCallback;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    .line 37
    return-void
.end method

.method static synthetic lambda$dropdown$1(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Ljava/lang/Object;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 97
    invoke-virtual {p5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-static {p5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p5

    .line 98
    const/4 v0, -0x2

    const/4 v1, 0x0

    if-ne p5, v0, :cond_0

    return v1

    .line 99
    :cond_0
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 101
    const-string v2, "*"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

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

    .line 102
    :cond_2
    invoke-interface {v0, p3, p5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 103
    const-string p0, "android.provider.MiuiSettings$XSpace"

    invoke-virtual {p4}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p2

    invoke-static {p0, p2}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 104
    const/4 p2, 0x1

    if-nez p5, :cond_3

    move v1, p2

    goto :goto_1

    :cond_3
    const/16 p3, 0x3e7

    if-ne p5, p3, :cond_4

    const/4 v1, 0x2

    :cond_4
    :goto_1
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p4, p1, p3}, [Ljava/lang/Object;

    move-result-object p1

    const-string p3, "setAskType"

    invoke-static {p0, p3, p1}, Lio/github/cherwing/mixspacepp/HookReflect;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    return p2
.end method

.method static synthetic lambda$listener$0(Lio/github/cherwing/mixspacepp/NativePages$Change;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 50
    invoke-virtual {p3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "toString"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "MiApp native preference listener"

    return-object p0

    .line 51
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

    .line 52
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

    .line 53
    :cond_3
    :try_start_0
    array-length p2, p4

    if-le p2, v0, :cond_4

    aget-object p2, p4, v0

    goto :goto_1

    :cond_4
    aget-object p2, p4, v1

    :goto_1
    invoke-interface {p0, p2}, Lio/github/cherwing/mixspacepp/NativePages$Change;->run(Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    const-string p2, "getContext"

    new-array p3, v1, [Ljava/lang/Object;

    invoke-static {p1, p2, p3}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Context;

    invoke-static {p1, p0}, Lio/github/cherwing/mixspacepp/SecurityUi;->message(Landroid/content/Context;Ljava/lang/Throwable;)V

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

    .line 161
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

    .line 124
    invoke-static {p0, p1, p2}, Lio/github/cherwing/mixspacepp/SecurityUi;->start(Landroid/content/Context;Ljava/lang/String;I)V

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$refresh$3(Landroid/app/Activity;Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 128
    invoke-static/range {p0 .. p5}, Lio/github/cherwing/mixspacepp/SecurityUi;->renameClone(Landroid/app/Activity;Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Ljava/lang/Object;)V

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

    .line 133
    const-string v0, "remove"

    invoke-static {v0, p0, p1}, Lio/github/cherwing/mixspacepp/ProfileRpc;->call(Ljava/lang/String;Ljava/lang/String;I)Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "stock"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    invoke-static {p2, p0, p1}, Lio/github/cherwing/mixspacepp/StockClone;->change(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 134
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

    .line 132
    new-instance p4, Lio/github/cherwing/mixspacepp/NativePages$9;

    invoke-direct {p4, p1, p2, p0}, Lio/github/cherwing/mixspacepp/NativePages$9;-><init>(Ljava/lang/String;ILandroid/content/Context;)V

    .line 134
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Lio/github/cherwing/mixspacepp/NativePages$10;

    invoke-direct {p1, p3}, Lio/github/cherwing/mixspacepp/NativePages$10;-><init>(Landroid/app/Activity;)V

    .line 132
    const-string p2, "\u6b63\u5728\u5220\u9664\u5206\u8eab\u2026"

    invoke-static {p0, p2, p4, p1}, Lio/github/cherwing/mixspacepp/SecurityUi;->async(Landroid/content/Context;Ljava/lang/String;Lio/github/cherwing/mixspacepp/SecurityUi$Work;Ljava/lang/Runnable;)V

    .line 134
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$refresh$6(Ljava/lang/Object;Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;ILandroid/app/Activity;Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 131
    new-instance p6, Ljava/lang/StringBuilder;

    invoke-direct {p6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u786e\u8ba4\u5220\u9664 "

    invoke-virtual {p6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p6, "setTitle"

    invoke-static {p0, p6, p1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "\u5220\u9664\u4f1a\u6e05\u9664\u8fd9\u4e2a\u5206\u8eab\u7684\u5168\u90e8\u5e94\u7528\u6570\u636e\uff0c\u518d\u6b21\u70b9\u51fb\u786e\u8ba4\u3002"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p6, "setSummary"

    invoke-static {p0, p6, p1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    new-instance p1, Lio/github/cherwing/mixspacepp/NativePages$11;

    invoke-direct {p1, p2, p3, p4, p5}, Lio/github/cherwing/mixspacepp/NativePages$11;-><init>(Landroid/content/Context;Ljava/lang/String;ILandroid/app/Activity;)V

    const-string p2, "setOnPreferenceClickListener"

    invoke-static {p0, p2, p1}, Lio/github/cherwing/mixspacepp/NativePages;->listener(Ljava/lang/Object;Ljava/lang/String;Lio/github/cherwing/mixspacepp/NativePages$Change;)V

    .line 134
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

    .line 151
    const-string v0, "add"

    const/4 v1, -0x1

    invoke-static {v0, p0, v1}, Lio/github/cherwing/mixspacepp/ProfileRpc;->call(Ljava/lang/String;Ljava/lang/String;I)Landroid/os/Bundle;

    move-result-object v0

    .line 152
    const-string v1, "stock"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    invoke-static {p1, p0, v0}, Lio/github/cherwing/mixspacepp/StockClone;->change(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_0

    .line 153
    :cond_0
    const-string p0, "user"

    invoke-virtual {v0, p0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/SecurityUi;->prepareClone(I)V

    .line 154
    :goto_0
    return-void
.end method

.method static synthetic lambda$refresh$8(Ljava/lang/Object;Landroid/content/Context;)V
    .locals 0

    .line 154
    :try_start_0
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/NativePages;->refresh(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-static {p1, p0}, Lio/github/cherwing/mixspacepp/SecurityUi;->message(Landroid/content/Context;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method static synthetic lambda$refresh$9(ZLandroid/content/Context;Ljava/lang/String;ILandroid/os/Bundle;Ljava/lang/CharSequence;Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 149
    if-eqz p0, :cond_0

    invoke-static {p1, p2, p3}, Lio/github/cherwing/mixspacepp/NativePages;->open(Landroid/content/Context;Ljava/lang/String;I)V

    goto :goto_0

    .line 150
    :cond_0
    invoke-static {p4, p5, p3}, Lio/github/cherwing/mixspacepp/CloneSlots;->display(Landroid/os/Bundle;Ljava/lang/CharSequence;I)Ljava/lang/String;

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

    new-instance p3, Lio/github/cherwing/mixspacepp/NativePages$13;

    invoke-direct {p3, p2, p1}, Lio/github/cherwing/mixspacepp/NativePages$13;-><init>(Ljava/lang/String;Landroid/content/Context;)V

    new-instance p2, Lio/github/cherwing/mixspacepp/NativePages$14;

    invoke-direct {p2, p6, p1}, Lio/github/cherwing/mixspacepp/NativePages$14;-><init>(Ljava/lang/Object;Landroid/content/Context;)V

    invoke-static {p1, p0, p3, p2}, Lio/github/cherwing/mixspacepp/SecurityUi;->async(Landroid/content/Context;Ljava/lang/String;Lio/github/cherwing/mixspacepp/SecurityUi$Work;Ljava/lang/Runnable;)V

    .line 155
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method static listener(Ljava/lang/Object;Ljava/lang/String;Lio/github/cherwing/mixspacepp/NativePages$Change;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 46
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    .line 47
    :goto_1
    if-eqz v4, :cond_2

    .line 48
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object p1

    aget-object p1, p1, v2

    .line 49
    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    aput-object p1, v1, v2

    new-instance p1, Lio/github/cherwing/mixspacepp/NativePages$12;

    invoke-direct {p1, p2, p0}, Lio/github/cherwing/mixspacepp/NativePages$12;-><init>(Lio/github/cherwing/mixspacepp/NativePages$Change;Ljava/lang/Object;)V

    invoke-static {v0, v1, p1}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1

    .line 55
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v4, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    return-void

    .line 47
    :cond_2
    new-instance p0, Ljava/lang/NoSuchMethodException;

    invoke-direct {p0, p1}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static open(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 3

    .line 14
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.miui.securitycore"

    const-string v2, "com.miui.xspace.ui.activity.XSpaceDefaultAppActivity"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "package_name"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 15
    if-ltz p2, :cond_0

    const-string v0, "io.github.cherwing.mixspacepp.instance_user"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 16
    :cond_0
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 17
    return-void
.end method

.method static pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 39
    invoke-virtual {p0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-static {p1, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 40
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_0
    new-array v2, v0, [Ljava/lang/Class;

    const-class v3, Landroid/content/Context;

    aput-object v3, v2, v1

    invoke-virtual {p1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    .line 41
    goto :goto_0

    :catch_0
    move-exception v2

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Landroid/content/Context;

    aput-object v3, v2, v1

    const-class v3, Landroid/util/AttributeSet;

    aput-object v3, v2, v0

    invoke-virtual {p1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    const/4 v0, 0x0

    filled-new-array {p0, v0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 42
    :goto_0
    const-string p1, "setKey"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "setTitle"

    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "setPersistent"

    invoke-static {p0, p2, p1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method static refresh(Ljava/lang/Object;)V
    .locals 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 109
    move-object/from16 v1, p0

    const/4 v8, 0x0

    new-array v0, v8, [Ljava/lang/Object;

    const-string v2, "getContext"

    invoke-static {v1, v2, v0}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/content/Context;

    const-string v0, "getActivity"

    new-array v3, v8, [Ljava/lang/Object;

    invoke-static {v1, v0, v3}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/app/Activity;

    .line 110
    if-eqz v7, :cond_c

    invoke-static {v2}, Lio/github/cherwing/mixspacepp/SecurityUi;->valid(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_b

    .line 111
    :cond_0
    invoke-virtual {v7}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v3, "package_name"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "io.github.cherwing.mixspacepp.instance_user"

    const/4 v5, -0x1

    invoke-virtual {v0, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    .line 112
    const-string v0, "instances"

    invoke-static {v0, v3, v5}, Lio/github/cherwing/mixspacepp/ProfileRpc;->call(Ljava/lang/String;Ljava/lang/String;I)Landroid/os/Bundle;

    move-result-object v0

    .line 113
    const-string v6, "ids"

    invoke-virtual {v0, v6}, Landroid/os/Bundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v9

    .line 114
    const-string v6, "names"

    invoke-virtual {v0, v6}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v6

    .line 115
    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v10

    invoke-virtual {v10, v3, v8}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v10

    invoke-virtual {v0, v10}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v10

    .line 116
    const-string v0, "miapp.page"

    invoke-static {v1, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->getAdditionalInstanceField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    const-string v0, "pref.clear"

    new-array v12, v8, [Ljava/lang/Object;

    invoke-static {v0, v11, v12}, Lio/github/cherwing/mixspacepp/JavaBindings;->call(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 117
    const-string v12, "setSummary"

    const-string v13, "setOnPreferenceClickListener"

    const-string v14, "pref.add"

    const-string v15, "miuix.preference.TextPreference"

    if-ltz v4, :cond_2

    .line 119
    :try_start_0
    const-string v0, "id/name"

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/JavaBindings;->resource(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v7, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 120
    if-eqz v0, :cond_1

    invoke-static {v6, v10, v4}, Lio/github/cherwing/mixspacepp/CloneSlots;->display(Landroid/os/Bundle;Ljava/lang/CharSequence;I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 121
    :catchall_0
    move-exception v0

    :cond_1
    :goto_0
    nop

    .line 122
    invoke-static {v6, v10, v4}, Lio/github/cherwing/mixspacepp/CloneSlots;->display(Landroid/os/Bundle;Ljava/lang/CharSequence;I)Ljava/lang/String;

    move-result-object v5

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u542f\u52a8 "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v6, "miapp.start"

    invoke-static {v2, v15, v6, v0}, Lio/github/cherwing/mixspacepp/NativePages;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v14, v11, v6}, Lio/github/cherwing/mixspacepp/JavaBindings;->call(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    new-instance v6, Lio/github/cherwing/mixspacepp/NativePages$4;

    invoke-direct {v6, v2, v3, v4}, Lio/github/cherwing/mixspacepp/NativePages$4;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    invoke-static {v0, v13, v6}, Lio/github/cherwing/mixspacepp/NativePages;->listener(Ljava/lang/Object;Ljava/lang/String;Lio/github/cherwing/mixspacepp/NativePages$Change;)V

    .line 125
    const-string v0, "miapp.rename"

    const-string v6, "\u91cd\u547d\u540d\u5206\u8eab"

    invoke-static {v2, v15, v0, v6}, Lio/github/cherwing/mixspacepp/NativePages;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .line 126
    const-string v0, "\u81ea\u5b9a\u4e49\u684c\u9762\u663e\u793a\u540d\u79f0\uff0c\u6e05\u7a7a\u6062\u590d\u9ed8\u8ba4"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v8, v12, v0}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v14, v11, v0}, Lio/github/cherwing/mixspacepp/JavaBindings;->call(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    new-instance v0, Lio/github/cherwing/mixspacepp/NativePages$5;

    move-object v6, v1

    move-object v1, v7

    invoke-direct/range {v0 .. v6}, Lio/github/cherwing/mixspacepp/NativePages$5;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Ljava/lang/Object;)V

    invoke-static {v8, v13, v0}, Lio/github/cherwing/mixspacepp/NativePages;->listener(Ljava/lang/Object;Ljava/lang/String;Lio/github/cherwing/mixspacepp/NativePages$Change;)V

    .line 129
    const-string v0, "miapp.remove"

    const-string v6, "\u5220\u9664\u8fd9\u4e2a\u5206\u8eab"

    invoke-static {v2, v15, v0, v6}, Lio/github/cherwing/mixspacepp/NativePages;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v14, v11, v6}, Lio/github/cherwing/mixspacepp/JavaBindings;->call(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    new-instance v1, Lio/github/cherwing/mixspacepp/NativePages$6;

    move-object v6, v5

    move-object v5, v3

    move-object v3, v6

    move v6, v4

    move-object v4, v2

    move-object v2, v0

    invoke-direct/range {v1 .. v7}, Lio/github/cherwing/mixspacepp/NativePages$6;-><init>(Ljava/lang/Object;Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;ILandroid/app/Activity;)V

    invoke-static {v2, v13, v1}, Lio/github/cherwing/mixspacepp/NativePages;->listener(Ljava/lang/Object;Ljava/lang/String;Lio/github/cherwing/mixspacepp/NativePages$Change;)V

    .line 135
    return-void

    .line 137
    :cond_2
    :try_start_1
    invoke-static {v9}, Lio/github/cherwing/mixspacepp/CloneSlots;->next([I)I

    move-result v5
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0

    :goto_1
    move v0, v5

    goto :goto_2

    :catch_0
    move-exception v0

    goto :goto_1

    .line 138
    :goto_2
    sget-object v1, Lio/github/cherwing/mixspacepp/CloneSlots;->USERS:[I

    array-length v4, v1

    move v5, v8

    :goto_3
    const-string v7, "setEnabled"

    if-ge v5, v4, :cond_6

    move/from16 v16, v4

    aget v4, v1, v5

    .line 139
    move-object/from16 v17, v1

    invoke-static {v9, v4}, Lio/github/cherwing/mixspacepp/CloneSlots;->contains([II)Z

    move-result v1

    .line 140
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v19, v1

    const-string v1, "miapp.user."

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v10, v4}, Lio/github/cherwing/mixspacepp/CloneSlots;->display(Landroid/os/Bundle;Ljava/lang/CharSequence;I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v15, v1, v8}, Lio/github/cherwing/mixspacepp/NativePages;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .line 141
    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 142
    move-object/from16 v20, v2

    invoke-virtual/range {v20 .. v20}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v21, "dimen/xspace_resolve_app_icon_size"

    move-object/from16 v22, v3

    invoke-static/range {v21 .. v21}, Lio/github/cherwing/mixspacepp/JavaBindings;->resource(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    .line 143
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 144
    move/from16 v21, v5

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v5, v2, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 145
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual/range {v20 .. v20}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "setIcon"

    invoke-static {v8, v2, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    if-eqz v19, :cond_3

    const-string v1, "\u5df2\u521b\u5efa"

    goto :goto_4

    :cond_3
    const-string v1, "\u70b9\u51fb\u521b\u5efa"

    :goto_4
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "text.value"

    invoke-static {v2, v8, v1}, Lio/github/cherwing/mixspacepp/JavaBindings;->call(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    if-nez v19, :cond_5

    if-ne v4, v0, :cond_4

    goto :goto_5

    :cond_4
    const/16 v18, 0x0

    goto :goto_6

    :cond_5
    :goto_5
    const/16 v18, 0x1

    :goto_6
    invoke-static/range {v18 .. v18}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v8, v7, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 147
    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v14, v11, v1}, Lio/github/cherwing/mixspacepp/JavaBindings;->call(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    move v5, v0

    new-instance v0, Lio/github/cherwing/mixspacepp/NativePages$7;

    move-object v1, v10

    move v10, v5

    move-object v5, v6

    move-object v6, v1

    move-object/from16 v7, p0

    move/from16 v1, v19

    move-object/from16 v2, v20

    move-object/from16 v3, v22

    invoke-direct/range {v0 .. v7}, Lio/github/cherwing/mixspacepp/NativePages$7;-><init>(ZLandroid/content/Context;Ljava/lang/String;ILandroid/os/Bundle;Ljava/lang/CharSequence;Ljava/lang/Object;)V

    move-object v1, v6

    move-object v6, v5

    move-object v5, v1

    move-object v1, v7

    invoke-static {v8, v13, v0}, Lio/github/cherwing/mixspacepp/NativePages;->listener(Ljava/lang/Object;Ljava/lang/String;Lio/github/cherwing/mixspacepp/NativePages$Change;)V

    .line 138
    add-int/lit8 v0, v21, 0x1

    move-object v1, v5

    move v5, v0

    move v0, v10

    move-object v10, v1

    move/from16 v4, v16

    move-object/from16 v1, v17

    const/4 v8, 0x0

    goto/16 :goto_3

    .line 159
    :cond_6
    move-object/from16 v1, p0

    move-object v5, v10

    array-length v0, v9

    const/4 v4, 0x0

    :goto_7
    if-ge v4, v0, :cond_8

    aget v8, v9, v4

    if-eqz v8, :cond_7

    invoke-static {v8}, Lio/github/cherwing/mixspacepp/CloneSlots;->allowed(I)Z

    move-result v10

    if-nez v10, :cond_7

    .line 160
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v16, v0

    const-string v0, "miapp.legacy."

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v5, v8}, Lio/github/cherwing/mixspacepp/CloneSlots;->display(Landroid/os/Bundle;Ljava/lang/CharSequence;I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v2, v15, v0, v10}, Lio/github/cherwing/mixspacepp/NativePages;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 161
    const-string v10, "\u65e7\u7248\u672c\u5206\u8eab\uff0c\u53ef\u8fdb\u5165\u6e05\u7406"

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v0, v12, v10}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v14, v11, v10}, Lio/github/cherwing/mixspacepp/JavaBindings;->call(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v10, Lio/github/cherwing/mixspacepp/NativePages$8;

    invoke-direct {v10, v2, v3, v8}, Lio/github/cherwing/mixspacepp/NativePages$8;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    invoke-static {v0, v13, v10}, Lio/github/cherwing/mixspacepp/NativePages;->listener(Ljava/lang/Object;Ljava/lang/String;Lio/github/cherwing/mixspacepp/NativePages$Change;)V

    goto :goto_8

    .line 159
    :cond_7
    move/from16 v16, v0

    :goto_8
    add-int/lit8 v4, v4, 0x1

    move/from16 v0, v16

    goto :goto_7

    .line 163
    :cond_8
    const-string v0, "xspace_setting"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v8, "findPreference"

    invoke-static {v1, v8, v0}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    array-length v3, v9

    const/4 v4, 0x1

    if-le v3, v4, :cond_9

    goto :goto_9

    :cond_9
    const/4 v4, 0x0

    :goto_9
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v7, v3}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    const-string v0, "miapp.default"

    invoke-static {v1, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->getAdditionalInstanceField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v3, "*"

    move-object/from16 v20, v2

    move-object v4, v9

    move-object v2, v0

    invoke-static/range {v1 .. v6}, Lio/github/cherwing/mixspacepp/NativePages;->dropdown(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;[ILjava/lang/CharSequence;Landroid/os/Bundle;)V

    .line 165
    const-string v0, "android.provider.MiuiSettings$XSpace"

    invoke-virtual/range {v20 .. v20}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-static {v0, v2}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 166
    const-string v2, "e"

    const-string v3, "f"

    const-string v7, "d"

    filled-new-array {v7, v2, v3}, [Ljava/lang/String;

    move-result-object v7

    const/4 v9, 0x0

    :goto_a
    const/4 v2, 0x3

    if-ge v9, v2, :cond_b

    aget-object v2, v7, v9

    .line 167
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "detail."

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Lio/github/cherwing/mixspacepp/JavaBindings;->get(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "getKey"

    const/4 v10, 0x0

    new-array v11, v10, [Ljava/lang/Object;

    invoke-static {v2, v3, v11}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 168
    const-string v11, "getSettingAppType"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v11, v3}, Lio/github/cherwing/mixspacepp/HookReflect;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 169
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_a

    invoke-static/range {v1 .. v6}, Lio/github/cherwing/mixspacepp/NativePages;->dropdown(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;[ILjava/lang/CharSequence;Landroid/os/Bundle;)V

    .line 166
    :cond_a
    add-int/lit8 v9, v9, 0x1

    goto :goto_a

    .line 171
    :cond_b
    const-string v0, "checkbox"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v8, v0}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/16 v1, 0x3e7

    invoke-static {v4, v1}, Lio/github/cherwing/mixspacepp/CloneSlots;->contains([II)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "setChecked"

    invoke-static {v0, v2, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 172
    return-void

    .line 110
    :cond_c
    :goto_b
    return-void
.end method

.method static setup(Ljava/lang/Object;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 58
    const/4 v0, 0x0

    .line 80
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 58
    new-array v2, v0, [Ljava/lang/Object;

    const-string v3, "getContext"

    invoke-static {p0, v3, v2}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    const-string v3, "getActivity"

    new-array v4, v0, [Ljava/lang/Object;

    invoke-static {p0, v3, v4}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/Activity;

    .line 59
    invoke-virtual {v3}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    const-string v5, "package_name"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_0

    return-void

    .line 60
    :cond_0
    const-string v5, "getPreferenceScreen"

    new-array v6, v0, [Ljava/lang/Object;

    invoke-static {p0, v5, v6}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 61
    const-string v6, "checkbox"

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    const-string v7, "findPreference"

    invoke-static {p0, v7, v6}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    const-string v8, "xspace_setting"

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {p0, v7, v8}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 62
    invoke-virtual {v3}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    const-string v8, "io.github.cherwing.mixspacepp.instance_user"

    const/4 v9, -0x1

    invoke-virtual {v3, v8, v9}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 63
    const-string v8, "setOrder"

    if-ltz v3, :cond_1

    const-string v6, "pref.clear"

    new-array v9, v0, [Ljava/lang/Object;

    invoke-static {v6, v5, v9}, Lio/github/cherwing/mixspacepp/JavaBindings;->call(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 65
    :cond_1
    const-string v9, "\u7cfb\u7edf\u5206\u8eab"

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    const-string v10, "setTitle"

    invoke-static {v6, v10, v9}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string v9, "\u4f7f\u7528\u7cfb\u7edf\u63d0\u4f9b\u5206\u8eab,\u7528\u6237ID999,\u5e94\u7528\u4f4dID\u4e3a2"

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    const-string v10, "setSummary"

    invoke-static {v6, v10, v9}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v6, v8, v9}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v6, 0x14

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v7, v8, v6}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    :goto_0
    if-gez v3, :cond_2

    const-string v6, "\u5e94\u7528\u5206\u8eab"

    goto :goto_1

    :cond_2
    const-string v6, "\u5206\u8eab\u7ba1\u7406"

    :goto_1
    const-string v9, "miuix.preference.PreferenceCategory"

    const-string v10, "miapp.instances"

    invoke-static {v2, v9, v10, v6}, Lio/github/cherwing/mixspacepp/NativePages;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 69
    const/16 v10, 0xa

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v6, v8, v10}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v10

    const-string v11, "pref.add"

    invoke-static {v11, v5, v10}, Lio/github/cherwing/mixspacepp/JavaBindings;->call(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    const-string v10, "miapp.page"

    invoke-static {p0, v10, v6}, Lio/github/cherwing/mixspacepp/HookReflect;->setAdditionalInstanceField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 71
    if-gez v3, :cond_6

    .line 72
    const-string v3, "miapp.limit"

    const-string v6, "\u6700\u591a\u521b\u5efa 9 \u4e2a\u5206\u8eab(\u7cfb\u7edf\u63d0\u4f9b1\u4e2a+\u6a21\u5757\u989d\u5916\u63d0\u4f9b8\u4e2a)"

    invoke-static {v2, v9, v3, v6}, Lio/github/cherwing/mixspacepp/NativePages;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const/16 v6, 0xb

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v3, v8, v6}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v11, v5, v3}, Lio/github/cherwing/mixspacepp/JavaBindings;->call(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    const-string v3, "miuix.preference.DropDownPreference"

    const-string v5, "\u9ed8\u8ba4\u6253\u5f00\u5e94\u7528"

    const-string v6, "miapp.default"

    invoke-static {v2, v3, v6, v5}, Lio/github/cherwing/mixspacepp/NativePages;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 74
    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v11, v7, v3}, Lio/github/cherwing/mixspacepp/JavaBindings;->call(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p0, v6, v2}, Lio/github/cherwing/mixspacepp/HookReflect;->setAdditionalInstanceField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 76
    const-string v2, "e"

    const-string v3, "f"

    const-string v5, "d"

    filled-new-array {v5, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    move v3, v0

    :goto_2
    const-string v5, "setVisible"

    const/4 v6, 0x3

    if-ge v3, v6, :cond_5

    aget-object v6, v2, v3

    .line 77
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "detail."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, p0}, Lio/github/cherwing/mixspacepp/JavaBindings;->get(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    const-string v7, "getKey"

    new-array v8, v0, [Ljava/lang/Object;

    invoke-static {v6, v7, v8}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 78
    const-string v8, "send"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3

    const-string v8, "login"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3

    const-string v8, "open"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    :cond_3
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v6, v5, v7}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 80
    :cond_5
    const-string v0, "com.tencent.mm"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "detail.g"

    invoke-static {v0, p0}, Lio/github/cherwing/mixspacepp/JavaBindings;->get(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v5, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    :cond_6
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/NativePages;->refresh(Ljava/lang/Object;)V

    .line 83
    return-void
.end method
