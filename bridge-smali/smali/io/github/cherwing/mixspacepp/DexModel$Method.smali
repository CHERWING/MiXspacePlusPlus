.class final Lio/github/cherwing/mixspacepp/DexModel$Method;
.super Ljava/lang/Object;
.source "DexModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cherwing/mixspacepp/DexModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Method"
.end annotation


# instance fields
.field code:I

.field defined:Z

.field dex:Lio/github/cherwing/mixspacepp/DexModel$Dex;

.field flags:I

.field name:Ljava/lang/String;

.field owner:Ljava/lang/String;

.field proto:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method id()Ljava/lang/String;
    .locals 4

    .line 29
    iget-object v0, p0, Lio/github/cherwing/mixspacepp/DexModel$Method;->owner:Ljava/lang/String;

    iget-object v1, p0, Lio/github/cherwing/mixspacepp/DexModel$Method;->name:Ljava/lang/String;

    iget-object v2, p0, Lio/github/cherwing/mixspacepp/DexModel$Method;->proto:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "->"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
