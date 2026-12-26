.class public Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;
.super Ljava/lang/Object;
.source "ObjectParameter.java"


# static fields
.field private static final OPTIONS:Landroid/graphics/BitmapFactory$Options;

.field protected static final SERIAL_DIV:Ljava/lang/String; = " "

.field protected static final SERIAL_EQUAL:Ljava/lang/String; = "="

.field protected static final SERIAL_TYPE:Ljava/lang/String; = "type"

.field protected static final SERIAL_TYPE_ALPHA:Ljava/lang/String; = "alpha"

.field protected static final SERIAL_TYPE_BITMAPID:Ljava/lang/String; = "bitmapid"

.field protected static final SERIAL_TYPE_COLOR:Ljava/lang/String; = "color"

.field protected static final SERIAL_TYPE_CX:Ljava/lang/String; = "cx"

.field protected static final SERIAL_TYPE_CY:Ljava/lang/String; = "cy"

.field protected static final SERIAL_TYPE_CZ:Ljava/lang/String; = "cz"

.field protected static final SERIAL_TYPE_LOCICALSIZE:Ljava/lang/String; = "locicalsize"

.field protected static final SERIAL_TYPE_PYCICLASIZE:Ljava/lang/String; = "pycicalsize"

.field protected static final SERIAL_VALUE:Ljava/lang/String; = "value"


# instance fields
.field public mAlpha:D

.field public mBitmapResId:I

.field public mColor:I

.field public mCx:D

.field public mCy:D

.field public mCz:D

.field public mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

.field public mPhycicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

.field private mPicture:Landroid/graphics/Bitmap;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 46
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    sput-object v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->OPTIONS:Landroid/graphics/BitmapFactory$Options;

    .line 49
    sget-object v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->OPTIONS:Landroid/graphics/BitmapFactory$Options;

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v1, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 31
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    new-instance v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    invoke-direct {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;-><init>()V

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mPhycicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    .line 72
    new-instance v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    invoke-direct {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;-><init>()V

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    .line 73
    return-void
.end method

.method public constructor <init>(Landroid/content/res/Resources;I)V
    .locals 2
    .param p1, "res"    # Landroid/content/res/Resources;
    .param p2, "id"    # I

    .prologue
    .line 81
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;-><init>()V

    .line 83
    sget-object v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->OPTIONS:Landroid/graphics/BitmapFactory$Options;

    invoke-static {p1, p2, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mPicture:Landroid/graphics/Bitmap;

    .line 84
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mPhycicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mPicture:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iput v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    .line 85
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mPhycicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mPicture:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iput v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mY:F

    .line 86
    iput p2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mBitmapResId:I

    .line 87
    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 1

    .prologue
    .line 113
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mPicture:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mPicture:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 114
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mPicture:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 115
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mPicture:Landroid/graphics/Bitmap;

    .line 117
    :cond_0
    return-void
.end method

.method public getBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .prologue
    .line 148
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mPicture:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getX()D
    .locals 2

    .prologue
    .line 124
    iget-wide v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mCx:D

    return-wide v0
.end method

.method public getY()D
    .locals 2

    .prologue
    .line 132
    iget-wide v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mCy:D

    return-wide v0
.end method

.method public getZ()D
    .locals 2

    .prologue
    .line 140
    iget-wide v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mCz:D

    return-wide v0
.end method

.method public hitRect(DD)Z
    .locals 10
    .param p1, "x"    # D
    .param p3, "y"    # D

    .prologue
    const/high16 v9, 0x40000000    # 2.0f

    .line 96
    const/4 v0, 0x0

    .line 98
    .local v0, "ret":Z
    iget-wide v5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mCx:D

    iget-object v7, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v7, v7, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    div-float/2addr v7, v9

    float-to-double v7, v7

    # Add 50px touch padding for modern high-density screens
    const-wide/high16 v1, 0x4049000000000000L    # 50.0

    add-double/2addr v7, v1

    sub-double v1, v5, v7

    .line 99
    .local v1, "sx":D
    iget-wide v5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mCy:D

    iget-object v7, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v7, v7, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mY:F

    div-float/2addr v7, v9

    float-to-double v7, v7

    # Add 50px touch padding for modern high-density screens
    const-wide/high16 v3, 0x4049000000000000L    # 50.0

    add-double/2addr v7, v3

    sub-double v3, v5, v7

    .line 101
    .local v3, "sy":D
    cmpg-double v5, v1, p1

    if-gtz v5, :cond_0

    iget-object v5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v5, v5, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    float-to-double v5, v5

    add-double/2addr v5, v1

    const-wide/high16 v7, 0x4059000000000000L    # 100.0 (50*2 padding)
    add-double/2addr v5, v7

    cmpl-double v5, v5, p1

    if-ltz v5, :cond_0

    .line 102
    cmpg-double v5, v3, p3

    if-gtz v5, :cond_0

    iget-object v5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v5, v5, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mY:F

    float-to-double v5, v5

    add-double/2addr v5, v3

    const-wide/high16 v7, 0x4059000000000000L    # 100.0 (50*2 padding)
    add-double/2addr v5, v7

    cmpl-double v5, v5, p3

    if-ltz v5, :cond_0

    .line 103
    const/4 v0, 0x1

    .line 106
    :cond_0
    return v0
.end method
