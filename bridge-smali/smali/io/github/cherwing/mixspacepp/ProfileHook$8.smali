.class Lio/github/cherwing/mixspacepp/ProfileHook$8;
.super Lio/github/cherwing/mixspacepp/HookCallback;
.source "ProfileHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/ProfileHook;->handleLoadPackage(Lio/github/cherwing/mixspacepp/PackageContext;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/cherwing/mixspacepp/ProfileHook;


# direct methods
.method constructor <init>(Lio/github/cherwing/mixspacepp/ProfileHook;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 186
    iput-object p1, p0, Lio/github/cherwing/mixspacepp/ProfileHook$8;->this$0:Lio/github/cherwing/mixspacepp/ProfileHook;

    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/HookCallback;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 188
    invoke-static {p1}, Lio/github/cherwing/mixspacepp/ProfileRouting;->resolve(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V

    .line 189
    return-void
.end method
