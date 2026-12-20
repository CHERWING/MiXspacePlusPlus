.class final Lio/github/cherwing/mixspacepp/ProfileReset;
.super Ljava/lang/Object;
.source "ProfileReset.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static forget(Ljava/util/Properties;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 17
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "space."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/Properties;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "pending."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/Properties;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    new-instance v0, Ljava/util/HashSet;

    invoke-virtual {p0}, Ljava/util/Properties;->stringPropertyNames()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "app."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0, v1}, Ljava/util/Properties;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 19
    :cond_1
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/CloneRegistry;->write(Ljava/util/Properties;)V

    .line 20
    return-void
.end method

.method static plan(Ljava/util/Properties;)[I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 9
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 10
    const/16 v1, 0x3e7

    invoke-static {v1}, Lio/github/cherwing/mixspacepp/ProfileControl;->info(I)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    invoke-static {v1, p0, v3}, Lio/github/cherwing/mixspacepp/ProfileControl;->verify(ILjava/util/Properties;Z)Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 11
    :cond_0
    const/16 v1, 0x3e6

    :goto_0
    const/16 v2, 0x384

    if-lt v1, v2, :cond_2

    invoke-static {v1, p0}, Lio/github/cherwing/mixspacepp/CloneRegistry;->extra(ILjava/util/Properties;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v1}, Lio/github/cherwing/mixspacepp/ProfileControl;->info(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 12
    const/4 v2, 0x1

    invoke-static {v1, p0, v2}, Lio/github/cherwing/mixspacepp/ProfileControl;->verify(ILjava/util/Properties;Z)Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 11
    :cond_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 14
    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    new-array v1, p0, [I

    :goto_1
    if-ge v3, p0, :cond_3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    return-object v1
.end method

.method static remove(Ljava/util/Properties;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 22
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/ProfileReset;->plan(Ljava/util/Properties;)[I

    move-result-object v0

    .line 24
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x2

    const/16 v4, 0x3e7

    if-ge v2, v3, :cond_8

    array-length v3, v0

    move v5, v1

    :goto_1
    if-ge v5, v3, :cond_7

    aget v6, v0, v5

    const/4 v7, 0x1

    if-ne v6, v4, :cond_0

    move v8, v7

    goto :goto_2

    :cond_0
    move v8, v1

    :goto_2
    if-ne v2, v7, :cond_1

    move v9, v7

    goto :goto_3

    :cond_1
    move v9, v1

    :goto_3
    if-ne v8, v9, :cond_6

    .line 25
    if-eq v6, v4, :cond_2

    goto :goto_4

    :cond_2
    move v7, v1

    :goto_4
    invoke-static {v6, p0, v7}, Lio/github/cherwing/mixspacepp/ProfileControl;->verify(ILjava/util/Properties;Z)Ljava/lang/Object;

    .line 26
    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v8, Lio/github/cherwing/mixspacepp/ProfileControl;->users:Ljava/lang/Object;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    const-string v10, "removeUser"

    invoke-static {v8, v10, v9}, Lio/github/cherwing/mixspacepp/Reflect;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 27
    move v7, v1

    :goto_5
    const/16 v8, 0xf0

    if-ge v7, v8, :cond_3

    invoke-static {v6}, Lio/github/cherwing/mixspacepp/ProfileControl;->info(I)Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_3

    const-wide/16 v8, 0xfa

    invoke-static {v8, v9}, Landroid/os/SystemClock;->sleep(J)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    .line 28
    :cond_3
    invoke-static {v6}, Lio/github/cherwing/mixspacepp/ProfileControl;->info(I)Ljava/lang/Object;

    move-result-object v7

    if-nez v7, :cond_4

    .line 29
    invoke-static {p0, v6}, Lio/github/cherwing/mixspacepp/ProfileReset;->forget(Ljava/util/Properties;I)V

    goto :goto_6

    .line 28
    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5206\u8eab\u7a7a\u95f4 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4ecd\u5728\u6e05\u7406\uff0c\u8bb0\u5f55\u5df2\u4fdd\u7559\uff0c\u8bf7\u7a0d\u540e\u518d\u8bd5\u3002"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 26
    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u65e0\u6cd5\u5220\u9664\u5206\u8eab\u7a7a\u95f4 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff1b\u5df2\u505c\u6b62\u6e05\u7406\uff0c\u8bf7\u91cd\u65b0\u6253\u5f00\u8bbe\u7f6e\u67e5\u770b\u3002"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 24
    :cond_6
    :goto_6
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    :cond_7
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 31
    :cond_8
    const/16 v0, 0x3e6

    :goto_7
    const/16 v1, 0x384

    if-lt v0, v1, :cond_a

    invoke-static {v0, p0}, Lio/github/cherwing/mixspacepp/CloneRegistry;->extra(ILjava/util/Properties;)Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/ProfileControl;->info(I)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_9

    invoke-static {p0, v0}, Lio/github/cherwing/mixspacepp/ProfileReset;->forget(Ljava/util/Properties;I)V

    :cond_9
    add-int/lit8 v0, v0, -0x1

    goto :goto_7

    .line 32
    :cond_a
    invoke-static {v4}, Lio/github/cherwing/mixspacepp/ProfileControl;->info(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_b

    invoke-static {p0, v4}, Lio/github/cherwing/mixspacepp/ProfileReset;->forget(Ljava/util/Properties;I)V

    .line 33
    :cond_b
    return-void
.end method
