.class public Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
.super Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;
.source "AmbientParameter.java"


# static fields
.field public static final COLOR_WHITE:I = -0x1

.field public static final DEFAULT_COLOR:I

.field public static final DEFAULT_MAGNIFICATION:D = 1.0

.field public static MAX_OBJECT_MAGNI:D = 0.0

.field public static MIN_OBJECT_MAGNI:D = 0.0

.field public static final UNREAD_MAIL_COLOR:I = 0x64e1b400


# instance fields
.field public mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public mBitmapTexId:I

.field public mCatchTime:J

.field public mDrawMagni:D

.field public mIsCatch:Z

.field mRand:Ljava/util/Random;

.field public mRounds:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 37
    sget-object v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/StaticField;->OBJECT_DEFAULT_COLORS:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    sput v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->DEFAULT_COLOR:I

    .line 45
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    sput-wide v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->MAX_OBJECT_MAGNI:D

    .line 47
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    sput-wide v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->MIN_OBJECT_MAGNI:D

    .line 35
    return-void
.end method

.method protected constructor <init>()V
    .locals 2

    .prologue
    .line 63
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;-><init>()V

    .line 65
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mDrawMagni:D

    .line 67
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->init()V

    .line 69
    invoke-virtual {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->resetRandomObjectSize()V

    .line 70
    return-void
.end method

.method public constructor <init>(Landroid/content/res/Resources;I)V
    .locals 2
    .param p1, "res"    # Landroid/content/res/Resources;
    .param p2, "id"    # I

    .prologue
    .line 78
    invoke-direct {p0, p1, p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;-><init>(Landroid/content/res/Resources;I)V

    .line 80
    sget v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->DEFAULT_COLOR:I

    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mColor:I

    .line 81
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mDrawMagni:D

    .line 83
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->init()V

    .line 85
    invoke-virtual {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->resetRandomObjectSize()V

    .line 86
    return-void
.end method

.method private init()V
    .locals 3

    .prologue
    .line 92
    new-instance v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const-class v1, Ljava/lang/Integer;

    const-class v2, Ljava/lang/Object;

    invoke-direct {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;-><init>(Ljava/lang/Class;Ljava/lang/Class;)V

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    .line 94
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mRand:Ljava/util/Random;

    .line 95
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mRand:Ljava/util/Random;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/Random;->setSeed(J)V

    .line 96
    return-void
.end method

.method public static setDefaultMaxMagnification(D)V
    .locals 0
    .param p0, "mag"    # D

    .prologue
    .line 155
    sput-wide p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->MAX_OBJECT_MAGNI:D

    .line 156
    return-void
.end method

.method public static setDefaultMinMagnification(D)V
    .locals 0
    .param p0, "mag"    # D

    .prologue
    .line 163
    sput-wide p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->MIN_OBJECT_MAGNI:D

    .line 164
    return-void
.end method


# virtual methods
.method public changeColor(I)V
    .locals 0
    .param p1, "color"    # I

    .prologue
    .line 138
    iput p1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mColor:I

    .line 139
    return-void
.end method

.method public loadTexture(Ljavax/microedition/khronos/opengles/GL10;Landroid/content/res/Resources;)V
    .locals 9
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "res"    # Landroid/content/res/Resources;

    .prologue
    const/4 v8, 0x1

    const/4 v5, 0x0

    const-wide/high16 v6, 0x3ff8000000000000L    # 1.5

    .line 104
    iget v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mBitmapTexId:I

    if-eqz v3, :cond_0

    .line 105
    invoke-virtual {p0, p1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->unloadTexture(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 107
    :cond_0
    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    float-to-double v0, v3

    .line 109
    .local v0, "scale":D
    const/4 v3, 0x2

    new-array v2, v3, [I

    .line 110
    .local v2, "size":[I
    iget v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mBitmapResId:I

    invoke-static {p1, p2, v3, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->loadTexture(Ljavax/microedition/khronos/opengles/GL10;Landroid/content/res/Resources;I[I)I

    move-result v3

    iput v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mBitmapTexId:I

    .line 111
    iget-object v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mPhycicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    aget v4, v2, v5

    int-to-float v4, v4

    iput v4, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    .line 112
    iget-object v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mPhycicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    aget v4, v2, v8

    int-to-float v4, v4

    iput v4, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mY:F

    .line 113
    iget-object v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    aget v4, v2, v5

    int-to-double v4, v4

    div-double/2addr v4, v6

    mul-double/2addr v4, v0

    double-to-int v4, v4

    int-to-float v4, v4

    iput v4, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    .line 114
    iget-object v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    aget v4, v2, v8

    int-to-double v4, v4

    div-double/2addr v4, v6

    mul-double/2addr v4, v0

    double-to-int v4, v4

    int-to-float v4, v4

    iput v4, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mY:F

    .line 115
    const-string v3, "APP"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, " loadTexture width:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mPhycicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v5, v5, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " height:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 116
    iget-object v5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mPhycicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v5, v5, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mY:F

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 115
    invoke-static {v3, v4}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    invoke-super {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->destroy()V

    .line 120
    return-void
.end method

.method public resetRandomObjectSize()V
    .locals 4

    .prologue
    .line 145
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mRand:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextDouble()D

    move-result-wide v0

    sget-wide v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->MAX_OBJECT_MAGNI:D

    mul-double/2addr v0, v2

    iput-wide v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mDrawMagni:D

    .line 146
    iget-wide v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mDrawMagni:D

    sget-wide v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->MIN_OBJECT_MAGNI:D

    cmpg-double v0, v0, v2

    if-gez v0, :cond_0

    sget-wide v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->MIN_OBJECT_MAGNI:D

    :goto_0
    iput-wide v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mDrawMagni:D

    .line 148
    return-void

    .line 147
    :cond_0
    iget-wide v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mDrawMagni:D

    goto :goto_0
.end method

.method public unloadTexture(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 1
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;

    .prologue
    .line 127
    iget v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mBitmapTexId:I

    if-eqz v0, :cond_0

    .line 128
    iget v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mBitmapTexId:I

    invoke-static {p1, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/TextureManager;->deleteTexture(Ljavax/microedition/khronos/opengles/GL10;I)V

    .line 130
    :cond_0
    const/4 v0, 0x0

    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mBitmapTexId:I

    .line 131
    return-void
.end method
