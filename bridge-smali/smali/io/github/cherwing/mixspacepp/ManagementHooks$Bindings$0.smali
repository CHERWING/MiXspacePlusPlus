.class public final synthetic Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/github/cherwing/mixspacepp/BindingCache$Validator;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;"
    method = "lambda$new$0"
    proto = "(Ljava/lang/ClassLoader;Ljava/util/Properties;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;

.field public final synthetic f$1:Ljava/lang/ClassLoader;


# direct methods
.method public synthetic constructor <init>(Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;Ljava/lang/ClassLoader;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings$0;->f$0:Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;

    iput-object p2, p0, Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings$0;->f$1:Ljava/lang/ClassLoader;

    return-void
.end method


# virtual methods
.method public final check(Ljava/util/Properties;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings$0;->f$0:Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings$0;->f$1:Ljava/lang/ClassLoader;

    invoke-static {v0, v1, p1}, Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;->$r8$lambda$-_NgF67oghRnsvxOfSHcRTBM5qw(Lio/github/cherwing/mixspacepp/ManagementHooks$Bindings;Ljava/lang/ClassLoader;Ljava/util/Properties;)V

    return-void
.end method
