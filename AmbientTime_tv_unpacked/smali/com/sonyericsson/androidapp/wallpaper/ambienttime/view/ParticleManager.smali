.class public Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;
.super Ljava/lang/Object;
.source "ParticleManager.java"


# static fields
.field private static final MAX_FRAME_VERTEX:I = 0x3e8

.field private static mColors:[I

.field private static mCoords:[I

.field private static mVertices:[I


# instance fields
.field private mParticles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;",
            ">;"
        }
    .end annotation
.end field

.field private mTextureId:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 26
    const/16 v0, 0x4650

    new-array v0, v0, [I

    sput-object v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mVertices:[I

    .line 27
    const/16 v0, 0x2ee0

    new-array v0, v0, [I

    sput-object v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mCoords:[I

    .line 28
    const/16 v0, 0x5dc0

    new-array v0, v0, [I

    sput-object v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mColors:[I

    .line 23
    return-void
.end method

.method constructor <init>(Ljavax/microedition/khronos/opengles/GL10;Landroid/content/res/Resources;)V
    .locals 1
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "res"    # Landroid/content/res/Resources;

    .prologue
    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mParticles:Ljava/util/List;

    .line 40
    invoke-direct {p0, p1, p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->loadTexture(Ljavax/microedition/khronos/opengles/GL10;Landroid/content/res/Resources;)V

    .line 41
    return-void
.end method

.method private loadTexture(Ljavax/microedition/khronos/opengles/GL10;Landroid/content/res/Resources;)V
    .locals 2
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "res"    # Landroid/content/res/Resources;

    .prologue
    .line 49
    const/4 v1, 0x2

    new-array v0, v1, [I

    .line 50
    .local v0, "size":[I
    const v1, 0x7f020035

    invoke-static {p1, p2, v1, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->loadTexture(Ljavax/microedition/khronos/opengles/GL10;Landroid/content/res/Resources;I[I)I

    .line 51
    return-void
.end method


# virtual methods
.method public addPrticle(FFFFIIIII)V
    .locals 3
    .param p1, "x"    # F
    .param p2, "y"    # F
    .param p3, "width"    # F
    .param p4, "height"    # F
    .param p5, "r"    # I
    .param p6, "g"    # I
    .param p7, "b"    # I
    .param p8, "alpha"    # I
    .param p9, "aliveFrame"    # I

    .prologue
    .line 68
    new-instance v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;

    invoke-direct {v0, p9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;-><init>(I)V

    .line 69
    .local v0, "particle":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;
    iput p1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;->mDestX:F

    .line 70
    iput p2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;->mDestY:F

    .line 71
    iput p3, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;->mDestWidth:F

    .line 72
    iput p4, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;->mDestHeight:F

    .line 73
    int-to-float v1, p5

    iput v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;->mRed:F

    .line 74
    int-to-float v1, p6

    iput v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;->mGreen:F

    .line 75
    int-to-float v1, p7

    iput v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;->mBlue:F

    .line 76
    int-to-float v1, p8

    iput v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;->mAlpha:F

    .line 78
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mParticles:Ljava/util/List;

    monitor-enter v2

    .line 79
    :try_start_0
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mParticles:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 78
    monitor-exit v2

    .line 81
    return-void

    .line 78
    :catchall_0
    move-exception v1

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public addPrticle(FFFFIIIIII)V
    .locals 0
    .param p1, "x"    # F
    .param p2, "y"    # F
    .param p3, "width"    # F
    .param p4, "height"    # F
    .param p5, "r"    # I
    .param p6, "g"    # I
    .param p7, "b"    # I
    .param p8, "alpha"    # I
    .param p9, "aliveFrame"    # I
    .param p10, "texid"    # I

    .prologue
    .line 99
    invoke-virtual/range {p0 .. p9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->addPrticle(FFFFIIIII)V

    .line 100
    iput p10, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mTextureId:I

    .line 101
    return-void
.end method

.method public draw(Ljavax/microedition/khronos/opengles/GL10;FF)V
    .locals 27
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "screenWidth"    # F
    .param p3, "screenHeight"    # F

    .prologue
    .line 110
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 112
    .local v12, "deletes":Ljava/util/List;, "Ljava/util/List<Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;>;"
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mParticles:Ljava/util/List;

    move-object/from16 v23, v0

    invoke-interface/range {v23 .. v23}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v23

    :goto_0
    invoke-interface/range {v23 .. v23}, Ljava/util/Iterator;->hasNext()Z

    move-result v24

    if-nez v24, :cond_0

    .line 120
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mParticles:Ljava/util/List;

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    invoke-interface {v0, v12}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    .line 122
    const/16 v20, 0x0

    .line 123
    .local v20, "vertexIndex":I
    const/4 v7, 0x0

    .line 124
    .local v7, "colorsIndex":I
    const/4 v10, 0x0

    .line 126
    .local v10, "coordsIndex":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mParticles:Ljava/util/List;

    move-object/from16 v23, v0

    invoke-interface/range {v23 .. v23}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v23

    :goto_1
    invoke-interface/range {v23 .. v23}, Ljava/util/Iterator;->hasNext()Z

    move-result v24

    if-nez v24, :cond_2

    .line 186
    sget-object v23, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mVertices:[I

    invoke-static/range {v23 .. v23}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->makeVertexIntBuffer([I)Ljava/nio/IntBuffer;

    move-result-object v22

    .line 187
    .local v22, "verticesBuffer":Ljava/nio/Buffer;
    sget-object v23, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mColors:[I

    invoke-static/range {v23 .. v23}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->makeColorsIntBuffer([I)Ljava/nio/IntBuffer;

    move-result-object v6

    .line 188
    .local v6, "colorsBuffer":Ljava/nio/Buffer;
    sget-object v23, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mCoords:[I

    invoke-static/range {v23 .. v23}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GraphicsUtil;->makeTexCoordsIntBuffer([I)Ljava/nio/IntBuffer;

    move-result-object v9

    .line 190
    .local v9, "coordsBuffer":Ljava/nio/Buffer;
    const/16 v23, 0xde1

    move-object/from16 v0, p1

    move/from16 v1, v23

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL10;->glEnable(I)V

    .line 191
    const/16 v23, 0xc53

    const/16 v24, 0x1102

    move-object/from16 v0, p1

    move/from16 v1, v23

    move/from16 v2, v24

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/opengles/GL10;->glHint(II)V

    .line 192
    const/16 v23, 0xc50

    const/16 v24, 0x1102

    move-object/from16 v0, p1

    move/from16 v1, v23

    move/from16 v2, v24

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/opengles/GL10;->glHint(II)V

    .line 194
    const/16 v23, 0xde1

    move-object/from16 v0, p0

    iget v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mTextureId:I

    move/from16 v24, v0

    move-object/from16 v0, p1

    move/from16 v1, v23

    move/from16 v2, v24

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/opengles/GL10;->glBindTexture(II)V

    .line 195
    const/16 v23, 0x3

    const/16 v24, 0x1406

    const/16 v25, 0x0

    move-object/from16 v0, p1

    move/from16 v1, v23

    move/from16 v2, v24

    move/from16 v3, v25

    move-object/from16 v4, v22

    invoke-interface {v0, v1, v2, v3, v4}, Ljavax/microedition/khronos/opengles/GL10;->glVertexPointer(IIILjava/nio/Buffer;)V

    .line 196
    const v23, 0x8074

    move-object/from16 v0, p1

    move/from16 v1, v23

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL10;->glEnableClientState(I)V

    .line 197
    const/16 v23, 0x4

    const/16 v24, 0x1406

    const/16 v25, 0x0

    move-object/from16 v0, p1

    move/from16 v1, v23

    move/from16 v2, v24

    move/from16 v3, v25

    invoke-interface {v0, v1, v2, v3, v6}, Ljavax/microedition/khronos/opengles/GL10;->glColorPointer(IIILjava/nio/Buffer;)V

    .line 198
    const v23, 0x8076

    move-object/from16 v0, p1

    move/from16 v1, v23

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL10;->glEnableClientState(I)V

    .line 199
    const/16 v23, 0x2

    const/16 v24, 0x1406

    const/16 v25, 0x0

    move-object/from16 v0, p1

    move/from16 v1, v23

    move/from16 v2, v24

    move/from16 v3, v25

    invoke-interface {v0, v1, v2, v3, v9}, Ljavax/microedition/khronos/opengles/GL10;->glTexCoordPointer(IIILjava/nio/Buffer;)V

    .line 200
    const v23, 0x8078

    move-object/from16 v0, p1

    move/from16 v1, v23

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL10;->glEnableClientState(I)V

    .line 202
    const/16 v23, 0x4

    const/16 v24, 0x0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mParticles:Ljava/util/List;

    move-object/from16 v25, v0

    invoke-interface/range {v25 .. v25}, Ljava/util/List;->size()I

    move-result v25

    mul-int/lit8 v25, v25, 0x6

    move-object/from16 v0, p1

    move/from16 v1, v23

    move/from16 v2, v24

    move/from16 v3, v25

    invoke-interface {v0, v1, v2, v3}, Ljavax/microedition/khronos/opengles/GL10;->glDrawArrays(III)V

    .line 204
    const v23, 0x8078

    move-object/from16 v0, p1

    move/from16 v1, v23

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL10;->glDisableClientState(I)V

    .line 205
    const/16 v23, 0xde1

    move-object/from16 v0, p1

    move/from16 v1, v23

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL10;->glDisable(I)V

    .line 206
    return-void

    .line 112
    .end local v6    # "colorsBuffer":Ljava/nio/Buffer;
    .end local v7    # "colorsIndex":I
    .end local v9    # "coordsBuffer":Ljava/nio/Buffer;
    .end local v10    # "coordsIndex":I
    .end local v20    # "vertexIndex":I
    .end local v22    # "verticesBuffer":Ljava/nio/Buffer;
    :cond_0
    invoke-interface/range {v23 .. v23}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;

    .line 113
    .local v15, "particle":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;
    invoke-virtual {v15}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;->isAlive()Z

    move-result v24

    if-eqz v24, :cond_1

    .line 114
    invoke-virtual {v15}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;->countUP()V

    goto/16 :goto_0

    .line 116
    :cond_1
    invoke-interface {v12, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 126
    .end local v15    # "particle":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;
    .restart local v7    # "colorsIndex":I
    .restart local v10    # "coordsIndex":I
    .restart local v20    # "vertexIndex":I
    :cond_2
    invoke-interface/range {v23 .. v23}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;

    .line 127
    .restart local v15    # "particle":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;
    iget v0, v15, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;->mDestX:F

    move/from16 v24, v0

    div-float v24, v24, p2

    const/high16 v25, 0x40000000    # 2.0f

    mul-float v24, v24, v25

    const/high16 v25, 0x3f800000    # 1.0f

    sub-float v17, v24, v25

    .line 128
    .local v17, "vLeft":F
    iget v0, v15, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;->mDestY:F

    move/from16 v24, v0

    div-float v24, v24, p3

    const/high16 v25, 0x40000000    # 2.0f

    mul-float v24, v24, v25

    const/high16 v25, 0x3f800000    # 1.0f

    sub-float v19, v24, v25

    .line 129
    .local v19, "vTop":F
    iget v0, v15, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;->mDestWidth:F

    move/from16 v24, v0

    div-float v24, v24, p2

    const/high16 v25, 0x40000000    # 2.0f

    mul-float v24, v24, v25

    add-float v18, v17, v24

    .line 130
    .local v18, "vRight":F
    iget v0, v15, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;->mDestHeight:F

    move/from16 v24, v0

    div-float v24, v24, p3

    const/high16 v25, 0x40000000    # 2.0f

    mul-float v24, v24, v25

    add-float v16, v19, v24

    .line 133
    .local v16, "vBottom":F
    move/from16 v0, v19

    neg-float v0, v0

    move/from16 v19, v0

    .line 134
    move/from16 v0, v16

    neg-float v0, v0

    move/from16 v16, v0

    .line 135
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mVertices:[I

    add-int/lit8 v21, v20, 0x1

    .end local v20    # "vertexIndex":I
    .local v21, "vertexIndex":I
    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v20

    .line 136
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mVertices:[I

    add-int/lit8 v20, v21, 0x1

    .end local v21    # "vertexIndex":I
    .restart local v20    # "vertexIndex":I
    invoke-static/range {v19 .. v19}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v21

    .line 137
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mVertices:[I

    add-int/lit8 v21, v20, 0x1

    .end local v20    # "vertexIndex":I
    .restart local v21    # "vertexIndex":I
    const/16 v25, 0x0

    invoke-static/range {v25 .. v25}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v20

    .line 138
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mVertices:[I

    add-int/lit8 v20, v21, 0x1

    .end local v21    # "vertexIndex":I
    .restart local v20    # "vertexIndex":I
    invoke-static/range {v18 .. v18}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v21

    .line 139
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mVertices:[I

    add-int/lit8 v21, v20, 0x1

    .end local v20    # "vertexIndex":I
    .restart local v21    # "vertexIndex":I
    invoke-static/range {v19 .. v19}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v20

    .line 140
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mVertices:[I

    add-int/lit8 v20, v21, 0x1

    .end local v21    # "vertexIndex":I
    .restart local v20    # "vertexIndex":I
    const/16 v25, 0x0

    invoke-static/range {v25 .. v25}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v21

    .line 141
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mVertices:[I

    add-int/lit8 v21, v20, 0x1

    .end local v20    # "vertexIndex":I
    .restart local v21    # "vertexIndex":I
    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v20

    .line 142
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mVertices:[I

    add-int/lit8 v20, v21, 0x1

    .end local v21    # "vertexIndex":I
    .restart local v20    # "vertexIndex":I
    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v21

    .line 143
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mVertices:[I

    add-int/lit8 v21, v20, 0x1

    .end local v20    # "vertexIndex":I
    .restart local v21    # "vertexIndex":I
    const/16 v25, 0x0

    invoke-static/range {v25 .. v25}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v20

    .line 144
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mVertices:[I

    add-int/lit8 v20, v21, 0x1

    .end local v21    # "vertexIndex":I
    .restart local v20    # "vertexIndex":I
    invoke-static/range {v18 .. v18}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v21

    .line 145
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mVertices:[I

    add-int/lit8 v21, v20, 0x1

    .end local v20    # "vertexIndex":I
    .restart local v21    # "vertexIndex":I
    invoke-static/range {v19 .. v19}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v20

    .line 146
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mVertices:[I

    add-int/lit8 v20, v21, 0x1

    .end local v21    # "vertexIndex":I
    .restart local v20    # "vertexIndex":I
    const/16 v25, 0x0

    invoke-static/range {v25 .. v25}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v21

    .line 147
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mVertices:[I

    add-int/lit8 v21, v20, 0x1

    .end local v20    # "vertexIndex":I
    .restart local v21    # "vertexIndex":I
    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v20

    .line 148
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mVertices:[I

    add-int/lit8 v20, v21, 0x1

    .end local v21    # "vertexIndex":I
    .restart local v20    # "vertexIndex":I
    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v21

    .line 149
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mVertices:[I

    add-int/lit8 v21, v20, 0x1

    .end local v20    # "vertexIndex":I
    .restart local v21    # "vertexIndex":I
    const/16 v25, 0x0

    invoke-static/range {v25 .. v25}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v20

    .line 150
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mVertices:[I

    add-int/lit8 v20, v21, 0x1

    .end local v21    # "vertexIndex":I
    .restart local v20    # "vertexIndex":I
    invoke-static/range {v18 .. v18}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v21

    .line 151
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mVertices:[I

    add-int/lit8 v21, v20, 0x1

    .end local v20    # "vertexIndex":I
    .restart local v21    # "vertexIndex":I
    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v20

    .line 152
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mVertices:[I

    add-int/lit8 v20, v21, 0x1

    .end local v21    # "vertexIndex":I
    .restart local v20    # "vertexIndex":I
    const/16 v25, 0x0

    invoke-static/range {v25 .. v25}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v21

    .line 153
    iget v0, v15, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;->mFrameCount:I

    move/from16 v24, v0

    move/from16 v0, v24

    int-to-float v0, v0

    move/from16 v24, v0

    .line 154
    iget v0, v15, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;->mAliveFrame:I

    move/from16 v25, v0

    move/from16 v0, v25

    int-to-float v0, v0

    move/from16 v25, v0

    .line 153
    div-float v14, v24, v25

    .line 155
    .local v14, "lifePercentage":F
    const/high16 v5, 0x3f800000    # 1.0f

    .line 157
    .local v5, "alpha":F
    const/high16 v24, 0x3f800000    # 1.0f

    sub-float v5, v24, v14

    .line 159
    const/4 v13, 0x0

    .local v13, "j":I
    move v8, v7

    .end local v7    # "colorsIndex":I
    .local v8, "colorsIndex":I
    :goto_2
    const/16 v24, 0x6

    move/from16 v0, v24

    if-lt v13, v0, :cond_3

    .line 170
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mCoords:[I

    add-int/lit8 v11, v10, 0x1

    .end local v10    # "coordsIndex":I
    .local v11, "coordsIndex":I
    const/16 v25, 0x0

    invoke-static/range {v25 .. v25}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v10

    .line 171
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mCoords:[I

    add-int/lit8 v10, v11, 0x1

    .end local v11    # "coordsIndex":I
    .restart local v10    # "coordsIndex":I
    const/16 v25, 0x0

    invoke-static/range {v25 .. v25}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v11

    .line 172
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mCoords:[I

    add-int/lit8 v11, v10, 0x1

    .end local v10    # "coordsIndex":I
    .restart local v11    # "coordsIndex":I
    const/high16 v25, 0x3f800000    # 1.0f

    invoke-static/range {v25 .. v25}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v10

    .line 173
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mCoords:[I

    add-int/lit8 v10, v11, 0x1

    .end local v11    # "coordsIndex":I
    .restart local v10    # "coordsIndex":I
    const/16 v25, 0x0

    invoke-static/range {v25 .. v25}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v11

    .line 174
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mCoords:[I

    add-int/lit8 v11, v10, 0x1

    .end local v10    # "coordsIndex":I
    .restart local v11    # "coordsIndex":I
    const/16 v25, 0x0

    invoke-static/range {v25 .. v25}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v10

    .line 175
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mCoords:[I

    add-int/lit8 v10, v11, 0x1

    .end local v11    # "coordsIndex":I
    .restart local v10    # "coordsIndex":I
    const/high16 v25, 0x3f800000    # 1.0f

    invoke-static/range {v25 .. v25}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v11

    .line 177
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mCoords:[I

    add-int/lit8 v11, v10, 0x1

    .end local v10    # "coordsIndex":I
    .restart local v11    # "coordsIndex":I
    const/high16 v25, 0x3f800000    # 1.0f

    invoke-static/range {v25 .. v25}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v10

    .line 178
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mCoords:[I

    add-int/lit8 v10, v11, 0x1

    .end local v11    # "coordsIndex":I
    .restart local v10    # "coordsIndex":I
    const/16 v25, 0x0

    invoke-static/range {v25 .. v25}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v11

    .line 179
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mCoords:[I

    add-int/lit8 v11, v10, 0x1

    .end local v10    # "coordsIndex":I
    .restart local v11    # "coordsIndex":I
    const/16 v25, 0x0

    invoke-static/range {v25 .. v25}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v10

    .line 180
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mCoords:[I

    add-int/lit8 v10, v11, 0x1

    .end local v11    # "coordsIndex":I
    .restart local v10    # "coordsIndex":I
    const/high16 v25, 0x3f800000    # 1.0f

    invoke-static/range {v25 .. v25}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v11

    .line 181
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mCoords:[I

    add-int/lit8 v11, v10, 0x1

    .end local v10    # "coordsIndex":I
    .restart local v11    # "coordsIndex":I
    const/high16 v25, 0x3f800000    # 1.0f

    invoke-static/range {v25 .. v25}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v10

    .line 182
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mCoords:[I

    add-int/lit8 v10, v11, 0x1

    .end local v11    # "coordsIndex":I
    .restart local v10    # "coordsIndex":I
    const/high16 v25, 0x3f800000    # 1.0f

    invoke-static/range {v25 .. v25}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    aput v25, v24, v11

    move v7, v8

    .end local v8    # "colorsIndex":I
    .restart local v7    # "colorsIndex":I
    goto/16 :goto_1

    .line 160
    .end local v7    # "colorsIndex":I
    .restart local v8    # "colorsIndex":I
    :cond_3
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mColors:[I

    add-int/lit8 v7, v8, 0x1

    .line 161
    .end local v8    # "colorsIndex":I
    .restart local v7    # "colorsIndex":I
    iget v0, v15, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;->mRed:F

    move/from16 v25, v0

    const/high16 v26, 0x437f0000    # 255.0f

    div-float v25, v25, v26

    invoke-static/range {v25 .. v25}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    .line 160
    aput v25, v24, v8

    .line 162
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mColors:[I

    add-int/lit8 v8, v7, 0x1

    .line 163
    .end local v7    # "colorsIndex":I
    .restart local v8    # "colorsIndex":I
    iget v0, v15, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;->mGreen:F

    move/from16 v25, v0

    const/high16 v26, 0x437f0000    # 255.0f

    div-float v25, v25, v26

    invoke-static/range {v25 .. v25}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    .line 162
    aput v25, v24, v7

    .line 164
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mColors:[I

    add-int/lit8 v7, v8, 0x1

    .line 165
    .end local v8    # "colorsIndex":I
    .restart local v7    # "colorsIndex":I
    iget v0, v15, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;->mBlue:F

    move/from16 v25, v0

    const/high16 v26, 0x437f0000    # 255.0f

    div-float v25, v25, v26

    invoke-static/range {v25 .. v25}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    .line 164
    aput v25, v24, v8

    .line 166
    sget-object v24, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/ParticleManager;->mColors:[I

    add-int/lit8 v8, v7, 0x1

    .line 167
    .end local v7    # "colorsIndex":I
    .restart local v8    # "colorsIndex":I
    iget v0, v15, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/Particle;->mAlpha:F

    move/from16 v25, v0

    const/high16 v26, 0x437f0000    # 255.0f

    div-float v25, v25, v26

    mul-float v25, v25, v5

    invoke-static/range {v25 .. v25}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v25

    .line 166
    aput v25, v24, v7

    .line 159
    add-int/lit8 v13, v13, 0x1

    goto/16 :goto_2
.end method
