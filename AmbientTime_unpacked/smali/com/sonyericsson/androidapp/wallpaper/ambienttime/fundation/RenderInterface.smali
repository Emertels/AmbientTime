.class public abstract Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;
.super Ljava/lang/Object;
.source "RenderInterface.java"


# static fields
.field protected static final ALPHA_EMPTY:I = 0x0

.field protected static final ALPHA_FULL:I = 0xff

.field protected static final ALPHA_HALF:I = 0x80

.field protected static final ALPHA_LOW:I = 0x1e

.field protected static final BATTERY_LEVEL_EMPTY:I = 0x5

.field protected static final BATTERY_LEVEL_FULL:I = 0x64

.field protected static final BATTERY_LEVEL_HALF:I = 0x32

.field protected static final BATTERY_LEVEL_LOW:I = 0x1e

.field public static final DEFAULT_BUFFER_SIZE:I = 0x1

.field public static final FADE_IN:I = 0x0

.field public static final FADE_OUT:I = 0x1

.field protected static final INITIAL_ORIENTATION:I = -0x1


# instance fields
.field protected mFade:I

.field protected mHeight:I

.field protected mNowOrientation:I

.field protected mRenderAlpha:I

.field protected mWidth:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    const/4 v0, -0x1

    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;->mNowOrientation:I

    .line 51
    return-void
.end method


# virtual methods
.method public changeOrientation(I)V
    .locals 0
    .param p1, "orientation"    # I

    .prologue
    .line 71
    iput p1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;->mNowOrientation:I

    .line 72
    return-void
.end method

.method public destroy()V
    .locals 0

    .prologue
    .line 78
    return-void
.end method

.method public abstract draw(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/microedition/khronos/opengles/GL10;",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray",
            "<",
            "Ljava/lang/Integer;",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;",
            ">;",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation
.end method

.method protected getRenderAlpha(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)I
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Object;",
            ">;)I"
        }
    .end annotation

    .prologue
    .local p1, "attributes":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Ljava/lang/Object;>;"
    const/16 v4, 0x80

    const/16 v3, 0x1e

    .line 109
    .line 110
    const/high16 v1, 0x10000

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x64

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 109
    invoke-virtual {p1, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 111
    .local v0, "level":I
    const/16 v1, 0x32

    if-le v0, v1, :cond_0

    .line 112
    const/16 v1, 0xff

    iput v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;->mRenderAlpha:I

    .line 121
    :goto_0
    return v4

    .line 113
    :cond_0
    if-le v0, v3, :cond_1

    .line 114
    iput v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;->mRenderAlpha:I

    goto :goto_0

    .line 115
    :cond_1
    const/4 v1, 0x5

    if-le v0, v1, :cond_2

    .line 116
    iput v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;->mRenderAlpha:I

    goto :goto_0

    .line 118
    :cond_2
    const/4 v1, 0x0

    iput v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;->mRenderAlpha:I

    goto :goto_0
.end method

.method public pause()V
    .locals 0

    .prologue
    .line 90
    return-void
.end method

.method public resume()V
    .locals 0

    .prologue
    .line 84
    return-void
.end method

.method public setFade(I)V
    .locals 0
    .param p1, "fade"    # I

    .prologue
    .line 98
    iput p1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;->mFade:I

    .line 99
    return-void
.end method

.method public setRound(II)V
    .locals 1
    .param p1, "width"    # I
    .param p2, "height"    # I

    .prologue
    .line 59
    iget v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;->mWidth:I

    if-ne p1, v0, :cond_0

    iget v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;->mHeight:I

    if-ne p2, v0, :cond_0

    .line 64
    :goto_0
    return-void

    .line 62
    :cond_0
    iput p1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;->mWidth:I

    .line 63
    iput p2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;->mHeight:I

    goto :goto_0
.end method
