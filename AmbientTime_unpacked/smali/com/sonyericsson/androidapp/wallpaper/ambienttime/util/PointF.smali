.class public Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;
.super Ljava/lang/Object;
.source "PointF.java"


# instance fields
.field public mX:F

.field public mY:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    .line 30
    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mY:F

    .line 36
    return-void
.end method

.method public constructor <init>(FF)V
    .locals 1
    .param p1, "x"    # F
    .param p2, "y"    # F

    .prologue
    const/4 v0, 0x0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    .line 30
    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mY:F

    .line 44
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->setXY(FF)V

    .line 45
    return-void
.end method


# virtual methods
.method public equals(FF)Z
    .locals 1
    .param p1, "ax"    # F
    .param p2, "ay"    # F

    .prologue
    .line 80
    iget v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    cmpl-float v0, p1, v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mY:F

    cmpl-float v0, p2, v0

    if-nez v0, :cond_0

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
    instance-of v0, p1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    if-eqz v0, :cond_0

    move-object v0, p1

    .line 66
    check-cast v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    check-cast p1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    .end local p1    # "p":Ljava/lang/Object;
    iget v1, p1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mY:F

    invoke-virtual {p0, v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->equals(FF)Z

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

.method public setXY(FF)V
    .locals 0
    .param p1, "x"    # F
    .param p2, "y"    # F

    .prologue
    .line 53
    iput p1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    .line 54
    iput p2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mY:F

    .line 55
    return-void
.end method
