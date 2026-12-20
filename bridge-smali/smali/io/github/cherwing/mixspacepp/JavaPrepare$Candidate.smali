.class final Lio/github/cherwing/mixspacepp/JavaPrepare$Candidate;
.super Ljava/lang/Object;
.source "JavaPrepare.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cherwing/mixspacepp/JavaPrepare;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Candidate"
.end annotation


# instance fields
.field method:Lio/github/cherwing/mixspacepp/DexModel$Method;

.field shape:Lio/github/cherwing/mixspacepp/DexModel$Shape;


# direct methods
.method constructor <init>(Lio/github/cherwing/mixspacepp/DexModel$Method;Lio/github/cherwing/mixspacepp/DexModel$Shape;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cherwing/mixspacepp/JavaPrepare$Candidate;->method:Lio/github/cherwing/mixspacepp/DexModel$Method;

    iput-object p2, p0, Lio/github/cherwing/mixspacepp/JavaPrepare$Candidate;->shape:Lio/github/cherwing/mixspacepp/DexModel$Shape;

    return-void
.end method
