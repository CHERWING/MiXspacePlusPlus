.class final Lio/github/cherwing/mixspacepp/LauncherCleanup;
.super Ljava/lang/Object;
.source "LauncherCleanup.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/cherwing/mixspacepp/LauncherCleanup$Row;
    }
.end annotation


# static fields
.field static final BACKUPS:Ljava/io/File;

.field static final DATABASES:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 12
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/user_de/0/com.miui.home/databases"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lio/github/cherwing/mixspacepp/LauncherCleanup;->DATABASES:Ljava/io/File;

    .line 13
    new-instance v0, Ljava/io/File;

    sget-object v1, Lio/github/cherwing/mixspacepp/Registry;->DIR:Ljava/io/File;

    const-string v2, "launcher-backup"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lio/github/cherwing/mixspacepp/LauncherCleanup;->BACKUPS:Ljava/io/File;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static cleanDatabase(Ljava/io/File;Ljava/io/File;Ljava/util/Properties;)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 56
    const-string v0, "DETACH DATABASE miapp_backup"

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->openDatabase(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0

    .line 57
    :try_start_0
    invoke-static {p0, p2}, Lio/github/cherwing/mixspacepp/LauncherCleanup;->stale(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/Properties;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v1, :cond_1

    .line 73
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 57
    :cond_0
    return v2

    .line 59
    :cond_1
    :try_start_1
    const-string v1, "ATTACH DATABASE ? AS miapp_backup"

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, v1, v3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 61
    :try_start_2
    const-string v1, "DROP TABLE IF EXISTS miapp_backup.favorites"

    invoke-virtual {p0, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 62
    const-string v1, "CREATE TABLE miapp_backup.favorites AS SELECT * FROM main.favorites"

    invoke-virtual {p0, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 63
    const-string v1, "DROP TABLE IF EXISTS miapp_backup.screens"

    invoke-virtual {p0, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 64
    const-string v1, "CREATE TABLE miapp_backup.screens AS SELECT * FROM main.screens"

    invoke-virtual {p0, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 65
    :try_start_3
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 66
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x180

    invoke-static {p1, v0}, Landroid/system/Os;->chmod(Ljava/lang/String;I)V

    .line 67
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 69
    :try_start_4
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/github/cherwing/mixspacepp/LauncherCleanup$Row;

    const-string v0, "favorites"

    const-string v1, "_id=? AND profileId=? AND intent=? AND itemType=0"

    iget-wide v3, p2, Lio/github/cherwing/mixspacepp/LauncherCleanup$Row;->id:J

    invoke-static {v3, v4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v3

    iget-wide v4, p2, Lio/github/cherwing/mixspacepp/LauncherCleanup$Row;->serial:J

    invoke-static {v4, v5}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v4

    iget-object p2, p2, Lio/github/cherwing/mixspacepp/LauncherCleanup$Row;->intent:Ljava/lang/String;

    filled-new-array {v3, v4, p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, v0, v1, p2}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p2

    add-int/2addr v2, p2

    goto :goto_0

    .line 70
    :cond_2
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 71
    :try_start_5
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 72
    nop

    .line 73
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 72
    :cond_3
    return v2

    .line 71
    :catchall_0
    move-exception p1

    :try_start_6
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    throw p1

    .line 65
    :catchall_1
    move-exception p1

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 56
    :catchall_2
    move-exception p1

    if-eqz p0, :cond_4

    :try_start_7
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_1
    throw p1
.end method

.method static databases(Ljava/io/File;Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 19
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    .line 20
    :cond_0
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_4

    aget-object v2, p0, v1

    .line 21
    invoke-virtual {v2}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lio/github/cherwing/mixspacepp/LauncherCleanup;->DATABASES:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 22
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {v2, p1}, Lio/github/cherwing/mixspacepp/LauncherCleanup;->databases(Ljava/io/File;Ljava/util/List;)V

    goto :goto_1

    .line 23
    :cond_1
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "launcher_"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, ".db"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 20
    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 21
    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Database path escaped launcher directory"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 25
    :cond_4
    return-void
.end method

.method static plan(Ljava/util/Properties;)Ljava/util/Map;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Properties;",
            ")",
            "Ljava/util/Map<",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Lio/github/cherwing/mixspacepp/LauncherCleanup$Row;",
            ">;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 48
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 49
    sget-object v2, Lio/github/cherwing/mixspacepp/LauncherCleanup;->DATABASES:Ljava/io/File;

    invoke-static {v2, v1}, Lio/github/cherwing/mixspacepp/LauncherCleanup;->databases(Ljava/io/File;Ljava/util/List;)V

    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 50
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-static {v3, v4, v5}, Landroid/database/sqlite/SQLiteDatabase;->openDatabase(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v3

    .line 51
    :try_start_0
    invoke-static {v3, p0}, Lio/github/cherwing/mixspacepp/LauncherCleanup;->stale(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/Properties;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {v0, v2, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 52
    :cond_1
    if-eqz v3, :cond_0

    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    goto :goto_0

    .line 50
    :catchall_0
    move-exception p0

    if-eqz v3, :cond_2

    :try_start_1
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p0

    .line 53
    :cond_3
    return-object v0
.end method

.method static repair(Z)I
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 76
    const-string v1, "ctl.start"

    const-string v2, "hyos_spawner"

    const-string v3, "/system/bin/setprop"

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    if-nez v0, :cond_b

    .line 77
    invoke-static {}, Lio/github/cherwing/mixspacepp/CloneRegistry;->read()Ljava/util/Properties;

    move-result-object v0

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/LauncherCleanup;->plan(Ljava/util/Properties;)Ljava/util/Map;

    move-result-object v0

    .line 78
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v6, 0x0

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_0

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lio/github/cherwing/mixspacepp/LauncherCleanup$Row;

    .line 79
    sget-object v10, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/io/File;

    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    iget-wide v12, v9, Lio/github/cherwing/mixspacepp/LauncherCleanup$Row;->id:J

    iget v14, v9, Lio/github/cherwing/mixspacepp/LauncherCleanup$Row;->user:I

    move v15, v6

    iget-wide v5, v9, Lio/github/cherwing/mixspacepp/LauncherCleanup$Row;->serial:J

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, ": icon="

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, " user="

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, " serial="

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    add-int/lit8 v6, v15, 0x1

    .line 80
    goto :goto_1

    .line 78
    :cond_0
    move v15, v6

    goto :goto_0

    .line 81
    :cond_1
    if-eqz p0, :cond_a

    if-nez v6, :cond_2

    goto/16 :goto_7

    .line 83
    :cond_2
    const-string v4, "--user"

    const-string v5, "0"

    const-string v6, "/system/bin/am"

    const-string v7, "force-stop"

    const-string v8, "com.miui.home"

    filled-new-array {v6, v7, v4, v5, v8}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lio/github/cherwing/mixspacepp/Control;->run([Ljava/lang/String;)Ljava/lang/String;

    .line 84
    nop

    .line 87
    :try_start_0
    const-string v4, "running"

    const-string v5, "/system/bin/getprop"

    const-string v6, "init.svc.hyos_spawner"

    filled-new-array {v5, v6}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lio/github/cherwing/mixspacepp/Control;->run([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 88
    const-string v4, "ctl.stop"

    filled-new-array {v3, v4, v2}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lio/github/cherwing/mixspacepp/Control;->run([Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v4, 0x1

    goto :goto_2

    .line 87
    :cond_3
    const/4 v4, 0x0

    .line 90
    :goto_2
    const/4 v5, 0x0

    :goto_3
    const/16 v6, 0x28

    if-ge v5, v6, :cond_6

    .line 91
    :try_start_1
    new-instance v6, Ljava/lang/ProcessBuilder;

    const-string v7, "/system/bin/pidof"

    filled-new-array {v7, v8}, [Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v6

    .line 92
    invoke-virtual {v6}, Ljava/lang/Process;->waitFor()I

    move-result v6

    if-eqz v6, :cond_4

    goto :goto_4

    .line 93
    :cond_4
    const/16 v6, 0x27

    if-eq v5, v6, :cond_5

    .line 94
    const-wide/16 v6, 0x64

    invoke-static {v6, v7}, Landroid/os/SystemClock;->sleep(J)V

    .line 90
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 93
    :cond_5
    new-instance v0, Ljava/io/IOException;

    const-string v5, "Launcher still running; refusing database writes"

    invoke-direct {v0, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 96
    :cond_6
    :goto_4
    sget-object v5, Lio/github/cherwing/mixspacepp/LauncherCleanup;->BACKUPS:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->mkdirs()Z

    sget-object v5, Lio/github/cherwing/mixspacepp/LauncherCleanup;->BACKUPS:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x1c0

    invoke-static {v5, v6}, Landroid/system/Os;->chmod(Ljava/lang/String;I)V

    .line 97
    nop

    .line 98
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v5, 0x0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/io/File;

    .line 99
    sget-object v7, Lio/github/cherwing/mixspacepp/LauncherCleanup;->DATABASES:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v7

    invoke-virtual {v6}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/nio/file/Path;->relativize(Ljava/nio/file/Path;)Ljava/nio/file/Path;

    move-result-object v7

    invoke-interface {v7}, Ljava/nio/file/Path;->toString()Ljava/lang/String;

    move-result-object v7

    sget-char v8, Ljava/io/File;->separatorChar:C

    const/16 v9, 0x5f

    invoke-virtual {v7, v8, v9}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v7

    .line 100
    new-instance v8, Ljava/io/File;

    sget-object v9, Lio/github/cherwing/mixspacepp/LauncherCleanup;->BACKUPS:Ljava/io/File;

    invoke-direct {v8, v9, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 102
    invoke-static {}, Lio/github/cherwing/mixspacepp/CloneRegistry;->read()Ljava/util/Properties;

    move-result-object v7

    invoke-static {v6, v8, v7}, Lio/github/cherwing/mixspacepp/LauncherCleanup;->cleanDatabase(Ljava/io/File;Ljava/io/File;Ljava/util/Properties;)I

    move-result v6

    add-int/2addr v5, v6

    .line 103
    goto :goto_5

    .line 104
    :cond_7
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Removed stale clone icons: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 106
    if-eqz v4, :cond_8

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/Control;->run([Ljava/lang/String;)Ljava/lang/String;

    .line 107
    :cond_8
    const-string v12, "-c"

    const-string v13, "android.intent.category.HOME"

    const-string v6, "/system/bin/am"

    const-string v7, "start"

    const-string v8, "--user"

    const-string v9, "0"

    const-string v10, "-a"

    const-string v11, "android.intent.action.MAIN"

    filled-new-array/range {v6 .. v13}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/github/cherwing/mixspacepp/Control;->run([Ljava/lang/String;)Ljava/lang/String;

    .line 104
    return v5

    .line 106
    :catchall_0
    move-exception v0

    move v5, v4

    goto :goto_6

    :catchall_1
    move-exception v0

    const/4 v5, 0x0

    :goto_6
    if-eqz v5, :cond_9

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lio/github/cherwing/mixspacepp/Control;->run([Ljava/lang/String;)Ljava/lang/String;

    .line 107
    :cond_9
    const-string v8, "-c"

    const-string v9, "android.intent.category.HOME"

    const-string v2, "/system/bin/am"

    const-string v3, "start"

    const-string v4, "--user"

    const-string v5, "0"

    const-string v6, "-a"

    const-string v7, "android.intent.action.MAIN"

    filled-new-array/range {v2 .. v9}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lio/github/cherwing/mixspacepp/Control;->run([Ljava/lang/String;)Ljava/lang/String;

    .line 108
    throw v0

    .line 81
    :cond_a
    :goto_7
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Stale clone icons: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return v6

    .line 76
    :cond_b
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Root required for launcher repair"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static stale(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/Properties;)Ljava/util/List;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/util/Properties;",
            ")",
            "Ljava/util/List<",
            "Lio/github/cherwing/mixspacepp/LauncherCleanup$Row;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 27
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 28
    const-string v0, "profileId"

    const-string v2, "intent"

    const-string v3, "_id"

    filled-new-array {v3, v0, v2}, [Ljava/lang/String;

    move-result-object v6

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-string v5, "favorites"

    const-string v7, "itemType=0 AND intent IS NOT NULL"

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object/from16 v4, p0

    invoke-virtual/range {v4 .. v11}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 29
    :cond_0
    :goto_0
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 30
    const/4 v0, 0x2

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 31
    const/4 v0, 0x0

    :try_start_1
    invoke-static {v9, v0}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 32
    :try_start_2
    const-string v4, "profile"

    const/4 v5, -0x1

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v8

    .line 33
    const/16 v4, 0x384

    if-lt v8, v4, :cond_0

    const/16 v4, 0x3e7

    if-gt v8, v4, :cond_0

    invoke-virtual {v3}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v5

    if-nez v5, :cond_1

    goto :goto_0

    .line 34
    :cond_1
    invoke-virtual {v3}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 35
    invoke-static {v8}, Lio/github/cherwing/mixspacepp/ProfileControl;->info(I)Ljava/lang/Object;

    move-result-object v5

    .line 36
    const/4 v6, 0x1

    if-eqz v5, :cond_3

    .line 37
    const-string v7, "serialNumber"

    invoke-static {v5, v7}, Lio/github/cherwing/mixspacepp/ProfileControl;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->longValue()J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 39
    if-eq v8, v4, :cond_2

    move v4, v6

    goto :goto_1

    :cond_2
    move v4, v0

    :goto_1
    move-object/from16 v7, p1

    :try_start_3
    invoke-static {v8, v7, v4}, Lio/github/cherwing/mixspacepp/ProfileControl;->verify(ILjava/util/Properties;Z)Ljava/lang/Object;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 40
    :try_start_4
    invoke-static {v3, v8}, Lio/github/cherwing/mixspacepp/ProfileControl;->installed(Ljava/lang/String;I)Z

    move-result v3

    move v15, v3

    move v14, v6

    move-object v13, v5

    goto :goto_2

    .line 39
    :catch_0
    move-exception v0

    goto :goto_0

    .line 36
    :cond_3
    move-object/from16 v7, p1

    const/4 v5, 0x0

    move v14, v0

    move v15, v6

    move-object v13, v5

    .line 42
    :goto_2
    invoke-interface {v2, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v11

    move v10, v8

    invoke-static/range {v10 .. v15}, Lio/github/cherwing/mixspacepp/LauncherCleanupPolicy;->stale(IJLjava/lang/Long;ZZ)Z

    move-result v3

    if-eqz v3, :cond_4

    new-instance v3, Lio/github/cherwing/mixspacepp/LauncherCleanup$Row;

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    invoke-interface {v2, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10

    move-wide v6, v10

    invoke-direct/range {v3 .. v9}, Lio/github/cherwing/mixspacepp/LauncherCleanup$Row;-><init>(JJILjava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 43
    :cond_4
    goto :goto_0

    .line 31
    :catch_1
    move-exception v0

    goto :goto_0

    .line 44
    :cond_5
    if-eqz v2, :cond_6

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 45
    :cond_6
    return-object v1

    .line 28
    :catchall_0
    move-exception v0

    move-object v1, v0

    if-eqz v2, :cond_7

    :try_start_5
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_3
    throw v1
.end method
