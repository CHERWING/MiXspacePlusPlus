.class Lio/github/cherwing/mixspacepp/ModuleApplication$1;
.super Ljava/lang/Object;
.source "ModuleApplication.java"

# interfaces
.implements Lio/github/libxposed/service/XposedServiceHelper$OnServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/ModuleApplication;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/cherwing/mixspacepp/ModuleApplication;


# direct methods
.method constructor <init>(Lio/github/cherwing/mixspacepp/ModuleApplication;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 15
    iput-object p1, p0, Lio/github/cherwing/mixspacepp/ModuleApplication$1;->this$0:Lio/github/cherwing/mixspacepp/ModuleApplication;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceBind(Lio/github/libxposed/service/XposedService;)V
    .locals 1

    .line 16
    sget-object v0, Lio/github/cherwing/mixspacepp/ModuleApplication;->services:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-static {}, Lio/github/cherwing/mixspacepp/ModuleApplication;->statusChanged()V

    return-void
.end method

.method public onServiceDied(Lio/github/libxposed/service/XposedService;)V
    .locals 1

    .line 17
    sget-object v0, Lio/github/cherwing/mixspacepp/ModuleApplication;->services:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-static {}, Lio/github/cherwing/mixspacepp/ModuleApplication;->statusChanged()V

    return-void
.end method
