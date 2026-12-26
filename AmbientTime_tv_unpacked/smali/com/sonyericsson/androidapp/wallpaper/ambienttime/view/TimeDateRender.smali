.class public final Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;
.super Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;
.source "TimeDateRender.java"


# static fields
.field private static final CLOCK_COLOR_A:I = 0xff

.field private static final CLOCK_COLOR_B:I = 0xff

.field private static final CLOCK_COLOR_G:I = 0xff

.field private static final CLOCK_COLOR_R:I = 0xff

.field private static final COLON_ALPHA_DECREASE:D = 0.4

.field private static final FADE_TIME:I = 0x1f4

.field private static final FONT_ALPHA_DATE:F = 0.8f

.field private static final FONT_ALPHA_YEAR:F = 0.5f

.field private static final FONT_SIZE_DATE:F = 20.0f

.field public static final HOUR_DISPLAY_12:I = 0xc

.field public static final HOUR_DISPLAY_24:I = 0x18

.field private static final PADDING_NONE:I = 0x0

.field private static final PADDING_SPACE:I = 0x2


# instance fields
.field protected mBeforDay:I

.field protected mBeforMonth:I

.field protected mBeforYear:I

.field protected mCalendar:Ljava/util/Calendar;

.field protected mClockPaint:Landroid/graphics/Paint;

.field protected mDatePaint:Landroid/graphics/Paint;

.field private mDisplayBuffer:Landroid/graphics/Bitmap;

.field private mDisplayCanvas:Landroid/graphics/Canvas;

.field private mDisplayCanvasHeight:I

.field private mDisplayCanvasId:[I

.field private mDisplayCanvasWidth:I

.field private mDisplayHour:I

.field private mLocale:Ljava/util/Locale;

.field private mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation
.end field

.field protected mRes:Landroid/content/res/Resources;

.field private mResetTexture:Z

.field private mResumeTime:J

.field protected mScale:D

.field protected mWorkDstRect:Landroid/graphics/Rect;

.field protected mWorkSrcRect:Landroid/graphics/Rect;


# direct methods
.method protected constructor <init>()V
    .locals 1

    .prologue
    .line 94
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;-><init>()V

    .line 78
    const/16 v0, 0xc

    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayHour:I

    .line 86
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasId:[I

    .line 88
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mResetTexture:Z

    .line 95
    return-void
.end method

.method public constructor <init>(Landroid/content/res/Resources;)V
    .locals 1
    .param p1, "res"    # Landroid/content/res/Resources;

    .prologue
    .line 101
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;-><init>()V

    .line 78
    const/16 v0, 0xc

    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayHour:I

    .line 86
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasId:[I

    .line 88
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mResetTexture:Z

    .line 102
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mCalendar:Ljava/util/Calendar;

    .line 103
    iput-object p1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mRes:Landroid/content/res/Resources;

    .line 105
    invoke-virtual {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->init()V

    .line 106
    return-void
.end method

.method private checkRecycleTexture()Z
    .locals 7

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 702
    iget-object v5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mCalendar:Ljava/util/Calendar;

    invoke-virtual {v5, v4}, Ljava/util/Calendar;->get(I)I

    move-result v2

    .line 703
    .local v2, "year":I
    iget-object v5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mCalendar:Ljava/util/Calendar;

    const/4 v6, 0x2

    invoke-virtual {v5, v6}, Ljava/util/Calendar;->get(I)I

    move-result v1

    .line 704
    .local v1, "month":I
    iget-object v5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mCalendar:Ljava/util/Calendar;

    const/4 v6, 0x5

    invoke-virtual {v5, v6}, Ljava/util/Calendar;->get(I)I

    move-result v0

    .line 706
    .local v0, "day":I
    iget v5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mBeforYear:I

    if-ne v5, v2, :cond_0

    iget v5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mBeforMonth:I

    if-ne v5, v1, :cond_0

    iget v5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mBeforDay:I

    if-ne v5, v0, :cond_0

    iget-boolean v5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mResetTexture:Z

    if-eqz v5, :cond_1

    .line 707
    :cond_0
    iput v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mBeforYear:I

    .line 708
    iput v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mBeforMonth:I

    .line 709
    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mBeforDay:I

    .line 710
    iput-boolean v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mResetTexture:Z

    move v3, v4

    .line 714
    :cond_1
    return v3
.end method

.method private drawDate(Ljavax/microedition/khronos/opengles/GL10;Landroid/graphics/Canvas;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V
    .locals 39
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "canvas"    # Landroid/graphics/Canvas;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/microedition/khronos/opengles/GL10;",
            "Landroid/graphics/Canvas;",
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
    .line 475
    .local p3, "params":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    .local p4, "attributes":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Ljava/lang/Object;>;"
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mLocale:Ljava/util/Locale;

    if-eqz v3, :cond_2

    .line 476
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mLocale:Ljava/util/Locale;

    invoke-virtual {v3}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v3

    const-string v4, "en"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mLocale:Ljava/util/Locale;

    invoke-virtual {v3}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v3

    .line 477
    const-string v4, "ja"

    .line 476
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 478
    :cond_0
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mCalendar:Ljava/util/Calendar;

    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v26

    .line 479
    .local v26, "month":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mCalendar:Ljava/util/Calendar;

    const/4 v4, 0x5

    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v23

    .line 480
    .local v23, "day":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mCalendar:Ljava/util/Calendar;

    const/4 v4, 0x7

    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v3

    add-int/lit8 v30, v3, -0x1

    .line 481
    .local v30, "week":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mCalendar:Ljava/util/Calendar;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v38

    .line 484
    .local v38, "year":I
    add-int/lit8 v3, v26, 0x13

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-object/from16 v0, p3

    invoke-virtual {v0, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;

    iget-object v3, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v3, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    float-to-int v0, v3

    move/from16 v27, v0

    .line 485
    .local v27, "monthWidth":I
    add-int/lit8 v3, v30, 0xc

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-object/from16 v0, p3

    invoke-virtual {v0, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;

    iget-object v3, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v3, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    float-to-int v0, v3

    move/from16 v31, v0

    .line 487
    .local v31, "weekWidth":I
    move-object/from16 v0, p0

    iget v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWidth:I

    int-to-double v3, v3

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    div-double v34, v3, v5

    .line 488
    .local v34, "x":D
    move-object/from16 v0, p0

    iget v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mHeight:I

    int-to-double v3, v3

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    div-double/2addr v3, v5

    const-wide/high16 v5, 0x4050000000000000L    # 64.0

    move-object/from16 v0, p0

    iget-wide v7, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mScale:D

    mul-double/2addr v5, v7

    add-double v36, v3, v5

    .line 491
    .local v36, "y":D
    const/16 v3, 0xa

    move/from16 v0, v23

    if-ge v0, v3, :cond_1

    const/16 v21, 0x1

    .line 492
    .local v21, "dateLen":I
    :goto_0
    move/from16 v0, v31

    int-to-double v4, v0

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    add-int/lit8 v6, v30, 0xc

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v3, v6}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v6

    add-double/2addr v4, v6

    .line 493
    const/16 v3, 0x1f

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-object/from16 v0, p3

    invoke-virtual {v0, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;

    iget-object v3, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v3, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    float-to-double v6, v3

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    .line 494
    const/16 v8, 0x1f

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v3, v8}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v8

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    mul-double/2addr v8, v10

    sub-double/2addr v6, v8

    .line 495
    move/from16 v0, v21

    int-to-double v8, v0

    mul-double/2addr v6, v8

    .line 492
    add-double v3, v4, v6

    .line 495
    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    div-double/2addr v3, v5

    sub-double v34, v34, v3

    .line 497
    add-int/lit8 v6, v30, 0xc

    move-wide/from16 v0, v34

    double-to-int v7, v0

    move-wide/from16 v0, v36

    double-to-int v8, v0

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDatePaint:Landroid/graphics/Paint;

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move-object/from16 v5, p3

    invoke-direct/range {v3 .. v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->drawParts(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;IIILandroid/graphics/Paint;)V

    .line 500
    move/from16 v0, v31

    int-to-double v3, v0

    add-double v34, v34, v3

    .line 501
    const/16 v7, 0x1f

    const/4 v8, 0x0

    .line 502
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v4, 0x1f

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v9

    move-wide/from16 v0, v34

    double-to-int v11, v0

    move-wide/from16 v0, v36

    double-to-int v12, v0

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDatePaint:Landroid/graphics/Paint;

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move-object/from16 v5, p3

    move/from16 v6, v23

    .line 501
    invoke-direct/range {v3 .. v13}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->drawNumber(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;IIIDIILandroid/graphics/Paint;)V

    .line 505
    move-object/from16 v0, p0

    iget v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mHeight:I

    int-to-double v3, v3

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    div-double/2addr v3, v5

    const-wide v5, 0x405a7e147ae147aeL    # 105.97

    move-object/from16 v0, p0

    iget-wide v7, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mScale:D

    mul-double/2addr v5, v7

    add-double v36, v3, v5

    .line 506
    move-object/from16 v0, p0

    iget v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWidth:I

    int-to-double v3, v3

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    div-double v4, v3, v5

    .line 507
    move/from16 v0, v27

    int-to-double v6, v0

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    add-int/lit8 v8, v26, 0x13

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v3, v8}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v8

    add-double/2addr v6, v8

    .line 508
    const/16 v3, 0x29

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-object/from16 v0, p3

    invoke-virtual {v0, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;

    iget-object v3, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v3, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    float-to-double v8, v3

    const-wide/high16 v10, 0x4010000000000000L    # 4.0

    mul-double/2addr v8, v10

    .line 507
    add-double/2addr v6, v8

    .line 508
    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    .line 507
    div-double/2addr v6, v8

    .line 506
    sub-double v34, v4, v6

    .line 509
    add-int/lit8 v6, v26, 0x13

    move-wide/from16 v0, v34

    double-to-int v7, v0

    move-wide/from16 v0, v36

    double-to-int v8, v0

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDatePaint:Landroid/graphics/Paint;

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move-object/from16 v5, p3

    invoke-direct/range {v3 .. v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->drawParts(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;IIILandroid/graphics/Paint;)V

    .line 512
    move/from16 v0, v27

    int-to-double v3, v0

    add-double v34, v34, v3

    .line 513
    const/16 v7, 0x29

    const/4 v8, 0x2

    .line 514
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v4, 0x29

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v9

    move-wide/from16 v0, v34

    double-to-int v11, v0

    move-wide/from16 v0, v36

    double-to-int v12, v0

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDatePaint:Landroid/graphics/Paint;

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move-object/from16 v5, p3

    move/from16 v6, v38

    .line 513
    invoke-direct/range {v3 .. v13}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->drawNumber(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;IIIDIILandroid/graphics/Paint;)V

    .line 571
    .end local v21    # "dateLen":I
    .end local v23    # "day":I
    .end local v26    # "month":I
    .end local v27    # "monthWidth":I
    .end local v30    # "week":I
    .end local v31    # "weekWidth":I
    .end local v34    # "x":D
    .end local v36    # "y":D
    .end local v38    # "year":I
    :goto_1
    return-void

    .line 491
    .restart local v23    # "day":I
    .restart local v26    # "month":I
    .restart local v27    # "monthWidth":I
    .restart local v30    # "week":I
    .restart local v31    # "weekWidth":I
    .restart local v34    # "x":D
    .restart local v36    # "y":D
    .restart local v38    # "year":I
    :cond_1
    const/16 v21, 0x2

    goto/16 :goto_0

    .line 516
    .end local v23    # "day":I
    .end local v26    # "month":I
    .end local v27    # "monthWidth":I
    .end local v30    # "week":I
    .end local v31    # "weekWidth":I
    .end local v34    # "x":D
    .end local v36    # "y":D
    .end local v38    # "year":I
    :cond_2
    invoke-direct/range {p0 .. p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->checkRecycleTexture()Z

    move-result v3

    if-nez v3, :cond_3

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDatePaint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getAlpha()I

    move-result v3

    const/16 v4, 0xff

    if-eq v3, v4, :cond_4

    .line 518
    :cond_3
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayBuffer:Landroid/graphics/Bitmap;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 521
    const v24, 0x10012

    .line 522
    .local v24, "flags":I
    const/16 v3, 0x50

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-object/from16 v0, p4

    invoke-virtual {v0, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v20

    check-cast v20, Landroid/content/Context;

    .line 523
    .local v20, "context":Landroid/content/Context;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mCalendar:Ljava/util/Calendar;

    invoke-virtual {v3}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v3

    move-object/from16 v0, v20

    move/from16 v1, v24

    invoke-static {v0, v3, v4, v1}, Landroid/text/format/DateUtils;->formatDateTime(Landroid/content/Context;JI)Ljava/lang/String;

    move-result-object v22

    .line 525
    .local v22, "dateString":Ljava/lang/String;
    invoke-virtual/range {v22 .. v22}, Ljava/lang/String;->length()I

    move-result v3

    new-array v0, v3, [F

    move-object/from16 v33, v0

    .line 526
    .local v33, "widths":[F
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDatePaint:Landroid/graphics/Paint;

    move-object/from16 v0, v22

    move-object/from16 v1, v33

    invoke-virtual {v3, v0, v1}, Landroid/graphics/Paint;->getTextWidths(Ljava/lang/String;[F)I

    .line 527
    const/16 v29, 0x0

    .line 528
    .local v29, "stringWidth":F
    move-object/from16 v0, v33

    array-length v4, v0

    const/4 v3, 0x0

    :goto_2
    if-lt v3, v4, :cond_5

    .line 531
    move-object/from16 v0, p0

    iget v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasWidth:I

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float v19, v3, v4

    .line 532
    .local v19, "centerW":F
    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v29, v3

    sub-float v34, v19, v3

    .line 534
    .local v34, "x":F
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDatePaint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v25

    .line 536
    .local v25, "fm":Landroid/graphics/Paint$FontMetrics;
    move-object/from16 v0, p0

    iget v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasHeight:I

    int-to-double v3, v3

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    div-double/2addr v3, v5

    move-object/from16 v0, v25

    iget v5, v0, Landroid/graphics/Paint$FontMetrics;->bottom:F

    float-to-double v5, v5

    sub-double/2addr v3, v5

    const-wide v5, 0x4012ae147ae147aeL    # 4.67

    move-object/from16 v0, p0

    iget-wide v7, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mScale:D

    mul-double/2addr v5, v7

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    div-double/2addr v5, v7

    sub-double v36, v3, v5

    .line 537
    .restart local v36    # "y":D
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDatePaint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getAlpha()I

    move-result v28

    .line 538
    .local v28, "oldAlpha":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDatePaint:Landroid/graphics/Paint;

    move/from16 v0, v28

    int-to-float v4, v0

    const v5, 0x3f4ccccd    # 0.8f

    mul-float/2addr v4, v5

    float-to-int v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 539
    move-wide/from16 v0, v36

    double-to-float v3, v0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDatePaint:Landroid/graphics/Paint;

    move-object/from16 v0, p2

    move-object/from16 v1, v22

    move/from16 v2, v34

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 542
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mCalendar:Ljava/util/Calendar;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v24

    .line 543
    invoke-static/range {v24 .. v24}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v22

    .line 544
    invoke-virtual/range {v22 .. v22}, Ljava/lang/String;->length()I

    move-result v3

    new-array v0, v3, [F

    move-object/from16 v33, v0

    .line 545
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDatePaint:Landroid/graphics/Paint;

    move-object/from16 v0, v22

    move-object/from16 v1, v33

    invoke-virtual {v3, v0, v1}, Landroid/graphics/Paint;->getTextWidths(Ljava/lang/String;[F)I

    .line 546
    const/16 v29, 0x0

    .line 547
    move-object/from16 v0, v33

    array-length v4, v0

    const/4 v3, 0x0

    :goto_3
    if-lt v3, v4, :cond_6

    .line 550
    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v29, v3

    sub-float v34, v19, v3

    .line 551
    move-object/from16 v0, p0

    iget v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasHeight:I

    int-to-double v3, v3

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    div-double/2addr v3, v5

    const-wide v5, 0x4012ae147ae147aeL    # 4.67

    move-object/from16 v0, p0

    iget-wide v7, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mScale:D

    mul-double/2addr v5, v7

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    div-double/2addr v5, v7

    add-double/2addr v3, v5

    move-object/from16 v0, v25

    iget v5, v0, Landroid/graphics/Paint$FontMetrics;->top:F

    neg-float v5, v5

    float-to-double v5, v5

    add-double v36, v3, v5

    .line 552
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDatePaint:Landroid/graphics/Paint;

    move/from16 v0, v28

    int-to-float v4, v0

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v4, v5

    float-to-int v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 553
    move-wide/from16 v0, v36

    double-to-float v3, v0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDatePaint:Landroid/graphics/Paint;

    move-object/from16 v0, p2

    move-object/from16 v1, v22

    move/from16 v2, v34

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 554
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDatePaint:Landroid/graphics/Paint;

    move/from16 v0, v28

    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 556
    const/16 v3, 0xde1

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasId:[I

    const/4 v5, 0x0

    aget v4, v4, v5

    move-object/from16 v0, p1

    invoke-interface {v0, v3, v4}, Ljavax/microedition/khronos/opengles/GL10;->glBindTexture(II)V

    .line 557
    const/16 v3, 0xcf5

    const/4 v4, 0x4

    move-object/from16 v0, p1

    invoke-interface {v0, v3, v4}, Ljavax/microedition/khronos/opengles/GL10;->glPixelStorei(II)V

    .line 559
    const/16 v3, 0xde1

    const/4 v4, 0x0

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayBuffer:Landroid/graphics/Bitmap;

    const/4 v6, 0x0

    invoke-static {v3, v4, v5, v6}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V

    .line 561
    const/16 v3, 0xde1

    const/16 v4, 0x2801

    const v5, 0x46180400    # 9729.0f

    move-object/from16 v0, p1

    invoke-interface {v0, v3, v4, v5}, Ljavax/microedition/khronos/opengles/GL10;->glTexParameterf(IIF)V

    .line 562
    const/16 v3, 0xde1

    const/16 v4, 0x2800

    const v5, 0x46180400    # 9729.0f

    move-object/from16 v0, p1

    invoke-interface {v0, v3, v4, v5}, Ljavax/microedition/khronos/opengles/GL10;->glTexParameterf(IIF)V

    .line 563
    const/16 v3, 0xde1

    const/4 v4, 0x0

    move-object/from16 v0, p1

    invoke-interface {v0, v3, v4}, Ljavax/microedition/khronos/opengles/GL10;->glBindTexture(II)V

    .line 566
    .end local v19    # "centerW":F
    .end local v20    # "context":Landroid/content/Context;
    .end local v22    # "dateString":Ljava/lang/String;
    .end local v24    # "flags":I
    .end local v25    # "fm":Landroid/graphics/Paint$FontMetrics;
    .end local v28    # "oldAlpha":I
    .end local v29    # "stringWidth":F
    .end local v33    # "widths":[F
    .end local v34    # "x":F
    .end local v36    # "y":D
    :cond_4
    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v0, p0

    iget v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasWidth:I

    int-to-float v6, v3

    move-object/from16 v0, p0

    iget v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasHeight:I

    int-to-float v7, v3

    .line 567
    move-object/from16 v0, p0

    iget v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWidth:I

    div-int/lit8 v3, v3, 0x2

    move-object/from16 v0, p0

    iget v8, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasWidth:I

    div-int/lit8 v8, v8, 0x2

    sub-int/2addr v3, v8

    int-to-float v8, v3

    move-object/from16 v0, p0

    iget v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mHeight:I

    div-int/lit8 v3, v3, 0x2

    const-wide v9, 0x404f55c28f5c28f6L    # 62.67

    move-object/from16 v0, p0

    iget-wide v11, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mScale:D

    mul-double/2addr v9, v11

    double-to-int v9, v9

    add-int/2addr v3, v9

    int-to-float v9, v3

    .line 568
    move-object/from16 v0, p0

    iget v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasWidth:I

    int-to-float v10, v3

    move-object/from16 v0, p0

    iget v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasHeight:I

    int-to-float v11, v3

    move-object/from16 v0, p0

    iget v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWidth:I

    int-to-float v12, v3

    move-object/from16 v0, p0

    iget v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mHeight:I

    int-to-float v13, v3

    const/16 v14, 0xff

    const/16 v15, 0xff

    .line 569
    const/16 v16, 0xff

    const/16 v17, 0xff

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasId:[I

    const/16 v18, 0x0

    aget v18, v3, v18

    move-object/from16 v3, p1

    .line 566
    invoke-static/range {v3 .. v18}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->drawTexture(Ljavax/microedition/khronos/opengles/GL10;FFFFFFFFFFIIIII)V

    goto/16 :goto_1

    .line 528
    .restart local v20    # "context":Landroid/content/Context;
    .restart local v22    # "dateString":Ljava/lang/String;
    .restart local v24    # "flags":I
    .restart local v29    # "stringWidth":F
    .restart local v33    # "widths":[F
    :cond_5
    aget v32, v33, v3

    .line 529
    .local v32, "width":F
    add-float v29, v29, v32

    .line 528
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_2

    .line 547
    .end local v32    # "width":F
    .restart local v19    # "centerW":F
    .restart local v25    # "fm":Landroid/graphics/Paint$FontMetrics;
    .restart local v28    # "oldAlpha":I
    .restart local v34    # "x":F
    .restart local v36    # "y":D
    :cond_6
    aget v32, v33, v3

    .line 548
    .restart local v32    # "width":F
    add-float v29, v29, v32

    .line 547
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_3
.end method

.method private drawNumber(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;IIIDIILandroid/graphics/Paint;)V
    .locals 29
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p3, "num"    # I
    .param p4, "numpos"    # I
    .param p5, "do0padding"    # I
    .param p6, "offset"    # D
    .param p8, "tlx"    # I
    .param p9, "tly"    # I
    .param p10, "p"    # Landroid/graphics/Paint;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/microedition/khronos/opengles/GL10;",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray",
            "<",
            "Ljava/lang/Integer;",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;",
            ">;IIIDII",
            "Landroid/graphics/Paint;",
            ")V"
        }
    .end annotation

    .prologue
    .line 595
    .local p2, "params":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v22

    .line 596
    .local v22, "numStr":Ljava/lang/String;
    const/16 v2, 0xa

    move/from16 v0, p3

    if-ge v0, v2, :cond_0

    .line 597
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "0"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v22

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v22

    .line 599
    :cond_0
    invoke-virtual/range {v22 .. v22}, Ljava/lang/String;->length()I

    move-result v19

    .line 601
    .local v19, "digit":I
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v0, p2

    invoke-virtual {v0, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;

    iget-object v2, v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mPhycicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v2, v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    float-to-int v0, v2

    move/from16 v27, v0

    .line 602
    .local v27, "sw":I
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v0, p2

    invoke-virtual {v0, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;

    iget-object v2, v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mPhycicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v2, v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mY:F

    float-to-int v0, v2

    move/from16 v25, v0

    .line 603
    .local v25, "sh":I
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v0, p2

    invoke-virtual {v0, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;

    iget-object v2, v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v2, v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    float-to-int v0, v2

    move/from16 v28, v0

    .line 604
    .local v28, "w":I
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v0, p2

    invoke-virtual {v0, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;

    iget-object v2, v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v2, v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mY:F

    float-to-int v0, v2

    move/from16 v20, v0

    .line 606
    .local v20, "h":I
    const/16 v26, 0x0

    .line 607
    .local v26, "skipDigit":I
    const/16 v21, 0x0

    .local v21, "i":I
    :goto_0
    move/from16 v0, v21

    move/from16 v1, v19

    if-lt v0, v1, :cond_1

    .line 636
    return-void

    .line 608
    :cond_1
    add-int/lit8 v2, v21, 0x1

    move-object/from16 v0, v22

    move/from16 v1, v21

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v24

    .line 609
    .local v24, "s":Ljava/lang/String;
    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v23

    .line 612
    .local v23, "part":I
    if-nez v21, :cond_2

    if-nez v23, :cond_2

    const/4 v2, 0x2

    move/from16 v0, p5

    if-ne v0, v2, :cond_2

    .line 607
    :goto_1
    add-int/lit8 v21, v21, 0x1

    goto :goto_0

    .line 614
    :cond_2
    if-nez v21, :cond_3

    if-nez v23, :cond_3

    if-nez p5, :cond_3

    .line 615
    add-int/lit8 v26, v26, 0x1

    .line 616
    goto :goto_1

    .line 619
    :cond_3
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWorkSrcRect:Landroid/graphics/Rect;

    const/4 v3, 0x0

    iput v3, v2, Landroid/graphics/Rect;->left:I

    .line 620
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWorkSrcRect:Landroid/graphics/Rect;

    const/4 v3, 0x0

    iput v3, v2, Landroid/graphics/Rect;->top:I

    .line 621
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWorkSrcRect:Landroid/graphics/Rect;

    move/from16 v0, v27

    iput v0, v2, Landroid/graphics/Rect;->right:I

    .line 622
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWorkSrcRect:Landroid/graphics/Rect;

    move/from16 v0, v25

    iput v0, v2, Landroid/graphics/Rect;->bottom:I

    .line 624
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWorkDstRect:Landroid/graphics/Rect;

    mul-int v3, v28, v21

    add-int v3, v3, p8

    mul-int v4, v28, v26

    sub-int/2addr v3, v4

    move/from16 v0, v21

    int-to-double v4, v0

    mul-double v4, v4, p6

    double-to-int v4, v4

    sub-int/2addr v3, v4

    iput v3, v2, Landroid/graphics/Rect;->left:I

    .line 625
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWorkDstRect:Landroid/graphics/Rect;

    move/from16 v0, p9

    iput v0, v2, Landroid/graphics/Rect;->top:I

    .line 626
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWorkDstRect:Landroid/graphics/Rect;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWorkDstRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    add-int v3, v3, v28

    iput v3, v2, Landroid/graphics/Rect;->right:I

    .line 627
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWorkDstRect:Landroid/graphics/Rect;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWorkDstRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    add-int v3, v3, v20

    iput v3, v2, Landroid/graphics/Rect;->bottom:I

    .line 629
    add-int v2, p4, v23

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v0, p2

    invoke-virtual {v0, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;

    iget v0, v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mBitmapTexId:I

    move/from16 v17, v0

    .line 631
    .local v17, "texid":I
    invoke-virtual/range {p10 .. p10}, Landroid/graphics/Paint;->getColor()I

    move-result v18

    .line 632
    .local v18, "color":I
    const/4 v3, 0x0

    const/4 v4, 0x0

    move/from16 v0, v27

    int-to-float v5, v0

    move/from16 v0, v25

    int-to-float v6, v0

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWorkDstRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    int-to-float v7, v2

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWorkDstRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    int-to-float v8, v2

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWorkDstRect:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v9, v2

    .line 633
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWorkDstRect:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v10, v2

    move-object/from16 v0, p0

    iget v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWidth:I

    int-to-float v11, v2

    move-object/from16 v0, p0

    iget v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mHeight:I

    int-to-float v12, v2

    shr-int/lit8 v2, v18, 0x10

    and-int/lit16 v13, v2, 0xff

    shr-int/lit8 v2, v18, 0x8

    and-int/lit16 v14, v2, 0xff

    move/from16 v0, v18

    and-int/lit16 v15, v0, 0xff

    .line 634
    shr-int/lit8 v2, v18, 0x18

    and-int/lit16 v0, v2, 0xff

    move/from16 v16, v0

    move-object/from16 v2, p1

    .line 632
    invoke-static/range {v2 .. v17}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->drawTexture(Ljavax/microedition/khronos/opengles/GL10;FFFFFFFFFFIIIII)V

    goto/16 :goto_1
.end method

.method private drawParts(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;IIILandroid/graphics/Paint;)V
    .locals 21
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p3, "partspos"    # I
    .param p4, "tlx"    # I
    .param p5, "tly"    # I
    .param p6, "p"    # Landroid/graphics/Paint;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/microedition/khronos/opengles/GL10;",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray",
            "<",
            "Ljava/lang/Integer;",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;",
            ">;III",
            "Landroid/graphics/Paint;",
            ")V"
        }
    .end annotation

    .prologue
    .line 654
    .local p2, "params":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object/from16 v0, p2

    invoke-virtual {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;

    .line 655
    .local v17, "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    move-object/from16 v0, v17

    iget-object v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mPhycicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v1, v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    float-to-int v0, v1

    move/from16 v20, v0

    .line 656
    .local v20, "sw":I
    move-object/from16 v0, v17

    iget-object v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mPhycicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v1, v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mY:F

    float-to-int v0, v1

    move/from16 v19, v0

    .line 657
    .local v19, "sh":I
    move-object/from16 v0, v17

    iget v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mBitmapTexId:I

    move/from16 v16, v0

    .line 659
    .local v16, "texid":I
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWorkSrcRect:Landroid/graphics/Rect;

    const/4 v2, 0x0

    iput v2, v1, Landroid/graphics/Rect;->left:I

    .line 660
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWorkSrcRect:Landroid/graphics/Rect;

    const/4 v2, 0x0

    iput v2, v1, Landroid/graphics/Rect;->top:I

    .line 661
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWorkSrcRect:Landroid/graphics/Rect;

    move/from16 v0, v20

    iput v0, v1, Landroid/graphics/Rect;->right:I

    .line 662
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWorkSrcRect:Landroid/graphics/Rect;

    move/from16 v0, v19

    iput v0, v1, Landroid/graphics/Rect;->bottom:I

    .line 664
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWorkDstRect:Landroid/graphics/Rect;

    move/from16 v0, p4

    iput v0, v1, Landroid/graphics/Rect;->left:I

    .line 665
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWorkDstRect:Landroid/graphics/Rect;

    move/from16 v0, p5

    iput v0, v1, Landroid/graphics/Rect;->top:I

    .line 666
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWorkDstRect:Landroid/graphics/Rect;

    move/from16 v0, p4

    int-to-float v2, v0

    move-object/from16 v0, v17

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v3, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    add-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, v1, Landroid/graphics/Rect;->right:I

    .line 667
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWorkDstRect:Landroid/graphics/Rect;

    move/from16 v0, p5

    int-to-float v2, v0

    move-object/from16 v0, v17

    iget-object v3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v3, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mY:F

    add-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, v1, Landroid/graphics/Rect;->bottom:I

    .line 669
    invoke-virtual/range {p6 .. p6}, Landroid/graphics/Paint;->getColor()I

    move-result v18

    .line 671
    .local v18, "color":I
    const/4 v2, 0x0

    const/4 v3, 0x0

    move/from16 v0, v20

    int-to-float v4, v0

    move/from16 v0, v19

    int-to-float v5, v0

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWorkDstRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v6, v1

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWorkDstRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    int-to-float v7, v1

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWorkDstRect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v8, v1

    .line 672
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWorkDstRect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v9, v1

    move-object/from16 v0, p0

    iget v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWidth:I

    int-to-float v10, v1

    move-object/from16 v0, p0

    iget v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mHeight:I

    int-to-float v11, v1

    shr-int/lit8 v1, v18, 0x10

    and-int/lit16 v12, v1, 0xff

    shr-int/lit8 v1, v18, 0x8

    and-int/lit16 v13, v1, 0xff

    move/from16 v0, v18

    and-int/lit16 v14, v0, 0xff

    .line 673
    shr-int/lit8 v1, v18, 0x18

    and-int/lit16 v15, v1, 0xff

    move-object/from16 v1, p1

    .line 671
    invoke-static/range {v1 .. v16}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->drawTexture(Ljavax/microedition/khronos/opengles/GL10;FFFFFFFFFFIIIII)V

    .line 674
    return-void
.end method

.method private drawTime(Ljavax/microedition/khronos/opengles/GL10;Landroid/graphics/Canvas;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V
    .locals 24
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "canvas"    # Landroid/graphics/Canvas;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/microedition/khronos/opengles/GL10;",
            "Landroid/graphics/Canvas;",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray",
            "<",
            "Ljava/lang/Integer;",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 377
    .local p3, "params":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    move-object/from16 v0, p0

    iget v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWidth:I

    int-to-double v2, v2

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    div-double v10, v2, v4

    .line 378
    .local v10, "cX":D
    move-object/from16 v0, p0

    iget v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mHeight:I

    int-to-double v2, v2

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    div-double v12, v2, v4

    .line 379
    .local v12, "cY":D
    const-wide v2, 0x406989999999999aL    # 204.3

    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mScale:D

    mul-double/2addr v2, v4

    sub-double v20, v10, v2

    .line 380
    .local v20, "x":D
    const-wide v2, 0x4056533333333333L    # 89.3

    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mScale:D

    mul-double/2addr v2, v4

    sub-double v22, v12, v2

    .line 382
    .local v22, "y":D
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mCalendar:Ljava/util/Calendar;

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v15

    .line 383
    .local v15, "hour":I
    move-object/from16 v0, p0

    iget v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayHour:I

    const/16 v3, 0x18

    if-ne v2, v3, :cond_0

    .line 384
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mCalendar:Ljava/util/Calendar;

    const/16 v3, 0xb

    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v15

    .line 386
    :cond_0
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mCalendar:Ljava/util/Calendar;

    const/16 v3, 0xc

    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v16

    .line 387
    .local v16, "minute":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mCalendar:Ljava/util/Calendar;

    const/16 v3, 0xd

    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v18

    .line 390
    .local v18, "sec":I
    if-nez v15, :cond_3

    move-object/from16 v0, p0

    iget v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayHour:I

    const/16 v3, 0xc

    if-ne v2, v3, :cond_3

    .line 391
    const/4 v5, 0x2

    move-wide/from16 v0, v20

    double-to-int v6, v0

    move-wide/from16 v0, v22

    double-to-int v7, v0

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mClockPaint:Landroid/graphics/Paint;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p3

    invoke-direct/range {v2 .. v8}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->drawParts(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;IIILandroid/graphics/Paint;)V

    .line 399
    :goto_0
    const-wide v2, 0x4061c9999999999aL    # 142.3

    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mScale:D

    mul-double/2addr v2, v4

    sub-double v20, v10, v2

    .line 401
    rem-int/lit8 v19, v15, 0xa

    .line 402
    .local v19, "work":I
    if-nez v15, :cond_5

    move-object/from16 v0, p0

    iget v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayHour:I

    const/16 v3, 0xc

    if-ne v2, v3, :cond_5

    .line 403
    const/4 v5, 0x3

    move-wide/from16 v0, v20

    double-to-int v6, v0

    move-wide/from16 v0, v22

    double-to-int v7, v0

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mClockPaint:Landroid/graphics/Paint;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p3

    invoke-direct/range {v2 .. v8}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->drawParts(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;IIILandroid/graphics/Paint;)V

    .line 408
    :goto_1
    const-wide v2, 0x4046266666666666L    # 44.3

    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mScale:D

    mul-double/2addr v2, v4

    sub-double v20, v10, v2

    .line 410
    div-int/lit8 v19, v16, 0xa

    .line 411
    add-int/lit8 v5, v19, 0x1

    move-wide/from16 v0, v20

    double-to-int v6, v0

    move-wide/from16 v0, v22

    double-to-int v7, v0

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mClockPaint:Landroid/graphics/Paint;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p3

    invoke-direct/range {v2 .. v8}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->drawParts(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;IIILandroid/graphics/Paint;)V

    .line 413
    const-wide v2, 0x4031ab851eb851ecL    # 17.67

    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mScale:D

    mul-double/2addr v2, v4

    add-double v20, v10, v2

    .line 415
    rem-int/lit8 v19, v16, 0xa

    .line 416
    add-int/lit8 v5, v19, 0x1

    move-wide/from16 v0, v20

    double-to-int v6, v0

    move-wide/from16 v0, v22

    double-to-int v7, v0

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mClockPaint:Landroid/graphics/Paint;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p3

    invoke-direct/range {v2 .. v8}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->drawParts(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;IIILandroid/graphics/Paint;)V

    .line 419
    const/16 v2, 0x302

    const/4 v3, 0x1

    move-object/from16 v0, p1

    invoke-interface {v0, v2, v3}, Ljavax/microedition/khronos/opengles/GL10;->glBlendFunc(II)V

    .line 420
    const-wide v2, 0x403d4ccccccccccdL    # 29.3

    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mScale:D

    mul-double/2addr v2, v4

    sub-double v20, v10, v2

    .line 423
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mClockPaint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getAlpha()I

    move-result v17

    .line 424
    .local v17, "oldAlpha":I
    move/from16 v14, v17

    .line 425
    .local v14, "frontAlpha":I
    move/from16 v9, v17

    .line 426
    .local v9, "backAlpha":I
    rem-int/lit8 v2, v18, 0x2

    if-eqz v2, :cond_1

    .line 427
    const/16 v2, 0x1e

    move/from16 v0, v18

    if-ge v0, v2, :cond_6

    .line 428
    move/from16 v0, v17

    int-to-double v2, v0

    const-wide v4, 0x3fd999999999999aL    # 0.4

    mul-double/2addr v2, v4

    double-to-int v14, v2

    .line 433
    :cond_1
    :goto_2
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mClockPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v14}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 434
    const-wide v2, 0x4045a66666666666L    # 43.3

    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mScale:D

    mul-double/2addr v2, v4

    sub-double v22, v12, v2

    .line 435
    const/4 v5, 0x0

    move-wide/from16 v0, v20

    double-to-int v6, v0

    move-wide/from16 v0, v22

    double-to-int v7, v0

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mClockPaint:Landroid/graphics/Paint;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p3

    invoke-direct/range {v2 .. v8}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->drawParts(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;IIILandroid/graphics/Paint;)V

    .line 437
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mClockPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 438
    move-wide/from16 v22, v12

    .line 439
    const/4 v5, 0x0

    move-wide/from16 v0, v20

    double-to-int v6, v0

    move-wide/from16 v0, v22

    double-to-int v7, v0

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mClockPaint:Landroid/graphics/Paint;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p3

    invoke-direct/range {v2 .. v8}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->drawParts(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;IIILandroid/graphics/Paint;)V

    .line 441
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mClockPaint:Landroid/graphics/Paint;

    move/from16 v0, v17

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 444
    move-object/from16 v0, p0

    iget v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayHour:I

    const/16 v3, 0xc

    if-ne v2, v3, :cond_2

    .line 445
    const-wide v2, 0x405e6ae147ae147bL    # 121.67

    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mScale:D

    mul-double/2addr v2, v4

    add-double v20, v10, v2

    .line 446
    const-wide v2, 0x40344ccccccccccdL    # 20.3

    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mScale:D

    mul-double/2addr v2, v4

    add-double v22, v12, v2

    .line 447
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mCalendar:Ljava/util/Calendar;

    const/16 v3, 0xb

    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v15

    .line 448
    const/16 v2, 0xc

    if-lt v15, v2, :cond_7

    .line 449
    const/16 v5, 0x34

    move-wide/from16 v0, v20

    double-to-int v6, v0

    move-wide/from16 v0, v22

    double-to-int v7, v0

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mClockPaint:Landroid/graphics/Paint;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p3

    invoke-direct/range {v2 .. v8}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->drawParts(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;IIILandroid/graphics/Paint;)V

    .line 454
    :cond_2
    :goto_3
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mClockPaint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getAlpha()I

    move-result v2

    const/16 v3, 0xff

    if-eq v2, v3, :cond_8

    .line 455
    const/16 v2, 0x302

    const/4 v3, 0x1

    move-object/from16 v0, p1

    invoke-interface {v0, v2, v3}, Ljavax/microedition/khronos/opengles/GL10;->glBlendFunc(II)V

    .line 459
    :goto_4
    return-void

    .line 392
    .end local v9    # "backAlpha":I
    .end local v14    # "frontAlpha":I
    .end local v17    # "oldAlpha":I
    .end local v19    # "work":I
    :cond_3
    const/16 v2, 0xa

    if-ge v15, v2, :cond_4

    .line 393
    const/4 v5, 0x1

    move-wide/from16 v0, v20

    double-to-int v6, v0

    move-wide/from16 v0, v22

    double-to-int v7, v0

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mClockPaint:Landroid/graphics/Paint;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p3

    invoke-direct/range {v2 .. v8}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->drawParts(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;IIILandroid/graphics/Paint;)V

    goto/16 :goto_0

    .line 395
    :cond_4
    div-int/lit8 v19, v15, 0xa

    .line 396
    .restart local v19    # "work":I
    add-int/lit8 v5, v19, 0x1

    move-wide/from16 v0, v20

    double-to-int v6, v0

    move-wide/from16 v0, v22

    double-to-int v7, v0

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mClockPaint:Landroid/graphics/Paint;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p3

    invoke-direct/range {v2 .. v8}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->drawParts(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;IIILandroid/graphics/Paint;)V

    goto/16 :goto_0

    .line 405
    :cond_5
    add-int/lit8 v5, v19, 0x1

    move-wide/from16 v0, v20

    double-to-int v6, v0

    move-wide/from16 v0, v22

    double-to-int v7, v0

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mClockPaint:Landroid/graphics/Paint;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p3

    invoke-direct/range {v2 .. v8}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->drawParts(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;IIILandroid/graphics/Paint;)V

    goto/16 :goto_1

    .line 430
    .restart local v9    # "backAlpha":I
    .restart local v14    # "frontAlpha":I
    .restart local v17    # "oldAlpha":I
    :cond_6
    move/from16 v0, v17

    int-to-double v2, v0

    const-wide v4, 0x3fd999999999999aL    # 0.4

    mul-double/2addr v2, v4

    double-to-int v9, v2

    goto/16 :goto_2

    .line 451
    :cond_7
    const/16 v5, 0x33

    move-wide/from16 v0, v20

    double-to-int v6, v0

    move-wide/from16 v0, v22

    double-to-int v7, v0

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mClockPaint:Landroid/graphics/Paint;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p3

    invoke-direct/range {v2 .. v8}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->drawParts(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;IIILandroid/graphics/Paint;)V

    goto :goto_3

    .line 457
    :cond_8
    const/4 v2, 0x1

    const/4 v3, 0x1

    move-object/from16 v0, p1

    invoke-interface {v0, v2, v3}, Ljavax/microedition/khronos/opengles/GL10;->glBlendFunc(II)V

    goto :goto_4
.end method

.method private static getFadeAlpha(JII)I
    .locals 8
    .param p0, "resumetime"    # J
    .param p2, "fade"    # I
    .param p3, "base"    # I

    .prologue
    .line 253
    move v0, p3

    .line 255
    .local v0, "alpha":I
    const-wide/16 v4, 0x0

    cmp-long v4, p0, v4

    if-nez v4, :cond_0

    move v1, v0

    .line 264
    .end local v0    # "alpha":I
    .local v1, "alpha":I
    :goto_0
    return v1

    .line 258
    .end local v1    # "alpha":I
    .restart local v0    # "alpha":I
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 259
    .local v2, "now":J
    sub-long v4, v2, p0

    const-wide/16 v6, 0x1f4

    cmp-long v4, v4, v6

    if-gez v4, :cond_1

    .line 260
    sub-long v4, v2, p0

    long-to-double v4, v4

    const-wide v6, 0x407f400000000000L    # 500.0

    div-double/2addr v4, v6

    const-wide v6, 0x406fe00000000000L    # 255.0

    mul-double/2addr v4, v6

    double-to-int v0, v4

    .line 261
    const/4 v4, 0x1

    if-ne p2, v4, :cond_1

    rsub-int v0, v0, 0xff

    :cond_1
    move v1, v0

    .line 264
    .end local v0    # "alpha":I
    .restart local v1    # "alpha":I
    goto :goto_0
.end method

.method private getTextureHeight()I
    .locals 7

    .prologue
    .line 730
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDatePaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    .line 731
    .local v0, "fm":Landroid/graphics/Paint$FontMetrics;
    iget v1, v0, Landroid/graphics/Paint$FontMetrics;->top:F

    neg-float v1, v1

    iget v2, v0, Landroid/graphics/Paint$FontMetrics;->bottom:F

    add-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v1, v2

    float-to-double v1, v1

    const-wide v3, 0x4012ae147ae147aeL    # 4.67

    iget-wide v5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mScale:D

    mul-double/2addr v3, v5

    add-double/2addr v1, v3

    double-to-int v1, v1

    return v1
.end method

.method private getTextureWidth()I
    .locals 4

    .prologue
    .line 722
    const-wide/high16 v0, 0x4070000000000000L    # 256.0

    iget-wide v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mScale:D

    mul-double/2addr v0, v2

    double-to-int v0, v0

    return v0
.end method

.method private readOffsets()V
    .locals 4

    .prologue
    .line 271
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    if-nez v0, :cond_0

    .line 272
    new-instance v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const-class v1, Ljava/lang/Integer;

    const-class v2, Ljava/lang/Double;

    invoke-direct {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;-><init>(Ljava/lang/Class;Ljava/lang/Class;)V

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    .line 274
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->removeAll()V

    .line 276
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v1, 0xc

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 277
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mRes:Landroid/content/res/Resources;

    const/high16 v3, 0x7f040000

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 276
    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 278
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v1, 0xd

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 279
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mRes:Landroid/content/res/Resources;

    const v3, 0x7f040001

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 278
    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 280
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v1, 0xe

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 281
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mRes:Landroid/content/res/Resources;

    const v3, 0x7f040002

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 280
    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 282
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v1, 0xf

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 283
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mRes:Landroid/content/res/Resources;

    const v3, 0x7f040003

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 282
    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 284
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v1, 0x10

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 285
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mRes:Landroid/content/res/Resources;

    const v3, 0x7f040004

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 284
    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 286
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v1, 0x11

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 287
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mRes:Landroid/content/res/Resources;

    const v3, 0x7f040005

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 286
    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 288
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v1, 0x12

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 289
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mRes:Landroid/content/res/Resources;

    const v3, 0x7f040006

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 288
    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 291
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v1, 0x13

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 292
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mRes:Landroid/content/res/Resources;

    const v3, 0x7f040007

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 291
    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 293
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v1, 0x14

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 294
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mRes:Landroid/content/res/Resources;

    const v3, 0x7f040008

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 293
    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 295
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v1, 0x15

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 296
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mRes:Landroid/content/res/Resources;

    const v3, 0x7f040009

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 295
    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 297
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v1, 0x16

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 298
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mRes:Landroid/content/res/Resources;

    const v3, 0x7f04000a

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 297
    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 299
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v1, 0x17

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 300
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mRes:Landroid/content/res/Resources;

    const v3, 0x7f04000b

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 299
    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 301
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v1, 0x18

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 302
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mRes:Landroid/content/res/Resources;

    const v3, 0x7f04000c

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 301
    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 303
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v1, 0x19

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 304
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mRes:Landroid/content/res/Resources;

    const v3, 0x7f04000d

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 303
    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 305
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v1, 0x1a

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 306
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mRes:Landroid/content/res/Resources;

    const v3, 0x7f04000e

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 305
    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 307
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v1, 0x1b

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 308
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mRes:Landroid/content/res/Resources;

    const v3, 0x7f04000f

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 307
    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 309
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v1, 0x1c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 310
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mRes:Landroid/content/res/Resources;

    const v3, 0x7f040010

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 309
    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 311
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v1, 0x1d

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 312
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mRes:Landroid/content/res/Resources;

    const v3, 0x7f040011

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 311
    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 313
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v1, 0x1e

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 314
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mRes:Landroid/content/res/Resources;

    const v3, 0x7f040012

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 313
    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 316
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v1, 0x1f

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mRes:Landroid/content/res/Resources;

    const v3, 0x7f040013

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 317
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v1, 0x29

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mRes:Landroid/content/res/Resources;

    const v3, 0x7f040014

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 319
    return-void
.end method

.method private setDisiplayCanvasSize(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 681
    .local p1, "attributes":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Ljava/lang/Object;>;"
    iget v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWidth:I

    invoke-static {v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->isPowerOfTwo(I)Z

    move-result v2

    if-nez v2, :cond_0

    .line 682
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->getTextureWidth()I

    move-result v1

    .line 683
    .local v1, "width":I
    invoke-static {v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->getNearPowerOfTwo(I)I

    move-result v2

    iput v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasWidth:I

    .line 688
    .end local v1    # "width":I
    :goto_0
    iget v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mHeight:I

    invoke-static {v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->isPowerOfTwo(I)Z

    move-result v2

    if-nez v2, :cond_1

    .line 689
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->getTextureHeight()I

    move-result v0

    .line 690
    .local v0, "height":I
    invoke-static {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->getNearPowerOfTwo(I)I

    move-result v2

    iput v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasHeight:I

    .line 694
    .end local v0    # "height":I
    :goto_1
    const-string v2, "TDR"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, " setDisplayCanvasSize height:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasHeight:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " width:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasWidth:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 695
    return-void

    .line 685
    :cond_0
    iget v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWidth:I

    iput v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasWidth:I

    goto :goto_0

    .line 692
    :cond_1
    iget v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mHeight:I

    iput v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasHeight:I

    goto :goto_1
.end method


# virtual methods
.method public changeOrientation(I)V
    .locals 0
    .param p1, "orientation"    # I

    .prologue
    .line 201
    invoke-super {p0, p1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;->changeOrientation(I)V

    .line 202
    return-void
.end method

.method public destroy()V
    .locals 1

    .prologue
    .line 159
    invoke-super {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;->destroy()V

    .line 161
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayBuffer:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 162
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 163
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayBuffer:Landroid/graphics/Bitmap;

    .line 166
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    if-eqz v0, :cond_1

    .line 167
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mOffsets:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->removeAll()V

    .line 169
    :cond_1
    return-void
.end method

.method public draw(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V
    .locals 12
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
    const/16 v11, 0xb71

    const/16 v10, 0x302

    const/4 v9, 0x0

    const/16 v8, 0xff

    const/4 v7, 0x1

    .line 329
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mCalendar:Ljava/util/Calendar;

    if-nez v2, :cond_0

    .line 365
    :goto_0
    return-void

    .line 331
    :cond_0
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mCalendar:Ljava/util/Calendar;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 333
    const-wide v3, 0x406fe00000000000L    # 255.0

    .line 334
    const/16 v2, 0x102

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    .line 333
    invoke-virtual {p3, v2, v5}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v5

    mul-double v2, v3, v5

    double-to-int v0, v2

    .line 335
    .local v0, "alpha":I
    iget-wide v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mResumeTime:J

    iget v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mFade:I

    invoke-static {v2, v3, v4, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->getFadeAlpha(JII)I

    move-result v1

    .line 336
    .local v1, "fadeAlpha":I
    iget-wide v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mResumeTime:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_1

    if-ne v1, v8, :cond_1

    .line 337
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mResumeTime:J

    .line 340
    :cond_1
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mClockPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 341
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDatePaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 343
    iget v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWidth:I

    iget v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mHeight:I

    invoke-interface {p1, v9, v9, v2, v3}, Ljavax/microedition/khronos/opengles/GL10;->glViewport(IIII)V

    .line 344
    const/16 v2, 0xbe2

    invoke-interface {p1, v2}, Ljavax/microedition/khronos/opengles/GL10;->glEnable(I)V

    .line 345
    invoke-interface {p1, v11}, Ljavax/microedition/khronos/opengles/GL10;->glDisable(I)V

    .line 347
    if-eq v1, v8, :cond_2

    .line 348
    invoke-interface {p1, v10, v7}, Ljavax/microedition/khronos/opengles/GL10;->glBlendFunc(II)V

    .line 353
    :goto_1
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvas:Landroid/graphics/Canvas;

    invoke-direct {p0, p1, v2, p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->drawTime(Ljavax/microedition/khronos/opengles/GL10;Landroid/graphics/Canvas;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V

    .line 355
    if-eq v1, v8, :cond_3

    .line 356
    invoke-interface {p1, v10, v7}, Ljavax/microedition/khronos/opengles/GL10;->glBlendFunc(II)V

    .line 361
    :goto_2
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvas:Landroid/graphics/Canvas;

    invoke-direct {p0, p1, v2, p2, p3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->drawDate(Ljavax/microedition/khronos/opengles/GL10;Landroid/graphics/Canvas;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V

    .line 363
    const/16 v2, 0xbe2

    invoke-interface {p1, v2}, Ljavax/microedition/khronos/opengles/GL10;->glDisable(I)V

    .line 364
    invoke-interface {p1, v11}, Ljavax/microedition/khronos/opengles/GL10;->glEnable(I)V

    goto :goto_0

    .line 350
    :cond_2
    invoke-interface {p1, v7, v7}, Ljavax/microedition/khronos/opengles/GL10;->glBlendFunc(II)V

    goto :goto_1

    .line 358
    :cond_3
    invoke-interface {p1, v7, v7}, Ljavax/microedition/khronos/opengles/GL10;->glBlendFunc(II)V

    goto :goto_2
.end method

.method protected init()V
    .locals 9

    .prologue
    const/4 v8, 0x0

    const/16 v7, 0x64

    const/4 v6, 0x1

    const/4 v5, -0x1

    const/16 v4, 0xff

    .line 112
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mRes:Landroid/content/res/Resources;

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    float-to-double v0, v0

    iput-wide v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mScale:D

    .line 114
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWorkSrcRect:Landroid/graphics/Rect;

    .line 115
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWorkDstRect:Landroid/graphics/Rect;

    .line 117
    new-instance v1, Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mRes:Landroid/content/res/Resources;

    const v2, 0x7f020004

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mClockPaint:Landroid/graphics/Paint;

    .line 118
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mClockPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 119
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mClockPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 120
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mClockPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 121
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mClockPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    invoke-static {v7, v4, v4, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v3}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 123
    new-instance v1, Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mRes:Landroid/content/res/Resources;

    const v2, 0x7f02000e

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDatePaint:Landroid/graphics/Paint;

    .line 124
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDatePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 125
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDatePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 126
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDatePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 127
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDatePaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    invoke-static {v7, v4, v4, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v3}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 128
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDatePaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 129
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDatePaint:Landroid/graphics/Paint;

    const/high16 v1, 0x41a00000    # 20.0f

    iget-wide v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mScale:D

    double-to-float v2, v2

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 131
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mLocale:Ljava/util/Locale;

    .line 133
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->readOffsets()V

    .line 134
    return-void
.end method

.method public initializeBuffer(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V
    .locals 8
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
    .local p2, "attributes":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Ljava/lang/Object;>;"
    const v7, 0x10001002

    const/4 v6, 0x1

    const v5, 0x46180400    # 9729.0f

    const/16 v4, 0xde1

    const/4 v3, 0x0

    .line 210
    const-string v0, "TDR"

    const-string v1, " st initializeBuffer"

    invoke-static {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 211
    invoke-direct {p0, p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->setDisiplayCanvasSize(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V

    .line 213
    iget v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasWidth:I

    if-lez v0, :cond_0

    iget v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasHeight:I

    if-gtz v0, :cond_1

    .line 244
    :cond_0
    :goto_0
    return-void

    .line 216
    :cond_1
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayBuffer:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_2

    .line 217
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 218
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayBuffer:Landroid/graphics/Bitmap;

    .line 220
    :cond_2
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasId:[I

    if-eqz v0, :cond_3

    .line 221
    invoke-static {p1, v7}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/TextureManager;->deleteTexture(Ljavax/microedition/khronos/opengles/GL10;I)V

    .line 222
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasId:[I

    .line 225
    :cond_3
    iget v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasWidth:I

    iget v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasHeight:I

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayBuffer:Landroid/graphics/Bitmap;

    .line 226
    new-instance v0, Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayBuffer:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvas:Landroid/graphics/Canvas;

    .line 227
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v3}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 229
    new-array v0, v6, [I

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasId:[I

    .line 230
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasId:[I

    invoke-interface {p1, v6, v0, v3}, Ljavax/microedition/khronos/opengles/GL10;->glGenTextures(I[II)V

    .line 232
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasId:[I

    aget v0, v0, v3

    invoke-interface {p1, v4, v0}, Ljavax/microedition/khronos/opengles/GL10;->glBindTexture(II)V

    .line 233
    const/16 v0, 0xcf5

    const/4 v1, 0x4

    invoke-interface {p1, v0, v1}, Ljavax/microedition/khronos/opengles/GL10;->glPixelStorei(II)V

    .line 234
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayBuffer:Landroid/graphics/Bitmap;

    invoke-static {v4, v3, v0, v3}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V

    .line 236
    const/16 v0, 0x2801

    invoke-interface {p1, v4, v0, v5}, Ljavax/microedition/khronos/opengles/GL10;->glTexParameterf(IIF)V

    .line 237
    const/16 v0, 0x2800

    invoke-interface {p1, v4, v0, v5}, Ljavax/microedition/khronos/opengles/GL10;->glTexParameterf(IIF)V

    .line 238
    invoke-interface {p1, v4, v3}, Ljavax/microedition/khronos/opengles/GL10;->glBindTexture(II)V

    .line 240
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasId:[I

    aget v0, v0, v3

    invoke-static {v7, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/TextureManager;->addTexture(II)V

    .line 242
    const-string v0, "TDR"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " ed initializeBuffer width:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWidth:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " height:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mHeight:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " canvasW:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 243
    iget v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasWidth:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " canvasH:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasHeight:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " id:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayCanvasId:[I

    aget v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 242
    invoke-static {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0
.end method

.method public resetCalendar()V
    .locals 1

    .prologue
    .line 140
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mCalendar:Ljava/util/Calendar;

    .line 141
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mLocale:Ljava/util/Locale;

    .line 142
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mResetTexture:Z

    .line 143
    return-void
.end method

.method public resume()V
    .locals 2

    .prologue
    .line 176
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayBuffer:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 177
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayBuffer:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 179
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mResumeTime:J

    .line 180
    return-void
.end method

.method public setHourDisplayFormat(I)V
    .locals 1
    .param p1, "hourtype"    # I

    .prologue
    .line 150
    iput p1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mDisplayHour:I

    .line 151
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mResetTexture:Z

    .line 152
    return-void
.end method

.method public setRound(II)V
    .locals 0
    .param p1, "width"    # I
    .param p2, "height"    # I

    .prologue
    .line 189
    invoke-super {p0, p1, p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;->setRound(II)V

    .line 191
    iput p1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mWidth:I

    .line 192
    iput p2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->mHeight:I

    .line 193
    return-void
.end method
