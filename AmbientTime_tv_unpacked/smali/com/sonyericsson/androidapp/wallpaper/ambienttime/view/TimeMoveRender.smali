.class public Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;
.super Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;
.source "TimeMoveRender.java"


# static fields
.field private static final DRAW_BASE_ALPHA_SHADOW:I = 0xa

.field private static final DRAW_BASE_FPS:I = 0x14

.field private static final DRAW_FRAME_BASE:I = 0x3c

.field private static final DRAW_FRAME_BASE_EXT:I = 0x32

.field public static final DRAW_LAYER_ALL:I = 0x0

.field public static final DRAW_LAYER_BACK:I = 0x2

.field public static final DRAW_LAYER_FRONT:I = 0x1

.field private static final DRAW_MAX_ALPHA_SHADOW:I = 0x80

.field public static final SHADOW_COLOR_A:I = 0xfa


# instance fields
.field private mBeforDrawTime:J

.field private mPM:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;

.field private mPowerHeight:I

.field private mPowerWidth:I

.field private mShadowDstRect:Landroid/graphics/RectF;

.field private mShadowSrcRect:Landroid/graphics/Rect;

.field private mWorkDstRect:Landroid/graphics/RectF;

.field private mWorkSrcRect:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 61
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;-><init>()V

    .line 63
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mWorkSrcRect:Landroid/graphics/Rect;

    .line 64
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mWorkDstRect:Landroid/graphics/RectF;

    .line 65
    return-void
.end method

.method private drawAmbient(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V
    .locals 20
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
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

    .prologue
    .line 153
    .local p2, "params":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    .local p3, "attributes":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Ljava/lang/Object;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    invoke-virtual {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->getRenderAlpha(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)I

    move-result v18

    .line 154
    .local v18, "renderAlpha":I
    const-wide/high16 v2, 0x4060000000000000L    # 128.0

    .line 155
    move/from16 v0, v18

    int-to-double v4, v0

    const-wide v10, 0x406fe00000000000L    # 255.0

    div-double/2addr v4, v10

    .line 154
    mul-double v3, v2, v4

    .line 156
    const/16 v2, 0x102

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 157
    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    .line 156
    move-object/from16 v0, p3

    invoke-virtual {v0, v2, v5}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Double;

    .line 155
    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v5

    .line 154
    mul-double v2, v3, v5

    double-to-int v0, v2

    move/from16 v18, v0

    .line 159
    const/high16 v2, 0x447a0000    # 1000.0f

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    move-object/from16 v0, p0

    iget-wide v5, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mBeforDrawTime:J

    sub-long/2addr v3, v5

    long-to-float v3, v3

    div-float v15, v2, v3

    .line 160
    .local v15, "fps":F
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    move-object/from16 v0, p0

    iput-wide v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mBeforDrawTime:J

    .line 162
    invoke-virtual/range {p2 .. p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->size()I

    move-result v14

    .line 163
    .local v14, "count":I
    const/16 v16, 0x0

    .local v16, "i":I
    :goto_0
    move/from16 v0, v16

    if-lt v0, v14, :cond_0

    .line 194
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mPM:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;

    move-object/from16 v0, p0

    iget v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mWidth:I

    int-to-float v3, v3

    move-object/from16 v0, p0

    iget v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mHeight:I

    int-to-float v4, v4

    move-object/from16 v0, p1

    invoke-virtual {v2, v0, v3, v4}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->draw(Ljavax/microedition/khronos/opengles/GL10;FF)V

    .line 195
    return-void

    .line 164
    :cond_0
    move-object/from16 v0, p2

    move/from16 v1, v16

    invoke-virtual {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->get(I)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    move-result-object v17

    .line 165
    .local v17, "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    move-object/from16 v0, v17

    iget-object v13, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mObject:Ljava/lang/Object;

    check-cast v13, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;

    .line 167
    .local v13, "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    iget v2, v13, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mColor:I

    invoke-static {v2}, Landroid/graphics/Color;->red(I)I

    move-result v7

    .line 168
    .local v7, "r":I
    iget v2, v13, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mColor:I

    invoke-static {v2}, Landroid/graphics/Color;->green(I)I

    move-result v8

    .line 169
    .local v8, "g":I
    iget v2, v13, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mColor:I

    invoke-static {v2}, Landroid/graphics/Color;->blue(I)I

    move-result v9

    .line 171
    .local v9, "b":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mWorkSrcRect:Landroid/graphics/Rect;

    const/4 v3, 0x0

    iput v3, v2, Landroid/graphics/Rect;->left:I

    .line 172
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mWorkSrcRect:Landroid/graphics/Rect;

    const/4 v3, 0x0

    iput v3, v2, Landroid/graphics/Rect;->top:I

    .line 173
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mWorkSrcRect:Landroid/graphics/Rect;

    iget-object v3, v13, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mPhycicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v3, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    float-to-int v3, v3

    iput v3, v2, Landroid/graphics/Rect;->right:I

    .line 174
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mWorkSrcRect:Landroid/graphics/Rect;

    iget-object v3, v13, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mPhycicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v3, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mY:F

    float-to-int v3, v3

    iput v3, v2, Landroid/graphics/Rect;->bottom:I

    .line 176
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mWorkDstRect:Landroid/graphics/RectF;

    iget-wide v3, v13, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mCx:D

    iget-object v5, v13, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v5, v5, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    float-to-double v5, v5

    sub-double/2addr v3, v5

    double-to-float v3, v3

    iput v3, v2, Landroid/graphics/RectF;->left:F

    .line 177
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mWorkDstRect:Landroid/graphics/RectF;

    iget-wide v3, v13, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mCy:D

    iget-object v5, v13, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v5, v5, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mY:F

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    float-to-double v5, v5

    sub-double/2addr v3, v5

    double-to-float v3, v3

    iput v3, v2, Landroid/graphics/RectF;->top:F

    .line 178
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mWorkDstRect:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mWorkDstRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    iget-object v4, v13, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v4, v4, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    add-float/2addr v3, v4

    iput v3, v2, Landroid/graphics/RectF;->right:F

    .line 179
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mWorkDstRect:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mWorkDstRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    iget-object v4, v13, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v4, v4, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mY:F

    add-float/2addr v3, v4

    iput v3, v2, Landroid/graphics/RectF;->bottom:F

    .line 181
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mPM:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;

    .line 182
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mWorkDstRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    .line 183
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mWorkDstRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    .line 184
    iget-object v5, v13, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v5, v5, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    .line 185
    iget-object v6, v13, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v6, v6, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mY:F

    .line 189
    const/high16 v10, 0x41200000    # 10.0f

    move/from16 v0, v18

    int-to-float v11, v0

    iget v12, v13, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mRounds:I

    int-to-float v12, v12

    div-float/2addr v11, v12

    add-float/2addr v10, v11

    float-to-int v10, v10

    .line 190
    const/high16 v11, 0x42700000    # 60.0f

    const/high16 v12, 0x42480000    # 50.0f

    iget v0, v13, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mRounds:I

    move/from16 v19, v0

    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v19, v0

    div-float v12, v12, v19

    add-float/2addr v11, v12

    const/high16 v12, 0x41a00000    # 20.0f

    div-float v12, v15, v12

    mul-float/2addr v11, v12

    float-to-int v11, v11

    .line 191
    iget v12, v13, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mBitmapTexId:I

    .line 181
    invoke-virtual/range {v2 .. v12}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->addPrticle(FFFFIIIIII)V

    .line 163
    add-int/lit8 v16, v16, 0x1

    goto/16 :goto_0
.end method

.method private static getPowerApproximate(II)I
    .locals 1
    .param p0, "n"    # I
    .param p1, "target"    # I

    .prologue
    .line 204
    move v0, p0

    .line 205
    .local v0, "approximate":I
    :goto_0
    if-lt v0, p1, :cond_0

    .line 209
    return v0

    .line 206
    :cond_0
    mul-int/2addr v0, p0

    goto :goto_0
.end method


# virtual methods
.method public draw(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V
    .locals 5
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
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

    .prologue
    .local p2, "params":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    .local p3, "attributes":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Ljava/lang/Object;>;"
    const/16 v4, 0xbe2

    const/16 v3, 0xb71

    const/4 v2, 0x0

    .line 127
    iget v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mWidth:I

    iget v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mHeight:I

    invoke-interface {p1, v2, v2, v0, v1}, Ljavax/microedition/khronos/opengles/GL10;->glViewport(IIII)V

    .line 129
    invoke-interface {p1, v4}, Ljavax/microedition/khronos/opengles/GL10;->glEnable(I)V

    .line 130
    invoke-interface {p1, v3}, Ljavax/microedition/khronos/opengles/GL10;->glDisable(I)V

    .line 133
    const/16 v0, 0x302

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Ljavax/microedition/khronos/opengles/GL10;->glBlendFunc(II)V

    .line 135
    invoke-direct {p0, p1, p2, p3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->drawAmbient(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V

    .line 137
    invoke-interface {p1, v4}, Ljavax/microedition/khronos/opengles/GL10;->glDisable(I)V

    .line 138
    invoke-interface {p1, v3}, Ljavax/microedition/khronos/opengles/GL10;->glEnable(I)V

    .line 139
    return-void
.end method

.method public initializeBuffer(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V
    .locals 2
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/microedition/khronos/opengles/GL10;",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 110
    .local p2, "attributes":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Ljava/lang/Object;>;"
    iget v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mPowerWidth:I

    if-lez v0, :cond_0

    iget v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mPowerHeight:I

    if-gtz v0, :cond_1

    .line 114
    :cond_0
    :goto_0
    return-void

    .line 113
    :cond_1
    new-instance v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;-><init>(Ljavax/microedition/khronos/opengles/GL10;Landroid/content/res/Resources;)V

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mPM:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;

    goto :goto_0
.end method

.method public pause()V
    .locals 0

    .prologue
    .line 72
    return-void
.end method

.method public setRound(II)V
    .locals 6
    .param p1, "width"    # I
    .param p2, "height"    # I

    .prologue
    const/4 v5, 0x2

    const/4 v4, 0x3

    const/4 v3, 0x0

    .line 81
    invoke-super {p0, p1, p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;->setRound(II)V

    .line 83
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mShadowSrcRect:Landroid/graphics/Rect;

    if-nez v0, :cond_0

    .line 84
    new-instance v0, Landroid/graphics/Rect;

    add-int/lit8 v1, p1, -0x3

    add-int/lit8 v2, p2, -0x3

    invoke-direct {v0, v4, v4, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mShadowSrcRect:Landroid/graphics/Rect;

    .line 91
    :goto_0
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mShadowDstRect:Landroid/graphics/RectF;

    if-nez v0, :cond_1

    .line 92
    new-instance v0, Landroid/graphics/RectF;

    int-to-float v1, p1

    int-to-float v2, p2

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mShadowDstRect:Landroid/graphics/RectF;

    .line 100
    :goto_1
    invoke-static {v5, p1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->getPowerApproximate(II)I

    move-result v0

    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mPowerWidth:I

    .line 101
    invoke-static {v5, p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->getPowerApproximate(II)I

    move-result v0

    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mPowerHeight:I

    .line 102
    return-void

    .line 86
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mShadowSrcRect:Landroid/graphics/Rect;

    iput v4, v0, Landroid/graphics/Rect;->left:I

    .line 87
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mShadowSrcRect:Landroid/graphics/Rect;

    iput v4, v0, Landroid/graphics/Rect;->top:I

    .line 88
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mShadowSrcRect:Landroid/graphics/Rect;

    add-int/lit8 v1, p1, -0x3

    iput v1, v0, Landroid/graphics/Rect;->right:I

    .line 89
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mShadowSrcRect:Landroid/graphics/Rect;

    add-int/lit8 v1, p2, -0x3

    iput v1, v0, Landroid/graphics/Rect;->bottom:I

    goto :goto_0

    .line 94
    :cond_1
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mShadowDstRect:Landroid/graphics/RectF;

    iput v3, v0, Landroid/graphics/RectF;->left:F

    .line 95
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mShadowDstRect:Landroid/graphics/RectF;

    iput v3, v0, Landroid/graphics/RectF;->top:F

    .line 96
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mShadowDstRect:Landroid/graphics/RectF;

    int-to-float v1, p1

    iput v1, v0, Landroid/graphics/RectF;->right:F

    .line 97
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->mShadowDstRect:Landroid/graphics/RectF;

    int-to-float v1, p2

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    goto :goto_1
.end method
