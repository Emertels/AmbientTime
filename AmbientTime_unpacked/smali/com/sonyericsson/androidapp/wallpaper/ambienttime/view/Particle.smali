.class public Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;
.super Ljava/lang/Object;
.source "Particle.java"


# instance fields
.field final mAliveFrame:I

.field mAlpha:F

.field mBlue:F

.field mDestHeight:F

.field mDestWidth:F

.field mDestX:F

.field mDestY:F

.field mFrameCount:I

.field mGreen:F

.field mRed:F


# direct methods
.method constructor <init>(I)V
    .locals 1
    .param p1, "aliveframe"    # I

    .prologue
    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    const/4 v0, 0x0

    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;->mFrameCount:I

    .line 37
    iput p1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;->mAliveFrame:I

    .line 38
    return-void
.end method


# virtual methods
.method countUP()V
    .locals 1

    .prologue
    .line 44
    iget v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;->mFrameCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;->mFrameCount:I

    .line 45
    return-void
.end method

.method isAlive()Z
    .locals 2

    .prologue
    .line 52
    iget v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;->mAliveFrame:I

    iget v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;->mFrameCount:I

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
