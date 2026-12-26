.class public Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;
.super Ljava/lang/Object;
.source "Point.java"


# instance fields
.field public mX:I

.field public mY:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mX:I

    .line 30
    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mY:I

    .line 36
    return-void
.end method

.method public constructor <init>(II)V
    .locals 1
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    const/4 v0, 0x0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mX:I

    .line 30
    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mY:I

    .line 44
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->setXY(II)V

    .line 45
    return-void
.end method


# virtual methods
.method public equals(II)Z
    .locals 1
    .param p1, "ax"    # I
    .param p2, "ay"    # I

    .prologue
    .line 80
    iget v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mX:I

    if-ne p1, v0, :cond_0

    iget v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mY:I

    if-ne p2, v0, :cond_0

    .line 81
    const/4 v0, 0x1

    .line 83
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2
    .param p1, "p"    # Ljava/lang/Object;

    .prologue
    .line 65
    instance-of v0, p1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    if-eqz v0, :cond_0

    move-object v0, p1

    .line 66
    check-cast v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    iget v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mX:I

    check-cast p1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    .end local p1    # "p":Ljava/lang/Object;
    iget v1, p1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mY:I

    invoke-virtual {p0, v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->equals(II)Z

    move-result v0

    .line 68
    :goto_0
    return v0

    .restart local p1    # "p":Ljava/lang/Object;
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public hashCode()I
    .locals 1

    .prologue
    .line 91
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public setXY(II)V
    .locals 0
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 53
    iput p1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mX:I

    .line 54
    iput p2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mY:I

    .line 55
    return-void
.end method
