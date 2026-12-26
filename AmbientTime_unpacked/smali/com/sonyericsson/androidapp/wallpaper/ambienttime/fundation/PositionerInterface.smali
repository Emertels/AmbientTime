.class public abstract Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;
.super Ljava/lang/Object;
.source "PositionerInterface.java"


# static fields
.field protected static final INITIAL_ORIENTATION:I = -0x1


# instance fields
.field protected mColorData:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected mHeight:I

.field protected mNowOrientation:I

.field protected mWidth:I


# direct methods
.method public constructor <init>()V
    .locals 4

    .prologue
    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    const/4 v2, -0x1

    iput v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;->mNowOrientation:I

    .line 38
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;->mColorData:Ljava/util/ArrayList;

    .line 40
    sget-object v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/StaticField;->OBJECT_DEFAULT_COLORS:[I

    array-length v1, v2

    .line 41
    .local v1, "size":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v1, :cond_0

    .line 44
    return-void

    .line 42
    :cond_0
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;->mColorData:Ljava/util/ArrayList;

    sget-object v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/StaticField;->OBJECT_DEFAULT_COLORS:[I

    aget v3, v3, v0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 41
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method public abstract calcAttribute(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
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

.method public abstract calcPosition(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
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

.method public changeOrientation(I)V
    .locals 0
    .param p1, "orientation"    # I

    .prologue
    .line 65
    iput p1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;->mNowOrientation:I

    .line 66
    return-void
.end method

.method public abstract destroy()V
.end method

.method public pause()V
    .locals 0

    .prologue
    .line 129
    return-void
.end method

.method public resume()V
    .locals 0

    .prologue
    .line 123
    return-void
.end method

.method public setBaseColorData(Ljava/util/ArrayList;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 52
    .local p1, "colordata":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;->mColorData:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 54
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 55
    .local v1, "size":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v1, :cond_0

    .line 58
    return-void

    .line 56
    :cond_0
    iget-object v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;->mColorData:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 55
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public abstract setRound(IILcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray",
            "<",
            "Ljava/lang/Integer;",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract touchEvent(Landroid/view/MotionEvent;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/MotionEvent;",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray",
            "<",
            "Ljava/lang/Integer;",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;",
            ">;",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation
.end method
