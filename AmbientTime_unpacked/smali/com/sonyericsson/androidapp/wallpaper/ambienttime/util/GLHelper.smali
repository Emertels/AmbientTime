.class public Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;
.super Ljava/lang/Object;
.source "GLHelper.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "GLHelper"


# instance fields
.field public mEGL:Ljavax/microedition/khronos/egl/EGL10;

.field private mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

.field private mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

.field private mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

.field private mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

.field public mGL:Ljavax/microedition/khronos/opengles/GL10;

.field private mHolder:Landroid/view/SurfaceHolder;

.field public mIsinit:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mIsinit:Z

    .line 53
    return-void
.end method

.method private createSurface()Z
    .locals 6

    .prologue
    const/4 v0, 0x0

    .line 138
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mHolder:Landroid/view/SurfaceHolder;

    if-nez v1, :cond_1

    .line 152
    :cond_0
    :goto_0
    return v0

    .line 142
    :cond_1
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEGL:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    sget-object v3, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v4, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v5, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v1, v2, v3, v4, v5}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 146
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEGL:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    iget-object v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mHolder:Landroid/view/SurfaceHolder;

    const/4 v5, 0x0

    invoke-interface {v1, v2, v3, v4, v5}, Ljavax/microedition/khronos/egl/EGL10;->eglCreateWindowSurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljava/lang/Object;[I)Ljavax/microedition/khronos/egl/EGLSurface;

    move-result-object v1

    iput-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    .line 148
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v2, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    if-eq v1, v2, :cond_0

    .line 152
    const/4 v0, 0x1

    goto :goto_0
.end method

.method private endGLES()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 166
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    if-eqz v0, :cond_0

    .line 167
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEGL:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    sget-object v2, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v3, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v4, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v0, v1, v2, v3, v4}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 168
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEGL:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroySurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z

    .line 170
    iput-object v5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    .line 173
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    if-eqz v0, :cond_1

    .line 174
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEGL:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroyContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 175
    iput-object v5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    .line 178
    :cond_1
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    if-eqz v0, :cond_2

    .line 179
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEGL:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/egl/EGL10;->eglTerminate(Ljavax/microedition/khronos/egl/EGLDisplay;)Z

    .line 180
    iput-object v5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    .line 183
    :cond_2
    iput-object v5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEGL:Ljavax/microedition/khronos/egl/EGL10;

    .line 184
    iput-object v5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mGL:Ljavax/microedition/khronos/opengles/GL10;

    .line 185
    return-void
.end method

.method private endGraphics()V
    .locals 1

    .prologue
    .line 159
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mGL:Ljavax/microedition/khronos/opengles/GL10;

    invoke-static {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/TextureManager;->deleteAll(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 160
    return-void
.end method

.method private initGLES()Z
    .locals 11

    .prologue
    const/4 v4, 0x1

    const/4 v7, 0x0

    .line 76
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v8, 0x7

    if-gt v1, v8, :cond_0

    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mHolder:Landroid/view/SurfaceHolder;

    if-eqz v1, :cond_0

    .line 77
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mHolder:Landroid/view/SurfaceHolder;

    invoke-interface {v1, v4}, Landroid/view/SurfaceHolder;->setType(I)V

    .line 80
    :cond_0
    invoke-static {}, Ljavax/microedition/khronos/egl/EGLContext;->getEGL()Ljavax/microedition/khronos/egl/EGL;

    move-result-object v0

    check-cast v0, Ljavax/microedition/khronos/egl/EGL10;

    .line 82
    .local v0, "egl":Ljavax/microedition/khronos/egl/EGL10;
    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_DEFAULT_DISPLAY:Ljava/lang/Object;

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/egl/EGL10;->eglGetDisplay(Ljava/lang/Object;)Ljavax/microedition/khronos/egl/EGLDisplay;

    move-result-object v1

    iput-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    .line 84
    const/4 v1, 0x2

    new-array v6, v1, [I

    fill-array-data v6, :array_0

    .line 85
    .local v6, "version":[I
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-interface {v0, v1, v6}, Ljavax/microedition/khronos/egl/EGL10;->eglInitialize(Ljavax/microedition/khronos/egl/EGLDisplay;[I)Z

    move-result v1

    if-nez v1, :cond_2

    move v4, v7

    .line 114
    :cond_1
    :goto_0
    return v4

    .line 89
    :cond_2
    const/16 v1, 0x9

    new-array v2, v1, [I

    fill-array-data v2, :array_1

    .line 91
    .local v2, "configSpec":[I
    new-array v3, v4, [Ljavax/microedition/khronos/egl/EGLConfig;

    .line 92
    .local v3, "config":[Ljavax/microedition/khronos/egl/EGLConfig;
    new-array v5, v4, [I

    .line 93
    .local v5, "numConfigs":[I
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-interface/range {v0 .. v5}, Ljavax/microedition/khronos/egl/EGL10;->eglChooseConfig(Ljavax/microedition/khronos/egl/EGLDisplay;[I[Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    move-result v1

    if-nez v1, :cond_3

    move v4, v7

    .line 94
    goto :goto_0

    .line 96
    :cond_3
    aget-object v1, v3, v7

    if-nez v1, :cond_config_ok

    const/4 v1, 0x1

    new-array v2, v1, [I

    const/4 v1, 0x0

    const/16 v6, 0x3038

    aput v6, v2, v1

    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-interface/range {v0 .. v5}, Ljavax/microedition/khronos/egl/EGL10;->eglChooseConfig(Ljavax/microedition/khronos/egl/EGLDisplay;[I[Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    aget-object v1, v3, v7

    if-nez v1, :cond_config_ok

    move v4, v7

    goto :goto_0

    :cond_config_ok
    iput-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    .line 98
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v8, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    sget-object v9, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    const/4 v10, 0x0

    invoke-interface {v0, v1, v8, v9, v10}, Ljavax/microedition/khronos/egl/EGL10;->eglCreateContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljavax/microedition/khronos/egl/EGLContext;[I)Ljavax/microedition/khronos/egl/EGLContext;

    move-result-object v1

    iput-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    .line 99
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    sget-object v8, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    if-ne v1, v8, :cond_4

    move v4, v7

    .line 100
    goto :goto_0

    .line 103
    :cond_4
    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEGL:Ljavax/microedition/khronos/egl/EGL10;

    .line 104
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->createSurface()Z

    move-result v1

    if-nez v1, :cond_5

    move v4, v7

    .line 105
    goto :goto_0

    .line 108
    :cond_5
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-virtual {v1}, Ljavax/microedition/khronos/egl/EGLContext;->getGL()Ljavax/microedition/khronos/opengles/GL;

    move-result-object v1

    check-cast v1, Ljavax/microedition/khronos/opengles/GL10;

    iput-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mGL:Ljavax/microedition/khronos/opengles/GL10;

    .line 110
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v8, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    iget-object v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    iget-object v10, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v0, v1, v8, v9, v10}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    move-result v1

    if-nez v1, :cond_1

    move v4, v7

    .line 111
    goto :goto_0

    .line 84
    :array_0
    .array-data 4
        -0x1
        -0x1
    .end array-data

    .line 89
    :array_1
    .array-data 4
        0x3021
        0x8
        0x3024
        0x8
        0x3023
        0x8
        0x3022
        0x8
        0x3038
    .end array-data
.end method


# virtual methods
.method public destroy()V
    .locals 0

    .prologue
    .line 129
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->endGraphics()V

    .line 130
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->endGLES()V

    .line 131
    return-void
.end method

.method public endBuffer()V
    .locals 3

    .prologue
    .line 204
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mHolder:Landroid/view/SurfaceHolder;

    invoke-interface {v0}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-nez v0, :cond_0

    .line 207
    :goto_0
    return-void

    .line 206
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEGL:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglSwapBuffers(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z

    goto :goto_0
.end method

.method public init()V
    .locals 2

    .prologue
    .line 59
    iget-boolean v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mIsinit:Z

    if-eqz v0, :cond_0

    .line 69
    :goto_0
    return-void

    .line 62
    :cond_0
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->initGLES()Z

    move-result v0

    if-nez v0, :cond_1

    .line 63
    const-string v0, "GLHelper"

    const-string v1, "!!!!!!!ERROR!!!!!!!"

    invoke-static {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mIsinit:Z

    goto :goto_0

    .line 68
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mIsinit:Z

    goto :goto_0
.end method

.method public setSurfaceHolder(Landroid/view/SurfaceHolder;)V
    .locals 0
    .param p1, "holder"    # Landroid/view/SurfaceHolder;

    .prologue
    .line 122
    iput-object p1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mHolder:Landroid/view/SurfaceHolder;

    .line 123
    return-void
.end method

.method public startBuffer()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 192
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mHolder:Landroid/view/SurfaceHolder;

    invoke-interface {v0}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-nez v0, :cond_0

    .line 197
    :goto_0
    return-void

    .line 195
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mGL:Ljavax/microedition/khronos/opengles/GL10;

    const/16 v1, 0x4100

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL10;->glClear(I)V

    .line 196
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mGL:Ljavax/microedition/khronos/opengles/GL10;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-interface {v0, v2, v2, v2, v1}, Ljavax/microedition/khronos/opengles/GL10;->glClearColor(FFFF)V

    goto :goto_0
.end method
