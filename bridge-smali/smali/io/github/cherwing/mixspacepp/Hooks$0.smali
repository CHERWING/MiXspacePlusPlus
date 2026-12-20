.class public final synthetic Lio/github/cherwing/mixspacepp/Hooks$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/github/libxposed/api/XposedInterface$Hooker;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lio/github/cherwing/mixspacepp/Hooks;"
    method = "lambda$hookMethod$0"
    proto = "(Lio/github/cherwing/mixspacepp/HookCallback;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;"
.end annotation


# instance fields
.field public final synthetic f$0:Lio/github/cherwing/mixspacepp/HookCallback;


# direct methods
.method public synthetic constructor <init>(Lio/github/cherwing/mixspacepp/HookCallback;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cherwing/mixspacepp/Hooks$0;->f$0:Lio/github/cherwing/mixspacepp/HookCallback;

    return-void
.end method


# virtual methods
.method public final intercept(Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/Hooks$0;->f$0:Lio/github/cherwing/mixspacepp/HookCallback;

    invoke-static {v0, p1}, Lio/github/cherwing/mixspacepp/Hooks;->lambda$hookMethod$0(Lio/github/cherwing/mixspacepp/HookCallback;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
