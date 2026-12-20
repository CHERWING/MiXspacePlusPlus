.class final Lio/github/cherwing/mixspacepp/CloneSlots;
.super Ljava/lang/Object;
.source "CloneSlots.java"


# static fields
.field static final EIGHTH:I = 0x3e0

.field static final FIFTH:I = 0x3e3

.field static final FOURTH:I = 0x3e4

.field static final MAX_CLONES:I = 0x9

.field static final NINTH:I = 0x3df

.field static final SECOND:I = 0x3e6

.field static final SEVENTH:I = 0x3e1

.field static final SIXTH:I = 0x3e2

.field static final STOCK:I = 0x3e7

.field static final THIRD:I = 0x3e5

.field static final USERS:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 6
    const/16 v0, 0x9

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lio/github/cherwing/mixspacepp/CloneSlots;->USERS:[I

    return-void

    :array_0
    .array-data 4
        0x3e7
        0x3e6
        0x3e5
        0x3e4
        0x3e3
        0x3e2
        0x3e1
        0x3e0
        0x3df
    .end array-data
.end method

.method constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static allowed(I)Z
    .locals 5

    .line 9
    sget-object v0, Lio/github/cherwing/mixspacepp/CloneSlots;->USERS:[I

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget v4, v0, v3

    if-ne v4, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method static contains([II)Z
    .locals 4

    .line 7
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget v3, p0, v2

    if-ne v3, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method static count([I)I
    .locals 4

    .line 8
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_1

    aget v3, p0, v1

    if-eqz v3, :cond_0

    add-int/lit8 v2, v2, 0x1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method static description(I)Ljava/lang/String;
    .locals 2

    .line 29
    if-nez p0, :cond_0

    const-string p0, "\u4e3b\u5e94\u7528"

    goto :goto_0

    :cond_0
    const/16 v0, 0x3e7

    if-ne p0, v0, :cond_1

    const-string p0, "\u7cfb\u7edf\u5206\u8eab"

    goto :goto_0

    :cond_1
    rsub-int p0, p0, 0x3e9

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5206\u8eab "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method static display(Landroid/os/Bundle;Ljava/lang/CharSequence;I)Ljava/lang/String;
    .locals 1

    .line 25
    nop

    .line 26
    if-eqz p0, :cond_0

    :try_start_0
    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 27
    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {p1, p2}, Lio/github/cherwing/mixspacepp/CloneSlots;->label(Ljava/lang/CharSequence;I)Ljava/lang/String;

    move-result-object p0

    :goto_1
    return-object p0
.end method

.method static label(Ljava/lang/CharSequence;I)Ljava/lang/String;
    .locals 1

    .line 21
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    rsub-int p1, p1, 0x3e9

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static next([I)I
    .locals 5

    .line 11
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/CloneSlots;->count([I)I

    move-result v0

    const/16 v1, 0x9

    if-ge v0, v1, :cond_2

    .line 12
    sget-object v0, Lio/github/cherwing/mixspacepp/CloneSlots;->USERS:[I

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget v3, v0, v2

    invoke-static {p0, v3}, Lio/github/cherwing/mixspacepp/CloneSlots;->contains([II)Z

    move-result v4

    if-nez v4, :cond_0

    return v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 13
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "\u6ca1\u6709\u53ef\u7528\u7684\u5206\u8eab\u4f4d\u7f6e\u3002"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 11
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "\u6bcf\u4e2a\u5e94\u7528\u6700\u591a 9 \u4e2a\u5206\u8eab\uff0c\u8fde\u540c\u4e3b\u5e94\u7528\u5171 10 \u4efd\uff1b\u8bf7\u5148\u5220\u9664\u4e0d\u9700\u8981\u7684\u5206\u8eab\u3002"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static requireCreate([II)V
    .locals 3

    .line 16
    invoke-static {p1}, Lio/github/cherwing/mixspacepp/CloneSlots;->allowed(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 17
    invoke-static {p0, p1}, Lio/github/cherwing/mixspacepp/CloneSlots;->contains([II)Z

    move-result v0

    if-nez v0, :cond_1

    .line 18
    invoke-static {p0}, Lio/github/cherwing/mixspacepp/CloneSlots;->next([I)I

    move-result p0

    .line 19
    if-ne p1, p0, :cond_0

    .line 20
    return-void

    .line 19
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    rsub-int v0, p0, 0x3e9

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8bf7\u5148\u521b\u5efa\u5e94\u7528"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff08\u7a7a\u95f4 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\uff09\u3002"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 17
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u8fd9\u4e2a\u5206\u8eab\u5df2\u7ecf\u5b58\u5728\u3002"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 16
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u53ea\u80fd\u521b\u5efa\u7cfb\u7edf 999 \u548c\u6a21\u5757 998\u3001997\u3001996\u3001995\u3001994\u3001993\u3001992\u3001991 \u4e5d\u4e2a\u5206\u8eab\u3002"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
