.class final Lio/github/cherwing/mixspacepp/Os3SecurityUi;
.super Ljava/lang/Object;
.source "Os3SecurityUi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/cherwing/mixspacepp/Os3SecurityUi$Change;
    }
.end annotation


# static fields
.field private static final resetRunning:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method static bridge synthetic -$$Nest$sfgetresetRunning()Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 1

    sget-object v0, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->resetRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smchooser(Ljava/lang/Object;Landroid/content/Intent;Ljava/lang/String;[ILandroid/os/Bundle;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->chooser(Ljava/lang/Object;Landroid/content/Intent;Ljava/lang/String;[ILandroid/os/Bundle;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smrefresh(Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->refresh(Ljava/lang/Object;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smresId(Landroid/content/Context;Ljava/lang/String;)I
    .locals 0

    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->resId(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smsetup(Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->setup(Ljava/lang/Object;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 36
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->resetRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static chooser(Ljava/lang/Object;Landroid/content/Intent;Ljava/lang/String;[ILandroid/os/Bundle;)V
    .locals 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 384
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    move-object/from16 v12, p3

    const-string v0, "b"

    invoke-static {v9, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Landroid/app/Activity;

    .line 385
    nop

    .line 386
    const-string v0, "android.intent.extra.xspace_resolver_activity_original_intent"

    invoke-virtual {v10, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Landroid/content/Intent;

    .line 387
    if-eqz v14, :cond_8

    .line 388
    const-string v0, "d"

    invoke-static {v9, v0, v14}, Lio/github/cherwing/mixspacepp/HookReflect;->setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 389
    const-string v0, "e"

    invoke-static {v9, v0, v11}, Lio/github/cherwing/mixspacepp/HookReflect;->setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 390
    invoke-virtual {v14}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    if-nez v0, :cond_0

    move-object v0, v11

    goto :goto_0

    :cond_0
    invoke-virtual {v14}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    .line 391
    :goto_0
    const-string v1, "miui.intent.extra.xspace_resolver_activity_calling_package"

    invoke-virtual {v14, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 392
    const-string v2, "com.miui.voiceassist"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "com.google.android.googlequicksearchbox"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 393
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 394
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    .line 395
    const-string v1, "miapp_xspace_defaults"

    const/4 v8, 0x0

    invoke-virtual {v13, v1, v8}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v16

    .line 396
    const-string v1, "android.provider.MiuiSettings$XSpace"

    invoke-virtual {v13}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-static {v1, v2}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 397
    const-string v2, "getAskType"

    filled-new-array {v13, v0}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lio/github/cherwing/mixspacepp/HookReflect;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 398
    const-string v2, "io.github.cherwing.mixspacepp.force_ask"

    invoke-virtual {v10, v2, v8}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_3

    const/4 v0, -0x1

    goto :goto_1

    .line 399
    :cond_3
    invoke-interface/range {v16 .. v16}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v2

    invoke-static {v2, v11, v0, v1, v12}, Lio/github/cherwing/mixspacepp/ResolverDefaults;->selected(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;I[I)I

    move-result v0

    .line 400
    :goto_1
    array-length v1, v12

    move v2, v8

    :goto_2
    if-ge v2, v1, :cond_5

    aget v3, v12, v2

    if-ne v3, v0, :cond_4

    invoke-static {v9, v14, v10, v3}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->launch(Ljava/lang/Object;Landroid/content/Intent;Landroid/content/Intent;I)V

    return-void

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 401
    :cond_5
    const-string v0, "h"

    invoke-static {v9, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 402
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "c"

    invoke-static {v6, v2, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 403
    new-array v1, v8, [Ljava/lang/Object;

    invoke-static {v6, v0, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 404
    const-string v0, "\u9009\u62e9\u8981\u4f7f\u7528\u7684\u5e94\u7528"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "w"

    invoke-static {v6, v1, v0}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 405
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 406
    const/4 v0, 0x1

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 407
    const/16 v1, 0x14

    invoke-static {v13, v1}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v3, 0x6

    invoke-static {v13, v3}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v3

    .line 408
    invoke-static {v13, v1}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v1

    const/16 v4, 0x8

    invoke-static {v13, v4}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v7

    .line 407
    invoke-virtual {v5, v2, v3, v1, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 409
    new-instance v7, Landroid/widget/CheckBox;

    invoke-direct {v7, v13}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 410
    const-string v1, "\u4e0b\u6b21\u9ed8\u8ba4\u9009\u62e9\u6b64\u9879\uff0c\u4e0d\u518d\u63d0\u793a"

    invoke-virtual {v7, v1}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 411
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 412
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 413
    invoke-virtual {v13}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 414
    invoke-virtual {v13}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, v11, v8}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v2

    .line 415
    array-length v1, v12

    move v0, v8

    :goto_3
    if-ge v0, v1, :cond_7

    aget v8, v12, v0

    .line 416
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 417
    move/from16 v20, v0

    const/16 v0, 0x10

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 418
    move/from16 v19, v1

    const/16 v0, 0x8

    invoke-static {v13, v0}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v1

    const/16 v0, 0xc

    move-object/from16 v23, v3

    invoke-static {v13, v0}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v3

    .line 419
    move-object/from16 v24, v5

    move-object/from16 v22, v6

    const/16 v5, 0x8

    invoke-static {v13, v5}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {v13, v0}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v0

    .line 418
    invoke-virtual {v4, v1, v3, v6, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 420
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, v13}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 421
    invoke-virtual {v13}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, v11}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 422
    if-nez v8, :cond_6

    goto :goto_4

    .line 423
    :cond_6
    invoke-virtual {v13}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    const-class v6, Landroid/os/UserHandle;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    filled-new-array/range {v25 .. v25}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v6, v5}, Lio/github/cherwing/mixspacepp/HookReflect;->newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/UserHandle;

    invoke-virtual {v3, v1, v5}, Landroid/content/pm/PackageManager;->getUserBadgedIcon(Landroid/graphics/drawable/Drawable;Landroid/os/UserHandle;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 422
    :goto_4
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 424
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 425
    const/16 v3, 0x30

    invoke-static {v13, v3}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {v13, v3}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-direct {v1, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 424
    invoke-virtual {v4, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 426
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v13}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 427
    move-object/from16 v6, p4

    invoke-static {v6, v2, v8}, Lio/github/cherwing/mixspacepp/CloneSlots;->display(Landroid/os/Bundle;Ljava/lang/CharSequence;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 428
    const/high16 v1, 0x41880000    # 17.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 429
    const/16 v1, 0x10

    invoke-static {v13, v1}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v1

    const/4 v5, 0x0

    invoke-virtual {v0, v1, v5, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 430
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 431
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v8}, Lio/github/cherwing/mixspacepp/SecurityUi;->name(I)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\uff0c"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 432
    new-instance v3, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda5;

    move/from16 v18, v20

    const/16 v20, 0x8

    move-object v0, v3

    move-object v1, v7

    move-object/from16 v21, v2

    move-object/from16 v2, v16

    move-object v10, v3

    move-object/from16 v9, v23

    move-object v3, v15

    move-object v11, v4

    move v4, v8

    move/from16 v23, v5

    move-object/from16 v8, v24

    move-object/from16 v5, p0

    move-object/from16 v27, v22

    move-object/from16 v22, v15

    move-object/from16 v15, v27

    move-object v6, v14

    move-object/from16 v24, v14

    move-object/from16 v17, v15

    const/4 v15, -0x1

    move-object v14, v7

    move-object/from16 v7, p1

    move-object/from16 v26, v8

    move-object v8, v13

    invoke-direct/range {v0 .. v8}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda5;-><init>(Landroid/widget/CheckBox;Landroid/content/SharedPreferences;Ljava/lang/String;ILjava/lang/Object;Landroid/content/Intent;Landroid/content/Intent;Landroid/content/Context;)V

    invoke-virtual {v11, v10}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 438
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 415
    add-int/lit8 v0, v18, 0x1

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    move-object v3, v9

    move-object v7, v14

    move-object/from16 v6, v17

    move/from16 v1, v19

    move/from16 v4, v20

    move-object/from16 v2, v21

    move-object/from16 v15, v22

    move/from16 v8, v23

    move-object/from16 v14, v24

    move-object/from16 v5, v26

    move-object/from16 v9, p0

    goto/16 :goto_3

    .line 440
    :cond_7
    move-object v9, v3

    move-object/from16 v26, v5

    move-object/from16 v17, v6

    move-object v14, v7

    const/4 v15, -0x1

    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, v13}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 441
    invoke-virtual {v0, v9}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 442
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 443
    const/16 v2, 0x168

    invoke-static {v13, v2}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v2

    const/16 v3, 0x4c

    invoke-static {v13, v3}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v3

    array-length v4, v12

    mul-int/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-direct {v1, v15, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 442
    move-object/from16 v2, v26

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 444
    invoke-virtual {v2, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 445
    const-string v0, "x"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v2, v17

    invoke-static {v2, v0, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 446
    const/high16 v0, 0x1040000

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda6;

    invoke-direct {v1, v13}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda6;-><init>(Landroid/app/Activity;)V

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "l"

    invoke-static {v2, v1, v0}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 448
    return-void

    .line 387
    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Missing original Intent"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static dropdown(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;[ILjava/lang/CharSequence;Landroid/os/Bundle;)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 232
    move-object/from16 v0, p1

    move-object/from16 v3, p2

    move-object/from16 v1, p3

    invoke-static/range {p0 .. p0}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->fragContext(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v6

    .line 233
    invoke-static/range {p0 .. p0}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->fragActivity(Ljava/lang/Object;)Landroid/app/Activity;

    move-result-object v2

    .line 234
    invoke-virtual {v2}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v4, "package_name"

    invoke-virtual {v2, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 235
    const-string v2, "miapp_xspace_defaults"

    const/4 v5, 0x0

    invoke-virtual {v6, v2, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 236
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

    .line 237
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

    .line 238
    :goto_0
    array-length v10, v1

    add-int/2addr v10, v9

    add-int/2addr v10, v8

    new-array v11, v10, [Ljava/lang/String;

    .line 239
    new-array v12, v10, [Ljava/lang/String;

    .line 240
    const-string v13, "\u6bcf\u6b21\u8be2\u95ee"

    aput-object v13, v11, v5

    const-string v13, "-1"

    aput-object v13, v12, v5

    .line 241
    move v13, v5

    :goto_1
    array-length v14, v1

    if-ge v13, v14, :cond_1

    .line 242
    add-int/lit8 v14, v13, 0x1

    aget v15, v1, v13

    move-object/from16 v5, p4

    move-object/from16 v9, p5

    invoke-static {v9, v5, v15}, Lio/github/cherwing/mixspacepp/CloneSlots;->display(Landroid/os/Bundle;Ljava/lang/CharSequence;I)Ljava/lang/String;

    move-result-object v15

    aput-object v15, v11, v14

    .line 243
    aget v13, v1, v13

    invoke-static {v13}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v13

    aput-object v13, v12, v14

    .line 241
    move v13, v14

    const/4 v5, 0x0

    const/4 v9, 0x1

    goto :goto_1

    .line 245
    :cond_1
    const/4 v5, -0x2

    if-eqz v8, :cond_2

    .line 246
    const/4 v9, 0x1

    sub-int/2addr v10, v9

    const-string v9, "\u6309\u5df2\u8bb0\u4f4f\u7684\u9009\u62e9"

    aput-object v9, v11, v10

    .line 247
    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v12, v10

    .line 249
    :cond_2
    const-string v9, "T"

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v0, v9, v10}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 250
    const-string v9, "U"

    filled-new-array {v12}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v0, v9, v10}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 251
    const-string v9, "Z"

    invoke-static {v0, v9, v12}, Lio/github/cherwing/mixspacepp/Reflect;->field(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 252
    const/4 v9, -0x1

    invoke-interface {v2, v7, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v10

    .line 253
    if-ltz v10, :cond_3

    invoke-static {v1, v10}, Lio/github/cherwing/mixspacepp/CloneSlots;->contains([II)Z

    move-result v11

    if-nez v11, :cond_3

    .line 254
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v10

    invoke-interface {v10, v7}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v10

    invoke-interface {v10}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_2

    .line 256
    :cond_3
    move v9, v10

    :goto_2
    const/4 v10, 0x1

    new-array v11, v10, [Ljava/lang/Object;

    if-eqz v8, :cond_4

    goto :goto_3

    :cond_4
    move v5, v9

    :goto_3
    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v8, 0x0

    aput-object v5, v11, v8

    const-string v5, "W"

    invoke-static {v0, v5, v11}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 257
    const/4 v5, 0x1

    new-array v8, v5, [Ljava/lang/Object;

    array-length v1, v1

    if-le v1, v5, :cond_5

    move v9, v5

    goto :goto_4

    :cond_5
    const/4 v9, 0x0

    :goto_4
    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v5, 0x0

    aput-object v1, v8, v5

    const-string v1, "F"

    invoke-static {v0, v1, v8}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 258
    new-instance v8, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda10;

    move-object v1, v8

    move-object/from16 v3, p2

    move-object v5, v7

    invoke-direct/range {v1 .. v6}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda10;-><init>(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)V

    const-string v1, "e"

    invoke-static {v0, v1, v8}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->listener(Ljava/lang/Object;Ljava/lang/String;Lio/github/cherwing/mixspacepp/Os3SecurityUi$Change;)V

    .line 271
    return-void
.end method

.method private static findPref(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 150
    const-string v0, "I0"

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

    .line 143
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "H"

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

    .line 140
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "J"

    invoke-static {p0, v1, v0}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;

    return-object p0
.end method

.method static install(Ljava/lang/ClassLoader;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 40
    const-class v0, Landroid/os/UserManager;

    new-instance v1, Lio/github/cherwing/mixspacepp/Os3SecurityUi$1;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$1;-><init>()V

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "w7.a"

    const-string v2, "C"

    invoke-static {v1, p0, v2, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 46
    nop

    .line 47
    const-string v0, "com.miui.xspace.service.XSpaceService"

    invoke-static {v0, p0}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    const-class v2, Ljava/lang/String;

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    new-instance v4, Lio/github/cherwing/mixspacepp/Os3SecurityUi$2;

    invoke-direct {v4}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$2;-><init>()V

    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v1

    .line 46
    const-string v2, "b"

    invoke-static {v0, p0, v2, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 62
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->installList(Ljava/lang/ClassLoader;)V

    .line 63
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->installDetail(Ljava/lang/ClassLoader;)V

    .line 64
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->installResolver(Ljava/lang/ClassLoader;)V

    .line 65
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->installReset(Ljava/lang/ClassLoader;)V

    .line 66
    const-string p0, "MiAppXSpace: OS3 security UI hooks ready"

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Hooks;->log(Ljava/lang/String;)V

    .line 67
    return-void
.end method

.method private static installDetail(Ljava/lang/ClassLoader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 107
    const-class v0, Ljava/lang/String;

    new-instance v1, Lio/github/cherwing/mixspacepp/Os3SecurityUi$4;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$4;-><init>()V

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "v6.k"

    const-string v2, "K0"

    invoke-static {v1, p0, v2, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 112
    new-instance v0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$5;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$5;-><init>()V

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "m0"

    invoke-static {v1, p0, v2, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 118
    const-class v0, Landroid/os/Bundle;

    new-instance v1, Lio/github/cherwing/mixspacepp/Os3SecurityUi$6;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$6;-><init>()V

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "com.miui.xspace.ui.activity.XSpaceDefaultAppActivity"

    const-string v2, "onCreate"

    invoke-static {v1, p0, v2, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 137
    return-void
.end method

.method private static installList(Ljava/lang/ClassLoader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 71
    const-string v0, "androidx.recyclerview.widget.m1"

    invoke-static {v0, p0}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 72
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    new-instance v2, Lio/github/cherwing/mixspacepp/Os3SecurityUi$3;

    invoke-direct {v2}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$3;-><init>()V

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "t6.h"

    const-string v2, "g"

    invoke-static {v1, p0, v2, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 99
    return-void
.end method

.method private static installReset(Ljava/lang/ClassLoader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 464
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    new-instance v1, Lio/github/cherwing/mixspacepp/Os3SecurityUi$8;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$8;-><init>()V

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "miuix.appcompat.app.l"

    const-string v2, "i"

    invoke-static {v1, p0, v2, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 476
    const-class v0, Ljava/lang/String;

    new-instance v1, Lio/github/cherwing/mixspacepp/Os3SecurityUi$9;

    invoke-direct {v1}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$9;-><init>()V

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "v6.b"

    const-string v2, "K0"

    invoke-static {v1, p0, v2, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 488
    const-class v0, Landroid/content/DialogInterface;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    new-instance v2, Lio/github/cherwing/mixspacepp/Os3SecurityUi$10;

    invoke-direct {v2}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$10;-><init>()V

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "s6.d"

    const-string v2, "onClick"

    invoke-static {v1, p0, v2, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 513
    return-void
.end method

.method private static installResolver(Ljava/lang/ClassLoader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 368
    new-instance v0, Lio/github/cherwing/mixspacepp/Os3SecurityUi$7;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$7;-><init>()V

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "x6.d"

    const-string v2, "run"

    invoke-static {v1, p0, v2, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 380
    return-void
.end method

.method static synthetic lambda$chooser$11(Landroid/widget/CheckBox;Landroid/content/SharedPreferences;Ljava/lang/String;ILjava/lang/Object;Landroid/content/Intent;Landroid/content/Intent;Landroid/content/Context;Landroid/view/View;)V
    .locals 0

    .line 434
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 435
    :cond_0
    invoke-static {p4, p5, p6, p3}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->launch(Ljava/lang/Object;Landroid/content/Intent;Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 436
    goto :goto_0

    :catch_0
    move-exception p0

    invoke-static {p7, p0}, Lio/github/cherwing/mixspacepp/SecurityUi;->message(Landroid/content/Context;Ljava/lang/Throwable;)V

    .line 437
    :goto_0
    return-void
.end method

.method static synthetic lambda$chooser$12(Landroid/app/Activity;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 447
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method static synthetic lambda$dropdown$1(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Ljava/lang/Object;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 259
    invoke-virtual {p5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-static {p5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p5

    .line 260
    const/4 v0, -0x2

    const/4 v1, 0x0

    if-ne p5, v0, :cond_0

    return v1

    .line 261
    :cond_0
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 262
    const-string v2, "*"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 263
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

    .line 264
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

    .line 265
    :cond_2
    invoke-interface {v0, p3, p5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 266
    const-string p0, "android.provider.MiuiSettings$XSpace"

    invoke-virtual {p4}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p2

    invoke-static {p0, p2}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 267
    const/4 p2, 0x3

    new-array p2, p2, [Ljava/lang/Object;

    aput-object p4, p2, v1

    const/4 p3, 0x1

    aput-object p1, p2, p3

    .line 268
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

    .line 267
    const-string p1, "setAskType"

    invoke-static {p0, p1, p2}, Lio/github/cherwing/mixspacepp/HookReflect;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 269
    return p3
.end method

.method static synthetic lambda$listener$0(Lio/github/cherwing/mixspacepp/Os3SecurityUi$Change;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 173
    invoke-virtual {p3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "toString"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "MiApp OS3 preference listener"

    return-object p0

    .line 174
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

    .line 175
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

    .line 176
    :cond_3
    :try_start_0
    array-length p2, p4

    if-le p2, v0, :cond_4

    aget-object p2, p4, v0

    goto :goto_1

    :cond_4
    aget-object p2, p4, v1

    :goto_1
    invoke-interface {p0, p2}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$Change;->run(Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 177
    :catch_0
    move-exception p0

    .line 178
    const-string p2, "a"

    invoke-static {p1, p2}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Context;

    invoke-static {p1, p0}, Lio/github/cherwing/mixspacepp/SecurityUi;->message(Landroid/content/Context;Ljava/lang/Throwable;)V

    .line 179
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

    .line 347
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

    .line 289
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

    .line 294
    invoke-interface {p4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v5, p5

    invoke-static/range {v0 .. v5}, Lio/github/cherwing/mixspacepp/SecurityUi;->renameClone(Landroid/app/Activity;Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Ljava/lang/Object;)V

    .line 295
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

    .line 304
    const-string v0, "remove"

    invoke-static {v0, p0, p1}, Lio/github/cherwing/mixspacepp/ProfileRpc;->call(Ljava/lang/String;Ljava/lang/String;I)Landroid/os/Bundle;

    move-result-object p1

    .line 305
    const-string v0, "stock"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    invoke-static {p2, p0, p1}, Lio/github/cherwing/mixspacepp/StockClone;->change(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 306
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

    .line 303
    new-instance p4, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda11;

    invoke-direct {p4, p1, p2, p0}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda11;-><init>(Ljava/lang/String;ILandroid/content/Context;)V

    .line 306
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda12;

    invoke-direct {p1, p3}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda12;-><init>(Landroid/app/Activity;)V

    .line 303
    const-string p2, "\u6b63\u5728\u5220\u9664\u5206\u8eab\u2026"

    invoke-static {p0, p2, p4, p1}, Lio/github/cherwing/mixspacepp/SecurityUi;->async(Landroid/content/Context;Ljava/lang/String;Lio/github/cherwing/mixspacepp/SecurityUi$Work;Ljava/lang/Runnable;)V

    .line 307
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

    .line 300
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

    const-string p2, "N"

    invoke-static {p0, p2, p1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 301
    const-string p1, "\u5220\u9664\u4f1a\u6e05\u9664\u8fd9\u4e2a\u5206\u8eab\u7684\u5168\u90e8\u5e94\u7528\u6570\u636e\uff0c\u518d\u6b21\u70b9\u51fb\u786e\u8ba4\u3002"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "L"

    invoke-static {p0, p2, p1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 302
    new-instance p1, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda9;

    invoke-direct {p1, p4, p5, p3, p6}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda9;-><init>(Landroid/content/Context;Ljava/lang/String;ILandroid/app/Activity;)V

    const-string p2, "f"

    invoke-static {p0, p2, p1}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->listener(Ljava/lang/Object;Ljava/lang/String;Lio/github/cherwing/mixspacepp/Os3SecurityUi$Change;)V

    .line 309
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

    .line 333
    const-string v0, "add"

    const/4 v1, -0x1

    invoke-static {v0, p0, v1}, Lio/github/cherwing/mixspacepp/ProfileRpc;->call(Ljava/lang/String;Ljava/lang/String;I)Landroid/os/Bundle;

    move-result-object v0

    .line 334
    const-string v1, "stock"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    invoke-static {p1, p0, v0}, Lio/github/cherwing/mixspacepp/StockClone;->change(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_0

    .line 335
    :cond_0
    const-string p0, "user"

    invoke-virtual {v0, p0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/SecurityUi;->prepareClone(I)V

    .line 336
    :goto_0
    return-void
.end method

.method static synthetic lambda$refresh$8(Ljava/lang/Object;Landroid/content/Context;)V
    .locals 0

    .line 337
    :try_start_0
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->refresh(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-static {p1, p0}, Lio/github/cherwing/mixspacepp/SecurityUi;->message(Landroid/content/Context;Ljava/lang/Throwable;)V

    .line 338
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

    .line 331
    if-eqz p0, :cond_0

    invoke-static {p1, p2, p3}, Lio/github/cherwing/mixspacepp/NativePages;->open(Landroid/content/Context;Ljava/lang/String;I)V

    goto :goto_0

    .line 332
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

    new-instance p3, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda7;

    invoke-direct {p3, p2, p1}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda7;-><init>(Ljava/lang/String;Landroid/content/Context;)V

    new-instance p2, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda8;

    invoke-direct {p2, p5, p1}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda8;-><init>(Ljava/lang/Object;Landroid/content/Context;)V

    invoke-static {p1, p0, p3, p2}, Lio/github/cherwing/mixspacepp/SecurityUi;->async(Landroid/content/Context;Ljava/lang/String;Lio/github/cherwing/mixspacepp/SecurityUi$Work;Ljava/lang/Runnable;)V

    .line 339
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static launch(Ljava/lang/Object;Landroid/content/Intent;Landroid/content/Intent;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 451
    nop

    .line 452
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 451
    const-string v1, "miui.securityspace.XSpaceIntentCompat"

    invoke-static {v1, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 453
    nop

    .line 454
    const-string v1, "io.github.cherwing.mixspacepp.source_user"

    const/4 v2, 0x0

    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p2

    .line 453
    const-string v1, "prepareToLeaveUser"

    invoke-static {v0, v1, p2}, Lio/github/cherwing/mixspacepp/HookReflect;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 455
    const-string p2, "android.intent.extra.xspace_userid_selected"

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 456
    const-string p2, "android.intent.extra.picked_user_id"

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 457
    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Selected package="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " actualUser="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "MiAppXSpace"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 459
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "a"

    invoke-static {p0, p2, p1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 460
    return-void
.end method

.method static listener(Ljava/lang/Object;Ljava/lang/String;Lio/github/cherwing/mixspacepp/Os3SecurityUi$Change;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 169
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, p1}, Lio/github/cherwing/mixspacepp/HookReflect;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 170
    invoke-virtual {p1}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v0

    .line 171
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    new-instance v2, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda13;

    invoke-direct {v2, p2, p0}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda13;-><init>(Lio/github/cherwing/mixspacepp/Os3SecurityUi$Change;Ljava/lang/Object;)V

    invoke-static {v1, v0, v2}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p2

    .line 182
    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 183
    return-void
.end method

.method static pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 154
    invoke-virtual {p0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-static {p1, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 156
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

    .line 159
    goto :goto_0

    .line 157
    :catch_0
    move-exception v0

    .line 158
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

    .line 160
    :goto_0
    const-string p1, "I"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
    const-string p1, "N"

    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 162
    const-string p1, "s"

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lio/github/cherwing/mixspacepp/Reflect;->field(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 163
    return-object p0
.end method

.method private static refresh(Ljava/lang/Object;)V
    .locals 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 274
    move-object/from16 v8, p0

    invoke-static/range {p0 .. p0}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->fragContext(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v9

    .line 275
    invoke-static/range {p0 .. p0}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->fragActivity(Ljava/lang/Object;)Landroid/app/Activity;

    move-result-object v0

    .line 276
    if-eqz v0, :cond_d

    invoke-static {v9}, Lio/github/cherwing/mixspacepp/SecurityUi;->valid(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_b

    .line 277
    :cond_0
    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "package_name"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 278
    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "io.github.cherwing.mixspacepp.instance_user"

    const/4 v3, -0x1

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v11

    .line 279
    const-string v1, "instances"

    invoke-static {v1, v10, v3}, Lio/github/cherwing/mixspacepp/ProfileRpc;->call(Ljava/lang/String;Ljava/lang/String;I)Landroid/os/Bundle;

    move-result-object v12

    .line 280
    const-string v1, "ids"

    invoke-virtual {v12, v1}, Landroid/os/Bundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v13

    .line 281
    invoke-virtual {v9}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 282
    invoke-virtual {v9}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const/4 v14, 0x0

    invoke-virtual {v2, v10, v14}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v15

    .line 283
    const-string v1, "miapp.page"

    invoke-static {v8, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->getAdditionalInstanceField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 284
    const-string v1, "W"

    new-array v2, v14, [Ljava/lang/Object;

    invoke-static {v7, v1, v2}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 285
    const-string v6, "L"

    const-string v5, "f"

    const-string v4, "S"

    const-string v2, "miuix.preference.TextPreference"

    if-ltz v11, :cond_1

    .line 286
    nop

    .line 287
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

    .line 286
    const-string v3, "miapp.start"

    invoke-static {v9, v2, v3, v1}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 288
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v7, v4, v3}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 289
    new-instance v3, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda0;

    invoke-direct {v3, v9, v10, v11}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    invoke-static {v1, v5, v3}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->listener(Ljava/lang/Object;Ljava/lang/String;Lio/github/cherwing/mixspacepp/Os3SecurityUi$Change;)V

    .line 290
    const-string v1, "miapp.rename"

    const-string v3, "\u91cd\u547d\u540d\u5206\u8eab"

    invoke-static {v9, v2, v1, v3}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .line 291
    const-string v1, "\u81ea\u5b9a\u4e49\u684c\u9762\u663e\u793a\u540d\u79f0\uff0c\u6e05\u7a7a\u6062\u590d\u9ed8\u8ba4"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v8, v6, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 292
    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v7, v4, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 293
    new-instance v13, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda1;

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

    invoke-direct/range {v1 .. v7}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/lang/String;ILjava/lang/CharSequence;Ljava/lang/Object;)V

    invoke-static {v8, v10, v13}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->listener(Ljava/lang/Object;Ljava/lang/String;Lio/github/cherwing/mixspacepp/Os3SecurityUi$Change;)V

    .line 297
    const-string v1, "miapp.remove"

    const-string v2, "\u5220\u9664\u8fd9\u4e2a\u5206\u8eab"

    invoke-static {v9, v14, v1, v2}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    .line 298
    filled-new-array {v13}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v7, v11, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 299
    new-instance v11, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda2;

    move-object v1, v11

    move-object v2, v13

    move-object v3, v12

    move-object v4, v15

    move/from16 v5, v17

    move-object v6, v9

    move-object/from16 v7, v16

    move-object v8, v0

    invoke-direct/range {v1 .. v8}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda2;-><init>(Ljava/lang/Object;Landroid/os/Bundle;Ljava/lang/CharSequence;ILandroid/content/Context;Ljava/lang/String;Landroid/app/Activity;)V

    invoke-static {v13, v10, v11}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->listener(Ljava/lang/Object;Ljava/lang/String;Lio/github/cherwing/mixspacepp/Os3SecurityUi$Change;)V

    .line 311
    return-void

    .line 313
    :cond_1
    move-object v11, v4

    move-object/from16 v16, v10

    move-object v10, v5

    move-object v5, v2

    .line 314
    :try_start_0
    invoke-static {v13}, Lio/github/cherwing/mixspacepp/CloneSlots;->next([I)I

    move-result v3
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    move v0, v3

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    .line 315
    :goto_1
    sget-object v4, Lio/github/cherwing/mixspacepp/CloneSlots;->USERS:[I

    array-length v3, v4

    move v2, v14

    :goto_2
    const-string v1, "F"

    if-ge v2, v3, :cond_5

    aget v14, v4, v2

    .line 316
    invoke-static {v13, v14}, Lio/github/cherwing/mixspacepp/CloneSlots;->contains([II)Z

    move-result v19

    .line 317
    move/from16 v20, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v21, v3

    const-string v3, "miapp.user."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 318
    invoke-static {v12, v15, v14}, Lio/github/cherwing/mixspacepp/CloneSlots;->display(Landroid/os/Bundle;Ljava/lang/CharSequence;I)Ljava/lang/String;

    move-result-object v3

    .line 317
    invoke-static {v9, v5, v2, v3}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 319
    invoke-virtual {v9}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    move-object/from16 v22, v12

    move-object/from16 v12, v16

    invoke-virtual {v2, v12}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 320
    move-object/from16 v16, v4

    const/16 v4, 0x28

    invoke-static {v9, v4}, Lio/github/cherwing/mixspacepp/SecurityUi;->dp(Landroid/content/Context;I)I

    move-result v4

    .line 321
    move-object/from16 v23, v5

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 323
    move-object/from16 v24, v6

    const/4 v6, 0x0

    invoke-virtual {v2, v6, v6, v4, v4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 324
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 325
    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-direct {v2, v4, v5}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    const-string v4, "k"

    invoke-static {v3, v4, v2}, Lio/github/cherwing/mixspacepp/Reflect;->field(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 326
    const-string v2, "o"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Object;

    invoke-static {v3, v2, v5}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 327
    const/4 v2, 0x1

    new-array v4, v2, [Ljava/lang/Object;

    if-eqz v19, :cond_2

    const-string v2, "\u5df2\u521b\u5efa"

    goto :goto_3

    :cond_2
    const-string v2, "\u70b9\u51fb\u521b\u5efa"

    :goto_3
    const/4 v5, 0x0

    aput-object v2, v4, v5

    const-string v2, "T"

    invoke-static {v3, v2, v4}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 328
    const/4 v2, 0x1

    new-array v4, v2, [Ljava/lang/Object;

    if-nez v19, :cond_4

    if-ne v14, v0, :cond_3

    goto :goto_4

    :cond_3
    const/16 v18, 0x0

    goto :goto_5

    :cond_4
    :goto_4
    const/16 v18, 0x1

    :goto_5
    invoke-static/range {v18 .. v18}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v5, 0x0

    aput-object v2, v4, v5

    invoke-static {v3, v1, v4}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 329
    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v7, v11, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 330
    new-instance v6, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda3;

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

    move v5, v14

    move-object v14, v6

    move-object/from16 v21, v12

    move-object/from16 v12, v24

    move-object v6, v15

    move-object/from16 v25, v7

    move-object/from16 v7, p0

    invoke-direct/range {v1 .. v7}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda3;-><init>(ZLandroid/content/Context;Ljava/lang/String;ILjava/lang/CharSequence;Ljava/lang/Object;)V

    invoke-static {v0, v10, v14}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->listener(Ljava/lang/Object;Ljava/lang/String;Lio/github/cherwing/mixspacepp/Os3SecurityUi$Change;)V

    .line 315
    add-int/lit8 v2, v18, 0x1

    const/4 v14, 0x0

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

    .line 342
    :cond_5
    move-object v8, v5

    move-object/from16 v25, v7

    move-object/from16 v22, v12

    move-object/from16 v21, v16

    move-object v12, v6

    array-length v0, v13

    const/4 v6, 0x0

    :goto_6
    if-ge v6, v0, :cond_7

    aget v2, v13, v6

    if-eqz v2, :cond_6

    invoke-static {v2}, Lio/github/cherwing/mixspacepp/CloneSlots;->allowed(I)Z

    move-result v3

    if-nez v3, :cond_6

    .line 343
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "miapp.legacy."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 344
    invoke-static {v15, v2}, Lio/github/cherwing/mixspacepp/CloneSlots;->label(Ljava/lang/CharSequence;I)Ljava/lang/String;

    move-result-object v4

    .line 343
    invoke-static {v9, v8, v3, v4}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 345
    const-string v4, "\u65e7\u7248\u672c\u5206\u8eab\uff0c\u53ef\u8fdb\u5165\u6e05\u7406"

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v12, v4}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 346
    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v5, v25

    invoke-static {v5, v11, v4}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 347
    new-instance v4, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda4;

    move-object/from16 v7, v21

    invoke-direct {v4, v9, v7, v2}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$$ExternalSyntheticLambda4;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    invoke-static {v3, v10, v4}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->listener(Ljava/lang/Object;Ljava/lang/String;Lio/github/cherwing/mixspacepp/Os3SecurityUi$Change;)V

    goto :goto_7

    .line 342
    :cond_6
    move-object/from16 v7, v21

    move-object/from16 v5, v25

    :goto_7
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v25, v5

    move-object/from16 v21, v7

    goto :goto_6

    .line 349
    :cond_7
    const-string v0, "xspace_setting"

    move-object/from16 v7, p0

    invoke-static {v7, v0}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->findPref(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 350
    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    array-length v4, v13

    if-le v4, v2, :cond_8

    move v14, v2

    goto :goto_8

    :cond_8
    const/4 v14, 0x0

    :goto_8
    invoke-static {v14}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v8, 0x0

    aput-object v2, v3, v8

    invoke-static {v0, v1, v3}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 351
    const-string v0, "miapp.default"

    invoke-static {v7, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->getAdditionalInstanceField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 352
    if-eqz v2, :cond_9

    const-string v3, "*"

    move-object/from16 v1, p0

    move-object v4, v13

    move-object v5, v15

    move-object/from16 v6, v22

    invoke-static/range {v1 .. v6}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->dropdown(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;[ILjava/lang/CharSequence;Landroid/os/Bundle;)V

    .line 353
    :cond_9
    const-string v0, "android.provider.MiuiSettings$XSpace"

    invoke-virtual {v9}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 354
    const-string v1, "B0"

    const-string v2, "C0"

    const-string v3, "A0"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v9

    move v14, v8

    :goto_9
    const/4 v1, 0x3

    if-ge v14, v1, :cond_c

    aget-object v1, v9, v14

    .line 355
    invoke-static {v7, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 356
    if-nez v2, :cond_a

    goto :goto_a

    .line 357
    :cond_a
    const-string v1, "l"

    invoke-static {v2, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 358
    const-string v3, "getSettingAppType"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v3, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Ljava/lang/String;

    .line 359
    if-eqz v3, :cond_b

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_b

    .line 360
    move-object/from16 v1, p0

    move-object v4, v13

    move-object v5, v15

    move-object/from16 v6, v22

    invoke-static/range {v1 .. v6}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->dropdown(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;[ILjava/lang/CharSequence;Landroid/os/Bundle;)V

    .line 354
    :cond_b
    :goto_a
    add-int/lit8 v14, v14, 0x1

    goto :goto_9

    .line 362
    :cond_c
    const-string v0, "checkbox"

    invoke-static {v7, v0}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->findPref(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 363
    const/16 v1, 0x3e7

    invoke-static {v13, v1}, Lio/github/cherwing/mixspacepp/CloneSlots;->contains([II)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "setChecked"

    invoke-static {v0, v2, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 364
    return-void

    .line 276
    :cond_d
    :goto_b
    return-void
.end method

.method private static resId(Landroid/content/Context;Ljava/lang/String;)I
    .locals 2

    .line 102
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string v0, "id"

    const-string v1, "com.miui.securitycore"

    invoke-virtual {p0, p1, v0, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static screen(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 146
    const-string v0, "W"

    invoke-static {p0, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 147
    const-string v0, "g"

    invoke-static {p0, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static setup(Ljava/lang/Object;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 186
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->fragContext(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v0

    .line 187
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->fragActivity(Ljava/lang/Object;)Landroid/app/Activity;

    move-result-object v1

    .line 188
    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "package_name"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 189
    if-nez v2, :cond_0

    return-void

    .line 190
    :cond_0
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->screen(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 191
    const-string v4, "checkbox"

    invoke-static {p0, v4}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->findPref(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 192
    const-string v5, "xspace_setting"

    invoke-static {p0, v5}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->findPref(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 193
    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v6, "io.github.cherwing.mixspacepp.instance_user"

    const/4 v7, -0x1

    invoke-virtual {v1, v6, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 194
    const-string v6, "J"

    const/4 v7, 0x0

    if-ltz v1, :cond_1

    .line 195
    const-string v4, "W"

    new-array v8, v7, [Ljava/lang/Object;

    invoke-static {v3, v4, v8}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 197
    :cond_1
    const-string v8, "\u7cfb\u7edf\u5206\u8eab"

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    const-string v9, "N"

    invoke-static {v4, v9, v8}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 198
    const-string v8, "\u4f7f\u7528\u7cfb\u7edf\u63d0\u4f9b\u5206\u8eab,\u7528\u6237ID999,\u5e94\u7528\u4f4dID\u4e3a2"

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    const-string v9, "L"

    invoke-static {v4, v9, v8}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 199
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v4, v6, v8}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    const/16 v4, 0x14

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v5, v6, v4}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 202
    :goto_0
    nop

    .line 203
    if-gez v1, :cond_2

    const-string v4, "\u5e94\u7528\u5206\u8eab"

    goto :goto_1

    :cond_2
    const-string v4, "\u5206\u8eab\u7ba1\u7406"

    .line 202
    :goto_1
    const-string v8, "miuix.preference.PreferenceCategory"

    const-string v9, "miapp.instances"

    invoke-static {v0, v8, v9, v4}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 204
    const/16 v9, 0xa

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v4, v6, v9}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 205
    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v9

    const-string v10, "S"

    invoke-static {v3, v10, v9}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 206
    const-string v9, "miapp.page"

    invoke-static {p0, v9, v4}, Lio/github/cherwing/mixspacepp/HookReflect;->setAdditionalInstanceField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 207
    if-gez v1, :cond_7

    .line 208
    const-string v1, "miapp.limit"

    const-string v4, "\u6700\u591a\u521b\u5efa 9 \u4e2a\u5206\u8eab(\u7cfb\u7edf\u63d0\u4f9b1\u4e2a+\u6a21\u5757\u989d\u5916\u63d0\u4f9b8\u4e2a)"

    invoke-static {v0, v8, v1, v4}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 210
    const/16 v4, 0xb

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v6, v4}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 211
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v3, v10, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    const-string v1, "miuix.preference.DropDownPreference"

    const-string v3, "\u9ed8\u8ba4\u6253\u5f00\u5e94\u7528"

    const-string v4, "miapp.default"

    invoke-static {v0, v1, v4, v3}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->pref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 213
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v5, v10, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 214
    invoke-static {p0, v4, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->setAdditionalInstanceField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 215
    const-string v0, "B0"

    const-string v1, "C0"

    const-string v3, "A0"

    filled-new-array {v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    move v1, v7

    :goto_2
    const-string v3, "O"

    const/4 v4, 0x3

    if-ge v1, v4, :cond_6

    aget-object v4, v0, v1

    .line 216
    invoke-static {p0, v4}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 217
    if-nez v4, :cond_3

    goto :goto_3

    .line 218
    :cond_3
    const-string v5, "l"

    invoke-static {v4, v5}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 219
    const-string v6, "send"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4

    const-string v6, "login"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4

    const-string v6, "open"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 220
    :cond_4
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v3, v5}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 215
    :cond_5
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 222
    :cond_6
    const-string v0, "com.tencent.mm"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 223
    const-string v0, "D0"

    invoke-static {p0, v0}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 224
    if-eqz v0, :cond_7

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v3, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 227
    :cond_7
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->refresh(Ljava/lang/Object;)V

    .line 228
    return-void
.end method
