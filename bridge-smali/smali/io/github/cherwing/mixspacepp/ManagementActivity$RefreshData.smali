.class final Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;
.super Ljava/lang/Object;
.source "ManagementActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cherwing/mixspacepp/ManagementActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "RefreshData"
.end annotation


# instance fields
.field final slotApps:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field final spaces:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field status:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 200
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 201
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->slotApps:Ljava/util/Map;

    .line 202
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->spaces:Ljava/util/Set;

    .line 203
    const-string v0, ""

    iput-object v0, p0, Lio/github/cherwing/mixspacepp/ManagementActivity$RefreshData;->status:Ljava/lang/String;

    return-void
.end method
