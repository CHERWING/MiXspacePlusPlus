.class final Lio/github/cherwing/mixspacepp/ProfileRouting;
.super Ljava/lang/Object;
.source "ProfileRouting.java"


# static fields
.field static final CACHED:Ljava/lang/String; = "android.intent.extra.xspace_cached_uid"

.field static final FORCE_ASK:Ljava/lang/String; = "io.github.cherwing.mixspacepp.force_ask"

.field static final RETURN_TOKEN:Ljava/lang/String; = "io.github.cherwing.mixspacepp.return_token"

.field private static final relations:Lio/github/cherwing/mixspacepp/CallingRelations;

.field private static final returnTokens:Lio/github/cherwing/mixspacepp/ReturnRouteTokens;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 10
    new-instance v0, Lio/github/cherwing/mixspacepp/CallingRelations;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/CallingRelations;-><init>()V

    sput-object v0, Lio/github/cherwing/mixspacepp/ProfileRouting;->relations:Lio/github/cherwing/mixspacepp/CallingRelations;

    .line 11
    new-instance v0, Lio/github/cherwing/mixspacepp/ReturnRouteTokens;

    invoke-direct {v0}, Lio/github/cherwing/mixspacepp/ReturnRouteTokens;-><init>()V

    sput-object v0, Lio/github/cherwing/mixspacepp/ProfileRouting;->returnTokens:Lio/github/cherwing/mixspacepp/ReturnRouteTokens;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static check(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 27
    move-object/from16 v0, p0

    iget-object v1, v0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v2, 0x2

    aget-object v1, v1, v2

    check-cast v1, Landroid/content/Intent;

    iget-object v2, v0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v3, 0x1

    aget-object v2, v2, v3

    check-cast v2, Landroid/content/pm/ActivityInfo;

    .line 28
    iget-object v4, v0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v5, 0x5

    aget-object v4, v4, v5

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v9

    iget-object v4, v0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v5, 0x7

    aget-object v4, v4, v5

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-static {v4}, Lio/github/cherwing/mixspacepp/RoutingIdentity;->user(I)I

    move-result v12

    iget-object v4, v0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v5, 0x6

    aget-object v4, v4, v5

    move-object v11, v4

    check-cast v11, Ljava/lang/String;

    .line 29
    invoke-static {v9}, Lio/github/cherwing/mixspacepp/ProfileHook;->extra(I)Z

    move-result v4

    invoke-static {v12}, Lio/github/cherwing/mixspacepp/ProfileHook;->extra(I)Z

    move-result v5

    .line 30
    if-eqz v12, :cond_0

    const/16 v6, 0x3e7

    if-eq v12, v6, :cond_0

    if-nez v5, :cond_0

    return-void

    .line 31
    :cond_0
    if-nez v1, :cond_1

    return-void

    .line 32
    :cond_1
    if-eqz v2, :cond_2

    iget-object v6, v2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    :goto_0
    move-object v13, v6

    goto :goto_1

    :cond_2
    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v6

    if-eqz v6, :cond_3

    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6

    goto :goto_0

    :cond_3
    invoke-virtual {v1}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v6

    goto :goto_0

    .line 33
    :goto_1
    if-eqz v13, :cond_24

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_24

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v7, v0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    const-string v8, "isPublicIntent"

    filled-new-array {v1, v11, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v7, v8, v2}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    goto/16 :goto_a

    .line 34
    :cond_4
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v6

    .line 36
    :try_start_0
    sget-object v2, Lio/github/cherwing/mixspacepp/ProfileBackend;->pm:Ljava/lang/Object;

    if-nez v2, :cond_5

    const-string v2, "package"

    const-string v8, "android.content.pm.IPackageManager"

    invoke-static {v2, v8}, Lio/github/cherwing/mixspacepp/ProfileBackend;->service(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    sput-object v2, Lio/github/cherwing/mixspacepp/ProfileBackend;->pm:Ljava/lang/Object;

    .line 37
    :cond_5
    sget-object v2, Lio/github/cherwing/mixspacepp/ProfileBackend;->ums:Ljava/lang/Object;

    if-nez v2, :cond_6

    const-string v2, "user"

    const-string v8, "android.os.IUserManager"

    invoke-static {v2, v8}, Lio/github/cherwing/mixspacepp/ProfileBackend;->service(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    sput-object v2, Lio/github/cherwing/mixspacepp/ProfileBackend;->ums:Ljava/lang/Object;

    .line 38
    :cond_6
    invoke-static {}, Lio/github/cherwing/mixspacepp/CloneRegistry;->read()Ljava/util/Properties;

    move-result-object v2

    invoke-static {v13, v2}, Lio/github/cherwing/mixspacepp/ProfileBackend;->instances(Ljava/lang/String;Ljava/util/Properties;)[I

    move-result-object v2

    .line 39
    const/4 v8, 0x0

    if-nez v12, :cond_8

    if-eqz v11, :cond_8

    invoke-static {}, Lio/github/cherwing/mixspacepp/CloneRegistry;->read()Ljava/util/Properties;

    move-result-object v10

    invoke-static {v11, v10}, Lio/github/cherwing/mixspacepp/ProfileBackend;->instances(Ljava/lang/String;Ljava/util/Properties;)[I

    move-result-object v10

    array-length v14, v10

    move v15, v8

    move/from16 v16, v15

    :goto_2
    if-ge v15, v14, :cond_9

    aget v17, v10, v15

    invoke-static/range {v17 .. v17}, Lio/github/cherwing/mixspacepp/ProfileRouting;->clone(I)Z

    move-result v17
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v17, :cond_7

    move/from16 v16, v3

    :cond_7
    add-int/lit8 v15, v15, 0x1

    goto :goto_2

    .line 40
    :cond_8
    move/from16 v16, v8

    :cond_9
    invoke-static {v6, v7}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 41
    array-length v6, v2

    move v7, v8

    move/from16 v17, v7

    :goto_3
    if-ge v7, v6, :cond_b

    aget v10, v2, v7

    invoke-static {v10}, Lio/github/cherwing/mixspacepp/ProfileRouting;->clone(I)Z

    move-result v10

    if-eqz v10, :cond_a

    move/from16 v17, v3

    :cond_a
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 42
    :cond_b
    if-nez v17, :cond_c

    if-nez v16, :cond_c

    invoke-static {v12}, Lio/github/cherwing/mixspacepp/ProfileRouting;->clone(I)Z

    move-result v6

    if-nez v6, :cond_c

    invoke-static {v9}, Lio/github/cherwing/mixspacepp/ProfileRouting;->clone(I)Z

    move-result v6

    if-nez v6, :cond_c

    return-void

    .line 44
    :cond_c
    invoke-static {v1}, Lio/github/cherwing/mixspacepp/ManagementIntent;->supported(Landroid/content/Intent;)Z

    move-result v6

    if-eqz v6, :cond_d

    invoke-virtual {v0, v1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    return-void

    .line 45
    :cond_d
    const-string v6, "android.intent.extra.xspace_userid_selected"

    invoke-virtual {v1, v6}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_f

    .line 46
    const-string v3, "android.intent.extra.xspace_resolve_intent_again"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 47
    const-string v3, "removeLaunchSecurityProtection"

    new-array v4, v8, [Ljava/lang/Object;

    invoke-static {v1, v3, v4}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    iget-object v3, v0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    invoke-static {v3, v1, v12}, Lio/github/cherwing/mixspacepp/ProfileRouting;->prepare(Ljava/lang/Object;Landroid/content/Intent;I)V

    .line 49
    invoke-static {v2, v9}, Lio/github/cherwing/mixspacepp/CloneSlots;->contains([II)Z

    move-result v2

    if-eqz v2, :cond_e

    sget-object v5, Lio/github/cherwing/mixspacepp/ProfileRouting;->relations:Lio/github/cherwing/mixspacepp/CallingRelations;

    move-object v6, v11

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    move v7, v12

    move-object v8, v13

    invoke-virtual/range {v5 .. v11}, Lio/github/cherwing/mixspacepp/CallingRelations;->remember(Ljava/lang/String;ILjava/lang/String;IJ)V

    .line 50
    :cond_e
    invoke-virtual {v0, v1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    .line 51
    return-void

    .line 53
    :cond_f
    invoke-virtual {v1}, Landroid/content/Intent;->getFlags()I

    move-result v6

    const/high16 v7, 0x100000

    and-int/2addr v6, v7

    if-nez v6, :cond_21

    const-string v6, "android.intent.action.MAIN"

    invoke-virtual {v1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_10

    const-string v6, "android.intent.category.LAUNCHER"

    invoke-virtual {v1, v6}, Landroid/content/Intent;->hasCategory(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_10

    goto/16 :goto_9

    .line 56
    :cond_10
    iget-object v6, v0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v7

    .line 57
    const-string v9, "sCrossUserCallingPackagesWhiteList"

    invoke-static {v6, v9, v11}, Lio/github/cherwing/mixspacepp/ProfileRouting;->listed(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_11

    const-string v9, "sPublicActionList"

    invoke-static {v6, v9, v7}, Lio/github/cherwing/mixspacepp/ProfileRouting;->listed(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_12

    :cond_11
    const-string v7, "sCrossUserAimPackagesWhiteList"

    invoke-static {v6, v7, v13}, Lio/github/cherwing/mixspacepp/ProfileRouting;->listed(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_15

    .line 58
    :cond_12
    if-nez v4, :cond_13

    if-eqz v5, :cond_14

    :cond_13
    invoke-virtual {v0, v1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    :cond_14
    return-void

    .line 60
    :cond_15
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v15

    .line 61
    sget-object v10, Lio/github/cherwing/mixspacepp/ProfileRouting;->returnTokens:Lio/github/cherwing/mixspacepp/ReturnRouteTokens;

    const-string v6, "io.github.cherwing.mixspacepp.return_token"

    move v7, v12

    move-object v12, v11

    invoke-virtual {v1, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    move-object v14, v13

    move v13, v7

    invoke-virtual/range {v10 .. v16}, Lio/github/cherwing/mixspacepp/ReturnRouteTokens;->lookup(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;J)I

    move-result v7

    .line 62
    move-object v11, v12

    move v12, v13

    move-object v13, v14

    const/16 v9, -0x2710

    if-ne v7, v9, :cond_17

    .line 63
    invoke-virtual {v1, v6}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 64
    sget-object v10, Lio/github/cherwing/mixspacepp/ProfileRouting;->relations:Lio/github/cherwing/mixspacepp/CallingRelations;

    move-wide v14, v15

    invoke-virtual/range {v10 .. v15}, Lio/github/cherwing/mixspacepp/CallingRelations;->take(Ljava/lang/String;ILjava/lang/String;J)I

    move-result v7

    .line 65
    move-wide v15, v14

    if-ltz v7, :cond_16

    invoke-static {v2, v7}, Lio/github/cherwing/mixspacepp/CloneSlots;->contains([II)Z

    move-result v10

    if-eqz v10, :cond_16

    sget-object v10, Lio/github/cherwing/mixspacepp/ProfileRouting;->returnTokens:Lio/github/cherwing/mixspacepp/ReturnRouteTokens;

    move v14, v7

    invoke-virtual/range {v10 .. v16}, Lio/github/cherwing/mixspacepp/ReturnRouteTokens;->issue(Ljava/lang/String;ILjava/lang/String;IJ)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_4

    :cond_16
    move v14, v7

    .line 67
    :goto_4
    move v7, v14

    :cond_17
    const-string v6, "android.intent.extra.xspace_cached_uid"

    if-eq v7, v9, :cond_18

    invoke-static {v2, v7}, Lio/github/cherwing/mixspacepp/CloneSlots;->contains([II)Z

    move-result v9

    if-eqz v9, :cond_18

    .line 68
    iget-object v2, v0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    invoke-static {v2, v1, v12}, Lio/github/cherwing/mixspacepp/ProfileRouting;->prepare(Ljava/lang/Object;Landroid/content/Intent;I)V

    invoke-virtual {v1, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    invoke-virtual {v0, v1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    return-void

    .line 70
    :cond_18
    array-length v9, v2

    if-le v9, v3, :cond_1d

    if-eqz v17, :cond_1d

    .line 71
    const-string v4, "android.intent.extra.auth_to_call_xspace"

    invoke-virtual {v1, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_19

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v5, v0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    const-string v9, "checkCallXSpacePermission"

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v5, v9, v10}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_19

    move v4, v3

    goto :goto_5

    :cond_19
    move v4, v8

    .line 74
    :goto_5
    if-nez v4, :cond_1c

    :try_start_os3
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v5, v0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    const-string v9, "isHideApp"

    filled-new-array {v13}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v5, v9, v10}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_os3
    .catch Ljava/lang/Throwable; {:try_start_os3 .. :try_end_os3} :catch_os3

    if-eqz v4, :cond_1a

    goto :goto_7

    :catch_os3
    move-exception v4

    goto :cond_1a

    .line 75
    :cond_1a
    iget-object v4, v0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    iget-object v5, v0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v9, 0x4

    aget-object v5, v5, v9

    check-cast v5, Ljava/lang/Integer;

    filled-new-array {v1, v13, v5, v11}, [Ljava/lang/Object;

    move-result-object v1

    const-string v5, "getResolverActivity"

    invoke-static {v4, v5, v1}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Intent;

    .line 76
    const-string v4, "io.github.cherwing.mixspacepp.source_user"

    invoke-virtual {v1, v4, v12}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 77
    const/16 v4, -0x2711

    if-ne v7, v4, :cond_1b

    goto :goto_6

    :cond_1b
    move v3, v8

    :goto_6
    const-string v4, "io.github.cherwing.mixspacepp.force_ask"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 78
    invoke-virtual {v1, v6, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 79
    invoke-static {v2}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Native resolver for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " instances="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " from="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "MiAppXSpace"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    invoke-virtual {v0, v1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    return-void

    .line 74
    :cond_1c
    :goto_7
    invoke-virtual {v0, v1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    return-void

    .line 82
    :cond_1d
    array-length v7, v2

    if-ne v7, v3, :cond_1e

    aget v2, v2, v8

    if-nez v2, :cond_1e

    .line 83
    iget-object v2, v0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    invoke-static {v2, v1, v12}, Lio/github/cherwing/mixspacepp/ProfileRouting;->prepare(Ljava/lang/Object;Landroid/content/Intent;I)V

    .line 84
    sget-object v10, Lio/github/cherwing/mixspacepp/ProfileRouting;->relations:Lio/github/cherwing/mixspacepp/CallingRelations;

    const/4 v14, 0x0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v15

    invoke-virtual/range {v10 .. v16}, Lio/github/cherwing/mixspacepp/CallingRelations;->remember(Ljava/lang/String;ILjava/lang/String;IJ)V

    .line 85
    invoke-virtual {v1, v6, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    invoke-virtual {v0, v1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    goto :goto_8

    .line 86
    :cond_1e
    if-nez v4, :cond_1f

    if-eqz v5, :cond_20

    :cond_1f
    invoke-virtual {v0, v1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    .line 87
    :cond_20
    :goto_8
    return-void

    .line 54
    :cond_21
    :goto_9
    if-nez v4, :cond_22

    if-eqz v5, :cond_23

    :cond_22
    invoke-virtual {v0, v1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    :cond_23
    return-void

    .line 40
    :catchall_0
    move-exception v0

    invoke-static {v6, v7}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw v0

    .line 33
    :cond_24
    :goto_a
    if-nez v4, :cond_25

    if-eqz v5, :cond_26

    :cond_25
    invoke-virtual {v0, v1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    :cond_26
    return-void
.end method

.method private static clone(I)Z
    .locals 1

    .line 15
    const/16 v0, 0x3e7

    if-eq p0, v0, :cond_1

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/ProfileHook;->extra(I)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method static crossUser(II)Z
    .locals 1

    .line 17
    if-eqz p0, :cond_0

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/ProfileRouting;->clone(I)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_0
    if-eqz p1, :cond_1

    invoke-static {p1}, Lio/github/cherwing/mixspacepp/ProfileRouting;->clone(I)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/ProfileHook;->extra(I)Z

    move-result p0

    if-nez p0, :cond_3

    invoke-static {p1}, Lio/github/cherwing/mixspacepp/ProfileHook;->extra(I)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method static listed(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 24
    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/HookReflect;->getStaticObjectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Ljava/util/Collection;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/util/Collection;

    invoke-interface {p0, p2}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static prepare(Ljava/lang/Object;Landroid/content/Intent;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 20
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p0

    const-string v0, "miui.securityspace.XSpaceIntentCompat"

    invoke-static {v0, p0}, Lio/github/cherwing/mixspacepp/HookReflect;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 21
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "prepareToLeaveUser"

    invoke-static {p0, p2, p1}, Lio/github/cherwing/mixspacepp/HookReflect;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    return-void
.end method

.method static resolve(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 90
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    move-object v1, v0

    check-cast v1, Landroid/content/Intent;

    if-nez v1, :cond_0

    return-void

    .line 91
    :cond_0
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v2, 0x6

    aget-object v0, v0, v2

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v2, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/16 v3, 0x8

    aget-object v2, v2, v3

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v2}, Lio/github/cherwing/mixspacepp/RoutingIdentity;->user(I)I

    move-result v2

    .line 92
    const-string v3, "android.intent.extra.xspace_cached_uid"

    const/16 v4, -0x2710

    invoke-virtual {v1, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    .line 93
    invoke-static {v0}, Lio/github/cherwing/mixspacepp/ProfileHook;->extra(I)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {v2}, Lio/github/cherwing/mixspacepp/ProfileHook;->extra(I)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {v5}, Lio/github/cherwing/mixspacepp/ProfileHook;->extra(I)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 94
    :cond_1
    if-ne v5, v4, :cond_2

    iget-object v0, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V

    return-void

    .line 95
    :cond_2
    if-eqz v5, :cond_3

    invoke-static {v5}, Lio/github/cherwing/mixspacepp/ProfileRouting;->clone(I)Z

    move-result v0

    if-nez v0, :cond_3

    return-void

    .line 98
    :cond_3
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v9

    .line 100
    :try_start_0
    invoke-virtual {v1, v3}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 101
    iget-object v11, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    const-string v12, "resolveActivity"

    iget-object v2, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v3, 0x2

    aget-object v2, v2, v3

    iget-object v3, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v4, 0x4

    aget-object v3, v3, v4

    iget-object v4, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v6, 0x5

    aget-object v4, v4, v6

    iget-object v6, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v7, 0x3

    aget-object v6, v6, v7

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget-object v0, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/16 v8, 0x9

    aget-object v8, v0, v8

    move-object v13, v6

    move-object v6, v5

    move-object v5, v13

    filled-new-array/range {v1 .. v8}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v11, v12, v0}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 102
    invoke-virtual {p0, v0}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->setResult(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 103
    invoke-static {v9, v10}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 104
    return-void

    .line 103
    :catchall_0
    move-exception v0

    move-object p0, v0

    invoke-static {v9, v10}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p0
.end method
