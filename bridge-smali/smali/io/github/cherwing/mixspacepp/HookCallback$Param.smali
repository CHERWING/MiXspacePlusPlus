.class final Lio/github/cherwing/mixspacepp/HookCallback$Param;
.super Ljava/lang/Object;
.source "HookCallback.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cherwing/mixspacepp/HookCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Param"
.end annotation


# instance fields
.field args:[Ljava/lang/Object;

.field private final extras:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field method:Ljava/lang/reflect/Executable;

.field private result:Ljava/lang/Object;

.field skip:Z

.field thisObject:Ljava/lang/Object;

.field private throwable:Ljava/lang/Throwable;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->extras:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method getObjectExtra(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 26
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->extras:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method getResult()Ljava/lang/Object;
    .locals 1

    .line 20
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->result:Ljava/lang/Object;

    return-object v0
.end method

.method getThrowable()Ljava/lang/Throwable;
    .locals 1

    .line 21
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->throwable:Ljava/lang/Throwable;

    return-object v0
.end method

.method hasThrowable()Z
    .locals 1

    .line 22
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->throwable:Ljava/lang/Throwable;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method restore(Ljava/lang/Object;Ljava/lang/Throwable;Z)V
    .locals 0

    .line 27
    iput-object p1, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->result:Ljava/lang/Object;

    iput-object p2, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->throwable:Ljava/lang/Throwable;

    iput-boolean p3, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->skip:Z

    return-void
.end method

.method setObjectExtra(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .line 25
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->extras:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method setResult(Ljava/lang/Object;)V
    .locals 0

    .line 23
    iput-object p1, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->result:Ljava/lang/Object;

    const/4 p1, 0x0

    iput-object p1, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->throwable:Ljava/lang/Throwable;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->skip:Z

    return-void
.end method

.method setThrowable(Ljava/lang/Throwable;)V
    .locals 0

    .line 24
    iput-object p1, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->throwable:Ljava/lang/Throwable;

    const/4 p1, 0x0

    iput-object p1, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->result:Ljava/lang/Object;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lio/github/cherwing/mixspacepp/HookCallback$Param;->skip:Z

    return-void
.end method
