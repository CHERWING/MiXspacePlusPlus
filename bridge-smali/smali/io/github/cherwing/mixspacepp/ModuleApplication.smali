.class public final Lio/github/cherwing/mixspacepp/ModuleApplication;
.super Landroid/app/Application;
.source "ModuleApplication.java"


# static fields
.field static final services:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lio/github/libxposed/service/XposedService;",
            ">;"
        }
    .end annotation
.end field

.field static final statusListeners:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 10
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    sput-object v0, Lio/github/cherwing/mixspacepp/ModuleApplication;->services:Ljava/util/Set;

    .line 11
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    sput-object v0, Lio/github/cherwing/mixspacepp/ModuleApplication;->statusListeners:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method

.method static statusChanged()V
    .locals 2

    .line 12
    sget-object v0, Lio/github/cherwing/mixspacepp/ModuleApplication;->statusListeners:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 1

    .line 14
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 15
    new-instance v0, Lio/github/cherwing/mixspacepp/ModuleApplication$1;

    invoke-direct {v0, p0}, Lio/github/cherwing/mixspacepp/ModuleApplication$1;-><init>(Lio/github/cherwing/mixspacepp/ModuleApplication;)V

    invoke-static {v0}, Lio/github/libxposed/service/XposedServiceHelper;->registerListener(Lio/github/libxposed/service/XposedServiceHelper$OnServiceListener;)V

    .line 19
    return-void
.end method
