.class Lio/github/cherwing/mixspacepp/Os3SecurityUi$3;
.super Lio/github/cherwing/mixspacepp/HookCallback;
.source "Os3SecurityUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cherwing/mixspacepp/Os3SecurityUi;->installList(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 72
    invoke-direct {p0}, Lio/github/cherwing/mixspacepp/HookCallback;-><init>()V

    return-void
.end method

.method static synthetic lambda$afterHookedMethod$0(Landroid/content/Context;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 85
    const/4 p2, -0x1

    invoke-static {p0, p1, p2}, Lio/github/cherwing/mixspacepp/NativePages;->open(Landroid/content/Context;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lio/github/cherwing/mixspacepp/HookCallback$Param;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 74
    invoke-virtual {p1}, Lio/github/cherwing/mixspacepp/HookCallback$Param;->hasThrowable()Z

    move-result v0

    if-nez v0, :cond_9

    iget-object v0, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    array-length v0, v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_9

    iget-object v0, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    instance-of v0, v0, Ljava/lang/Integer;

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 75
    :cond_0
    iget-object v0, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->thisObject:Ljava/lang/Object;

    const-string v2, "m"

    invoke-static {v0, v2}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 76
    iget-object v2, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    aget-object v1, v2, v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 77
    if-ltz v1, :cond_8

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-lt v1, v2, :cond_1

    goto/16 :goto_1

    .line 78
    :cond_1
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 79
    const-string v1, "b"

    invoke-static {v0, v1}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 80
    if-eqz v1, :cond_7

    sget-object v2, Lio/github/cherwing/mixspacepp/Registry;->PACKAGE:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    if-nez v2, :cond_2

    goto/16 :goto_0

    .line 81
    :cond_2
    iget-object p1, p1, Lio/github/cherwing/mixspacepp/HookCallback$Param;->args:[Ljava/lang/Object;

    const/4 v2, 0x0

    aget-object p1, p1, v2

    const-string v3, "a"

    invoke-static {p1, v3}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    .line 82
    if-nez p1, :cond_3

    return-void

    .line 83
    :cond_3
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    .line 84
    invoke-static {v0, v3}, Lio/github/cherwing/mixspacepp/HookReflect;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    .line 85
    new-instance v3, Lio/github/cherwing/mixspacepp/Os3SecurityUi$3$$ExternalSyntheticLambda0;

    invoke-direct {v3, v4, v1}, Lio/github/cherwing/mixspacepp/Os3SecurityUi$3$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 86
    const-string v1, "title"

    invoke-static {v4, v1}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->-$$Nest$smresId(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 87
    if-eqz v1, :cond_4

    .line 88
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 89
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\uff0c\u70b9\u51fb\u7ba1\u7406\u5206\u8eab"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 91
    :cond_4
    const-string v0, "sliding_button"

    invoke-static {v4, v0}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->-$$Nest$smresId(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 92
    if-eqz v0, :cond_5

    .line 93
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setClickable(Z)V

    .line 95
    :cond_5
    const-string v0, "enable"

    invoke-static {v4, v0}, Lio/github/cherwing/mixspacepp/Os3SecurityUi;->-$$Nest$smresId(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 96
    if-eqz p1, :cond_6

    const-string v0, "\u7ba1\u7406\u5206\u8eab"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 97
    :cond_6
    return-void

    .line 80
    :cond_7
    :goto_0
    return-void

    .line 77
    :cond_8
    :goto_1
    return-void

    .line 74
    :cond_9
    :goto_2
    return-void
.end method
