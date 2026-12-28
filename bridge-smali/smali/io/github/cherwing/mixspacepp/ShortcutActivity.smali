.class public final Lio/github/cherwing/mixspacepp/ShortcutActivity;
.super Landroid/app/Activity;
.source "ShortcutActivity.java"


# static fields
.field static final COLORS:[[Ljava/lang/String;

.field static final CONTENTS:[[Ljava/lang/String;

.field static final KEY_BADGE_COLOR:Ljava/lang/String; = "badge_color"

.field static final KEY_BADGE_CONTENT:Ljava/lang/String; = "badge_content"

.field static final KEY_BADGE_ENABLED:Ljava/lang/String; = "badge_enabled"

.field static final KEY_BADGE_POS:Ljava/lang/String; = "badge_pos"

.field static final KEY_BADGE_SHAPE:Ljava/lang/String; = "badge_shape"

.field static final KEY_BADGE_STYLE:Ljava/lang/String; = "badge_style"

.field static final KEY_BADGE_TEXT:Ljava/lang/String; = "badge_text"

.field static final POSITIONS:[[Ljava/lang/String;

.field static final PREFS:Ljava/lang/String; = "mixspacepp"

.field static final SHAPES:[[Ljava/lang/String;

.field static final STYLE_BLUE:Ljava/lang/String; = "blue"

.field static final STYLE_ORANGE:Ljava/lang/String; = "orange"

.field static final STYLE_SYSTEM:Ljava/lang/String; = "system"


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 35
    const/4 v0, 0x5

    new-array v0, v0, [[Ljava/lang/String;

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "orange"

    aput-object v4, v2, v3

    const/4 v4, 0x1

    const-string v5, "\u6a59"

    aput-object v5, v2, v4

    const/4 v5, 0x2

    const-string v6, "#FF7A00"

    aput-object v6, v2, v5

    aput-object v2, v0, v3

    new-array v2, v1, [Ljava/lang/String;

    const-string v6, "blue"

    aput-object v6, v2, v3

    const-string v6, "\u84dd"

    aput-object v6, v2, v4

    const-string v6, "#3482FF"

    aput-object v6, v2, v5

    aput-object v2, v0, v4

    new-array v2, v1, [Ljava/lang/String;

    const-string v6, "green"

    aput-object v6, v2, v3

    const-string v6, "\u7eff"

    aput-object v6, v2, v4

    const-string v6, "#22B573"

    aput-object v6, v2, v5

    aput-object v2, v0, v5

    new-array v2, v1, [Ljava/lang/String;

    const-string v6, "red"

    aput-object v6, v2, v3

    const-string v6, "\u7ea2"

    aput-object v6, v2, v4

    const-string v6, "#E64545"

    aput-object v6, v2, v5

    aput-object v2, v0, v1

    new-array v2, v1, [Ljava/lang/String;

    const-string v6, "purple"

    aput-object v6, v2, v3

    const-string v6, "\u7d2b"

    aput-object v6, v2, v4

    const-string v6, "#8A5CF6"

    aput-object v6, v2, v5

    const/4 v6, 0x4

    aput-object v2, v0, v6

    sput-object v0, Lio/github/cherwing/mixspacepp/ShortcutActivity;->COLORS:[[Ljava/lang/String;

    .line 39
    new-array v0, v5, [[Ljava/lang/String;

    new-array v2, v5, [Ljava/lang/String;

    const-string v7, "circle"

    aput-object v7, v2, v3

    const-string v7, "\u5706"

    aput-object v7, v2, v4

    aput-object v2, v0, v3

    new-array v2, v5, [Ljava/lang/String;

    const-string v7, "square"

    aput-object v7, v2, v3

    const-string v7, "\u5706\u89d2\u65b9"

    aput-object v7, v2, v4

    aput-object v2, v0, v4

    sput-object v0, Lio/github/cherwing/mixspacepp/ShortcutActivity;->SHAPES:[[Ljava/lang/String;

    .line 40
    new-array v0, v6, [[Ljava/lang/String;

    new-array v2, v5, [Ljava/lang/String;

    const-string v6, "number"

    aput-object v6, v2, v3

    const-string v6, "\u5e8f\u53f7"

    aput-object v6, v2, v4

    aput-object v2, v0, v3

    new-array v2, v5, [Ljava/lang/String;

    const-string v6, "dual"

    aput-object v6, v2, v3

    const-string v6, "\u53cc\u5f00\u6807"

    aput-object v6, v2, v4

    aput-object v2, v0, v4

    new-array v2, v5, [Ljava/lang/String;

    const-string v6, "custom"

    aput-object v6, v2, v3

    const-string v6, "\u81ea\u5b9a\u4e49\u6587\u5b57"

    aput-object v6, v2, v4

    aput-object v2, v0, v5

    new-array v2, v5, [Ljava/lang/String;

    const-string v6, "template"

    aput-object v6, v2, v3

    const-string v6, "\u5e8f\u53f7+\u6587\u5b57"

    aput-object v6, v2, v4

    aput-object v2, v0, v1

    sput-object v0, Lio/github/cherwing/mixspacepp/ShortcutActivity;->CONTENTS:[[Ljava/lang/String;

    .line 43
    new-array v0, v1, [[Ljava/lang/String;

    new-array v1, v5, [Ljava/lang/String;

    const-string v2, "br"

    aput-object v2, v1, v3

    const-string v2, "\u53f3\u4e0b"

    aput-object v2, v1, v4

    aput-object v1, v0, v3

    new-array v1, v5, [Ljava/lang/String;

    const-string v2, "bl"

    aput-object v2, v1, v3

    const-string v2, "\u5de6\u4e0b"

    aput-object v2, v1, v4

    aput-object v1, v0, v4

    new-array v1, v5, [Ljava/lang/String;

    const-string v2, "tr"

    aput-object v2, v1, v3

    const-string v2, "\u53f3\u4e0a"

    aput-object v2, v1, v4

    aput-object v1, v0, v5

    sput-object v0, Lio/github/cherwing/mixspacepp/ShortcutActivity;->POSITIONS:[[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static badgeColor(Landroid/content/Context;)Ljava/lang/String;
    .locals 6

    .line 60
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "badge_color"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 61
    const-string v1, "orange"

    if-nez v0, :cond_1

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->badgeStyle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "blue"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 62
    :cond_1
    :goto_0
    sget-object p0, Lio/github/cherwing/mixspacepp/ShortcutActivity;->COLORS:[[Ljava/lang/String;

    array-length v2, p0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v2, :cond_3

    aget-object v5, p0, v4

    aget-object v5, v5, v3

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    return-object v0

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 63
    :cond_3
    return-object v1
.end method

.method static badgeColorValue(Landroid/content/Context;)I
    .locals 6

    .line 67
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->badgeColor(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 68
    sget-object v0, Lio/github/cherwing/mixspacepp/ShortcutActivity;->COLORS:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 69
    aget-object v5, v4, v2

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 p0, 0x2

    aget-object p0, v4, p0

    invoke-static {p0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 68
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 70
    :cond_1
    const p0, -0x8600

    return p0
.end method

.method static badgeContent(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .line 81
    const-string v0, "system"

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->badgeStyle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "dual"

    goto :goto_0

    :cond_0
    const-string v0, "number"

    .line 82
    :goto_0
    const-string v1, "badge_content"

    sget-object v2, Lio/github/cherwing/mixspacepp/ShortcutActivity;->CONTENTS:[[Ljava/lang/String;

    invoke-static {p0, v1, v2, v0}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->pick(Landroid/content/Context;Ljava/lang/String;[[Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static badgeEnabled(Landroid/content/Context;)Z
    .locals 2

    .line 51
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "badge_enabled"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static badgeLabel(Landroid/content/Context;I)Ljava/lang/String;
    .locals 4

    .line 91
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->badgeContent(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 92
    const-string v1, "dual"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string p0, "\u53cc"

    return-object p0

    .line 93
    :cond_0
    rsub-int p1, p1, 0x3e9

    .line 94
    const-string v1, "custom"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 95
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->badgeText(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 96
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p0

    const/4 p1, 0x2

    if-le p0, p1, :cond_1

    invoke-virtual {v1, v2, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    :cond_1
    return-object v1

    .line 98
    :cond_2
    const-string v1, "template"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 99
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->badgeText(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 100
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "m{n}"

    .line 101
    :cond_3
    const-string v0, "{n}"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 102
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v0, 0x4

    if-le p1, v0, :cond_4

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_4
    return-object p0

    .line 104
    :cond_5
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static badgePos(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .line 84
    sget-object v0, Lio/github/cherwing/mixspacepp/ShortcutActivity;->POSITIONS:[[Ljava/lang/String;

    const-string v1, "br"

    const-string v2, "badge_pos"

    invoke-static {p0, v2, v0, v1}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->pick(Landroid/content/Context;Ljava/lang/String;[[Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static badgeShape(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .line 79
    sget-object v0, Lio/github/cherwing/mixspacepp/ShortcutActivity;->SHAPES:[[Ljava/lang/String;

    const-string v1, "circle"

    const-string v2, "badge_shape"

    invoke-static {p0, v2, v0, v1}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->pick(Landroid/content/Context;Ljava/lang/String;[[Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static badgeStyle(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 55
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "badge_style"

    const-string v1, "orange"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 56
    const-string v0, "system"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "blue"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    move-object v1, p0

    :cond_1
    return-object v1
.end method

.method static badgeText(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 86
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "badge_text"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 87
    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    :goto_0
    return-object v1
.end method

.method static composeIcon(Landroid/content/Context;Landroid/graphics/drawable/Drawable;I)Landroid/graphics/Bitmap;
    .locals 15

    .line 109
    move-object/from16 v0, p1

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v2, 0xc0

    invoke-static {v2, v2, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 110
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 111
    const/4 v4, 0x0

    invoke-virtual {v0, v4, v4, v2, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 112
    invoke-virtual {v0, v3}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 113
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->badgeEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-object v1

    .line 114
    :cond_0
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->badgePos(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 115
    const-string v2, "bl"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/high16 v4, 0x42300000    # 44.0f

    const/high16 v5, 0x43140000    # 148.0f

    if-eqz v2, :cond_1

    const/high16 v2, 0x42300000    # 44.0f

    goto :goto_0

    :cond_1
    const/high16 v2, 0x43140000    # 148.0f

    .line 116
    :goto_0
    const-string v6, "tr"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    const/high16 v4, 0x43140000    # 148.0f

    .line 117
    :goto_1
    const-string v0, "square"

    invoke-static {p0}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->badgeShape(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 118
    new-instance v5, Landroid/graphics/Paint;

    const/4 v6, 0x1

    invoke-direct {v5, v6}, Landroid/graphics/Paint;-><init>(I)V

    .line 119
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->badgeColorValue(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 120
    const/high16 v7, 0x42280000    # 42.0f

    const/high16 v8, 0x41800000    # 16.0f

    const/high16 v9, 0x42200000    # 40.0f

    if-eqz v0, :cond_3

    new-instance v10, Landroid/graphics/RectF;

    sub-float v11, v2, v9

    sub-float v12, v4, v9

    add-float v13, v2, v9

    add-float v14, v4, v9

    invoke-direct {v10, v11, v12, v13, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v3, v10, v8, v8, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_2

    .line 121
    :cond_3
    invoke-virtual {v3, v2, v4, v7, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 122
    :goto_2
    const/4 v10, -0x1

    invoke-virtual {v5, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 123
    sget-object v10, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 124
    const/high16 v10, 0x40c00000    # 6.0f

    invoke-virtual {v5, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 125
    if-eqz v0, :cond_4

    new-instance v0, Landroid/graphics/RectF;

    sub-float v7, v2, v9

    sub-float v10, v4, v9

    add-float v11, v2, v9

    add-float/2addr v9, v4

    invoke-direct {v0, v7, v10, v11, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v3, v0, v8, v8, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_3

    .line 126
    :cond_4
    invoke-virtual {v3, v2, v4, v7, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 127
    :goto_3
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 128
    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 129
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 130
    move/from16 v0, p2

    invoke-static {p0, v0}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->badgeLabel(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p0

    .line 131
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v7, 0x2

    if-le v0, v7, :cond_5

    const/high16 v0, 0x41f00000    # 30.0f

    goto :goto_4

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, v6, :cond_6

    const/high16 v0, 0x42100000    # 36.0f

    goto :goto_4

    :cond_6
    const/high16 v0, 0x42400000    # 48.0f

    :goto_4
    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 132
    invoke-virtual {v5}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    .line 133
    iget v6, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v6, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v6, v0

    sub-float/2addr v4, v6

    invoke-virtual {v3, p0, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 134
    return-object v1
.end method

.method static synthetic lambda$onCreate$0(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 8

    .line 157
    const-string v0, "-c"

    const-string v1, "su"

    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    const/4 v3, 0x3

    new-array v4, v3, [Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    const/4 v6, 0x1

    aput-object v0, v4, v6

    const/4 v7, 0x2

    aput-object p0, v4, v7

    invoke-virtual {v2, v4}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v2

    .line 158
    invoke-virtual {v2}, Ljava/lang/Process;->waitFor()I

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "cmd "

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 159
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/data/adb/modules/mi_xspace_pp/bin/miapp start "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-array p2, v3, [Ljava/lang/String;

    aput-object v1, p2, v5

    aput-object v0, p2, v6

    aput-object p1, p2, v7

    invoke-virtual {p0, p2}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p0

    .line 161
    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 163
    :catch_0
    move-exception p0

    :cond_0
    :goto_0
    nop

    .line 164
    return-void
.end method

.method private static pick(Landroid/content/Context;Ljava/lang/String;[[Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 74
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0, p1, p3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 75
    array-length p1, p2

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_1

    aget-object v2, p2, v1

    aget-object v2, v2, v0

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 76
    :cond_1
    return-object p3
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 47
    const-string v0, "mixspacepp"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 138
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 139
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "pkg"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 140
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "slot"

    const/16 v2, 0x3e7

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 141
    if-eqz p1, :cond_2

    .line 145
    nop

    .line 147
    nop

    .line 148
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    .line 149
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 150
    invoke-virtual {v2}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 151
    :catch_0
    move-exception v2

    :cond_0
    :goto_0
    nop

    .line 152
    if-eqz v1, :cond_1

    .line 153
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cmd activity start --user "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " -n "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 154
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/data/adb/modules/mi_xspace_pp/bin/miapp start "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 155
    :goto_1
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lio/github/cherwing/mixspacepp/ShortcutActivity$$ExternalSyntheticLambda0;

    invoke-direct {v3, v1, p1, v0}, Lio/github/cherwing/mixspacepp/ShortcutActivity$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 164
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 166
    :cond_2
    invoke-virtual {p0}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->finish()V

    .line 167
    const/4 p1, 0x0

    invoke-virtual {p0, p1, p1}, Lio/github/cherwing/mixspacepp/ShortcutActivity;->overridePendingTransition(II)V

    .line 168
    return-void
.end method
