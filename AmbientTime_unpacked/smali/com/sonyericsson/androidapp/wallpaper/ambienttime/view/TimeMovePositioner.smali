.class public Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;
.super Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;
.source "TimeMovePositioner.java"

# interfaces
.implements Landroid/view/GestureDetector$OnGestureListener;


# static fields
.field private static final ALPHA_FIX:D = 0.087890625

.field private static final ANGLE_SCALE:D = 4096.0

.field private static DEFAULT_ANGLE_LENGTH:I = 0x0

.field public static final DEFAULT_BASE_DISP_WIDTH:D = 320.0

.field public static final DEFAULT_SPEED:I = 0x13

.field private static final DOUBLE_TAP_TIMEOUT:I

.field private static final LONG_PRESS_TIMEOUT:I

.field public static final MAX_SPEED:I = 0x18

.field private static MIN_ANGLE_LENGTH:I = 0x0

.field public static final MIN_SPEED:I = 0x1

.field private static final OBJECT_ALTERATION:D = 0.5

.field private static final REVOLUTION_LEFT:I = 0x1

.field private static final REVOLUTION_RIGHT:I = 0x2

.field public static final ROUNDS_STEP:I = 0x1

.field private static final VERTEX_FLING:I = 0x10000


# instance fields
.field private mCalendar:Ljava/util/Calendar;

.field private mCcCounter:I

.field private mFlingDstX:D

.field private mFlingDstY:D

.field private mFlingPositioners:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray",
            "<",
            "Ljava/lang/Integer;",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;",
            ">;"
        }
    .end annotation
.end field

.field private mFlingSpeed:I

.field private mGesture:Landroid/view/GestureDetector;

.field private mIsFling:Z

.field private mRandom:Ljava/util/Random;

.field private mRenderStartTime:J

.field private mSingleTapKey:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 52
    const/16 v0, 0x50

    sput v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->DEFAULT_ANGLE_LENGTH:I

    .line 53
    sget v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->DEFAULT_ANGLE_LENGTH:I

    sput v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->MIN_ANGLE_LENGTH:I

    .line 56
    const/4 v0, 0x0

    sput v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->LONG_PRESS_TIMEOUT:I

    .line 57
    invoke-static {}, Landroid/view/ViewConfiguration;->getDoubleTapTimeout()I

    move-result v0

    sput v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->DOUBLE_TAP_TIMEOUT:I

    .line 40
    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .prologue
    .line 78
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;-><init>()V

    .line 60
    const/4 v0, -0x1

    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mSingleTapKey:I

    .line 80
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mCalendar:Ljava/util/Calendar;

    .line 81
    new-instance v0, Landroid/view/GestureDetector;

    invoke-direct {v0, p0}, Landroid/view/GestureDetector;-><init>(Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mGesture:Landroid/view/GestureDetector;

    .line 82
    new-instance v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const-class v1, Ljava/lang/Integer;

    const-class v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;

    invoke-direct {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;-><init>(Ljava/lang/Class;Ljava/lang/Class;)V

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingPositioners:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    .line 84
    new-instance v0, Ljava/util/Random;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/util/Random;-><init>(J)V

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mRandom:Ljava/util/Random;

    .line 85
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mRandom:Ljava/util/Random;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mCcCounter:I

    .line 86
    return-void
.end method

.method private calcCatchObjectPosition(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V
    .locals 13
    .param p1, "ap"    # Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .prologue
    .local p2, "attributes":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Ljava/lang/Object;>;"
    const/4 v12, 0x0

    const-wide/high16 v10, 0x40b0000000000000L    # 4096.0

    .line 668
    invoke-direct {p0, p1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->changeColor(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;)V

    .line 671
    const-wide v6, 0x400921fb54442d18L    # Math.PI

    iput-wide v6, p1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAlpha:D

    .line 673
    iget-wide v6, p1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAlpha:D

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double/2addr v6, v8

    sub-double v6, v10, v6

    double-to-int v0, v6

    .line 674
    .local v0, "anglediff":I
    if-gez v0, :cond_0

    .line 675
    neg-int v0, v0

    .line 677
    :cond_0
    mul-int/lit8 v6, v0, 0x1c

    int-to-double v6, v6

    div-double/2addr v6, v10

    const-wide/high16 v8, 0x403c000000000000L    # 28.0

    add-double/2addr v6, v8

    iget-wide v8, p1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mDrawMagni:D

    mul-double/2addr v6, v8

    double-to-int v3, v6

    .line 679
    .local v3, "objsize":I
    iget-object v6, p1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v7, 0xb

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 680
    .local v1, "moveX":I
    iget-object v6, p1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v7, 0xc

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 682
    .local v2, "moveY":I
    move v4, v1

    .line 683
    .local v4, "objx":I
    move v5, v2

    .line 685
    .local v5, "objy":I
    iget-object v6, p1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    int-to-float v7, v3

    iput v7, v6, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    .line 686
    iget-object v6, p1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    int-to-float v7, v3

    iput v7, v6, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mY:F

    .line 688
    iget v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mWidth:I

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v6, v4

    int-to-double v6, v6

    iput-wide v6, p1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mCx:D

    .line 689
    iget v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mHeight:I

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v6, v5

    int-to-double v6, v6

    iput-wide v6, p1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mCy:D

    .line 691
    return-void
.end method

.method private calcManualAngle(DDLcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V
    .locals 28
    .param p1, "touchx"    # D
    .param p3, "touchy"    # D
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(DD",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 733
    .local p5, "outattributes":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Ljava/lang/Object;>;"
    move-object/from16 v0, p0

    iget v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mWidth:I

    move/from16 v24, v0

    div-int/lit8 v11, v24, 0x2

    .line 734
    .local v11, "hw":I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mHeight:I

    move/from16 v24, v0

    div-int/lit8 v10, v24, 0x2

    .line 735
    .local v10, "hh":I
    int-to-double v0, v11

    move-wide/from16 v24, v0

    sub-double v20, p1, v24

    .line 736
    .local v20, "xx":D
    int-to-double v0, v10

    move-wide/from16 v24, v0

    sub-double v22, p3, v24

    .line 738
    .local v22, "yy":D
    const/16 v24, 0xb

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    move-wide/from16 v0, v20

    double-to-int v0, v0

    move/from16 v25, v0

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    move-object/from16 v0, p5

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 739
    const/16 v24, 0xc

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    move-wide/from16 v0, v22

    double-to-int v0, v0

    move/from16 v25, v0

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    move-object/from16 v0, p5

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 741
    move-wide/from16 v0, v22

    move-wide/from16 v2, v20

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v4

    .line 743
    .local v4, "alpha":D
    const-wide/16 v24, 0x0

    cmpg-double v24, v4, v24

    if-gez v24, :cond_3

    const-wide v24, 0x401921fb54442d18L    # 6.283185307179586

    add-double v16, v4, v24

    .line 744
    .local v16, "signeAlpha":D
    :goto_0
    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v8

    .line 745
    .local v8, "deg":D
    const-wide v24, 0x4070e00000000000L    # 270.0

    cmpg-double v24, v8, v24

    if-gez v24, :cond_4

    const-wide/16 v24, 0x0

    cmpl-double v24, v8, v24

    if-ltz v24, :cond_4

    .line 746
    const-wide v24, 0x4056800000000000L    # 90.0

    add-double v8, v8, v24

    .line 751
    :goto_1
    const-wide/16 v24, 0x0

    cmpg-double v24, v20, v24

    if-gez v24, :cond_5

    move-wide/from16 v0, v20

    double-to-int v0, v0

    move/from16 v24, v0

    mul-int/lit8 v14, v24, -0x1

    .line 752
    .local v14, "lengx":I
    :goto_2
    const-wide/16 v24, 0x0

    cmpg-double v24, v22, v24

    if-gez v24, :cond_6

    move-wide/from16 v0, v22

    double-to-int v0, v0

    move/from16 v24, v0

    mul-int/lit8 v15, v24, -0x1

    .line 754
    .local v15, "lengy":I
    :goto_3
    int-to-double v0, v14

    move-wide/from16 v24, v0

    int-to-double v0, v15

    move-wide/from16 v26, v0

    invoke-static/range {v24 .. v27}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v6

    .line 755
    .local v6, "alpha2":D
    invoke-static {v6, v7}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v18

    .line 757
    .local v18, "wdeg":D
    const-wide/16 v24, 0x0

    cmpg-double v24, v24, v18

    if-gez v24, :cond_7

    const-wide v24, 0x4046800000000000L    # 45.0

    cmpg-double v24, v18, v24

    if-gez v24, :cond_7

    .line 758
    int-to-double v0, v15

    move-wide/from16 v24, v0

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v26

    div-double v24, v24, v26

    move-wide/from16 v0, v24

    double-to-int v0, v0

    move/from16 v24, v0

    move/from16 v0, v24

    int-to-double v12, v0

    .line 762
    .local v12, "length":D
    :goto_4
    const-wide/16 v24, 0x0

    cmpl-double v24, v18, v24

    if-nez v24, :cond_0

    .line 763
    int-to-double v12, v15

    .line 764
    :cond_0
    const-wide v24, 0x4056800000000000L    # 90.0

    cmpl-double v24, v18, v24

    if-nez v24, :cond_1

    .line 765
    int-to-double v12, v14

    .line 767
    :cond_1
    sget v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->MIN_ANGLE_LENGTH:I

    move/from16 v0, v24

    int-to-double v0, v0

    move-wide/from16 v24, v0

    cmpg-double v24, v12, v24

    if-gez v24, :cond_2

    sget v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->MIN_ANGLE_LENGTH:I

    move/from16 v0, v24

    int-to-double v12, v0

    .line 770
    :cond_2
    const/16 v24, 0x8

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    double-to-int v0, v12

    move/from16 v25, v0

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    move-object/from16 v0, p5

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 773
    const/16 v24, 0x9

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    invoke-static {v8, v9}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v25

    invoke-static/range {v25 .. v26}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v25

    move-object/from16 v0, p5

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 776
    const/16 v24, 0x4

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    const-wide/high16 v25, 0x403e000000000000L    # 30.0

    div-double v25, v8, v25

    move-wide/from16 v0, v25

    double-to-int v0, v0

    move/from16 v25, v0

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    move-object/from16 v0, p5

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 777
    const/16 v24, 0x5

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    const-wide/high16 v25, 0x4018000000000000L    # 6.0

    div-double v25, v8, v25

    move-wide/from16 v0, v25

    double-to-int v0, v0

    move/from16 v25, v0

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    move-object/from16 v0, p5

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 778
    return-void

    .end local v6    # "alpha2":D
    .end local v8    # "deg":D
    .end local v12    # "length":D
    .end local v14    # "lengx":I
    .end local v15    # "lengy":I
    .end local v16    # "signeAlpha":D
    .end local v18    # "wdeg":D
    :cond_3
    move-wide/from16 v16, v4

    .line 743
    goto/16 :goto_0

    .line 748
    .restart local v8    # "deg":D
    .restart local v16    # "signeAlpha":D
    :cond_4
    const-wide v24, 0x4070e00000000000L    # 270.0

    sub-double v8, v8, v24

    goto/16 :goto_1

    .line 751
    :cond_5
    move-wide/from16 v0, v20

    double-to-int v14, v0

    goto/16 :goto_2

    .line 752
    .restart local v14    # "lengx":I
    :cond_6
    move-wide/from16 v0, v22

    double-to-int v15, v0

    goto/16 :goto_3

    .line 760
    .restart local v6    # "alpha2":D
    .restart local v15    # "lengy":I
    .restart local v18    # "wdeg":D
    :cond_7
    int-to-double v0, v14

    move-wide/from16 v24, v0

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v26

    div-double v24, v24, v26

    move-wide/from16 v0, v24

    double-to-int v0, v0

    move/from16 v24, v0

    move/from16 v0, v24

    int-to-double v12, v0

    .restart local v12    # "length":D
    goto/16 :goto_4
.end method

.method private calcObjectPosition(IIDDLcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;)V
    .locals 21
    .param p1, "lr"    # I
    .param p2, "sr"    # I
    .param p3, "theta"    # D
    .param p5, "alpha"    # D
    .param p7, "ap"    # Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;

    .prologue
    .line 629
    invoke-static/range {p5 .. p6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v15

    const-wide/high16 v17, 0x40b0000000000000L    # 4096.0

    mul-double v15, v15, v17

    double-to-int v4, v15

    .line 630
    .local v4, "cos_a":I
    invoke-static/range {p5 .. p6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v15

    const-wide/high16 v17, 0x40b0000000000000L    # 4096.0

    mul-double v15, v15, v17

    double-to-int v14, v15

    .line 633
    .local v14, "sin_a":I
    move/from16 v0, p1

    int-to-long v15, v0

    invoke-static/range {p3 .. p4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v17

    const-wide/high16 v19, 0x40b0000000000000L    # 4096.0

    mul-double v17, v17, v19

    move-wide/from16 v0, v17

    double-to-long v0, v0

    move-wide/from16 v17, v0

    mul-long v10, v15, v17

    .line 634
    .local v10, "s_fx":J
    move/from16 v0, p2

    int-to-long v15, v0

    invoke-static/range {p3 .. p4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v17

    const-wide/high16 v19, 0x40b0000000000000L    # 4096.0

    mul-double v17, v17, v19

    move-wide/from16 v0, v17

    double-to-long v0, v0

    move-wide/from16 v17, v0

    mul-long v12, v15, v17

    .line 637
    .local v12, "s_fy":J
    int-to-long v15, v4

    mul-long/2addr v15, v10

    int-to-long v0, v14

    move-wide/from16 v17, v0

    mul-long v17, v17, v12

    sub-long v15, v15, v17

    const/16 v17, 0x18

    shr-long v15, v15, v17

    long-to-int v6, v15

    .line 638
    .local v6, "hy":I
    int-to-long v15, v14

    mul-long/2addr v15, v10

    int-to-long v0, v4

    move-wide/from16 v17, v0

    mul-long v17, v17, v12

    add-long v15, v15, v17

    const/16 v17, 0x18

    shr-long v15, v15, v17

    long-to-int v5, v15

    .line 641
    .local v5, "hx":I
    const-wide v15, 0x3f91df46a2529d39L    # 0.017453292519943295

    div-double v15, p3, v15

    const-wide v17, 0x3fb6800000000000L    # 0.087890625

    div-double p3, v15, v17

    .line 642
    const-wide/16 v15, 0x0

    cmpl-double v15, p3, v15

    if-lez v15, :cond_1

    const-wide/high16 v15, 0x40b0000000000000L    # 4096.0

    rem-double p3, p3, v15

    .line 643
    :goto_0
    const-wide/high16 v15, 0x40b0000000000000L    # 4096.0

    const-wide/high16 v17, 0x4000000000000000L    # 2.0

    mul-double v17, v17, p3

    sub-double v15, v15, v17

    double-to-int v3, v15

    .line 644
    .local v3, "anglediff":I
    if-gez v3, :cond_0

    .line 645
    neg-int v3, v3

    .line 647
    :cond_0
    mul-int/lit8 v15, v3, 0x1c

    int-to-double v15, v15

    const-wide/high16 v17, 0x40b0000000000000L    # 4096.0

    div-double v15, v15, v17

    const-wide/high16 v17, 0x403c000000000000L    # 28.0

    add-double v15, v15, v17

    move-object/from16 v0, p7

    iget-wide v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mDrawMagni:D

    move-wide/from16 v17, v0

    mul-double v15, v15, v17

    double-to-int v7, v15

    .line 649
    .local v7, "objsize":I
    move v8, v5

    .line 650
    .local v8, "objx":I
    neg-int v9, v6

    .line 652
    .local v9, "objy":I
    move-object/from16 v0, p7

    iget-object v15, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    int-to-float v0, v7

    move/from16 v16, v0

    move/from16 v0, v16

    iput v0, v15, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    .line 653
    move-object/from16 v0, p7

    iget-object v15, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    int-to-float v0, v7

    move/from16 v16, v0

    move/from16 v0, v16

    iput v0, v15, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mY:F

    .line 655
    move-object/from16 v0, p0

    iget v15, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mWidth:I

    div-int/lit8 v15, v15, 0x2

    add-int/2addr v15, v8

    int-to-double v15, v15

    move-object/from16 v0, p7

    iput-wide v15, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mCx:D

    .line 656
    move-object/from16 v0, p0

    iget v15, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mHeight:I

    div-int/lit8 v15, v15, 0x2

    add-int/2addr v15, v9

    int-to-double v15, v15

    move-object/from16 v0, p7

    iput-wide v15, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mCy:D

    .line 657
    move-wide/from16 v0, p3

    move-object/from16 v2, p7

    iput-wide v0, v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAlpha:D

    .line 658
    return-void

    .line 642
    .end local v3    # "anglediff":I
    .end local v7    # "objsize":I
    .end local v8    # "objx":I
    .end local v9    # "objy":I
    :cond_1
    const-wide/high16 v15, 0x40b0000000000000L    # 4096.0

    move-wide/from16 v0, p3

    neg-double v0, v0

    move-wide/from16 v17, v0

    const-wide/high16 v19, 0x40b0000000000000L    # 4096.0

    rem-double v17, v17, v19

    sub-double p3, v15, v17

    goto :goto_0
.end method

.method private calcRandomPosition(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V
    .locals 13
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

    .prologue
    .line 518
    .local p1, "params":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    .local p2, "attributes":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Ljava/lang/Object;>;"
    invoke-virtual {p1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->size()I

    move-result v8

    .line 520
    .local v8, "count":I
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mRandom:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v0

    iget v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mWidth:I

    int-to-float v1, v1

    mul-float v11, v0, v1

    .line 521
    .local v11, "x":F
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mRandom:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v0

    iget v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mHeight:I

    int-to-float v1, v1

    mul-float v12, v0, v1

    .line 523
    .local v12, "y":F
    float-to-double v1, v11

    float-to-double v3, v12

    move-object v0, p0

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->calcManualAngle(DDLcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V

    .line 525
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mRandom:Ljava/util/Random;

    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mColorData:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v7

    .line 526
    .local v7, "colorIndex":I
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_0
    if-lt v9, v8, :cond_0

    .line 538
    iget v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mCcCounter:I

    if-gtz v0, :cond_2

    .line 539
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mRandom:Ljava/util/Random;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mCcCounter:I

    .line 543
    :goto_1
    return-void

    .line 527
    :cond_0
    invoke-virtual {p1, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->get(I)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    move-result-object v10

    .line 528
    .local v10, "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    iget-object v6, v10, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mObject:Ljava/lang/Object;

    check-cast v6, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;

    .line 529
    .local v6, "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    iget v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mCcCounter:I

    if-eqz v0, :cond_1

    .line 530
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mRandom:Ljava/util/Random;

    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mColorData:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v7

    .line 533
    :cond_1
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mColorData:Ljava/util/ArrayList;

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v6, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->changeColor(I)V

    .line 534
    invoke-virtual {v6}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->resetRandomObjectSize()V

    .line 535
    iget-object v0, v6, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v1, 0x11

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 526
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 541
    .end local v6    # "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    .end local v10    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    :cond_2
    iget v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mCcCounter:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mCcCounter:I

    goto :goto_1
.end method

.method private calcSingleFlingPosition(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;)V
    .locals 12
    .param p1, "ap"    # Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    .param p2, "mp"    # Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;

    .prologue
    .line 551
    if-nez p2, :cond_0

    .line 579
    :goto_0
    return-void

    .line 554
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mRenderStartTime:J

    sub-long/2addr v0, v2

    long-to-int v7, v0

    .line 555
    .local v7, "time":I
    invoke-virtual {p2, v7}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->updatePointBy(I)V

    .line 556
    invoke-virtual {p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->getRestTime()I

    move-result v0

    if-gtz v0, :cond_1

    .line 557
    invoke-virtual {p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->finishMoving()V

    .line 558
    iget-object v0, p1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v1, 0x17

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 559
    iget-object v0, p1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v1, 0x12

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-wide/16 v2, 0x0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 560
    invoke-virtual {p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->getCurrentPoint()Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    move-result-object v0

    iget v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mX:I

    int-to-double v1, v0

    invoke-virtual {p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->getCurrentPoint()Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    move-result-object v0

    iget v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mY:I

    int-to-double v3, v0

    iget-object v5, p1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->calcManualAngle(DDLcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V

    goto :goto_0

    .line 564
    :cond_1
    invoke-virtual {p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->getCurrentPoint()Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    move-result-object v0

    iget v10, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mX:I

    .line 565
    .local v10, "x":I
    invoke-virtual {p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->getCurrentPoint()Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    move-result-object v0

    iget v11, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mY:I

    .line 567
    .local v11, "y":I
    invoke-virtual {p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->getTimeTtoTarget()I

    move-result v9

    .line 568
    .local v9, "timeToTarget":I
    invoke-virtual {p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->getRestTime()I

    move-result v8

    .line 570
    .local v8, "timeRest":I
    const-wide/high16 v0, 0x404c000000000000L    # 56.0

    int-to-double v2, v9

    int-to-double v4, v8

    sub-double/2addr v2, v4

    int-to-double v4, v9

    div-double/2addr v2, v4

    mul-double/2addr v0, v2

    iget-wide v2, p1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mDrawMagni:D

    mul-double/2addr v0, v2

    double-to-int v6, v0

    .line 571
    .local v6, "objsize":I
    iget-object v0, p1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    int-to-float v1, v6

    cmpg-float v0, v0, v1

    if-gez v0, :cond_2

    .line 572
    iget-object v0, p1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    int-to-float v1, v6

    iput v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    .line 573
    iget-object v0, p1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    int-to-float v1, v6

    iput v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mY:F

    .line 576
    :cond_2
    int-to-double v0, v10

    iput-wide v0, p1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mCx:D

    .line 577
    int-to-double v0, v11

    iput-wide v0, p1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mCy:D

    goto/16 :goto_0
.end method

.method private calcSingleObjectPosition(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;I)V
    .locals 19
    .param p1, "ap"    # Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    .param p2, "speed"    # I

    .prologue
    .line 588
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v9, 0x12

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-wide/16 v15, 0x0

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-virtual {v2, v9, v15}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v13

    .line 589
    .local v13, "time":J
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mRenderStartTime:J

    move-wide/from16 v17, v0

    sub-long v15, v15, v17

    add-long/2addr v13, v15

    .line 590
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v9, 0x12

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-virtual {v2, v9, v15}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 592
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v9, 0x9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-wide/16 v15, 0x0

    invoke-static/range {v15 .. v16}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v15

    invoke-virtual {v2, v9, v15}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v7

    .line 595
    .local v7, "alpha2":D
    long-to-double v11, v13

    .line 597
    .local v11, "thetaconst":D
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v9, 0x8

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    sget v15, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->DEFAULT_ANGLE_LENGTH:I

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v2, v9, v15}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 598
    .local v3, "lRadius":I
    div-int/lit8 v4, v3, 0x3

    .line 600
    .local v4, "sRadius":I
    if-gez v4, :cond_0

    .line 601
    neg-int v4, v4

    .line 603
    :cond_0
    const-wide/high16 v15, 0x40b0000000000000L    # 4096.0

    move-object/from16 v0, p1

    iget v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mRounds:I

    mul-int v2, v2, p2

    mul-int/lit16 v2, v2, 0x3e8

    int-to-double v0, v2

    move-wide/from16 v17, v0

    div-double v17, v11, v17

    mul-double v15, v15, v17

    const-wide/high16 v17, 0x40b0000000000000L    # 4096.0

    rem-double v15, v15, v17

    double-to-int v10, v15

    .line 605
    .local v10, "theta":I
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v9, 0x18

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v15, 0x2

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v2, v9, v15}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v9, 0x1

    if-ne v2, v9, :cond_1

    .line 606
    const-wide/high16 v15, 0x40b0000000000000L    # 4096.0

    int-to-double v0, v10

    move-wide/from16 v17, v0

    sub-double v15, v15, v17

    double-to-int v10, v15

    .line 609
    :cond_1
    int-to-double v15, v10

    const-wide v17, 0x3fb6800000000000L    # 0.087890625

    mul-double v15, v15, v17

    const-wide v17, 0x3f91df46a2529d39L    # 0.017453292519943295

    mul-double v5, v15, v17

    .local v5, "theta2":D
    move-object/from16 v2, p0

    move-object/from16 v9, p1

    .line 611
    invoke-direct/range {v2 .. v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->calcObjectPosition(IIDDLcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;)V

    .line 612
    return-void
.end method

.method private calcVertexFlingPosition(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;)V
    .locals 9
    .param p2, "mp"    # Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;",
            ")V"
        }
    .end annotation

    .prologue
    .line 786
    .local p1, "attributes":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Ljava/lang/Object;>;"
    if-nez p2, :cond_0

    .line 801
    :goto_0
    return-void

    .line 789
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mRenderStartTime:J

    sub-long/2addr v0, v2

    long-to-int v6, v0

    .line 790
    .local v6, "time":I
    invoke-virtual {p2, v6}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->updatePointBy(I)V

    .line 791
    invoke-virtual {p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->getRestTime()I

    move-result v0

    if-gtz v0, :cond_1

    .line 792
    invoke-virtual {p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->finishMoving()V

    .line 793
    const/16 v0, 0x17

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    .line 796
    :cond_1
    invoke-virtual {p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->getCurrentPoint()Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    move-result-object v0

    iget v7, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mX:I

    .line 797
    .local v7, "x":I
    invoke-virtual {p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->getCurrentPoint()Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;

    move-result-object v0

    iget v8, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Point;->mY:I

    .line 799
    .local v8, "y":I
    int-to-double v1, v7

    int-to-double v3, v8

    move-object v0, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->calcManualAngle(DDLcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V

    goto :goto_0
.end method

.method private changeColor(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;)V
    .locals 19
    .param p1, "ap"    # Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;

    .prologue
    .line 699
    move-object/from16 v0, p1

    iget-object v13, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v14, 0x11

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const/4 v15, 0x0

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v13, v14, v15}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 700
    .local v1, "index":I
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mColorData:Ljava/util/ArrayList;

    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v13

    add-int/lit8 v13, v13, -0x1

    if-ge v1, v13, :cond_1

    add-int/lit8 v6, v1, 0x1

    .line 701
    .local v6, "nextIndex":I
    :goto_0
    move-object/from16 v0, p1

    iget v10, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mColor:I

    .line 702
    .local v10, "nowColor":I
    shr-int/lit8 v13, v10, 0x18

    and-int/lit16 v8, v13, 0xff

    .line 703
    .local v8, "nowA":I
    shr-int/lit8 v13, v10, 0x10

    and-int/lit16 v12, v13, 0xff

    .line 704
    .local v12, "nowR":I
    shr-int/lit8 v13, v10, 0x8

    and-int/lit16 v11, v13, 0xff

    .line 705
    .local v11, "nowG":I
    and-int/lit16 v9, v10, 0xff

    .line 706
    .local v9, "nowB":I
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mColorData:Ljava/util/ArrayList;

    invoke-virtual {v13, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 707
    .local v4, "nextColor":I
    shr-int/lit8 v13, v4, 0x18

    and-int/lit16 v2, v13, 0xff

    .line 708
    .local v2, "nextA":I
    shr-int/lit8 v13, v4, 0x10

    and-int/lit16 v7, v13, 0xff

    .line 709
    .local v7, "nextR":I
    shr-int/lit8 v13, v4, 0x8

    and-int/lit16 v5, v13, 0xff

    .line 710
    .local v5, "nextG":I
    and-int/lit16 v3, v4, 0xff

    .line 712
    .local v3, "nextB":I
    int-to-double v13, v8

    sub-int v15, v2, v8

    int-to-double v15, v15

    const-wide/high16 v17, 0x3fe0000000000000L    # 0.5

    mul-double v15, v15, v17

    add-double/2addr v13, v15

    double-to-int v8, v13

    .line 713
    int-to-double v13, v12

    sub-int v15, v7, v12

    int-to-double v15, v15

    const-wide/high16 v17, 0x3fe0000000000000L    # 0.5

    mul-double v15, v15, v17

    add-double/2addr v13, v15

    double-to-int v12, v13

    .line 714
    int-to-double v13, v11

    sub-int v15, v5, v11

    int-to-double v15, v15

    const-wide/high16 v17, 0x3fe0000000000000L    # 0.5

    mul-double v15, v15, v17

    add-double/2addr v13, v15

    double-to-int v11, v13

    .line 715
    int-to-double v13, v9

    sub-int v15, v3, v9

    int-to-double v15, v15

    const-wide/high16 v17, 0x3fe0000000000000L    # 0.5

    mul-double v15, v15, v17

    add-double/2addr v13, v15

    double-to-int v9, v13

    .line 716
    shl-int/lit8 v13, v8, 0x18

    shl-int/lit8 v14, v12, 0x10

    or-int/2addr v13, v14

    shl-int/lit8 v14, v11, 0x8

    or-int/2addr v13, v14

    or-int v4, v13, v9

    .line 717
    move-object/from16 v0, p1

    invoke-virtual {v0, v4}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->changeColor(I)V

    .line 718
    if-ne v10, v4, :cond_0

    .line 719
    move-object/from16 v0, p1

    iget-object v13, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v14, 0x11

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v13, v14, v15}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 721
    :cond_0
    return-void

    .line 700
    .end local v2    # "nextA":I
    .end local v3    # "nextB":I
    .end local v4    # "nextColor":I
    .end local v5    # "nextG":I
    .end local v6    # "nextIndex":I
    .end local v7    # "nextR":I
    .end local v8    # "nowA":I
    .end local v9    # "nowB":I
    .end local v10    # "nowColor":I
    .end local v11    # "nowG":I
    .end local v12    # "nowR":I
    :cond_1
    const/4 v6, 0x0

    goto :goto_0
.end method

.method private static setDefaultAngleLength(I)V
    .locals 0
    .param p0, "length"    # I

    .prologue
    .line 137
    sput p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->DEFAULT_ANGLE_LENGTH:I

    .line 138
    return-void
.end method

.method private static setMinimumAngleLength(I)V
    .locals 0
    .param p0, "length"    # I

    .prologue
    .line 145
    sput p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->MIN_ANGLE_LENGTH:I

    .line 146
    return-void
.end method

.method private touchBackground(Landroid/view/MotionEvent;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)Z
    .locals 48
    .param p1, "evt"    # Landroid/view/MotionEvent;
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

    .prologue
    .line 826
    .local p2, "params":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    .local p3, "outattributes":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Ljava/lang/Object;>;"
    const/16 v33, 0x1

    .line 829
    .local v33, "ret":Z
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    float-to-double v5, v4

    .line 830
    .local v5, "touchX":D
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    float-to-double v7, v4

    .line 832
    .local v7, "touchY":D
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    .line 834
    .local v14, "currentTime":J
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v4

    packed-switch v4, :pswitch_data_0

    .line 974
    const/16 v33, 0x0

    .line 978
    :cond_0
    :goto_0
    return v33

    .line 836
    :pswitch_0
    const/4 v4, 0x3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v9, 0x0

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 837
    const/4 v4, 0x2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v9, 0x0

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 839
    const/16 v4, 0x10

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v9, 0x0

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v24

    .line 840
    .local v24, "isSingleTap":Z
    if-nez v24, :cond_2

    .line 841
    const/16 v4, 0x1e

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 850
    :cond_1
    :goto_1
    const/16 v33, 0x1

    .line 852
    goto :goto_0

    .line 843
    :cond_2
    const/16 v4, 0x1e

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-wide/16 v40, 0x0

    invoke-static/range {v40 .. v41}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v21

    .line 844
    .local v21, "downTime":J
    sub-long v40, v14, v21

    sget v4, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->DOUBLE_TAP_TIMEOUT:I

    int-to-long v0, v4

    move-wide/from16 v42, v0

    cmp-long v4, v40, v42

    if-ltz v4, :cond_1

    .line 845
    const/16 v4, 0x1e

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 846
    const/16 v4, 0x10

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v9, 0x0

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_1

    .line 854
    .end local v21    # "downTime":J
    .end local v24    # "isSingleTap":Z
    :pswitch_1
    const/16 v4, 0x10

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v9, 0x0

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v24

    .line 855
    .restart local v24    # "isSingleTap":Z
    const/16 v4, 0x1e

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-wide/16 v40, 0x0

    invoke-static/range {v40 .. v41}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v21

    .line 856
    .restart local v21    # "downTime":J
    if-nez v24, :cond_0

    sub-long v40, v14, v21

    sget v4, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->LONG_PRESS_TIMEOUT:I

    int-to-long v0, v4

    move-wide/from16 v42, v0

    cmp-long v4, v40, v42

    if-ltz v4, :cond_0

    .line 858
    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v9, 0x0

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 860
    invoke-virtual/range {p2 .. p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->size()I

    move-result v13

    .line 861
    .local v13, "count":I
    const/16 v23, 0x0

    .local v23, "i":I
    :goto_2
    move/from16 v0, v23

    if-lt v0, v13, :cond_3

    move-object/from16 v4, p0

    move-object/from16 v9, p3

    .line 867
    invoke-direct/range {v4 .. v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->calcManualAngle(DDLcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V

    goto/16 :goto_0

    .line 862
    :cond_3
    move-object/from16 v0, p2

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->get(I)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    move-result-object v32

    .line 863
    .local v32, "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    move-object/from16 v0, v32

    iget-object v10, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mObject:Ljava/lang/Object;

    check-cast v10, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;

    .line 864
    .local v10, "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    iget-object v4, v10, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/4 v9, 0x1

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/16 v40, 0x1

    invoke-static/range {v40 .. v40}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v40

    move-object/from16 v0, v40

    invoke-virtual {v4, v9, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 861
    add-int/lit8 v23, v23, 0x1

    goto :goto_2

    .line 872
    .end local v10    # "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    .end local v13    # "count":I
    .end local v21    # "downTime":J
    .end local v23    # "i":I
    .end local v24    # "isSingleTap":Z
    .end local v32    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    :pswitch_2
    const/16 v4, 0x10

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v9, 0x0

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v24

    .line 873
    .restart local v24    # "isSingleTap":Z
    const/16 v4, 0x1e

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-wide/16 v40, 0x0

    invoke-static/range {v40 .. v41}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v21

    .line 874
    .restart local v21    # "downTime":J
    if-eqz v24, :cond_6

    .line 876
    sub-long v40, v14, v21

    sget v4, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->DOUBLE_TAP_TIMEOUT:I

    int-to-long v0, v4

    move-wide/from16 v42, v0

    cmp-long v4, v40, v42

    if-gez v4, :cond_4

    .line 878
    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v9, 0x0

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 880
    invoke-virtual/range {p2 .. p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->size()I

    move-result v13

    .line 881
    .restart local v13    # "count":I
    const/16 v23, 0x0

    .restart local v23    # "i":I
    :goto_3
    move/from16 v0, v23

    if-lt v0, v13, :cond_5

    .line 888
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-direct {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->calcRandomPosition(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V

    .line 889
    const/16 v4, 0x10

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v9, 0x0

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 958
    .end local v13    # "count":I
    .end local v23    # "i":I
    :cond_4
    :goto_4
    const/4 v4, 0x0

    move-object/from16 v0, p0

    iput-boolean v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mIsFling:Z

    goto/16 :goto_0

    .line 882
    .restart local v13    # "count":I
    .restart local v23    # "i":I
    :cond_5
    move-object/from16 v0, p2

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->get(I)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    move-result-object v32

    .line 883
    .restart local v32    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    move-object/from16 v0, v32

    iget-object v10, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mObject:Ljava/lang/Object;

    check-cast v10, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;

    .line 884
    .restart local v10    # "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    iget-object v4, v10, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/4 v9, 0x1

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/16 v40, 0x1

    invoke-static/range {v40 .. v40}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v40

    move-object/from16 v0, v40

    invoke-virtual {v4, v9, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 881
    add-int/lit8 v23, v23, 0x1

    goto :goto_3

    .line 892
    .end local v10    # "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    .end local v13    # "count":I
    .end local v23    # "i":I
    .end local v32    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    :cond_6
    move-object/from16 v0, p0

    iget-boolean v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mIsFling:Z

    if-eqz v4, :cond_e

    .line 894
    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v9, 0x0

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 896
    invoke-virtual/range {p2 .. p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->size()I

    move-result v13

    .line 897
    .restart local v13    # "count":I
    const/16 v23, 0x0

    .restart local v23    # "i":I
    :goto_5
    move/from16 v0, v23

    if-lt v0, v13, :cond_b

    .line 905
    const/16 v4, 0x17

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v9, 0x1

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 907
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingPositioners:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/high16 v9, 0x10000

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/16 v40, 0x0

    move-object/from16 v0, v40

    invoke-virtual {v4, v9, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v31

    check-cast v31, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;

    .line 908
    .local v31, "mPoint":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;
    if-nez v31, :cond_7

    .line 909
    new-instance v31, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;

    .end local v31    # "mPoint":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;
    invoke-direct/range {v31 .. v31}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;-><init>()V

    .line 911
    .restart local v31    # "mPoint":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;
    :cond_7
    invoke-virtual/range {v31 .. v31}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->finishMoving()V

    .line 912
    double-to-int v4, v5

    double-to-int v9, v7

    move-object/from16 v0, v31

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->setCurrentPoint(II)V

    .line 913
    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingDstX:D

    move-wide/from16 v40, v0

    invoke-static/range {v40 .. v41}, Ljava/lang/Math;->abs(D)D

    move-result-wide v40

    sget v4, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->MIN_ANGLE_LENGTH:I

    int-to-double v0, v4

    move-wide/from16 v42, v0

    cmpl-double v4, v40, v42

    if-lez v4, :cond_c

    sget v4, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->MIN_ANGLE_LENGTH:I

    int-to-double v0, v4

    move-wide/from16 v40, v0

    :goto_6
    move-wide/from16 v0, v40

    double-to-int v0, v0

    move/from16 v36, v0

    .line 915
    .local v36, "targetX":I
    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingDstY:D

    move-wide/from16 v40, v0

    invoke-static/range {v40 .. v41}, Ljava/lang/Math;->abs(D)D

    move-result-wide v40

    sget v4, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->MIN_ANGLE_LENGTH:I

    int-to-double v0, v4

    move-wide/from16 v42, v0

    cmpl-double v4, v40, v42

    if-lez v4, :cond_d

    sget v4, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->MIN_ANGLE_LENGTH:I

    int-to-double v0, v4

    move-wide/from16 v40, v0

    :goto_7
    move-wide/from16 v0, v40

    double-to-int v0, v0

    move/from16 v37, v0

    .line 921
    .local v37, "targetY":I
    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingDstX:D

    move-wide/from16 v40, v0

    const-wide/16 v42, 0x0

    cmpg-double v4, v40, v42

    if-gez v4, :cond_8

    move/from16 v0, v36

    neg-int v0, v0

    move/from16 v36, v0

    .end local v36    # "targetX":I
    :cond_8
    move/from16 v0, v36

    int-to-double v0, v0

    move-wide/from16 v40, v0

    add-double v40, v40, v5

    move-wide/from16 v0, v40

    double-to-int v0, v0

    move/from16 v36, v0

    .line 922
    .restart local v36    # "targetX":I
    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingDstY:D

    move-wide/from16 v40, v0

    const-wide/16 v42, 0x0

    cmpg-double v4, v40, v42

    if-gez v4, :cond_9

    move/from16 v0, v37

    neg-int v0, v0

    move/from16 v37, v0

    .end local v37    # "targetY":I
    :cond_9
    move/from16 v0, v37

    int-to-double v0, v0

    move-wide/from16 v40, v0

    add-double v40, v40, v7

    move-wide/from16 v0, v40

    double-to-int v0, v0

    move/from16 v37, v0

    .line 926
    .restart local v37    # "targetY":I
    move-object/from16 v0, v31

    move/from16 v1, v36

    move/from16 v2, v37

    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->setTargetPoint(II)V

    .line 930
    move-object/from16 v0, p0

    iget v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mWidth:I

    div-int/lit8 v4, v4, 0x2

    sub-int v4, v36, v4

    int-to-double v0, v4

    move-wide/from16 v25, v0

    .line 931
    .local v25, "lenX":D
    move-object/from16 v0, p0

    iget v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mHeight:I

    div-int/lit8 v4, v4, 0x2

    sub-int v4, v37, v4

    int-to-double v0, v4

    move-wide/from16 v27, v0

    .line 932
    .local v27, "lenY":D
    const-wide/high16 v40, 0x4000000000000000L    # 2.0

    move-wide/from16 v0, v25

    move-wide/from16 v2, v40

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v40

    const-wide/high16 v42, 0x4000000000000000L    # 2.0

    move-wide/from16 v0, v27

    move-wide/from16 v2, v42

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v42

    add-double v40, v40, v42

    invoke-static/range {v40 .. v41}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v29

    .line 933
    .local v29, "longRadius":D
    const-wide/high16 v40, 0x4008000000000000L    # 3.0

    div-double v34, v29, v40

    .line 934
    .local v34, "shortRadius":D
    sub-double v17, v34, v29

    .line 936
    .local v17, "diffRadius":D
    const-wide v40, 0x400921fb54442d18L    # Math.PI

    .line 937
    const-wide/high16 v42, 0x4000000000000000L    # 2.0

    mul-double v44, v29, v29

    mul-double v46, v34, v34

    add-double v44, v44, v46

    mul-double v42, v42, v44

    invoke-static/range {v42 .. v43}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v42

    .line 936
    mul-double v40, v40, v42

    .line 938
    mul-double v42, v17, v17

    const-wide v44, 0x400199999999999aL    # 2.2

    div-double v42, v42, v44

    .line 936
    sub-double v11, v40, v42

    .line 939
    .local v11, "circumference":D
    const-wide/16 v40, 0x0

    cmpg-double v4, v11, v40

    if-gez v4, :cond_a

    neg-double v11, v11

    .line 942
    :cond_a
    move/from16 v0, v36

    int-to-double v0, v0

    move-wide/from16 v40, v0

    sub-double v25, v40, v5

    .line 943
    move/from16 v0, v37

    int-to-double v0, v0

    move-wide/from16 v40, v0

    sub-double v27, v40, v7

    .line 944
    const-wide/high16 v40, 0x4000000000000000L    # 2.0

    move-wide/from16 v0, v25

    move-wide/from16 v2, v40

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v40

    const-wide/high16 v42, 0x4000000000000000L    # 2.0

    move-wide/from16 v0, v27

    move-wide/from16 v2, v42

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v42

    add-double v40, v40, v42

    invoke-static/range {v40 .. v41}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v19

    .line 945
    .local v19, "distance":D
    const/16 v4, 0xa

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v9, 0x13

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v16

    .line 946
    .local v16, "defSpeed":I
    move-object/from16 v0, p0

    iget v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingSpeed:I

    mul-int v4, v4, v16

    int-to-double v0, v4

    move-wide/from16 v40, v0

    div-double v40, v11, v40

    div-double v38, v19, v40

    .line 947
    .local v38, "time":D
    const-wide v40, 0x408f400000000000L    # 1000.0

    mul-double v40, v40, v38

    move-wide/from16 v0, v40

    double-to-int v4, v0

    move-object/from16 v0, v31

    invoke-virtual {v0, v4}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->setTimeToTarget(I)V

    .line 948
    invoke-virtual/range {v31 .. v31}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->prepareMoving()V

    .line 949
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingPositioners:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/high16 v9, 0x10000

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v0, v31

    invoke-virtual {v4, v9, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_4

    .line 898
    .end local v11    # "circumference":D
    .end local v16    # "defSpeed":I
    .end local v17    # "diffRadius":D
    .end local v19    # "distance":D
    .end local v25    # "lenX":D
    .end local v27    # "lenY":D
    .end local v29    # "longRadius":D
    .end local v31    # "mPoint":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;
    .end local v34    # "shortRadius":D
    .end local v36    # "targetX":I
    .end local v37    # "targetY":I
    .end local v38    # "time":D
    :cond_b
    move-object/from16 v0, p2

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->get(I)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    move-result-object v32

    .line 899
    .restart local v32    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    move-object/from16 v0, v32

    iget-object v10, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mObject:Ljava/lang/Object;

    check-cast v10, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;

    .line 900
    .restart local v10    # "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    iget-object v4, v10, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/4 v9, 0x1

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/16 v40, 0x1

    invoke-static/range {v40 .. v40}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v40

    move-object/from16 v0, v40

    invoke-virtual {v4, v9, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 897
    add-int/lit8 v23, v23, 0x1

    goto/16 :goto_5

    .line 914
    .end local v10    # "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    .end local v32    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    .restart local v31    # "mPoint":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;
    :cond_c
    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingDstX:D

    move-wide/from16 v40, v0

    invoke-static/range {v40 .. v41}, Ljava/lang/Math;->abs(D)D

    move-result-wide v40

    goto/16 :goto_6

    .line 916
    .restart local v36    # "targetX":I
    :cond_d
    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingDstY:D

    move-wide/from16 v40, v0

    invoke-static/range {v40 .. v41}, Ljava/lang/Math;->abs(D)D

    move-result-wide v40

    goto/16 :goto_7

    .line 952
    .end local v13    # "count":I
    .end local v23    # "i":I
    .end local v31    # "mPoint":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;
    .end local v36    # "targetX":I
    :cond_e
    const/16 v4, 0x10

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v9, 0x1

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 953
    const/16 v4, 0xb

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    double-to-int v9, v5

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 954
    const/16 v4, 0xc

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    double-to-int v9, v7

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_4

    .line 962
    .end local v21    # "downTime":J
    .end local v24    # "isSingleTap":Z
    :pswitch_3
    const/16 v4, 0x10

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v9, 0x0

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v24

    .line 963
    .restart local v24    # "isSingleTap":Z
    const/16 v4, 0x1e

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-wide/16 v40, 0x0

    invoke-static/range {v40 .. v41}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v21

    .line 964
    .restart local v21    # "downTime":J
    if-nez v24, :cond_0

    .line 966
    sub-long v40, v14, v21

    sget v4, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->LONG_PRESS_TIMEOUT:I

    int-to-long v0, v4

    move-wide/from16 v42, v0

    cmp-long v4, v40, v42

    if-gez v4, :cond_0

    .line 967
    const/16 v4, 0x10

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v9, 0x1

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 968
    const/16 v4, 0xb

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    double-to-int v9, v5

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 969
    const/16 v4, 0xc

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    double-to-int v9, v7

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 834
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_2
        :pswitch_1
        :pswitch_3
    .end packed-switch
.end method


# virtual methods
.method public calcAttribute(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V
    .locals 0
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

    .prologue
    .line 812
    .local p1, "params":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    .local p2, "attributes":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Ljava/lang/Object;>;"
    return-void
.end method

.method public calcPosition(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V
    .locals 48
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

    .prologue
    .line 373
    .local p1, "params":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    .local p2, "attributes":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Ljava/lang/Object;>;"
    const/16 v3, 0x10

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v42, 0x0

    invoke-static/range {v42 .. v42}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v42

    move-object/from16 v0, p2

    move-object/from16 v1, v42

    invoke-virtual {v0, v3, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v21

    .line 374
    .local v21, "isBackSingleTap":Z
    if-eqz v21, :cond_1

    .line 375
    const/16 v3, 0x1e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-wide/16 v42, 0x0

    invoke-static/range {v42 .. v43}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v42

    move-object/from16 v0, p2

    move-object/from16 v1, v42

    invoke-virtual {v0, v3, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v13

    .line 376
    .local v13, "backDownTime":J
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v42

    sub-long v42, v42, v13

    sget v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->DOUBLE_TAP_TIMEOUT:I

    int-to-long v0, v3

    move-wide/from16 v44, v0

    cmp-long v3, v42, v44

    if-ltz v3, :cond_1

    .line 378
    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v42, 0x0

    invoke-static/range {v42 .. v42}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v42

    move-object/from16 v0, p2

    move-object/from16 v1, v42

    invoke-virtual {v0, v3, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 380
    invoke-virtual/range {p1 .. p1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->size()I

    move-result v15

    .line 381
    .local v15, "count":I
    const/16 v18, 0x0

    .local v18, "i":I
    :goto_0
    move/from16 v0, v18

    if-lt v0, v15, :cond_0

    .line 388
    const/16 v3, 0xb

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v42, 0x0

    invoke-static/range {v42 .. v42}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v42

    move-object/from16 v0, p2

    move-object/from16 v1, v42

    invoke-virtual {v0, v3, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v40

    .line 389
    .local v40, "touchX":I
    const/16 v3, 0xc

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v42, 0x0

    invoke-static/range {v42 .. v42}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v42

    move-object/from16 v0, p2

    move-object/from16 v1, v42

    invoke-virtual {v0, v3, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v41

    .line 390
    .local v41, "touchY":I
    move/from16 v0, v40

    int-to-double v4, v0

    move/from16 v0, v41

    int-to-double v6, v0

    move-object/from16 v3, p0

    move-object/from16 v8, p2

    invoke-direct/range {v3 .. v8}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->calcManualAngle(DDLcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V

    .line 392
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v42

    move-wide/from16 v0, v42

    move-object/from16 v2, p0

    iput-wide v0, v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mRenderStartTime:J

    .line 393
    const/16 v3, 0x10

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v42, 0x0

    invoke-static/range {v42 .. v42}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v42

    move-object/from16 v0, p2

    move-object/from16 v1, v42

    invoke-virtual {v0, v3, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 509
    .end local v13    # "backDownTime":J
    .end local v40    # "touchX":I
    .end local v41    # "touchY":I
    :goto_1
    return-void

    .line 382
    .restart local v13    # "backDownTime":J
    :cond_0
    move-object/from16 v0, p1

    move/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->get(I)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    move-result-object v31

    .line 383
    .local v31, "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    move-object/from16 v0, v31

    iget-object v10, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mObject:Ljava/lang/Object;

    check-cast v10, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;

    .line 384
    .local v10, "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    iget-object v3, v10, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v42, 0x1

    invoke-static/range {v42 .. v42}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v42

    const/16 v43, 0x1

    invoke-static/range {v43 .. v43}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v43

    move-object/from16 v0, v42

    move-object/from16 v1, v43

    invoke-virtual {v3, v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 381
    add-int/lit8 v18, v18, 0x1

    goto/16 :goto_0

    .line 398
    .end local v10    # "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    .end local v13    # "backDownTime":J
    .end local v15    # "count":I
    .end local v18    # "i":I
    .end local v31    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    :cond_1
    invoke-virtual/range {p1 .. p1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->size()I

    move-result v15

    .line 400
    .restart local v15    # "count":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mCalendar:Ljava/util/Calendar;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v42

    move-wide/from16 v0, v42

    invoke-virtual {v3, v0, v1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 402
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mCalendar:Ljava/util/Calendar;

    const/16 v42, 0xb

    move/from16 v0, v42

    invoke-virtual {v3, v0}, Ljava/util/Calendar;->get(I)I

    move-result v17

    .line 403
    .local v17, "hourOfDay":I
    const/16 v3, 0x18

    move/from16 v0, v17

    if-lt v0, v3, :cond_e

    .line 404
    const/16 v17, 0x17

    .line 408
    :cond_2
    :goto_2
    rem-int/lit8 v16, v17, 0xc

    .line 409
    .local v16, "hour":I
    const/16 v3, 0xc

    move/from16 v0, v17

    if-lt v0, v3, :cond_f

    const/4 v11, 0x1

    .line 411
    .local v11, "afternoon":Z
    :goto_3
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mCalendar:Ljava/util/Calendar;

    const/16 v42, 0xd

    move/from16 v0, v42

    invoke-virtual {v3, v0}, Ljava/util/Calendar;->get(I)I

    move-result v35

    .line 412
    .local v35, "sec":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mCalendar:Ljava/util/Calendar;

    const/16 v42, 0xc

    move/from16 v0, v42

    invoke-virtual {v3, v0}, Ljava/util/Calendar;->get(I)I

    move-result v24

    .line 414
    .local v24, "min":I
    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v42, 0x1

    invoke-static/range {v42 .. v42}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v42

    move-object/from16 v0, p2

    move-object/from16 v1, v42

    invoke-virtual {v0, v3, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v22

    .line 415
    .local v22, "isDispose":Z
    const/16 v3, 0x17

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v42, 0x0

    invoke-static/range {v42 .. v42}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v42

    move-object/from16 v0, p2

    move-object/from16 v1, v42

    invoke-virtual {v0, v3, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v23

    .line 417
    .local v23, "isVertexFling":Z
    if-eqz v23, :cond_3

    .line 418
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingPositioners:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/high16 v42, 0x10000

    invoke-static/range {v42 .. v42}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v42

    move-object/from16 v0, v42

    invoke-virtual {v3, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-direct {v0, v1, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->calcVertexFlingPosition(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;)V

    .line 421
    :cond_3
    if-eqz v22, :cond_4

    if-eqz v23, :cond_6

    .line 422
    :cond_4
    const/4 v3, 0x4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-object/from16 v0, p2

    invoke-virtual {v0, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->hasKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 423
    const/4 v3, 0x4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-object/from16 v0, p2

    invoke-virtual {v0, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v16

    .line 425
    :cond_5
    const/4 v3, 0x5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-object/from16 v0, p2

    invoke-virtual {v0, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->hasKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 426
    const/4 v3, 0x5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-object/from16 v0, p2

    invoke-virtual {v0, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v24

    .line 430
    :cond_6
    move/from16 v0, v35

    mul-int/lit16 v3, v0, 0x3e8

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mCalendar:Ljava/util/Calendar;

    move-object/from16 v42, v0

    const/16 v43, 0xe

    invoke-virtual/range {v42 .. v43}, Ljava/util/Calendar;->get(I)I

    move-result v42

    add-int v3, v3, v42

    int-to-long v0, v3

    move-wide/from16 v29, v0

    .line 433
    .local v29, "ms_second":J
    move/from16 v0, v16

    int-to-long v0, v0

    move-wide/from16 v42, v0

    const-wide/16 v44, 0x3c

    mul-long v42, v42, v44

    move/from16 v0, v24

    int-to-long v0, v0

    move-wide/from16 v44, v0

    add-long v42, v42, v44

    const-wide/32 v44, 0xea60

    mul-long v42, v42, v44

    add-long v25, v42, v29

    .line 435
    .local v25, "ms_hour":J
    const/16 v3, 0xc

    shl-long v42, v25, v3

    const-wide/32 v44, 0x2932e00

    div-long v42, v42, v44

    move-wide/from16 v0, v42

    long-to-int v12, v0

    .line 437
    .local v12, "alpha":I
    int-to-double v0, v12

    move-wide/from16 v42, v0

    const-wide v44, 0x3fb6800000000000L    # 0.087890625

    mul-double v42, v42, v44

    const-wide v44, 0x3f91df46a2529d39L    # 0.017453292519943295

    mul-double v8, v42, v44

    .line 439
    .local v8, "alpha2":D
    if-eqz v22, :cond_7

    if-eqz v23, :cond_8

    .line 440
    :cond_7
    const/16 v3, 0x9

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-object/from16 v0, p2

    invoke-virtual {v0, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->hasKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 441
    const/16 v3, 0x9

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-object/from16 v0, p2

    invoke-virtual {v0, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v8

    .line 446
    :cond_8
    move-wide/from16 v27, v25

    .line 447
    .local v27, "ms_hourofday":J
    if-eqz v11, :cond_9

    .line 448
    const-wide/32 v42, 0x2932e00

    add-long v27, v27, v42

    .line 451
    :cond_9
    const/16 v3, 0xc

    shl-long v42, v27, v3

    const-wide/32 v44, 0xa4cb800

    div-long v42, v42, v44

    move-wide/from16 v0, v42

    long-to-int v0, v0

    move/from16 v32, v0

    .line 452
    .local v32, "phi":I
    move/from16 v0, v32

    int-to-double v0, v0

    move-wide/from16 v42, v0

    const-wide v44, 0x3fb6800000000000L    # 0.087890625

    mul-double v42, v42, v44

    const-wide v44, 0x3f91df46a2529d39L    # 0.017453292519943295

    mul-double v33, v42, v44

    .line 453
    .local v33, "phi2":D
    sget v4, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->DEFAULT_ANGLE_LENGTH:I

    .line 454
    .local v4, "lRadius":I
    int-to-double v0, v4

    move-wide/from16 v42, v0

    invoke-static/range {v33 .. v34}, Ljava/lang/Math;->cos(D)D

    move-result-wide v44

    const-wide/high16 v46, 0x40b0000000000000L    # 4096.0

    mul-double v44, v44, v46

    mul-double v42, v42, v44

    move-wide/from16 v0, v42

    double-to-int v3, v0

    shr-int/lit8 v5, v3, 0xc

    .line 456
    .local v5, "sRadius":I
    if-eqz v22, :cond_a

    if-eqz v23, :cond_b

    .line 457
    :cond_a
    const/16 v3, 0x8

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-object/from16 v0, p2

    invoke-virtual {v0, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->hasKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 458
    const/16 v3, 0x8

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-object/from16 v0, p2

    invoke-virtual {v0, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 459
    div-int/lit8 v5, v4, 0x3

    .line 463
    :cond_b
    if-gez v5, :cond_c

    .line 464
    neg-int v5, v5

    .line 466
    :cond_c
    const/16 v3, 0xa

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v42, 0x13

    invoke-static/range {v42 .. v42}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v42

    move-object/from16 v0, p2

    move-object/from16 v1, v42

    invoke-virtual {v0, v3, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v36

    .line 468
    .local v36, "speed":I
    const/16 v18, 0x0

    .restart local v18    # "i":I
    :goto_4
    move/from16 v0, v18

    if-lt v0, v15, :cond_10

    .line 491
    move-object/from16 v0, p0

    iget v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mSingleTapKey:I

    const/16 v42, -0x1

    move/from16 v0, v42

    if-eq v3, v0, :cond_d

    .line 492
    move-object/from16 v0, p0

    iget v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mSingleTapKey:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;

    .line 493
    .restart local v10    # "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    if-eqz v10, :cond_15

    .line 494
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v42

    iget-wide v0, v10, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mCatchTime:J

    move-wide/from16 v44, v0

    sub-long v42, v42, v44

    const-wide/16 v44, 0x64

    cmp-long v3, v42, v44

    if-lez v3, :cond_d

    .line 496
    iget-object v3, v10, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v42, 0x10

    invoke-static/range {v42 .. v42}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v42

    const/16 v43, 0x0

    invoke-static/range {v43 .. v43}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v43

    move-object/from16 v0, v42

    move-object/from16 v1, v43

    invoke-virtual {v3, v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 498
    iget-object v3, v10, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v42, 0x11

    invoke-static/range {v42 .. v42}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v42

    const/16 v43, 0x0

    invoke-static/range {v43 .. v43}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v43

    move-object/from16 v0, v42

    move-object/from16 v1, v43

    invoke-virtual {v3, v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v19

    .line 499
    .local v19, "index":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mColorData:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    move/from16 v0, v19

    if-ge v0, v3, :cond_14

    add-int/lit8 v19, v19, 0x1

    move/from16 v20, v19

    .line 500
    .end local v19    # "index":I
    .local v20, "index":I
    :goto_5
    iget-object v3, v10, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v42, 0x11

    invoke-static/range {v42 .. v42}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v42

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v43

    move-object/from16 v0, v42

    move-object/from16 v1, v43

    invoke-virtual {v3, v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 501
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mColorData:Ljava/util/ArrayList;

    move/from16 v0, v20

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v10, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->changeColor(I)V

    .line 502
    const/4 v3, -0x1

    move-object/from16 v0, p0

    iput v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mSingleTapKey:I

    .line 508
    .end local v10    # "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    .end local v20    # "index":I
    :cond_d
    :goto_6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v42

    move-wide/from16 v0, v42

    move-object/from16 v2, p0

    iput-wide v0, v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mRenderStartTime:J

    goto/16 :goto_1

    .line 405
    .end local v4    # "lRadius":I
    .end local v5    # "sRadius":I
    .end local v8    # "alpha2":D
    .end local v11    # "afternoon":Z
    .end local v12    # "alpha":I
    .end local v16    # "hour":I
    .end local v18    # "i":I
    .end local v22    # "isDispose":Z
    .end local v23    # "isVertexFling":Z
    .end local v24    # "min":I
    .end local v25    # "ms_hour":J
    .end local v27    # "ms_hourofday":J
    .end local v29    # "ms_second":J
    .end local v32    # "phi":I
    .end local v33    # "phi2":D
    .end local v35    # "sec":I
    .end local v36    # "speed":I
    :cond_e
    if-gez v17, :cond_2

    .line 406
    const/16 v17, 0x0

    goto/16 :goto_2

    .line 409
    .restart local v16    # "hour":I
    :cond_f
    const/4 v11, 0x0

    goto/16 :goto_3

    .line 469
    .restart local v4    # "lRadius":I
    .restart local v5    # "sRadius":I
    .restart local v8    # "alpha2":D
    .restart local v11    # "afternoon":Z
    .restart local v12    # "alpha":I
    .restart local v18    # "i":I
    .restart local v22    # "isDispose":Z
    .restart local v23    # "isVertexFling":Z
    .restart local v24    # "min":I
    .restart local v25    # "ms_hour":J
    .restart local v27    # "ms_hourofday":J
    .restart local v29    # "ms_second":J
    .restart local v32    # "phi":I
    .restart local v33    # "phi2":D
    .restart local v35    # "sec":I
    .restart local v36    # "speed":I
    :cond_10
    move-object/from16 v0, p1

    move/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->get(I)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    move-result-object v31

    .line 470
    .restart local v31    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    move-object/from16 v0, v31

    iget-object v10, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mObject:Ljava/lang/Object;

    check-cast v10, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;

    .line 472
    .restart local v10    # "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    iget-object v3, v10, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v42, 0x12

    invoke-static/range {v42 .. v42}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v42

    const-wide/16 v43, 0x0

    invoke-static/range {v43 .. v44}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v43

    move-object/from16 v0, v42

    move-object/from16 v1, v43

    invoke-virtual {v3, v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v38

    .line 473
    .local v38, "time":J
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v42

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mRenderStartTime:J

    move-wide/from16 v44, v0

    sub-long v42, v42, v44

    add-long v38, v38, v42

    .line 474
    iget-object v3, v10, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v42, 0x12

    invoke-static/range {v42 .. v42}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v42

    invoke-static/range {v38 .. v39}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v43

    move-object/from16 v0, v42

    move-object/from16 v1, v43

    invoke-virtual {v3, v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 475
    const-wide/high16 v42, 0x40b0000000000000L    # 4096.0

    move-wide/from16 v0, v38

    long-to-double v0, v0

    move-wide/from16 v44, v0

    iget v3, v10, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mRounds:I

    mul-int v3, v3, v36

    mul-int/lit16 v3, v3, 0x3e8

    int-to-double v0, v3

    move-wide/from16 v46, v0

    div-double v44, v44, v46

    mul-double v42, v42, v44

    const-wide/high16 v44, 0x40b0000000000000L    # 4096.0

    rem-double v42, v42, v44

    move-wide/from16 v0, v42

    double-to-int v0, v0

    move/from16 v37, v0

    .line 476
    .local v37, "theta":I
    move/from16 v0, v37

    int-to-double v0, v0

    move-wide/from16 v42, v0

    const-wide v44, 0x3fb6800000000000L    # 0.087890625

    mul-double v42, v42, v44

    const-wide v44, 0x3f91df46a2529d39L    # 0.017453292519943295

    mul-double v6, v42, v44

    .line 478
    .local v6, "theta2":D
    iget-boolean v3, v10, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mIsCatch:Z

    if-nez v3, :cond_13

    .line 479
    iget-object v3, v10, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v42, 0x1

    invoke-static/range {v42 .. v42}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v42

    const/16 v43, 0x1

    invoke-static/range {v43 .. v43}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v43

    move-object/from16 v0, v42

    move-object/from16 v1, v43

    invoke-virtual {v3, v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_11

    move-object/from16 v3, p0

    .line 480
    invoke-direct/range {v3 .. v10}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->calcObjectPosition(IIDDLcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;)V

    .line 468
    :goto_7
    add-int/lit8 v18, v18, 0x1

    goto/16 :goto_4

    .line 481
    :cond_11
    iget-object v3, v10, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v42, 0x17

    invoke-static/range {v42 .. v42}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v42

    const/16 v43, 0x0

    invoke-static/range {v43 .. v43}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v43

    move-object/from16 v0, v42

    move-object/from16 v1, v43

    invoke-virtual {v3, v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_12

    .line 482
    const-string v3, "TMP"

    const-string v42, " calculate fling!!!"

    move-object/from16 v0, v42

    invoke-static {v3, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 483
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingPositioners:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v42

    const/16 v43, 0x0

    move-object/from16 v0, v42

    move-object/from16 v1, v43

    invoke-virtual {v3, v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;

    move-object/from16 v0, p0

    invoke-direct {v0, v10, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->calcSingleFlingPosition(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;)V

    goto :goto_7

    .line 485
    :cond_12
    move-object/from16 v0, p0

    move/from16 v1, v36

    invoke-direct {v0, v10, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->calcSingleObjectPosition(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;I)V

    goto :goto_7

    .line 487
    :cond_13
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-direct {v0, v10, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->calcCatchObjectPosition(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V

    goto :goto_7

    .line 499
    .end local v6    # "theta2":D
    .end local v31    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    .end local v37    # "theta":I
    .end local v38    # "time":J
    .restart local v19    # "index":I
    :cond_14
    const/16 v20, 0x0

    goto/16 :goto_5

    .line 505
    .end local v19    # "index":I
    :cond_15
    const/4 v3, -0x1

    move-object/from16 v0, p0

    iput v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mSingleTapKey:I

    goto/16 :goto_6
.end method

.method public destroy()V
    .locals 0

    .prologue
    .line 93
    return-void
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "e"    # Landroid/view/MotionEvent;

    .prologue
    .line 988
    const/4 v0, 0x0

    return v0
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 10
    .param p1, "e1"    # Landroid/view/MotionEvent;
    .param p2, "e2"    # Landroid/view/MotionEvent;
    .param p3, "velocityX"    # F
    .param p4, "velocityY"    # F

    .prologue
    const/high16 v8, 0x40400000    # 3.0f

    const/4 v5, 0x1

    .line 1002
    if-eqz p1, :cond_0

    if-nez p2, :cond_1

    .line 1003
    :cond_0
    const/4 v2, 0x0

    .line 1025
    :goto_0
    return v2

    .line 1005
    :cond_1
    const/4 v2, 0x0

    .line 1007
    .local v2, "ret":Z
    iput-boolean v5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mIsFling:Z

    .line 1009
    div-float v4, p3, v8

    float-to-double v6, v4

    iput-wide v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingDstX:D

    .line 1010
    div-float v4, p4, v8

    float-to-double v6, v4

    iput-wide v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingDstY:D

    .line 1011
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v8

    sub-long/2addr v6, v8

    long-to-int v4, v6

    iput v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingSpeed:I

    .line 1012
    iget v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingSpeed:I

    if-ge v4, v5, :cond_2

    move v4, v5

    :goto_1
    iput v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingSpeed:I

    .line 1014
    iget v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingSpeed:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v0

    .line 1015
    .local v0, "count":I
    const/16 v3, 0xa

    .line 1016
    .local v3, "workValue":I
    const/4 v1, 0x1

    .local v1, "i":I
    :goto_2
    if-lt v1, v0, :cond_3

    .line 1019
    iget v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingSpeed:I

    div-int/lit8 v6, v3, 0xa

    div-int/2addr v4, v6

    iput v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingSpeed:I

    .line 1021
    iget v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingSpeed:I

    if-ge v4, v5, :cond_4

    :goto_3
    iput v5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingSpeed:I

    .line 1023
    const/4 v2, 0x1

    .line 1025
    goto :goto_0

    .line 1012
    .end local v0    # "count":I
    .end local v1    # "i":I
    .end local v3    # "workValue":I
    :cond_2
    iget v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingSpeed:I

    goto :goto_1

    .line 1017
    .restart local v0    # "count":I
    .restart local v1    # "i":I
    .restart local v3    # "workValue":I
    :cond_3
    mul-int/lit8 v3, v3, 0xa

    .line 1016
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 1021
    :cond_4
    iget v5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingSpeed:I

    goto :goto_3
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 0
    .param p1, "e"    # Landroid/view/MotionEvent;

    .prologue
    .line 1034
    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 1
    .param p1, "e1"    # Landroid/view/MotionEvent;
    .param p2, "e2"    # Landroid/view/MotionEvent;
    .param p3, "distanceX"    # F
    .param p4, "distanceY"    # F

    .prologue
    .line 1048
    const/4 v0, 0x0

    return v0
.end method

.method public onShowPress(Landroid/view/MotionEvent;)V
    .locals 0
    .param p1, "e"    # Landroid/view/MotionEvent;

    .prologue
    .line 1055
    return-void
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "e"    # Landroid/view/MotionEvent;

    .prologue
    .line 1063
    const/4 v0, 0x0

    return v0
.end method

.method public resetCalendar()V
    .locals 1

    .prologue
    .line 152
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mCalendar:Ljava/util/Calendar;

    .line 153
    return-void
.end method

.method public resume()V
    .locals 2

    .prologue
    .line 100
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mRenderStartTime:J

    .line 101
    return-void
.end method

.method public setRound(IILcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V
    .locals 12
    .param p1, "width"    # I
    .param p2, "height"    # I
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

    .prologue
    .local p3, "params":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    const-wide/high16 v10, 0x4010000000000000L    # 4.0

    .line 111
    iput p1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mWidth:I

    .line 112
    iput p2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mHeight:I

    .line 114
    if-le p1, p2, :cond_0

    move v6, p2

    :goto_0
    int-to-double v4, v6

    .line 115
    .local v4, "size":D
    const-wide/high16 v6, 0x4074000000000000L    # 320.0

    div-double v6, v4, v6

    invoke-static {v6, v7}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->setDefaultMinMagnification(D)V

    .line 116
    sget-wide v6, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->MIN_OBJECT_MAGNI:D

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double/2addr v6, v8

    invoke-static {v6, v7}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->setDefaultMaxMagnification(D)V

    .line 118
    invoke-virtual {p3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->size()I

    move-result v1

    .line 119
    .local v1, "count":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    if-lt v2, v1, :cond_1

    .line 128
    if-ge p1, p2, :cond_3

    move v6, p2

    :goto_2
    int-to-double v6, v6

    div-double/2addr v6, v10

    double-to-int v6, v6

    invoke-static {v6}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->setDefaultAngleLength(I)V

    .line 129
    if-le p1, p2, :cond_4

    .end local p2    # "height":I
    :goto_3
    int-to-double v6, p2

    div-double/2addr v6, v10

    double-to-int v6, v6

    invoke-static {v6}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->setMinimumAngleLength(I)V

    .line 130
    return-void

    .end local v1    # "count":I
    .end local v2    # "i":I
    .end local v4    # "size":D
    .restart local p2    # "height":I
    :cond_0
    move v6, p1

    .line 114
    goto :goto_0

    .line 120
    .restart local v1    # "count":I
    .restart local v2    # "i":I
    .restart local v4    # "size":D
    :cond_1
    invoke-virtual {p3, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->get(I)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    move-result-object v3

    .line 122
    .local v3, "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    iget-object v0, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mObject:Ljava/lang/Object;

    check-cast v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;

    .line 124
    .local v0, "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    iget-wide v6, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mDrawMagni:D

    const-wide/16 v8, 0x0

    cmpl-double v6, v6, v8

    if-nez v6, :cond_2

    .line 125
    sget-wide v6, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->MIN_OBJECT_MAGNI:D

    iput-wide v6, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mDrawMagni:D

    .line 119
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .end local v0    # "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    .end local v3    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    :cond_3
    move v6, p1

    .line 128
    goto :goto_2

    :cond_4
    move p2, p1

    .line 129
    goto :goto_3
.end method

.method public touchEvent(Landroid/view/MotionEvent;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)Z
    .locals 61
    .param p1, "evt"    # Landroid/view/MotionEvent;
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

    .prologue
    .line 168
    .local p2, "params":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    .local p3, "outattributes":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Ljava/lang/Object;>;"
    const/16 v39, 0x0

    .line 170
    .local v39, "ret":Z
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    float-to-double v5, v4

    .line 171
    .local v5, "touchX":D
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    float-to-double v7, v4

    .line 172
    .local v7, "touchY":D
    invoke-virtual/range {p2 .. p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->size()I

    move-result v15

    .line 174
    .local v15, "count":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mGesture:Landroid/view/GestureDetector;

    move-object/from16 v0, p1

    invoke-virtual {v4, v0}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 176
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v4

    packed-switch v4, :pswitch_data_0

    .line 357
    :cond_0
    :goto_0
    if-nez v39, :cond_1

    .line 358
    invoke-direct/range {p0 .. p3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->touchBackground(Landroid/view/MotionEvent;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)Z

    move-result v39

    .line 360
    :cond_1
    return v39

    .line 179
    :pswitch_0
    add-int/lit8 v29, v15, -0x1

    .local v29, "i":I
    :goto_1
    if-ltz v29, :cond_0

    .line 180
    move-object/from16 v0, p2

    move/from16 v1, v29

    invoke-virtual {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->get(I)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    move-result-object v38

    .line 181
    .local v38, "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    move-object/from16 v0, v38

    iget-object v12, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mObject:Ljava/lang/Object;

    check-cast v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;

    .line 182
    .local v12, "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    invoke-virtual {v12, v5, v6, v7, v8}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->hitRect(DD)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 183
    const/4 v4, 0x1

    iput-boolean v4, v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mIsCatch:Z

    .line 185
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v53

    move-wide/from16 v0, v53

    iput-wide v0, v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mCatchTime:J

    .line 186
    const/16 v39, 0x1

    .line 187
    const/4 v4, 0x3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v9, 0x1

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 188
    const/4 v4, 0x2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v9, 0x1

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 190
    move-object/from16 v0, p0

    iget v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mWidth:I

    div-int/lit8 v28, v4, 0x2

    .line 191
    .local v28, "hw":I
    move-object/from16 v0, p0

    iget v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mHeight:I

    div-int/lit8 v27, v4, 0x2

    .line 192
    .local v27, "hh":I
    move/from16 v0, v28

    int-to-double v0, v0

    move-wide/from16 v53, v0

    sub-double v49, v5, v53

    .line 193
    .local v49, "xx":D
    move/from16 v0, v27

    int-to-double v0, v0

    move-wide/from16 v53, v0

    sub-double v51, v7, v53

    .line 194
    .local v51, "yy":D
    iget-object v4, v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v9, 0xb

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-wide/from16 v0, v49

    double-to-int v0, v0

    move/from16 v53, v0

    invoke-static/range {v53 .. v53}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v53

    move-object/from16 v0, v53

    invoke-virtual {v4, v9, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 195
    iget-object v4, v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v9, 0xc

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-wide/from16 v0, v51

    double-to-int v0, v0

    move/from16 v53, v0

    invoke-static/range {v53 .. v53}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v53

    move-object/from16 v0, v53

    invoke-virtual {v4, v9, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 196
    const/4 v4, -0x1

    move-object/from16 v0, p0

    iput v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mSingleTapKey:I

    goto/16 :goto_0

    .line 179
    .end local v27    # "hh":I
    .end local v28    # "hw":I
    .end local v49    # "xx":D
    .end local v51    # "yy":D
    :cond_2
    add-int/lit8 v29, v29, -0x1

    goto/16 :goto_1

    .line 204
    .end local v12    # "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    .end local v29    # "i":I
    .end local v38    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    :pswitch_1
    const/16 v29, 0x0

    .restart local v29    # "i":I
    :goto_2
    move/from16 v0, v29

    if-lt v0, v15, :cond_3

    .line 328
    if-eqz v39, :cond_0

    .line 329
    const/4 v4, 0x0

    move-object/from16 v0, p0

    iput-boolean v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mIsFling:Z

    goto/16 :goto_0

    .line 205
    :cond_3
    move-object/from16 v0, p2

    move/from16 v1, v29

    invoke-virtual {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->get(I)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    move-result-object v38

    .line 206
    .restart local v38    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    move-object/from16 v0, v38

    iget-object v12, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mObject:Ljava/lang/Object;

    check-cast v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;

    .line 207
    .restart local v12    # "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    invoke-virtual {v12}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->getX()D

    move-result-wide v18

    .line 208
    .local v18, "cx":D
    invoke-virtual {v12}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->getY()D

    move-result-wide v20

    .line 209
    .local v20, "cy":D
    iget-boolean v4, v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mIsCatch:Z

    if-eqz v4, :cond_6

    .line 211
    move-object/from16 v0, p0

    iget-boolean v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mIsFling:Z

    if-eqz v4, :cond_10

    .line 212
    const-string v4, "TMP"

    const-string v9, " catch and fling!!!"

    invoke-static {v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 214
    iget-object v4, v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v9, 0x17

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/16 v53, 0x1

    invoke-static/range {v53 .. v53}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v53

    move-object/from16 v0, v53

    invoke-virtual {v4, v9, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 215
    iget-object v4, v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/4 v9, 0x1

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/16 v53, 0x0

    invoke-static/range {v53 .. v53}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v53

    move-object/from16 v0, v53

    invoke-virtual {v4, v9, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 217
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingPositioners:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-static/range {v29 .. v29}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/16 v53, 0x0

    move-object/from16 v0, v53

    invoke-virtual {v4, v9, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v37

    check-cast v37, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;

    .line 218
    .local v37, "mPoint":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;
    if-nez v37, :cond_4

    .line 219
    new-instance v37, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;

    .end local v37    # "mPoint":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;
    invoke-direct/range {v37 .. v37}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;-><init>()V

    .line 221
    .restart local v37    # "mPoint":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;
    :cond_4
    invoke-virtual/range {v37 .. v37}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->finishMoving()V

    .line 222
    move-wide/from16 v0, v18

    double-to-int v4, v0

    move-wide/from16 v0, v20

    double-to-int v9, v0

    move-object/from16 v0, v37

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->setCurrentPoint(II)V

    .line 223
    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingDstX:D

    move-wide/from16 v53, v0

    add-double v53, v53, v18

    move-wide/from16 v0, v53

    double-to-int v0, v0

    move/from16 v45, v0

    .line 224
    .local v45, "targetX":I
    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingDstY:D

    move-wide/from16 v53, v0

    add-double v53, v53, v20

    move-wide/from16 v0, v53

    double-to-int v0, v0

    move/from16 v46, v0

    .line 225
    .local v46, "targetY":I
    move-object/from16 v0, v37

    move/from16 v1, v45

    move/from16 v2, v46

    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->setTargetPoint(II)V

    .line 229
    move-object/from16 v0, p0

    iget v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mWidth:I

    div-int/lit8 v4, v4, 0x2

    sub-int v4, v45, v4

    int-to-double v0, v4

    move-wide/from16 v31, v0

    .line 230
    .local v31, "lenX":D
    move-object/from16 v0, p0

    iget v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mHeight:I

    div-int/lit8 v4, v4, 0x2

    sub-int v4, v46, v4

    int-to-double v0, v4

    move-wide/from16 v33, v0

    .line 231
    .local v33, "lenY":D
    const-wide/high16 v53, 0x4000000000000000L    # 2.0

    move-wide/from16 v0, v31

    move-wide/from16 v2, v53

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v53

    const-wide/high16 v55, 0x4000000000000000L    # 2.0

    move-wide/from16 v0, v33

    move-wide/from16 v2, v55

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v55

    add-double v53, v53, v55

    invoke-static/range {v53 .. v54}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v35

    .line 232
    .local v35, "longRadius":D
    const-wide/high16 v53, 0x4008000000000000L    # 3.0

    div-double v41, v35, v53

    .line 233
    .local v41, "shortRadius":D
    sub-double v23, v41, v35

    .line 235
    .local v23, "diffRadius":D
    const-wide v53, 0x400921fb54442d18L    # Math.PI

    .line 236
    const-wide/high16 v55, 0x4000000000000000L    # 2.0

    mul-double v57, v35, v35

    mul-double v59, v41, v41

    add-double v57, v57, v59

    mul-double v55, v55, v57

    invoke-static/range {v55 .. v56}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v55

    .line 235
    mul-double v53, v53, v55

    .line 237
    mul-double v55, v23, v23

    const-wide v57, 0x400199999999999aL    # 2.2

    div-double v55, v55, v57

    .line 235
    sub-double v13, v53, v55

    .line 238
    .local v13, "circumference":D
    const-wide/16 v53, 0x0

    cmpg-double v4, v13, v53

    if-gez v4, :cond_5

    neg-double v13, v13

    .line 241
    :cond_5
    move/from16 v0, v45

    int-to-double v0, v0

    move-wide/from16 v53, v0

    sub-double v31, v53, v18

    .line 242
    move/from16 v0, v46

    int-to-double v0, v0

    move-wide/from16 v53, v0

    sub-double v33, v53, v20

    .line 243
    const-wide/high16 v53, 0x4000000000000000L    # 2.0

    move-wide/from16 v0, v31

    move-wide/from16 v2, v53

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v53

    const-wide/high16 v55, 0x4000000000000000L    # 2.0

    move-wide/from16 v0, v33

    move-wide/from16 v2, v55

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v55

    add-double v53, v53, v55

    invoke-static/range {v53 .. v54}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v25

    .line 244
    .local v25, "distance":D
    const/16 v4, 0xa

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v9, 0x13

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v22

    .line 245
    .local v22, "defSpeed":I
    move-object/from16 v0, p0

    iget v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingSpeed:I

    mul-int v4, v4, v22

    int-to-double v0, v4

    move-wide/from16 v53, v0

    div-double v53, v13, v53

    div-double v47, v25, v53

    .line 246
    .local v47, "time":D
    const-wide v53, 0x408f400000000000L    # 1000.0

    mul-double v53, v53, v47

    move-wide/from16 v0, v53

    double-to-int v4, v0

    move-object/from16 v0, v37

    invoke-virtual {v0, v4}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->setTimeToTarget(I)V

    .line 247
    invoke-virtual/range {v37 .. v37}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;->prepareMoving()V

    .line 248
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingPositioners:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-static/range {v29 .. v29}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v0, v37

    invoke-virtual {v4, v9, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 249
    move-object/from16 v0, p0

    iget v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mFlingSpeed:I

    iput v4, v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mRounds:I

    .line 252
    const/16 v40, 0x2

    .line 253
    .local v40, "revolution":I
    move/from16 v0, v46

    int-to-double v0, v0

    move-wide/from16 v53, v0

    sub-double v53, v20, v53

    move/from16 v0, v45

    int-to-double v0, v0

    move-wide/from16 v55, v0

    sub-double v55, v18, v55

    invoke-static/range {v53 .. v56}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v53

    invoke-static/range {v53 .. v54}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v10

    .line 254
    .local v10, "alpha":D
    const-wide v53, 0x4046800000000000L    # 45.0

    cmpl-double v4, v10, v53

    if-ltz v4, :cond_9

    const-wide v53, 0x4060e00000000000L    # 135.0

    cmpg-double v4, v10, v53

    if-gez v4, :cond_9

    .line 256
    move/from16 v0, v46

    int-to-double v0, v0

    move-wide/from16 v53, v0

    sub-double v53, v53, v20

    move/from16 v0, v45

    int-to-double v0, v0

    move-wide/from16 v55, v0

    sub-double v55, v55, v18

    div-double v53, v53, v55

    move-wide/from16 v0, v20

    neg-double v0, v0

    move-wide/from16 v55, v0

    div-double v53, v53, v55

    add-double v53, v53, v18

    move-wide/from16 v0, v53

    double-to-int v0, v0

    move/from16 v43, v0

    .line 257
    .local v43, "sourceX":I
    move-object/from16 v0, p0

    iget v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mWidth:I

    div-int/lit8 v4, v4, 0x2

    move/from16 v0, v43

    if-ge v0, v4, :cond_8

    .line 258
    const/16 v40, 0x2

    .line 288
    .end local v43    # "sourceX":I
    :goto_3
    iget-object v4, v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v9, 0x18

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static/range {v40 .. v40}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v53

    move-object/from16 v0, v53

    invoke-virtual {v4, v9, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 293
    .end local v10    # "alpha":D
    .end local v13    # "circumference":D
    .end local v22    # "defSpeed":I
    .end local v23    # "diffRadius":D
    .end local v25    # "distance":D
    .end local v31    # "lenX":D
    .end local v33    # "lenY":D
    .end local v35    # "longRadius":D
    .end local v37    # "mPoint":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;
    .end local v40    # "revolution":I
    .end local v41    # "shortRadius":D
    .end local v45    # "targetX":I
    .end local v46    # "targetY":I
    .end local v47    # "time":D
    :goto_4
    const/4 v4, 0x3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v9, 0x0

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 295
    const/16 v39, 0x1

    .line 299
    :cond_6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    .line 300
    .local v16, "currentTime":J
    iget-object v4, v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v9, 0x10

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/16 v53, 0x0

    invoke-static/range {v53 .. v53}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v53

    move-object/from16 v0, v53

    invoke-virtual {v4, v9, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v30

    .line 301
    .local v30, "isSingleTap":Z
    if-eqz v30, :cond_11

    .line 302
    iget-wide v0, v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mCatchTime:J

    move-wide/from16 v53, v0

    sub-long v53, v16, v53

    sget v4, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->DOUBLE_TAP_TIMEOUT:I

    int-to-long v0, v4

    move-wide/from16 v55, v0

    cmp-long v4, v53, v55

    if-gez v4, :cond_7

    .line 304
    iget-object v4, v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v9, 0x10

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/16 v53, 0x1

    invoke-static/range {v53 .. v53}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v53

    move-object/from16 v0, v53

    invoke-virtual {v4, v9, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 306
    move-wide/from16 v0, v16

    iput-wide v0, v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mCatchTime:J

    .line 307
    move-object/from16 v0, v38

    iget-object v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mKey:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    move-object/from16 v0, p0

    iput v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mSingleTapKey:I

    .line 325
    :cond_7
    :goto_5
    const/4 v4, 0x0

    iput-boolean v4, v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mIsCatch:Z

    .line 204
    add-int/lit8 v29, v29, 0x1

    goto/16 :goto_2

    .line 260
    .end local v16    # "currentTime":J
    .end local v30    # "isSingleTap":Z
    .restart local v10    # "alpha":D
    .restart local v13    # "circumference":D
    .restart local v22    # "defSpeed":I
    .restart local v23    # "diffRadius":D
    .restart local v25    # "distance":D
    .restart local v31    # "lenX":D
    .restart local v33    # "lenY":D
    .restart local v35    # "longRadius":D
    .restart local v37    # "mPoint":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;
    .restart local v40    # "revolution":I
    .restart local v41    # "shortRadius":D
    .restart local v43    # "sourceX":I
    .restart local v45    # "targetX":I
    .restart local v46    # "targetY":I
    .restart local v47    # "time":D
    :cond_8
    const/16 v40, 0x1

    goto :goto_3

    .line 262
    .end local v43    # "sourceX":I
    :cond_9
    const-wide v53, -0x3fb9800000000000L    # -45.0

    cmpg-double v4, v10, v53

    if-gtz v4, :cond_b

    const-wide v53, -0x3f9f200000000000L    # -135.0

    cmpl-double v4, v10, v53

    if-lez v4, :cond_b

    .line 264
    move/from16 v0, v46

    int-to-double v0, v0

    move-wide/from16 v53, v0

    sub-double v53, v53, v20

    move/from16 v0, v45

    int-to-double v0, v0

    move-wide/from16 v55, v0

    sub-double v55, v55, v18

    div-double v53, v53, v55

    move-wide/from16 v0, v20

    neg-double v0, v0

    move-wide/from16 v55, v0

    div-double v53, v53, v55

    add-double v53, v53, v18

    move-wide/from16 v0, v53

    double-to-int v0, v0

    move/from16 v43, v0

    .line 265
    .restart local v43    # "sourceX":I
    move-object/from16 v0, p0

    iget v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mWidth:I

    div-int/lit8 v4, v4, 0x2

    move/from16 v0, v43

    if-ge v0, v4, :cond_a

    .line 266
    const/16 v40, 0x1

    goto/16 :goto_3

    .line 268
    :cond_a
    const/16 v40, 0x2

    goto/16 :goto_3

    .line 270
    .end local v43    # "sourceX":I
    :cond_b
    const-wide v53, 0x4060e00000000000L    # 135.0

    cmpl-double v4, v10, v53

    if-gtz v4, :cond_c

    const-wide v53, -0x3f9f200000000000L    # -135.0

    cmpg-double v4, v10, v53

    if-gtz v4, :cond_e

    .line 272
    :cond_c
    move/from16 v0, v46

    int-to-double v0, v0

    move-wide/from16 v53, v0

    sub-double v53, v53, v20

    move/from16 v0, v45

    int-to-double v0, v0

    move-wide/from16 v55, v0

    sub-double v55, v55, v18

    div-double v53, v53, v55

    move-wide/from16 v0, v18

    neg-double v0, v0

    move-wide/from16 v55, v0

    mul-double v53, v53, v55

    add-double v53, v53, v20

    move-wide/from16 v0, v53

    double-to-int v0, v0

    move/from16 v44, v0

    .line 273
    .local v44, "sourceY":I
    move-object/from16 v0, p0

    iget v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mHeight:I

    div-int/lit8 v4, v4, 0x2

    move/from16 v0, v44

    if-ge v0, v4, :cond_d

    .line 274
    const/16 v40, 0x2

    goto/16 :goto_3

    .line 276
    :cond_d
    const/16 v40, 0x1

    goto/16 :goto_3

    .line 280
    .end local v44    # "sourceY":I
    :cond_e
    move/from16 v0, v46

    int-to-double v0, v0

    move-wide/from16 v53, v0

    sub-double v53, v53, v20

    move/from16 v0, v45

    int-to-double v0, v0

    move-wide/from16 v55, v0

    sub-double v55, v55, v18

    div-double v53, v53, v55

    move-wide/from16 v0, v18

    neg-double v0, v0

    move-wide/from16 v55, v0

    mul-double v53, v53, v55

    add-double v53, v53, v20

    move-wide/from16 v0, v53

    double-to-int v0, v0

    move/from16 v44, v0

    .line 281
    .restart local v44    # "sourceY":I
    move-object/from16 v0, p0

    iget v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mHeight:I

    div-int/lit8 v4, v4, 0x2

    move/from16 v0, v44

    if-ge v0, v4, :cond_f

    .line 282
    const/16 v40, 0x1

    goto/16 :goto_3

    .line 284
    :cond_f
    const/16 v40, 0x2

    goto/16 :goto_3

    .line 291
    .end local v10    # "alpha":D
    .end local v13    # "circumference":D
    .end local v22    # "defSpeed":I
    .end local v23    # "diffRadius":D
    .end local v25    # "distance":D
    .end local v31    # "lenX":D
    .end local v33    # "lenY":D
    .end local v35    # "longRadius":D
    .end local v37    # "mPoint":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/MovablePoint;
    .end local v40    # "revolution":I
    .end local v41    # "shortRadius":D
    .end local v44    # "sourceY":I
    .end local v45    # "targetX":I
    .end local v46    # "targetY":I
    .end local v47    # "time":D
    :cond_10
    const/4 v4, 0x2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v9, 0x0

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    move-object/from16 v0, p3

    invoke-virtual {v0, v4, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_4

    .line 310
    .restart local v16    # "currentTime":J
    .restart local v30    # "isSingleTap":Z
    :cond_11
    iget-wide v0, v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mCatchTime:J

    move-wide/from16 v53, v0

    sub-long v53, v16, v53

    sget v4, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->LONG_PRESS_TIMEOUT:I

    int-to-long v0, v4

    move-wide/from16 v55, v0

    cmp-long v4, v53, v55

    if-gez v4, :cond_12

    .line 312
    iget-object v4, v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v9, 0x10

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/16 v53, 0x1

    invoke-static/range {v53 .. v53}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v53

    move-object/from16 v0, v53

    invoke-virtual {v4, v9, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 313
    move-wide/from16 v0, v16

    iput-wide v0, v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mCatchTime:J

    .line 314
    move-object/from16 v0, v38

    iget-object v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mKey:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    move-object/from16 v0, p0

    iput v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mSingleTapKey:I

    goto/16 :goto_5

    .line 316
    :cond_12
    iget-boolean v4, v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mIsCatch:Z

    if-eqz v4, :cond_7

    .line 317
    iget-object v4, v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/4 v9, 0x1

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/16 v53, 0x0

    invoke-static/range {v53 .. v53}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v53

    move-object/from16 v0, v53

    invoke-virtual {v4, v9, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 318
    iget-object v4, v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v9, 0x12

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-wide/16 v53, 0x0

    invoke-static/range {v53 .. v54}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v53

    move-object/from16 v0, v53

    invoke-virtual {v4, v9, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 319
    iget-object v9, v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    move-object/from16 v4, p0

    invoke-direct/range {v4 .. v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->calcManualAngle(DDLcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V

    goto/16 :goto_5

    .line 335
    .end local v12    # "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    .end local v16    # "currentTime":J
    .end local v18    # "cx":D
    .end local v20    # "cy":D
    .end local v29    # "i":I
    .end local v30    # "isSingleTap":Z
    .end local v38    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    :pswitch_2
    const/16 v29, 0x0

    .restart local v29    # "i":I
    :goto_6
    move/from16 v0, v29

    if-ge v0, v15, :cond_0

    .line 336
    move-object/from16 v0, p2

    move/from16 v1, v29

    invoke-virtual {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->get(I)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    move-result-object v38

    .line 337
    .restart local v38    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    move-object/from16 v0, v38

    iget-object v12, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mObject:Ljava/lang/Object;

    check-cast v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;

    .line 338
    .restart local v12    # "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    iget-boolean v4, v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mIsCatch:Z

    if-eqz v4, :cond_13

    .line 340
    move-object/from16 v0, p0

    iget v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mWidth:I

    div-int/lit8 v28, v4, 0x2

    .line 341
    .restart local v28    # "hw":I
    move-object/from16 v0, p0

    iget v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->mHeight:I

    div-int/lit8 v27, v4, 0x2

    .line 342
    .restart local v27    # "hh":I
    move/from16 v0, v28

    int-to-double v0, v0

    move-wide/from16 v53, v0

    sub-double v49, v5, v53

    .line 343
    .restart local v49    # "xx":D
    move/from16 v0, v27

    int-to-double v0, v0

    move-wide/from16 v53, v0

    sub-double v51, v7, v53

    .line 344
    .restart local v51    # "yy":D
    iget-object v4, v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v9, 0xb

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-wide/from16 v0, v49

    double-to-int v0, v0

    move/from16 v53, v0

    invoke-static/range {v53 .. v53}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v53

    move-object/from16 v0, v53

    invoke-virtual {v4, v9, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 345
    iget-object v4, v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v9, 0xc

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-wide/from16 v0, v51

    double-to-int v0, v0

    move/from16 v53, v0

    invoke-static/range {v53 .. v53}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v53

    move-object/from16 v0, v53

    invoke-virtual {v4, v9, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 347
    const/16 v39, 0x1

    .line 348
    goto/16 :goto_0

    .line 335
    .end local v27    # "hh":I
    .end local v28    # "hw":I
    .end local v49    # "xx":D
    .end local v51    # "yy":D
    :cond_13
    add-int/lit8 v29, v29, 0x1

    goto :goto_6

    .line 176
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method
