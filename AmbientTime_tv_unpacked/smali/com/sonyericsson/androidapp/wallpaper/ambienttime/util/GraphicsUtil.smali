.class public Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;
.super Ljava/lang/Object;
.source "GraphicsUtil.java"


# static fields
.field private static final OPTIONS:Landroid/graphics/BitmapFactory$Options;

.field private static final TAG:Ljava/lang/String; = "GraphicsUtil"

.field private static mColors:[I

.field private static mCoords:[I

.field private static mPolygonColorsPool:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/nio/IntBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private static mPolygonVertexPool:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/nio/IntBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private static mTexCoordsPool:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/nio/IntBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private static mVertices:[I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    .line 35
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    sput-object v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mPolygonVertexPool:Ljava/util/Hashtable;

    .line 36
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    sput-object v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mPolygonColorsPool:Ljava/util/Hashtable;

    .line 37
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    sput-object v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mTexCoordsPool:Ljava/util/Hashtable;

    .line 39
    const/16 v0, 0xc

    new-array v0, v0, [I

    sput-object v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mVertices:[I

    .line 40
    const/16 v0, 0x8

    new-array v0, v0, [I

    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    aput v1, v0, v5

    const/4 v1, 0x1

    .line 41
    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x2

    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x3

    .line 42
    invoke-static {v4}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x4

    invoke-static {v4}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x5

    .line 43
    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x6

    invoke-static {v4}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x7

    .line 44
    invoke-static {v4}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v2

    aput v2, v0, v1

    .line 40
    sput-object v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mCoords:[I

    .line 45
    const/16 v0, 0x10

    new-array v0, v0, [I

    sput-object v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mColors:[I

    .line 47
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    sput-object v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->OPTIONS:Landroid/graphics/BitmapFactory$Options;

    .line 49
    sget-object v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->OPTIONS:Landroid/graphics/BitmapFactory$Options;

    iput-boolean v5, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 50
    sget-object v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->OPTIONS:Landroid/graphics/BitmapFactory$Options;

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v1, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 32
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final drawTexture(Ljavax/microedition/khronos/opengles/GL10;FFFFFFFFFFIIIII)V
    .locals 15
    .param p0, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p1, "texx"    # F
    .param p2, "texy"    # F
    .param p3, "texw"    # F
    .param p4, "texh"    # F
    .param p5, "x"    # F
    .param p6, "y"    # F
    .param p7, "width"    # F
    .param p8, "height"    # F
    .param p9, "screenWidth"    # F
    .param p10, "screenHeight"    # F
    .param p11, "r"    # I
    .param p12, "g"    # I
    .param p13, "b"    # I
    .param p14, "alpha"    # I
    .param p15, "textureid"    # I

    .prologue
    .line 199
    div-float v12, p5, p9

    const/high16 v13, 0x40000000    # 2.0f

    mul-float/2addr v12, v13

    const/high16 v13, 0x3f800000    # 1.0f

    sub-float v8, v12, v13

    .line 200
    .local v8, "scrLeft":F
    div-float v12, p6, p10

    const/high16 v13, 0x40000000    # 2.0f

    mul-float/2addr v12, v13

    const/high16 v13, 0x3f800000    # 1.0f

    sub-float v10, v12, v13

    .line 201
    .local v10, "scrTop":F
    div-float v12, p7, p9

    const/high16 v13, 0x40000000    # 2.0f

    mul-float/2addr v12, v13

    add-float v9, v8, v12

    .line 202
    .local v9, "scrRight":F
    div-float v12, p8, p10

    const/high16 v13, 0x40000000    # 2.0f

    mul-float/2addr v12, v13

    add-float v7, v10, v12

    .line 204
    .local v7, "scrBottom":F
    move/from16 v0, p11

    int-to-float v12, v0

    const/high16 v13, 0x437f0000    # 255.0f

    div-float v4, v12, v13

    .line 205
    .local v4, "fR":F
    move/from16 v0, p12

    int-to-float v12, v0

    const/high16 v13, 0x437f0000    # 255.0f

    div-float v3, v12, v13

    .line 206
    .local v3, "fG":F
    move/from16 v0, p13

    int-to-float v12, v0

    const/high16 v13, 0x437f0000    # 255.0f

    div-float v2, v12, v13

    .line 207
    .local v2, "fB":F
    move/from16 v0, p14

    int-to-float v12, v0

    const/high16 v13, 0x437f0000    # 255.0f

    div-float v1, v12, v13

    .line 210
    .local v1, "fA":F
    neg-float v10, v10

    .line 211
    neg-float v7, v7

    .line 213
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mVertices:[I

    const/4 v13, 0x0

    invoke-static {v8}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v14

    aput v14, v12, v13

    .line 214
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mVertices:[I

    const/4 v13, 0x1

    invoke-static {v10}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v14

    aput v14, v12, v13

    .line 215
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mVertices:[I

    const/4 v13, 0x2

    const/4 v14, 0x0

    invoke-static {v14}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v14

    aput v14, v12, v13

    .line 216
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mVertices:[I

    const/4 v13, 0x3

    invoke-static {v8}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v14

    aput v14, v12, v13

    .line 217
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mVertices:[I

    const/4 v13, 0x4

    invoke-static {v7}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v14

    aput v14, v12, v13

    .line 218
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mVertices:[I

    const/4 v13, 0x5

    const/4 v14, 0x0

    invoke-static {v14}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v14

    aput v14, v12, v13

    .line 219
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mVertices:[I

    const/4 v13, 0x6

    invoke-static {v9}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v14

    aput v14, v12, v13

    .line 220
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mVertices:[I

    const/4 v13, 0x7

    invoke-static {v10}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v14

    aput v14, v12, v13

    .line 221
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mVertices:[I

    const/16 v13, 0x8

    const/4 v14, 0x0

    invoke-static {v14}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v14

    aput v14, v12, v13

    .line 222
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mVertices:[I

    const/16 v13, 0x9

    invoke-static {v9}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v14

    aput v14, v12, v13

    .line 223
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mVertices:[I

    const/16 v13, 0xa

    invoke-static {v7}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v14

    aput v14, v12, v13

    .line 224
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mVertices:[I

    const/16 v13, 0xb

    const/4 v14, 0x0

    invoke-static {v14}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v14

    aput v14, v12, v13

    .line 226
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mColors:[I

    const/4 v13, 0x0

    invoke-static {v4}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v14

    aput v14, v12, v13

    .line 227
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mColors:[I

    const/4 v13, 0x1

    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v14

    aput v14, v12, v13

    .line 228
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mColors:[I

    const/4 v13, 0x2

    invoke-static {v2}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v14

    aput v14, v12, v13

    .line 229
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mColors:[I

    const/4 v13, 0x3

    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v14

    aput v14, v12, v13

    .line 230
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mColors:[I

    const/4 v13, 0x4

    invoke-static {v4}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v14

    aput v14, v12, v13

    .line 231
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mColors:[I

    const/4 v13, 0x5

    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v14

    aput v14, v12, v13

    .line 232
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mColors:[I

    const/4 v13, 0x6

    invoke-static {v2}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v14

    aput v14, v12, v13

    .line 233
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mColors:[I

    const/4 v13, 0x7

    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v14

    aput v14, v12, v13

    .line 234
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mColors:[I

    const/16 v13, 0x8

    invoke-static {v4}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v14

    aput v14, v12, v13

    .line 235
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mColors:[I

    const/16 v13, 0x9

    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v14

    aput v14, v12, v13

    .line 236
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mColors:[I

    const/16 v13, 0xa

    invoke-static {v2}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v14

    aput v14, v12, v13

    .line 237
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mColors:[I

    const/16 v13, 0xb

    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v14

    aput v14, v12, v13

    .line 238
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mColors:[I

    const/16 v13, 0xc

    invoke-static {v4}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v14

    aput v14, v12, v13

    .line 239
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mColors:[I

    const/16 v13, 0xd

    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v14

    aput v14, v12, v13

    .line 240
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mColors:[I

    const/16 v13, 0xe

    invoke-static {v2}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v14

    aput v14, v12, v13

    .line 241
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mColors:[I

    const/16 v13, 0xf

    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v14

    aput v14, v12, v13

    .line 243
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mVertices:[I

    invoke-static {v12}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->makeVertexIntBuffer([I)Ljava/nio/IntBuffer;

    move-result-object v6

    .line 244
    .local v6, "polygonVertex":Ljava/nio/Buffer;
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mCoords:[I

    invoke-static {v12}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->makeTexCoordsIntBuffer([I)Ljava/nio/IntBuffer;

    move-result-object v11

    .line 245
    .local v11, "texCoords":Ljava/nio/Buffer;
    sget-object v12, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mColors:[I

    invoke-static {v12}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->makeColorsIntBuffer([I)Ljava/nio/IntBuffer;

    move-result-object v5

    .line 247
    .local v5, "polygonColors":Ljava/nio/Buffer;
    const/16 v12, 0xde1

    invoke-interface {p0, v12}, Ljavax/microedition/khronos/opengles/GL10;->glEnable(I)V

    .line 248
    const/16 v12, 0xc53

    const/16 v13, 0x1102

    invoke-interface {p0, v12, v13}, Ljavax/microedition/khronos/opengles/GL10;->glHint(II)V

    .line 249
    const/16 v12, 0xc50

    const/16 v13, 0x1102

    invoke-interface {p0, v12, v13}, Ljavax/microedition/khronos/opengles/GL10;->glHint(II)V

    .line 251
    const/16 v12, 0xde1

    move/from16 v0, p15

    invoke-interface {p0, v12, v0}, Ljavax/microedition/khronos/opengles/GL10;->glBindTexture(II)V

    .line 252
    const/4 v12, 0x3

    const/16 v13, 0x1406

    const/4 v14, 0x0

    invoke-interface {p0, v12, v13, v14, v6}, Ljavax/microedition/khronos/opengles/GL10;->glVertexPointer(IIILjava/nio/Buffer;)V

    .line 253
    const v12, 0x8074

    invoke-interface {p0, v12}, Ljavax/microedition/khronos/opengles/GL10;->glEnableClientState(I)V

    .line 254
    const/4 v12, 0x4

    const/16 v13, 0x1406

    const/4 v14, 0x0

    invoke-interface {p0, v12, v13, v14, v5}, Ljavax/microedition/khronos/opengles/GL10;->glColorPointer(IIILjava/nio/Buffer;)V

    .line 255
    const v12, 0x8076

    invoke-interface {p0, v12}, Ljavax/microedition/khronos/opengles/GL10;->glEnableClientState(I)V

    .line 256
    const/4 v12, 0x2

    const/16 v13, 0x1406

    const/4 v14, 0x0

    invoke-interface {p0, v12, v13, v14, v11}, Ljavax/microedition/khronos/opengles/GL10;->glTexCoordPointer(IIILjava/nio/Buffer;)V

    .line 257
    const v12, 0x8078

    invoke-interface {p0, v12}, Ljavax/microedition/khronos/opengles/GL10;->glEnableClientState(I)V

    .line 259
    const/4 v12, 0x5

    const/4 v13, 0x0

    const/4 v14, 0x4

    invoke-interface {p0, v12, v13, v14}, Ljavax/microedition/khronos/opengles/GL10;->glDrawArrays(III)V

    .line 261
    const/16 v12, 0xde1

    const/4 v13, 0x0

    invoke-interface {p0, v12, v13}, Ljavax/microedition/khronos/opengles/GL10;->glBindTexture(II)V

    .line 262
    const v12, 0x8078

    invoke-interface {p0, v12}, Ljavax/microedition/khronos/opengles/GL10;->glDisableClientState(I)V

    .line 263
    const/16 v12, 0xde1

    invoke-interface {p0, v12}, Ljavax/microedition/khronos/opengles/GL10;->glDisable(I)V

    .line 264
    return-void
.end method

.method public static getNearPowerOfTwo(I)I
    .locals 3
    .param p0, "size"    # I

    .prologue
    .line 281
    const/4 v1, 0x2

    .line 282
    .local v1, "pot":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/16 v2, 0xc

    if-lt v0, v2, :cond_1

    .line 287
    :cond_0
    return v1

    .line 283
    :cond_1
    if-gt v1, p0, :cond_0

    .line 285
    mul-int/lit8 v1, v1, 0x2

    .line 282
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public static isPowerOfTwo(I)Z
    .locals 1
    .param p0, "x"    # I

    .prologue
    .line 272
    add-int/lit8 v0, p0, -0x1

    and-int/2addr v0, p0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static final loadTexture(Ljavax/microedition/khronos/opengles/GL10;Landroid/content/res/Resources;I[I)I
    .locals 8
    .param p0, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p1, "resources"    # Landroid/content/res/Resources;
    .param p2, "resId"    # I
    .param p3, "size"    # [I

    .prologue
    const v7, 0x46180400    # 9729.0f

    const/4 v6, 0x1

    const/16 v5, 0xde1

    const/4 v2, 0x0

    .line 146
    new-array v1, v6, [I

    .line 147
    .local v1, "textures":[I
    if-eqz p3, :cond_0

    array-length v3, p3

    const/4 v4, 0x2

    if-eq v3, v4, :cond_1

    .line 171
    :cond_0
    :goto_0
    return v2

    .line 150
    :cond_1
    sget-object v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->OPTIONS:Landroid/graphics/BitmapFactory$Options;

    invoke-static {p1, p2, v3}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 151
    .local v0, "bmp":Landroid/graphics/Bitmap;
    if-eqz v0, :cond_0

    .line 154
    invoke-interface {p0, v6, v1, v2}, Ljavax/microedition/khronos/opengles/GL10;->glGenTextures(I[II)V

    .line 155
    aget v3, v1, v2

    invoke-interface {p0, v5, v3}, Ljavax/microedition/khronos/opengles/GL10;->glBindTexture(II)V

    .line 156
    const/16 v3, 0xcf5

    const/4 v4, 0x4

    invoke-interface {p0, v3, v4}, Ljavax/microedition/khronos/opengles/GL10;->glPixelStorei(II)V

    .line 157
    invoke-static {v5, v2, v0, v2}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V

    .line 158
    const/16 v3, 0x2801

    invoke-interface {p0, v5, v3, v7}, Ljavax/microedition/khronos/opengles/GL10;->glTexParameterf(IIF)V

    .line 160
    const/16 v3, 0x2800

    invoke-interface {p0, v5, v3, v7}, Ljavax/microedition/khronos/opengles/GL10;->glTexParameterf(IIF)V

    .line 162
    invoke-interface {p0, v5, v2}, Ljavax/microedition/khronos/opengles/GL10;->glBindTexture(II)V

    .line 164
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    aput v3, p3, v2

    .line 165
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    aput v3, p3, v6

    .line 167
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 170
    aget v3, v1, v2

    invoke-static {p2, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/TextureManager;->addTexture(II)V

    .line 171
    aget v2, v1, v2

    goto :goto_0
.end method

.method public static final makeColorsIntBuffer([I)Ljava/nio/IntBuffer;
    .locals 3
    .param p0, "colors"    # [I

    .prologue
    .line 77
    sget-object v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mPolygonColorsPool:Ljava/util/Hashtable;

    array-length v2, p0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/IntBuffer;

    .line 78
    .local v0, "ib":Ljava/nio/IntBuffer;
    if-eqz v0, :cond_0

    .line 79
    invoke-virtual {v0}, Ljava/nio/IntBuffer;->clear()Ljava/nio/Buffer;

    .line 80
    invoke-virtual {v0, p0}, Ljava/nio/IntBuffer;->put([I)Ljava/nio/IntBuffer;

    .line 81
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/IntBuffer;->position(I)Ljava/nio/Buffer;

    .line 87
    :goto_0
    return-object v0

    .line 83
    :cond_0
    invoke-static {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->makeIntBuffer([I)Ljava/nio/IntBuffer;

    move-result-object v0

    .line 84
    sget-object v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mPolygonColorsPool:Ljava/util/Hashtable;

    array-length v2, p0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method private static final makeIntBuffer([I)Ljava/nio/IntBuffer;
    .locals 5
    .param p0, "buffer"    # [I

    .prologue
    .line 115
    const/4 v0, 0x0

    .line 116
    .local v0, "bb":Ljava/nio/ByteBuffer;
    const/4 v3, 0x0

    .line 119
    .local v3, "ib":Ljava/nio/IntBuffer;
    :try_start_0
    array-length v4, p0

    mul-int/lit8 v4, v4, 0x4

    invoke-static {v4}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move-result-object v0

    .line 123
    :goto_0
    :try_start_1
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 124
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asIntBuffer()Ljava/nio/IntBuffer;

    move-result-object v3

    .line 125
    invoke-virtual {v3, p0}, Ljava/nio/IntBuffer;->put([I)Ljava/nio/IntBuffer;

    .line 126
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/nio/IntBuffer;->position(I)Ljava/nio/Buffer;

    .line 132
    :goto_1
    return-object v3

    .line 120
    :catch_0
    move-exception v2

    .line 121
    .local v2, "ex":Ljava/lang/OutOfMemoryError;
    array-length v4, p0

    mul-int/lit8 v4, v4, 0x4

    invoke-static {v4}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_2

    move-result-object v0

    goto :goto_0

    .line 127
    .end local v2    # "ex":Ljava/lang/OutOfMemoryError;
    :catch_1
    move-exception v2

    .line 128
    .local v2, "ex":Ljava/lang/Exception;
    const-string v4, "GraphicsUtil"

    invoke-static {v4, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->traceException(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_1

    .line 129
    .end local v2    # "ex":Ljava/lang/Exception;
    :catch_2
    move-exception v1

    .line 130
    .local v1, "er":Ljava/lang/OutOfMemoryError;
    const-string v4, "GraphicsUtil"

    invoke-static {v4, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->traceError(Ljava/lang/String;Ljava/lang/Error;)V

    goto :goto_1
.end method

.method public static final makeTexCoordsIntBuffer([I)Ljava/nio/IntBuffer;
    .locals 3
    .param p0, "coords"    # [I

    .prologue
    .line 96
    sget-object v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mTexCoordsPool:Ljava/util/Hashtable;

    array-length v2, p0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/IntBuffer;

    .line 97
    .local v0, "ib":Ljava/nio/IntBuffer;
    if-eqz v0, :cond_0

    .line 98
    invoke-virtual {v0}, Ljava/nio/IntBuffer;->clear()Ljava/nio/Buffer;

    .line 99
    invoke-virtual {v0, p0}, Ljava/nio/IntBuffer;->put([I)Ljava/nio/IntBuffer;

    .line 100
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/IntBuffer;->position(I)Ljava/nio/Buffer;

    .line 106
    :goto_0
    return-object v0

    .line 102
    :cond_0
    invoke-static {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->makeIntBuffer([I)Ljava/nio/IntBuffer;

    move-result-object v0

    .line 103
    sget-object v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mTexCoordsPool:Ljava/util/Hashtable;

    array-length v2, p0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method public static final makeVertexIntBuffer([I)Ljava/nio/IntBuffer;
    .locals 3
    .param p0, "vertics"    # [I

    .prologue
    .line 59
    sget-object v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mPolygonVertexPool:Ljava/util/Hashtable;

    array-length v2, p0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/IntBuffer;

    .line 60
    .local v0, "ib":Ljava/nio/IntBuffer;
    if-eqz v0, :cond_0

    .line 61
    invoke-virtual {v0}, Ljava/nio/IntBuffer;->clear()Ljava/nio/Buffer;

    .line 62
    invoke-virtual {v0, p0}, Ljava/nio/IntBuffer;->put([I)Ljava/nio/IntBuffer;

    .line 63
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/IntBuffer;->position(I)Ljava/nio/Buffer;

    .line 68
    :goto_0
    return-object v0

    .line 65
    :cond_0
    invoke-static {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->makeIntBuffer([I)Ljava/nio/IntBuffer;

    move-result-object v0

    .line 66
    sget-object v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->mPolygonVertexPool:Ljava/util/Hashtable;

    array-length v2, p0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method
