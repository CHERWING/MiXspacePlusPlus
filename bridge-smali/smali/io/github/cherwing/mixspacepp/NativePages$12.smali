.class public final synthetic Lio/github/cherwing/mixspacepp/NativePages$12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lio/github/cherwing/mixspacepp/NativePages;"
    method = "lambda$listener$0"
    proto = "(Lio/github/cherwing/mixspacepp/NativePages$Change;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;"
.end annotation


# instance fields
.field public final synthetic f$0:Lio/github/cherwing/mixspacepp/NativePages$Change;

.field public final synthetic f$1:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lio/github/cherwing/mixspacepp/NativePages$Change;Ljava/lang/Object;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cherwing/mixspacepp/NativePages$12;->f$0:Lio/github/cherwing/mixspacepp/NativePages$Change;

    iput-object p2, p0, Lio/github/cherwing/mixspacepp/NativePages$12;->f$1:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/NativePages$12;->f$0:Lio/github/cherwing/mixspacepp/NativePages$Change;

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/NativePages$12;->f$1:Ljava/lang/Object;

    invoke-static {v0, v1, p1, p2, p3}, Lio/github/cherwing/mixspacepp/NativePages;->lambda$listener$0(Lio/github/cherwing/mixspacepp/NativePages$Change;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
