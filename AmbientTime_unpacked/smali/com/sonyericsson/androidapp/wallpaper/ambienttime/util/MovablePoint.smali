.class public Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;
.super Ljava/lang/Object;
.source "MovablePoint.java"


# static fields
.field public static final DEFAULT_TIME_TO_TARGET:I = 0xf0


# instance fields
.field protected mBeforPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

.field protected mCurrentPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

.field protected mStartPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

.field protected mTargetPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

.field protected mTimeFromStart:I

.field protected mTimeToTarget:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mBeforPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    .line 33
    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mCurrentPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    .line 35
    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mStartPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    .line 37
    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mTargetPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    .line 39
    iput v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mTimeToTarget:I

    .line 41
    iput v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mTimeFromStart:I

    .line 47
    new-instance v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    invoke-direct {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;-><init>()V

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mBeforPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    .line 48
    new-instance v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    invoke-direct {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;-><init>()V

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mCurrentPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    .line 49
    new-instance v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    invoke-direct {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;-><init>()V

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mStartPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    .line 50
    new-instance v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    invoke-direct {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;-><init>()V

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mTargetPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    .line 51
    const/16 v0, 0xf0

    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mTimeToTarget:I

    .line 52
    return-void
.end method


# virtual methods
.method protected calcCurrentFrom(II)I
    .locals 8
    .param p1, "start"    # I
    .param p2, "target"    # I

    .prologue
    .line 176
    int-to-double v0, p1

    sub-int v2, p2, p1

    int-to-double v2, v2

    .line 178
    iget v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mTimeFromStart:I

    mul-int/lit8 v4, v4, 0x5a

    int-to-double v4, v4

    iget v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mTimeToTarget:I

    int-to-double v6, v6

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    .line 177
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    mul-double/2addr v2, v4

    .line 176
    add-double/2addr v0, v2

    double-to-int v0, v0

    return v0
.end method

.method public finishMoving()V
    .locals 3

    .prologue
    .line 130
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mCurrentPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mTargetPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    iget v1, v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mX:I

    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mTargetPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    iget v2, v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mY:I

    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->setXY(II)V

    .line 131
    return-void
.end method

.method public getBeforPoint()Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;
    .locals 1

    .prologue
    .line 101
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mBeforPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    return-object v0
.end method

.method public getCurrentPoint()Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;
    .locals 1

    .prologue
    .line 68
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mCurrentPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    return-object v0
.end method

.method public getRestTime()I
    .locals 2

    .prologue
    .line 186
    iget v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mTimeToTarget:I

    iget v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mTimeFromStart:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public getStartPoint()Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;
    .locals 1

    .prologue
    .line 93
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mStartPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    return-object v0
.end method

.method public getTargetPoint()Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;
    .locals 1

    .prologue
    .line 85
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mTargetPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    return-object v0
.end method

.method public getTimeTtoTarget()I
    .locals 1

    .prologue
    .line 194
    iget v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mTimeToTarget:I

    return v0
.end method

.method public isMoving()Z
    .locals 2

    .prologue
    .line 202
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mCurrentPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    iget v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mX:I

    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mTargetPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    iget v1, v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mX:I

    if-ne v0, v1, :cond_0

    .line 203
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mCurrentPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    iget v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mY:I

    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mTargetPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    iget v1, v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mY:I

    if-ne v0, v1, :cond_0

    .line 204
    const/4 v0, 0x0

    .line 207
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public prepareMoving()V
    .locals 3

    .prologue
    .line 118
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mStartPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mCurrentPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    iget v1, v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mX:I

    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mCurrentPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    iget v2, v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mY:I

    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->setXY(II)V

    .line 120
    const/4 v0, 0x0

    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mTimeFromStart:I

    .line 123
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mBeforPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mCurrentPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    iget v1, v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mX:I

    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mCurrentPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    iget v2, v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mY:I

    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->setXY(II)V

    .line 124
    return-void
.end method

.method public reachesTarget()Z
    .locals 2

    .prologue
    .line 138
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mCurrentPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mTargetPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    invoke-virtual {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 139
    const/4 v0, 0x1

    .line 141
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setCurrentPoint(II)V
    .locals 1
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 60
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mCurrentPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    invoke-virtual {v0, p1, p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->setXY(II)V

    .line 61
    return-void
.end method

.method public setTargetPoint(II)V
    .locals 1
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 77
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mTargetPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    invoke-virtual {v0, p1, p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->setXY(II)V

    .line 78
    return-void
.end method

.method public setTimeToTarget(I)V
    .locals 0
    .param p1, "t"    # I

    .prologue
    .line 110
    iput p1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mTimeToTarget:I

    .line 111
    return-void
.end method

.method public updatePointBy(I)V
    .locals 5
    .param p1, "dt"    # I

    .prologue
    .line 151
    iget v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mTimeFromStart:I

    add-int/2addr v2, p1

    iput v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mTimeFromStart:I

    .line 154
    iget v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mTimeFromStart:I

    iget v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mTimeToTarget:I

    if-lt v2, v3, :cond_0

    .line 156
    invoke-virtual {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->finishMoving()V

    .line 167
    :goto_0
    return-void

    .line 162
    :cond_0
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mStartPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    iget v2, v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mX:I

    iget-object v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mTargetPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    iget v3, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mX:I

    invoke-virtual {p0, v2, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->calcCurrentFrom(II)I

    move-result v0

    .line 163
    .local v0, "currentX":I
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mStartPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    iget v2, v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mY:I

    iget-object v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mTargetPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    iget v3, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mY:I

    invoke-virtual {p0, v2, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->calcCurrentFrom(II)I

    move-result v1

    .line 165
    .local v1, "currentY":I
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mBeforPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    iget-object v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mCurrentPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    iget v3, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mX:I

    iget-object v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mCurrentPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    iget v4, v4, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mY:I

    invoke-virtual {v2, v3, v4}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->setXY(II)V

    .line 166
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->mCurrentPoint:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    invoke-virtual {v2, v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->setXY(II)V

    goto :goto_0
.end method
