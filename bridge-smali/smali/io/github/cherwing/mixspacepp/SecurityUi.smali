.class final Lio/github/cherwing/mixspacepp/SecurityUi;
.super Ljava/lang/Object;
.source "SecurityUi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/cherwing/mixspacepp/SecurityUi$Work;
    }
.end annotation


# static fields
.field static final SETTING:Ljava/lang/String; = "com.miui.xspace.ui.activity.XSpaceSettingActivity"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static async(Landroid/content/Context;Ljava/lang/String;Lio/github/cherwing/mixspacepp/SecurityUi$Work;Ljava/lang/Runnable;)V
    .locals 1

    .line 77
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 78
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lio/github/cherwing/mixspacepp/SecurityUi$11;

    invoke-direct {v0, p2, p0, p3}, Lio/github/cherwing/mixspacepp/SecurityUi$11;-><init>(Lio/github/cherwing/mixspacepp/SecurityUi$Work;Landroid/content/Context;Ljava/lang/Runnable;)V

    const-string p0, "XSpace-management"

    invoke-direct {p1, v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 85
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 86
    return-void
.end method

.method static chooser(Ljava/lang/Object;Landroid/content/Intent;Ljava/lang/String;[ILandroid/os/Bundle;)V
    .locals 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 130
    move-object/from16 v5, p0

    move-object/from16 v7, p1

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    const-string v0, "resolver.activity"

    invoke-static {v0, v5}, Lio/github/cherwing/mixspacepp/JavaBindings;->get(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/app/Activity;

    .line 131
    const-string v0, "android.intent.extra.xspace_resolver_activity_original_intent"

    invoke-virtual {v7, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/content/Intent;

    .line 132
    if-eqz v6, :cond_8

    .line 133
    const-string v0, "resolver.original"

    invoke-static {v0, v5, v6}, Lio/github/cherwing/mixspacepp/JavaBindings;->set(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v0, "resolver.package"

    invoke-static {v0, v5, v9}, Lio/github/cherwing/mixspacepp/JavaBindings;->set(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 134
    invoke-virtual {v6}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    if-nez v0, :cond_0

    move-object v0, v9

    goto :goto_0

    :cond_0
    invoke-virtual {v6}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    .line 135
    :goto_0
    const-string v1, "miui.intent.extra.xspace_resolver_activity_calling_package"

    invoke-virtual {v6, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 136
    const-string v2, "com.miui.voiceassist"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "com.google.android.googlequicksearchbox"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 137
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 138
    const-string v1, "miapp_xspace_defaults"

    const/4 v11, 0x0

    invoke-virtual {v8, v1, v11}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 139
    const-string v1, "android.provider.MiuiSettings$XSpace"

    invoke-virtual {v8}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    invoke-static {v1, v4}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 140
    const-string v4, "getAskType"

    filled-new-array {v8, v0}, [Ljava/lang/Object;

    move-result-object v12

    invoke-static {v1, v4, v12}, Lio/github/cherwing/mixspacepp/HookReflect;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 141
    const-string v4, "io.github.cherwing.mixspacepp.force_ask"

    invoke-virtual {v7, v4, v11}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_3

    const/4 v0, -0x1

    goto :goto_1

    .line 142
    :cond_3
    invoke-interface {v2}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v4

    invoke-static {v4, v9, v0, v1, v10}, Lio/github/cherwing/mixspacepp/ResolverDefaults;->selected(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;I[I)I

    move-result v0

    .line 143
    :goto_1
    array-length v1, v10

    move v4, v11

    :goto_2
    if-ge v4, v1, :cond_5

    aget v13, v10, v4

    if-ne v13, v0, :cond_4

    invoke-static {v5, v6, v7, v13}, Lio/github/cherwing/mixspacepp/SecurityUi;->launch(Ljava/lang/Object;Landroid/content/Intent;Landroid/content/Intent;I)V

    return-void

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 144
    :cond_5
    const-string v0, "resolver.builder"

    invoke-static {v0, v5}, Lio/github/cherwing/mixspacepp/JavaBindings;->get(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    .line 145
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "dialog.cancelable"

    invoke-static {v1, v13, v0}, Lio/github/cherwing/mixspacepp/JavaBindings;->call(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "dialog.icon"

    new-array v1, v11, [Ljava/lang/Object;

    invoke-static {v0, v13, v1}, Lio/github/cherwing/mixspacepp/JavaBindings;->call(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "\u9009\u62e9\u8981\u4f7f\u7528\u7684\u5e94\u7528"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "dialog.title"

    invoke-static {v1, v13, v0}, Lio/github/cherwing/mixspacepp/JavaBindings;->call(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x14

    invoke-static {v8, v1}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v4

    const/4 v15, 0x6

    invoke-static {v8, v15}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v15

    invoke-static {v8, v1}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v1

    const/16 v12, 0x8

    invoke-static {v8, v12}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-virtual {v14, v4, v15, v1, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 147
    new-instance v1, Landroid/widget/CheckBox;

    invoke-direct {v1, v8}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    const-string v4, "\u4e0b\u6b21\u9ed8\u8ba4\u9009\u62e9\u6b64\u9879\uff0c\u4e0d\u518d\u63d0\u793a"

    invoke-virtual {v1, v4}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 148
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 149
    invoke-virtual {v8}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v8}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    const/4 v15, 0x0

    invoke-virtual {v4, v9, v15}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v15

    .line 150
    array-length v0, v10

    const/4 v4, 0x0

    :goto_3
    if-ge v4, v0, :cond_7

    move/from16 v17, v4

    aget v4, v10, v17

    .line 151
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move/from16 v19, v0

    const/16 v0, 0x10

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    move-object/from16 v18, v1

    const/16 v0, 0x8

    invoke-static {v8, v0}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v1

    move-object/from16 v20, v2

    const/16 v2, 0xc

    move-object/from16 v21, v3

    invoke-static {v8, v2}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {v8, v0}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {v8, v2}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v12, v1, v3, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 152
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, v8}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 153
    invoke-virtual {v8}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, v9}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 154
    if-nez v4, :cond_6

    goto :goto_4

    :cond_6
    invoke-virtual {v8}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    const-class v5, Landroid/os/UserHandle;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    filled-new-array/range {v22 .. v22}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v5, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserHandle;

    invoke-virtual {v3, v2, v0}, Landroid/content/pm/PackageManager;->getUserBadgedIcon(Landroid/graphics/drawable/Drawable;Landroid/os/UserHandle;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    :goto_4
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 155
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x30

    invoke-static {v8, v2}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {v8, v2}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-direct {v0, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 156
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v1, p4

    invoke-static {v1, v15, v4}, Lio/github/cherwing/mixspacepp/CloneSlots;->display(Landroid/os/Bundle;Ljava/lang/CharSequence;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41880000    # 17.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v2, 0x10

    invoke-static {v8, v2}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 157
    invoke-static {v15}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4}, Lio/github/cherwing/mixspacepp/SecurityUi;->name(I)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "\uff0c"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance v0, Lio/github/cherwing/mixspacepp/SecurityUi$6;

    move-object/from16 v5, p0

    move/from16 v16, v3

    move-object/from16 v1, v18

    move-object/from16 v2, v20

    move-object/from16 v3, v21

    const/16 v18, 0x8

    invoke-direct/range {v0 .. v8}, Lio/github/cherwing/mixspacepp/SecurityUi$6;-><init>(Landroid/widget/CheckBox;Landroid/content/SharedPreferences;Ljava/lang/String;ILjava/lang/Object;Landroid/content/Intent;Landroid/content/Intent;Landroid/content/Context;)V

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 162
    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 150
    add-int/lit8 v4, v17, 0x1

    move-object/from16 v7, p1

    move/from16 v12, v18

    move/from16 v0, v19

    goto/16 :goto_3

    .line 164
    :cond_7
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, v8}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v11}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x168

    invoke-static {v8, v3}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v3

    const/16 v4, 0x4c

    invoke-static {v8, v4}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v4

    array-length v5, v10

    mul-int/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 165
    invoke-virtual {v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "dialog.view"

    filled-new-array {v14}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v13, v1}, Lio/github/cherwing/mixspacepp/JavaBindings;->call(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    const/high16 v0, 0x1040000

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lio/github/cherwing/mixspacepp/SecurityUi$7;

    invoke-direct {v1, v8}, Lio/github/cherwing/mixspacepp/SecurityUi$7;-><init>(Landroid/app/Activity;)V

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "dialog.cancel"

    invoke-static {v1, v13, v0}, Lio/github/cherwing/mixspacepp/JavaBindings;->call(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 167
    return-void

    .line 132
    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Missing original Intent"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static dp(Landroid/content/Context;I)I
    .locals 0

    .line 65
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method static install(Ljava/lang/ClassLoader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 16
    const-string v0, "stock.user"

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/JavaBindings;->method(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-instance v1, Lio/github/cherwing/mixspacepp/SecurityUi$1;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/SecurityUi$1;-><init>()V

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/Hooks;->hookMethod(Ljava/lang/reflect/Executable;Lio/github/cherwing/mixspacepp/HookCallback;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    .line 21
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/AccountResetUi;->install(Ljava/lang/ClassLoader;)V

    .line 22
    const-string v0, "stock.change"

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/JavaBindings;->method(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-instance v1, Lio/github/cherwing/mixspacepp/SecurityUi$2;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/SecurityUi$2;-><init>()V

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/Hooks;->hookMethod(Ljava/lang/reflect/Executable;Lio/github/cherwing/mixspacepp/HookCallback;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    .line 34
    const-string v0, "ui.bind"

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/JavaBindings;->method(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-instance v1, Lio/github/cherwing/mixspacepp/SecurityUi$3;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/SecurityUi$3;-><init>()V

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/Hooks;->hookMethod(Ljava/lang/reflect/Executable;Lio/github/cherwing/mixspacepp/HookCallback;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    .line 52
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/NativePages;->install(Ljava/lang/ClassLoader;)V

    .line 53
    const-string p0, "ui.resolve"

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/JavaBindings;->method(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-instance v0, Lio/github/cherwing/mixspacepp/SecurityUi$4;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/SecurityUi$4;-><init>()V

    invoke-static {p0, v0}, Lio/github/cherwing/mixspacepp/Hooks;->hookMethod(Ljava/lang/reflect/Executable;Lio/github/cherwing/mixspacepp/HookCallback;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    .line 64
    return-void
.end method

.method static synthetic lambda$async$0(Landroid/content/Context;Ljava/lang/Throwable;Ljava/lang/Runnable;)V
    .locals 1

    .line 81
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/SecurityUi;->valid(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 82
    :cond_0
    if-eqz p1, :cond_1

    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/SecurityUi;->message(Landroid/content/Context;Ljava/lang/Throwable;)V

    return-void

    .line 83
    :cond_1
    :try_start_0
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/SecurityUi;->message(Landroid/content/Context;Ljava/lang/Throwable;)V

    .line 84
    :goto_0
    return-void
.end method

.method static synthetic lambda$async$1(Lio/github/cherwing/mixspacepp/SecurityUi$Work;Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 2

    .line 79
    :try_start_0
    invoke-interface {p0}, Lio/github/cherwing/mixspacepp/SecurityUi$Work;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 80
    :goto_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lio/github/cherwing/mixspacepp/SecurityUi$5;

    invoke-direct {v1, p1, p0, p2}, Lio/github/cherwing/mixspacepp/SecurityUi$5;-><init>(Landroid/content/Context;Ljava/lang/Throwable;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 85
    return-void
.end method

.method static synthetic lambda$chooser$8(Landroid/widget/CheckBox;Landroid/content/SharedPreferences;Ljava/lang/String;ILjava/lang/Object;Landroid/content/Intent;Landroid/content/Intent;Landroid/content/Context;Landroid/view/View;)V
    .locals 0

    .line 159
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 160
    :cond_0
    invoke-static {p4, p5, p6, p3}, Lio/github/cherwing/mixspacepp/SecurityUi;->launch(Ljava/lang/Object;Landroid/content/Intent;Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 161
    goto :goto_0

    :catch_0
    move-exception p0

    invoke-static {p7, p0}, Lio/github/cherwing/mixspacepp/SecurityUi;->message(Landroid/content/Context;Ljava/lang/Throwable;)V

    .line 162
    :goto_0
    return-void
.end method

.method static synthetic lambda$chooser$9(Landroid/app/Activity;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 166
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method static synthetic lambda$renameClone$4(Ljava/lang/String;ILjava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 120
    const-string v0, "rename"

    invoke-static {v0, p0, p1, p2}, Lio/github/cherwing/mixspacepp/ProfileRpc;->call(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Landroid/os/Bundle;

    return-void
.end method

.method static synthetic lambda$renameClone$5(Ljava/lang/Object;)V
    .locals 0

    .line 123
    :try_start_0
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/NativePages;->refresh(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 124
    :goto_0
    return-void
.end method

.method static synthetic lambda$renameClone$6(Landroid/app/Activity;Ljava/lang/Object;)V
    .locals 3

    .line 121
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/SecurityUi;->valid(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_0

    return-void

    .line 122
    :cond_0
    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lio/github/cherwing/mixspacepp/SecurityUi$8;

    invoke-direct {v0, p1}, Lio/github/cherwing/mixspacepp/SecurityUi$8;-><init>(Ljava/lang/Object;)V

    const-wide/16 v1, 0x5dc

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 125
    return-void
.end method

.method static synthetic lambda$renameClone$7(Landroid/widget/EditText;Landroid/content/Context;Ljava/lang/String;ILandroid/app/Activity;Ljava/lang/Object;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 119
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 120
    new-instance p6, Lio/github/cherwing/mixspacepp/SecurityUi$9;

    invoke-direct {p6, p2, p3, p0}, Lio/github/cherwing/mixspacepp/SecurityUi$9;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    new-instance p0, Lio/github/cherwing/mixspacepp/SecurityUi$10;

    invoke-direct {p0, p4, p5}, Lio/github/cherwing/mixspacepp/SecurityUi$10;-><init>(Landroid/app/Activity;Ljava/lang/Object;)V

    const-string p2, "\u6b63\u5728\u4fdd\u5b58\u540d\u79f0\u2026"

    invoke-static {p1, p2, p6, p0}, Lio/github/cherwing/mixspacepp/SecurityUi;->async(Landroid/content/Context;Ljava/lang/String;Lio/github/cherwing/mixspacepp/SecurityUi$Work;Ljava/lang/Runnable;)V

    .line 126
    return-void
.end method

.method static synthetic lambda$start$2(Ljava/lang/String;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 88
    const-string v0, "start"

    invoke-static {v0, p0, p1}, Lio/github/cherwing/mixspacepp/ProfileRpc;->call(Ljava/lang/String;Ljava/lang/String;I)Landroid/os/Bundle;

    invoke-static {p1}, Lio/github/cherwing/mixspacepp/SecurityUi;->prepareClone(I)V

    return-void
.end method

.method static synthetic lambda$start$3(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 2

    .line 90
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 91
    if-eqz p1, :cond_0

    .line 92
    const/high16 v0, 0x10000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v0, "android.intent.extra.xspace_userid_selected"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 93
    const-string v0, "android.intent.extra.picked_user_id"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 94
    const-string v0, "startActivityAsUser"

    const-class v1, Landroid/os/UserHandle;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {v1, p2}, Lio/github/cherwing/mixspacepp/HookReflect;->newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, v0, p1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    goto :goto_0

    .line 91
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "\u5e94\u7528\u6ca1\u6709\u542f\u52a8\u5165\u53e3"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 95
    :catch_0
    move-exception p1

    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/SecurityUi;->message(Landroid/content/Context;Ljava/lang/Throwable;)V

    .line 96
    :goto_0
    return-void
.end method

.method static launch(Ljava/lang/Object;Landroid/content/Intent;Landroid/content/Intent;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 169
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-string v1, "miui.securityspace.XSpaceIntentCompat"

    invoke-static {v1, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 170
    const-string v1, "io.github.cherwing.mixspacepp.source_user"

    const/4 v2, 0x0

    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string v1, "prepareToLeaveUser"

    invoke-static {v0, v1, p2}, Lio/github/cherwing/mixspacepp/HookReflect;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 171
    const-string p2, "android.intent.extra.xspace_userid_selected"

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 172
    const-string p2, "android.intent.extra.picked_user_id"

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 173
    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    if-nez p3, :cond_0

    goto :goto_0

    :cond_0
    rsub-int v0, p3, 0x3e9

    :goto_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Selected package="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " actualUser="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " displayNumber="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "MiAppXSpace"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "ui.launch"

    invoke-static {p2, p0, p1}, Lio/github/cherwing/mixspacepp/JavaBindings;->call(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    return-void
.end method

.method static message(Landroid/content/Context;Ljava/lang/Throwable;)V
    .locals 1

    .line 67
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static name(I)Ljava/lang/String;
    .locals 0

    .line 66
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/CloneSlots;->description(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static prepareClone(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 100
    const-string v0, "activity"

    const-string v1, "android.app.IActivityManager"

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/ProfileBackend;->service(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 101
    const-string v1, "user"

    const-string v2, "android.os.IUserManager"

    invoke-static {v1, v2}, Lio/github/cherwing/mixspacepp/ProfileBackend;->service(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 100
    invoke-static {v0, v1, p0}, Lio/github/cherwing/mixspacepp/ProfileStartup;->boot(Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 102
    return-void
.end method

.method static renameClone(Landroid/app/Activity;Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Ljava/lang/Object;)V
    .locals 8

    .line 106
    const-string v0, "name"

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 107
    const/16 v4, 0x18

    invoke-static {p1, v4}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v5

    const/16 v6, 0xc

    invoke-static {p1, v6}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p1, v4}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v4

    const/4 v7, 0x0

    invoke-virtual {v1, v5, v6, v4, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 108
    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, p1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 109
    nop

    .line 110
    :try_start_0
    const-string v3, "query-name"

    invoke-static {v3, p2, p3}, Lio/github/cherwing/mixspacepp/ProfileRpc;->call(Ljava/lang/String;Ljava/lang/String;I)Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual {v3, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    move-object v0, p4

    .line 111
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v0, p4

    .line 112
    :goto_1
    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setSelection(I)V

    .line 113
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 114
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 115
    const-string v3, "\u4fdd\u5b58\u540e\u7acb\u5373\u751f\u6548\uff1b\u6e05\u7a7a\u5e76\u4fdd\u5b58\u5373\u6062\u590d\u9ed8\u8ba4\u540d\u79f0"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 116
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 117
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v7, "\u91cd\u547d\u540d\u5206\u8eab"

    invoke-virtual {v0, v7}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v7

    new-instance v0, Lio/github/cherwing/mixspacepp/SecurityUi$0;

    move-object v5, p0

    move-object v2, p1

    move-object v3, p2

    move-object v6, p5

    move-object v1, v4

    move v4, p3

    invoke-direct/range {v0 .. v6}, Lio/github/cherwing/mixspacepp/SecurityUi$0;-><init>(Landroid/widget/EditText;Landroid/content/Context;Ljava/lang/String;ILandroid/app/Activity;Ljava/lang/Object;)V

    .line 118
    const-string v1, "\u4fdd\u5b58"

    invoke-virtual {v7, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 127
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 128
    return-void
.end method

.method static start(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 2

    .line 88
    new-instance v0, Lio/github/cherwing/mixspacepp/SecurityUi$12;

    invoke-direct {v0, p1, p2}, Lio/github/cherwing/mixspacepp/SecurityUi$12;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lio/github/cherwing/mixspacepp/SecurityUi$13;

    invoke-direct {v1, p0, p1, p2}, Lio/github/cherwing/mixspacepp/SecurityUi$13;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    const-string p1, "\u6b63\u5728\u542f\u52a8\u5206\u8eab\u2026"

    invoke-static {p0, p1, v0, v1}, Lio/github/cherwing/mixspacepp/SecurityUi;->async(Landroid/content/Context;Ljava/lang/String;Lio/github/cherwing/mixspacepp/SecurityUi$Work;Ljava/lang/Runnable;)V

    .line 97
    return-void
.end method

.method static valid(Landroid/content/Context;)Z
    .locals 4

    .line 70
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x8

    const/4 v3, 0x1

    if-ge v1, v2, :cond_3

    .line 71
    instance-of v2, p0, Landroid/app/Activity;

    if-eqz v2, :cond_1

    check-cast p0, Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result p0

    if-nez p0, :cond_0

    move v0, v3

    :cond_0
    return v0

    .line 72
    :cond_1
    instance-of v2, p0, Landroid/content/ContextWrapper;

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    .line 70
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 74
    :cond_3
    :goto_1
    return v3
.end method
