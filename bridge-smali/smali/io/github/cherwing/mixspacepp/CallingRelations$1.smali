.class public final synthetic Lio/github/cherwing/mixspacepp/CallingRelations$1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lio/github/cherwing/mixspacepp/CallingRelations;"
    method = "lambda$prune$1"
    proto = "(JLjava/lang/Long;)Z"
.end annotation


# instance fields
.field public final synthetic f$0:J


# direct methods
.method public synthetic constructor <init>(J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lio/github/cherwing/mixspacepp/CallingRelations$1;->f$0:J

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 2

    .line 0
    iget-wide v0, p0, Lio/github/cherwing/mixspacepp/CallingRelations$1;->f$0:J

    check-cast p1, Ljava/lang/Long;

    invoke-static {v0, v1, p1}, Lio/github/cherwing/mixspacepp/CallingRelations;->lambda$prune$1(JLjava/lang/Long;)Z

    move-result p1

    return p1
.end method
