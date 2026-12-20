.class public final synthetic Lio/github/cherwing/mixspacepp/JavaPrepare$1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lio/github/cherwing/mixspacepp/JavaPrepare;"
    method = "lambda$security$1"
    proto = "(Ljava/lang/String;)Ljava/util/List;"
.end annotation


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lio/github/cherwing/mixspacepp/JavaPrepare;->lambda$security$1(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
