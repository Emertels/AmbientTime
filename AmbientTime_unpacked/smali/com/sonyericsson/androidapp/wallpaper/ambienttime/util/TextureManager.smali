.class public Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/TextureManager;
.super Ljava/lang/Object;
.source "TextureManager.java"


# static fields
.field public static final EXT_BUFFER_ID:I = 0x20000000

.field public static final EXT_TEX_ID_BACKBUFFER:I = 0x10001001

.field public static final EXT_TEX_ID_STRINGCANVAS:I = 0x10001002

.field private static final TEXTURES:Landroid/util/SparseIntArray;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 23
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/TextureManager;->TEXTURES:Landroid/util/SparseIntArray;

    .line 22
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final addTexture(II)V
    .locals 1
    .param p0, "resId"    # I
    .param p1, "texId"    # I

    .prologue
    .line 36
    sget-object v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/TextureManager;->TEXTURES:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p0, p1}, Landroid/util/SparseIntArray;->append(II)V

    .line 37
    return-void
.end method

.method public static final deleteAll(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 4
    .param p0, "gl"    # Ljavax/microedition/khronos/opengles/GL10;

    .prologue
    .line 61
    sget-object v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/TextureManager;->TEXTURES:Landroid/util/SparseIntArray;

    invoke-virtual {v3}, Landroid/util/SparseIntArray;->size()I

    move-result v2

    .line 62
    .local v2, "size":I
    if-lez v2, :cond_0

    .line 63
    add-int/lit8 v0, v2, -0x1

    .local v0, "i":I
    :goto_0
    if-gez v0, :cond_1

    .line 70
    .end local v0    # "i":I
    :cond_0
    return-void

    .line 64
    .restart local v0    # "i":I
    :cond_1
    sget-object v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/TextureManager;->TEXTURES:Landroid/util/SparseIntArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v1

    .line 65
    .local v1, "resId":I
    const/high16 v3, 0x20000000

    if-ge v3, v1, :cond_2

    .line 66
    invoke-static {p0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/TextureManager;->deleteTexture(Ljavax/microedition/khronos/opengles/GL10;I)V

    .line 63
    :cond_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_0
.end method

.method public static final deleteTexture(Ljavax/microedition/khronos/opengles/GL10;I)V
    .locals 4
    .param p0, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p1, "resId"    # I

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 45
    sget-object v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/TextureManager;->TEXTURES:Landroid/util/SparseIntArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseIntArray;->indexOfKey(I)I

    move-result v1

    if-ltz v1, :cond_0

    if-eqz p0, :cond_0

    .line 46
    new-array v0, v3, [I

    .line 47
    .local v0, "texId":[I
    sget-object v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/TextureManager;->TEXTURES:Landroid/util/SparseIntArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v1

    aput v1, v0, v2

    .line 48
    invoke-interface {p0, v3, v0, v2}, Ljavax/microedition/khronos/opengles/GL10;->glDeleteTextures(I[II)V

    .line 49
    sget-object v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/TextureManager;->TEXTURES:Landroid/util/SparseIntArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseIntArray;->delete(I)V

    .line 51
    .end local v0    # "texId":[I
    :cond_0
    return-void
.end method
