.class public final synthetic Lio/github/cherwing/mixspacepp/JavaPrepare$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lio/github/cherwing/mixspacepp/JavaPrepare;"
    method = "lambda$security$0"
    proto = "(Ljava/lang/String;)Z"
.end annotation


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    .line 0
    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lio/github/cherwing/mixspacepp/JavaPrepare;->lambda$security$0(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
