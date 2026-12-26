.class Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;
.super Landroid/service/wallpaper/WallpaperService$Engine;
.source "AmbientTime.java"

# interfaces
.implements Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$RenderFinish;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "AmbientTimeEngine"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;
    }
.end annotation


# static fields
.field private static final CLASS_NAME:Ljava/lang/String; = "AmbeintView.Engine"

.field private static final ENGINE_STATE_PAUSE:I = 0x1

.field private static final ENGINE_STATE_RESUME:I = 0x2

.field private static final ENGINE_STATE_STOP:I


# instance fields
.field mBReceiver:Landroid/content/BroadcastReceiver;

.field private mEngineState:I

.field mFadeRunner:Ljava/lang/Runnable;

.field private mGLHelper:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

.field mHandler:Landroid/os/Handler;

.field private mHeight:I

.field protected mIconResources:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray",
            "<",
            "Ljava/lang/Integer;",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;",
            ">;"
        }
    .end annotation
.end field

.field mIsKeyLockScreen:Z

.field mIsShowTime:Z

.field mIsViewCreate:Z

.field private mOrbLock:Ljava/lang/Object;

.field protected mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray",
            "<",
            "Ljava/lang/Integer;",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;",
            ">;"
        }
    .end annotation
.end field

.field protected mPositioners:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray",
            "<",
            "Ljava/lang/Integer;",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;",
            ">;"
        }
    .end annotation
.end field

.field private mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

.field private mRenderLock:Ljava/lang/Object;

.field protected mRenders:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray",
            "<",
            "Ljava/lang/Integer;",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;",
            ">;"
        }
    .end annotation
.end field

.field private mSurfaceChanged:Z

.field private mSurfaceChangedLock:Ljava/lang/Object;

.field mVisible:Z





.field private mWidth:I

.field final synthetic this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;


# direct methods
.method constructor <init>(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 195
    iput-object p1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    invoke-direct {p0, p1}, Landroid/service/wallpaper/WallpaperService$Engine;-><init>(Landroid/service/wallpaper/WallpaperService;)V

    .line 152
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    iput-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mHandler:Landroid/os/Handler;

    .line 169
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mGLHelper:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    .line 170
    iput-boolean v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mSurfaceChanged:Z

    .line 171
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbLock:Ljava/lang/Object;

    .line 172
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenderLock:Ljava/lang/Object;

    .line 173
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mSurfaceChangedLock:Ljava/lang/Object;

    .line 174
    iput v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mEngineState:I

    .line 176
    new-instance v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$1;

    invoke-direct {v1, p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$1;-><init>(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)V

    iput-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mBReceiver:Landroid/content/BroadcastReceiver;

    .line 196
    const-string v1, "AmbeintView.Engine"

    const-string v2, " create engine : "

    invoke-static {v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 198
    iput-boolean v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIsViewCreate:Z

    .line 200
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 201
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 202
    const-string v1, "android.intent.action.TIME_SET"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 203
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mBReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v1, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 204
    return-void
.end method

.method static synthetic access$0(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)V
    .locals 0

    .prologue
    .line 428
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->setDateFormatSetting()V

    return-void
.end method

.method static synthetic access$1(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 172
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenderLock:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$10(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)I
    .locals 1

    .prologue
    .line 174
    iget v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mEngineState:I

    return v0
.end method

.method static synthetic access$11(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 173
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mSurfaceChangedLock:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$12(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Z
    .locals 1

    .prologue
    .line 170
    iget-boolean v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mSurfaceChanged:Z

    return v0
.end method

.method static synthetic access$13(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)V
    .locals 0

    .prologue
    .line 921
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->changeBufferSize()V

    return-void
.end method

.method static synthetic access$14(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;Z)V
    .locals 0

    .prologue
    .line 170
    iput-boolean p1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mSurfaceChanged:Z

    return-void
.end method

.method static synthetic access$15(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)V
    .locals 0

    .prologue
    .line 535
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->checkUnlock()V

    return-void
.end method

.method static synthetic access$16(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;
    .locals 1

    .prologue
    .line 145
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    return-object v0
.end method

.method static synthetic access$2(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;
    .locals 1

    .prologue
    .line 169
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mGLHelper:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    return-object v0
.end method

.method static synthetic access$3(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;)V
    .locals 0

    .prologue
    .line 169
    iput-object p1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mGLHelper:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    return-void
.end method

.method static synthetic access$4(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)V
    .locals 0

    .prologue
    .line 1130
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->loadObjects()V

    return-void
.end method

.method static synthetic access$5(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)V
    .locals 0

    .prologue
    .line 1012
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->loadResources()V

    return-void
.end method

.method static synthetic access$6(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 171
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbLock:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$7(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)I
    .locals 1

    .prologue
    .line 159
    iget v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mWidth:I

    return v0
.end method

.method static synthetic access$8(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)I
    .locals 1

    .prologue
    .line 160
    iget v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mHeight:I

    return v0
.end method

.method static synthetic access$9(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;Z)V
    .locals 0

    .prologue
    .line 980
    invoke-direct {p0, p1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->changeDrawMode(Z)V

    return-void
.end method

.method private addOrb()V
    .locals 5

    .prologue
    .line 1156
    new-instance v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;

    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    invoke-virtual {v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f020035

    invoke-direct {v1, v2, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;-><init>(Landroid/content/res/Resources;I)V

    .line 1157
    .local v1, "param":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mGLHelper:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    iget-object v2, v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mGL:Ljavax/microedition/khronos/opengles/GL10;

    iget-object v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    invoke-virtual {v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->loadTexture(Ljavax/microedition/khronos/opengles/GL10;Landroid/content/res/Resources;)V

    .line 1159
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->size()I

    move-result v0

    .line 1160
    .local v0, "number":I
    add-int/lit8 v2, v0, 0x1

    mul-int/lit8 v2, v2, 0x1

    iput v2, v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mRounds:I

    .line 1161
    sget-object v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/StaticField;->OBJECT_FIRST_COLORS:[I

    aget v2, v2, v0

    invoke-virtual {v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->changeColor(I)V

    .line 1162
    iget-object v2, v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v3, 0x11

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1163
    invoke-virtual {v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->resetRandomObjectSize()V

    .line 1165
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1166
    return-void
.end method

.method private addTexture(Landroid/content/res/Resources;II)V
    .locals 3
    .param p1, "res"    # Landroid/content/res/Resources;
    .param p2, "resid"    # I
    .param p3, "key"    # I

    .prologue
    .line 1120
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mGLHelper:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mGLHelper:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    iget-boolean v1, v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mIsinit:Z

    if-eqz v1, :cond_0

    .line 1121
    new-instance v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;

    invoke-direct {v0, p1, p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;-><init>(Landroid/content/res/Resources;I)V

    .line 1122
    .local v0, "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mGLHelper:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    iget-object v1, v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mGL:Ljavax/microedition/khronos/opengles/GL10;

    invoke-virtual {v0, v1, p1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->loadTexture(Ljavax/microedition/khronos/opengles/GL10;Landroid/content/res/Resources;)V

    .line 1123
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIconResources:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1125
    .end local v0    # "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    :cond_0
    return-void
.end method

.method private changeBufferSize()V
    .locals 11

    .prologue
    .line 922
    iget-object v7, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbLock:Ljava/lang/Object;

    monitor-enter v7

    .line 923
    :try_start_0
    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    if-eqz v6, :cond_0

    .line 924
    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mPositioners:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v6}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->size()I

    move-result v0

    .line 925
    .local v0, "count":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-lt v1, v0, :cond_2

    .line 930
    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenders:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v6}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->size()I

    move-result v0

    .line 931
    const/4 v1, 0x0

    :goto_1
    if-lt v1, v0, :cond_3

    .line 936
    const/4 v6, 0x1

    iput-boolean v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIsViewCreate:Z

    .line 922
    .end local v0    # "count":I
    .end local v1    # "i":I
    :cond_0
    monitor-exit v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 940
    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    if-eqz v6, :cond_1

    .line 941
    iget-object v7, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbLock:Ljava/lang/Object;

    monitor-enter v7

    .line 943
    :try_start_1
    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenders:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const v8, 0x10001

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v6, v8}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;

    .line 944
    .local v5, "timeRender":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;
    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mGLHelper:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    iget-object v6, v6, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mGL:Ljavax/microedition/khronos/opengles/GL10;

    iget-object v8, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    iget-object v8, v8, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mApplicationAttributes:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v5, v6, v8}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->initializeBuffer(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V

    .line 947
    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenders:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/4 v8, 0x2

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v6, v8}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;

    .line 948
    .local v2, "moveRender":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;
    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mGLHelper:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    iget-object v6, v6, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mGL:Ljavax/microedition/khronos/opengles/GL10;

    iget-object v8, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    iget-object v8, v8, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mApplicationAttributes:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v2, v6, v8}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->initializeBuffer(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V

    .line 941
    monitor-exit v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 951
    .end local v2    # "moveRender":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;
    .end local v5    # "timeRender":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;
    :cond_1
    return-void

    .line 926
    .restart local v0    # "count":I
    .restart local v1    # "i":I
    :cond_2
    :try_start_2
    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mPositioners:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v6, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->get(I)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    move-result-object v3

    .line 927
    .local v3, "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;>;"
    iget-object v6, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mObject:Ljava/lang/Object;

    check-cast v6, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;

    iget v8, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mWidth:I

    iget v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mHeight:I

    iget-object v10, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v6, v8, v9, v10}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;->setRound(IILcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V

    .line 925
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 932
    .end local v3    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;>;"
    :cond_3
    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenders:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v6, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->get(I)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    move-result-object v4

    .line 933
    .local v4, "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;>;"
    iget-object v6, v4, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mObject:Ljava/lang/Object;

    check-cast v6, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;

    iget v8, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mWidth:I

    iget v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mHeight:I

    invoke-virtual {v6, v8, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;->setRound(II)V

    .line 931
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 922
    .end local v0    # "count":I
    .end local v1    # "i":I
    .end local v4    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;>;"
    :catchall_0
    move-exception v6

    monitor-exit v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v6

    .line 941
    :catchall_1
    move-exception v6

    :try_start_3
    monitor-exit v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v6
.end method

.method private changeDrawMode(Z)V
    .locals 2
    .param p1, "change"    # Z

    .prologue
    .line 981
    if-eqz p1, :cond_0

    .line 982
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->changeNextMode()V

    .line 984
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    iget v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mNowMode:I

    packed-switch v0, :pswitch_data_0

    .line 996
    :goto_0
    return-void

    .line 986
    :pswitch_0
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    const/4 v1, 0x1

    iput v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mNowMode:I

    goto :goto_0

    .line 990
    :pswitch_1
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    const/4 v1, 0x2

    iput v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mNowMode:I

    goto :goto_0

    .line 984
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private changeNextMode()V
    .locals 2

    .prologue
    .line 1002
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    iget v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mNowMode:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mNowMode:I

    .line 1004
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    iget v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mNowMode:I

    const/4 v1, 0x2

    if-le v0, v1, :cond_0

    .line 1005
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    const/4 v1, 0x1

    iput v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mNowMode:I

    .line 1007
    :cond_0
    return-void
.end method

.method private checkUnlock()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIsKeyLockScreen:Z

    return-void
.end method

.method private loadIconResource()V
    .locals 6

    .prologue
    .line 1021
    iget-object v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIconResources:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    if-nez v3, :cond_0

    .line 1022
    new-instance v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const-class v4, Ljava/lang/Integer;

    const-class v5, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;

    invoke-direct {v3, v4, v5}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;-><init>(Ljava/lang/Class;Ljava/lang/Class;)V

    iput-object v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIconResources:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    .line 1033
    :goto_0
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->loadTimeResource()V

    .line 1034
    return-void

    .line 1024
    :cond_0
    iget-object v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIconResources:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->size()I

    move-result v0

    .line 1025
    .local v0, "count":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    if-lt v1, v0, :cond_1

    .line 1029
    iget-object v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIconResources:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->removeAll()V

    goto :goto_0

    .line 1026
    :cond_1
    iget-object v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIconResources:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v3, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->get(I)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    move-result-object v2

    .line 1027
    .local v2, "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    iget-object v3, v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mObject:Ljava/lang/Object;

    check-cast v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;

    invoke-virtual {v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->destroy()V

    .line 1025
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method private loadObjects()V
    .locals 7

    .prologue
    .line 1132
    iget-object v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    if-nez v4, :cond_0

    .line 1133
    new-instance v4, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const-class v5, Ljava/lang/Integer;

    const-class v6, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;

    invoke-direct {v4, v5, v6}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;-><init>(Ljava/lang/Class;Ljava/lang/Class;)V

    iput-object v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    .line 1136
    :cond_0
    iget-object v5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbLock:Ljava/lang/Object;

    monitor-enter v5

    .line 1137
    :try_start_0
    iget-object v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v4}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->size()I

    move-result v1

    .line 1138
    .local v1, "count":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-lt v2, v1, :cond_2

    .line 1143
    iget-object v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v4}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->size()I

    move-result v4

    const/4 v6, 0x6

    if-ge v4, v6, :cond_1

    .line 1144
    iget-object v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v4}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->size()I

    move-result v4

    rsub-int/lit8 v1, v4, 0x6

    .line 1145
    const/4 v2, 0x0

    :goto_1
    if-lt v2, v1, :cond_3

    .line 1136
    :cond_1
    monitor-exit v5

    .line 1150
    return-void

    .line 1139
    :cond_2
    iget-object v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v4, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->get(I)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    move-result-object v3

    .line 1140
    .local v3, "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    iget-object v0, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mObject:Ljava/lang/Object;

    check-cast v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;

    .line 1141
    .local v0, "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    iget-object v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mGLHelper:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    iget-object v4, v4, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mGL:Ljavax/microedition/khronos/opengles/GL10;

    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    invoke-virtual {v6}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v0, v4, v6}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->loadTexture(Ljavax/microedition/khronos/opengles/GL10;Landroid/content/res/Resources;)V

    .line 1138
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1146
    .end local v0    # "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    .end local v3    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    :cond_3
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addOrb()V

    .line 1145
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 1136
    .end local v1    # "count":I
    .end local v2    # "i":I
    :catchall_0
    move-exception v4

    monitor-exit v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v4
.end method

.method private loadPositioner()V
    .locals 4

    .prologue
    .line 440
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mPositioners:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    if-nez v1, :cond_0

    .line 441
    new-instance v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const-class v2, Ljava/lang/Integer;

    const-class v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;

    invoke-direct {v1, v2, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;-><init>(Ljava/lang/Class;Ljava/lang/Class;)V

    iput-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mPositioners:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    .line 446
    :goto_0
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mPositioners:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->removeAll()V

    .line 450
    new-instance v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;

    invoke-direct {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;-><init>()V

    .line 451
    .local v0, "timePositioner":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    iget-object v1, v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mColorSetData:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->setBaseColorData(Ljava/util/ArrayList;)V

    .line 453
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mPositioners:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 454
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mPositioners:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 455
    return-void

    .line 443
    .end local v0    # "timePositioner":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;
    :cond_0
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mPositioners:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->removeAll()V

    goto :goto_0
.end method

.method private loadRender()V
    .locals 5

    .prologue
    .line 408
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenders:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    if-nez v2, :cond_0

    .line 409
    new-instance v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const-class v3, Ljava/lang/Integer;

    const-class v4, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;

    invoke-direct {v2, v3, v4}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;-><init>(Ljava/lang/Class;Ljava/lang/Class;)V

    iput-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenders:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    .line 412
    :cond_0
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenders:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->removeAll()V

    .line 415
    new-instance v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;

    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    invoke-virtual {v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;-><init>(Landroid/content/res/Resources;)V

    .line 416
    .local v0, "dateRender":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenders:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const v3, 0x10001

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 417
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->setDateFormatSetting()V

    .line 420
    new-instance v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;

    invoke-direct {v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;-><init>()V

    .line 421
    .local v1, "timeOrbRender":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenders:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 422
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenders:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 423
    return-void
.end method

.method private loadResources()V
    .locals 0

    .prologue
    .line 1014
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->loadIconResource()V

    .line 1015
    return-void
.end method

.method private loadTimeResource()V
    .locals 4

    .prologue
    .line 1040
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIconResources:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    if-nez v1, :cond_0

    .line 1041
    new-instance v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const-class v2, Ljava/lang/Integer;

    const-class v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;

    invoke-direct {v1, v2, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;-><init>(Ljava/lang/Class;Ljava/lang/Class;)V

    iput-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIconResources:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    .line 1044
    :cond_0
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    invoke-virtual {v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 1047
    .local v0, "res":Landroid/content/res/Resources;
    const v1, 0x7f020001

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1050
    const v1, 0x7f020002

    const/16 v2, 0x33

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1051
    const v1, 0x7f020003

    const/16 v2, 0x34

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1054
    const v1, 0x7f020004

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1055
    const v1, 0x7f020005

    const/4 v2, 0x2

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1056
    const v1, 0x7f020006

    const/4 v2, 0x3

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1057
    const v1, 0x7f020007

    const/4 v2, 0x4

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1058
    const v1, 0x7f020008

    const/4 v2, 0x5

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1059
    const v1, 0x7f020009

    const/4 v2, 0x6

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1060
    const v1, 0x7f02000a

    const/4 v2, 0x7

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1061
    const v1, 0x7f02000b

    const/16 v2, 0x8

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1062
    const v1, 0x7f02000c

    const/16 v2, 0x9

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1063
    const v1, 0x7f02000d

    const/16 v2, 0xa

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1066
    const v1, 0x7f02000e

    const/16 v2, 0xc

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1067
    const v1, 0x7f02000f

    const/16 v2, 0xd

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1068
    const v1, 0x7f020010

    const/16 v2, 0xe

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1069
    const v1, 0x7f020011

    const/16 v2, 0xf

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1070
    const v1, 0x7f020012

    const/16 v2, 0x10

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1071
    const v1, 0x7f020013

    const/16 v2, 0x11

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1072
    const v1, 0x7f020014

    const/16 v2, 0x12

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1075
    const v1, 0x7f020015

    const/16 v2, 0x13

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1076
    const v1, 0x7f020016

    const/16 v2, 0x14

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1077
    const v1, 0x7f020017

    const/16 v2, 0x15

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1078
    const v1, 0x7f020018

    const/16 v2, 0x16

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1079
    const v1, 0x7f020019

    const/16 v2, 0x17

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1080
    const v1, 0x7f02001a

    const/16 v2, 0x18

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1081
    const v1, 0x7f02001b

    const/16 v2, 0x19

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1082
    const v1, 0x7f02001c

    const/16 v2, 0x1a

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1083
    const v1, 0x7f02001d

    const/16 v2, 0x1b

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1084
    const v1, 0x7f02001e

    const/16 v2, 0x1c

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1085
    const v1, 0x7f02001f

    const/16 v2, 0x1d

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1086
    const v1, 0x7f020020

    const/16 v2, 0x1e

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1089
    const v1, 0x7f020021

    const/16 v2, 0x1f

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1090
    const v1, 0x7f020022

    const/16 v2, 0x20

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1091
    const v1, 0x7f020023

    const/16 v2, 0x21

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1092
    const v1, 0x7f020024

    const/16 v2, 0x22

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1093
    const v1, 0x7f020025

    const/16 v2, 0x23

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1094
    const v1, 0x7f020026

    const/16 v2, 0x24

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1095
    const v1, 0x7f020027

    const/16 v2, 0x25

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1096
    const v1, 0x7f020028

    const/16 v2, 0x26

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1097
    const v1, 0x7f020029

    const/16 v2, 0x27

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1098
    const v1, 0x7f02002a

    const/16 v2, 0x28

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1101
    const v1, 0x7f02002b

    const/16 v2, 0x29

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1102
    const v1, 0x7f02002c

    const/16 v2, 0x2a

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1103
    const v1, 0x7f02002d

    const/16 v2, 0x2b

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1104
    const v1, 0x7f02002e

    const/16 v2, 0x2c

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1105
    const v1, 0x7f02002f

    const/16 v2, 0x2d

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1106
    const v1, 0x7f020030

    const/16 v2, 0x2e

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1107
    const v1, 0x7f020031

    const/16 v2, 0x2f

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1108
    const v1, 0x7f020032

    const/16 v2, 0x30

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1109
    const v1, 0x7f020033

    const/16 v2, 0x31

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1110
    const v1, 0x7f020034

    const/16 v2, 0x32

    invoke-direct {p0, v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->addTexture(Landroid/content/res/Resources;II)V

    .line 1111
    return-void
.end method

.method private onPause()V
    .locals 2

    .prologue
    .line 391
    const-string v0, "AmbeintView.Engine"

    const-string v1, " onPause"

    invoke-static {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 393
    const/4 v0, 0x1

    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mEngineState:I

    .line 395
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    invoke-virtual {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->isStoped()Z

    move-result v0

    if-nez v0, :cond_0

    .line 396
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    invoke-virtual {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->onPause()V

    .line 399
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mFadeRunner:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    .line 400
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mFadeRunner:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 402
    :cond_1
    return-void
.end method

.method private onResume()V
    .locals 13

    .prologue
    .line 312
    const-string v9, "AmbeintView.Engine"

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, " object:"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " resume : "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    invoke-virtual {v10, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " show time: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 313
    sget-boolean v11, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsUtil;->sShowClock:Z

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 312
    invoke-static {v9, v10}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 314
    iget-object v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    iget-object v9, v9, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mApplicationAttributes:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    if-nez v9, :cond_0

    .line 385
    :goto_0
    return-void

    .line 317
    :cond_0
    const/4 v9, 0x0

    iput-boolean v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIsKeyLockScreen:Z

    iget-object v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    invoke-static {v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsUtil;->shouldShowClock(Landroid/content/Context;)Z

    move-result v9

    iput-boolean v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIsShowTime:Z

    iget-object v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    iget-object v9, v9, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mApplicationAttributes:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v10, 0x102

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    invoke-static {v11, v12}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    iget-object v9, v9, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mApplicationAttributes:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v10, 0x19

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/4 v11, 0x0

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :cond_2

    .line 326
    iget-object v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    iget-object v9, v9, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mApplicationAttributes:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/4 v10, 0x1

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/4 v11, 0x1

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 327
    iget-object v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    iget-object v9, v9, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mApplicationAttributes:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v10, 0x10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/4 v11, 0x0

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 330
    iget-object v10, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbLock:Ljava/lang/Object;

    monitor-enter v10

    .line 331
    :try_start_0
    iget-object v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    if-eqz v9, :cond_1

    .line 332
    iget-object v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->size()I

    move-result v1

    .line 333
    .local v1, "count":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    if-lt v3, v1, :cond_7

    .line 330
    .end local v1    # "count":I
    .end local v3    # "i":I
    :cond_1
    monitor-exit v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 344
    :cond_2
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->setDateFormatSetting()V

    .line 347
    iget-object v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenders:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    iget-object v10, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    iget v10, v10, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mNowMode:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;

    .line 348
    .local v6, "render":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;
    invoke-virtual {v6}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;->resume()V

    .line 351
    iget-object v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mPositioners:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    iget-object v10, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    iget v10, v10, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mNowMode:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;

    .line 352
    .local v5, "positioner":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;
    invoke-virtual {v5}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;->resume()V

    .line 356
    :try_start_1
    iget-object v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mPositioners:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/4 v10, 0x1

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;

    .line 357
    .local v7, "timePositioner":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;
    if-eqz v7, :cond_3

    .line 358
    invoke-virtual {v7}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->resetCalendar()V

    .line 359
    :cond_3
    iget-object v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenders:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const v10, 0x10001

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;

    .line 360
    .local v8, "timeRender":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;
    if-eqz v8, :cond_4

    .line 361
    invoke-virtual {v8}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->resetCalendar()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 366
    .end local v7    # "timePositioner":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;
    .end local v8    # "timeRender":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;
    :cond_4
    :goto_2
    iget-object v10, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenderLock:Ljava/lang/Object;

    monitor-enter v10

    .line 367
    :try_start_2
    iget-object v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    if-eqz v9, :cond_need_render_res

    iget-object v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    invoke-virtual {v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->isStoped()Z

    move-result v9

    if-nez v9, :cond_need_render_res

    iget-object v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    invoke-virtual {v9}, Ljava/lang/Thread;->isAlive()Z

    move-result v9

    if-nez v9, :cond_6

    :cond_need_render_res

    .line 369
    iget-boolean v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIsViewCreate:Z

    if-eqz v9, :cond_5

    iget-object v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mGLHelper:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    if-nez v9, :cond_5

    .line 370
    new-instance v9, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    invoke-direct {v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;-><init>()V

    iput-object v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mGLHelper:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    .line 372
    :cond_5
    const-string v11, "AmbeintView.Engine"

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v12, " create new render!! render:"

    invoke-direct {v9, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v12, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v12, " state:"

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    .line 373
    iget-object v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    if-eqz v9, :cond_8

    iget-object v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    invoke-static {v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->access$0(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    :goto_3
    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 372
    invoke-static {v11, v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 374
    new-instance v9, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    invoke-direct {v9, p0, p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;-><init>(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$RenderFinish;)V

    iput-object v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    .line 375
    iget-object v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    invoke-virtual {v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->start()V

    .line 366
    :cond_6
    monitor-exit v10
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 379
    iget-object v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    invoke-virtual {v9}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->onResume()V

    .line 381
    iget-object v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    iget-object v9, v9, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mApplicationAttributes:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v10, 0x102

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    invoke-static {v11, v12}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 382
    const-string v9, "AmbeintView.Engine"

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, " resume out:"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v11, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    invoke-static {v11}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->access$0(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;)I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 384
    const/4 v9, 0x2

    iput v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mEngineState:I

    goto/16 :goto_0

    .line 334
    .end local v5    # "positioner":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;
    .end local v6    # "render":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;
    .restart local v1    # "count":I
    .restart local v3    # "i":I
    :cond_7
    :try_start_3
    iget-object v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v9, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->get(I)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    move-result-object v4

    .line 335
    .local v4, "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    iget-object v0, v4, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mObject:Ljava/lang/Object;

    check-cast v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;

    .line 336
    .local v0, "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    iget-object v9, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mAttribute:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/4 v11, 0x1

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/4 v12, 0x1

    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    invoke-virtual {v9, v11, v12}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->replace(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 337
    add-int/lit8 v9, v3, 0x1

    mul-int/lit8 v9, v9, 0x1

    iput v9, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->mRounds:I

    .line 333
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_1

    .line 330
    .end local v0    # "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    .end local v1    # "count":I
    .end local v3    # "i":I
    .end local v4    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    :catchall_0
    move-exception v9

    monitor-exit v10
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v9

    .line 362
    .restart local v5    # "positioner":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;
    .restart local v6    # "render":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;
    :catch_0
    move-exception v2

    .line 363
    .local v2, "ex":Ljava/lang/Exception;
    const-string v9, "AmbeintView.Engine"

    invoke-static {v9, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->traceException(Ljava/lang/String;Ljava/lang/Exception;)V

    goto/16 :goto_2

    .line 373
    .end local v2    # "ex":Ljava/lang/Exception;
    :cond_8
    :try_start_4
    const-string v9, "null"

    goto :goto_3

    .line 366
    :catchall_1
    move-exception v9

    monitor-exit v10
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v9
.end method

.method private setDateFormatSetting()V
    .locals 4

    .prologue
    .line 429
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    invoke-static {v2}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v1, 0x18

    .line 432
    .local v1, "timeFormat":I
    :goto_0
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenders:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const v3, 0x10001

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;

    .line 433
    .local v0, "dateRender":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;
    invoke-virtual {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->setHourDisplayFormat(I)V

    .line 434
    return-void

    .line 430
    .end local v0    # "dateRender":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;
    .end local v1    # "timeFormat":I
    :cond_0
    const/16 v1, 0xc

    goto :goto_0
.end method

.method private setPostFadeIn()V
    .locals 4

    .prologue
    .line 551
    new-instance v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$2;

    invoke-direct {v0, p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$2;-><init>(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)V

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mFadeRunner:Ljava/lang/Runnable;

    .line 561
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mFadeRunner:Ljava/lang/Runnable;

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 562
    return-void
.end method


# virtual methods
.method public onCreate(Landroid/view/SurfaceHolder;)V
    .locals 4
    .param p1, "surfaceHolder"    # Landroid/view/SurfaceHolder;

    .prologue
    const/4 v3, 0x1

    .line 211
    invoke-super {p0, p1}, Landroid/service/wallpaper/WallpaperService$Engine;->onCreate(Landroid/view/SurfaceHolder;)V

    .line 212
    const-string v0, "AmbeintView.Engine"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " onCreate object:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 214
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->loadRender()V

    .line 215
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->loadPositioner()V

    .line 217
    invoke-interface {p1, v3}, Landroid/view/SurfaceHolder;->setFormat(I)V

    .line 219
    invoke-virtual {p0, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->setTouchEventsEnabled(Z)V

    .line 220
    return-void
.end method

.method public onDestroy()V
    .locals 11

    .prologue
    const/4 v10, 0x0

    const/4 v9, 0x0

    .line 227
    invoke-super {p0}, Landroid/service/wallpaper/WallpaperService$Engine;->onDestroy()V

    .line 229
    const-string v6, "AmbeintView.Engine"

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, " onDestroy  object:"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 231
    invoke-virtual {p0, v10}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->setTouchEventsEnabled(Z)V

    .line 233
    iput v10, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mEngineState:I

    .line 236
    :goto_0
    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    if-eqz v6, :cond_0

    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    invoke-static {v6}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->access$0(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;)I

    move-result v6

    const/high16 v7, 0x10000

    if-ne v6, v7, :cond_5

    .line 245
    :cond_0
    iget-object v7, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbLock:Ljava/lang/Object;

    monitor-enter v7

    .line 246
    :try_start_0
    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    if-eqz v6, :cond_1

    .line 247
    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v6}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->size()I

    move-result v1

    .line 248
    .local v1, "count":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    if-lt v2, v1, :cond_6

    .line 256
    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v6}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->removeAll()V

    .line 258
    .end local v1    # "count":I
    .end local v2    # "i":I
    :cond_1
    const/4 v6, 0x0

    iput-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    .line 245
    monitor-exit v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 262
    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mBReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v6, :cond_2

    .line 263
    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    iget-object v7, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mBReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v6, v7}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 264
    iput-object v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mBReceiver:Landroid/content/BroadcastReceiver;

    .line 268
    :cond_2
    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mPositioners:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    if-eqz v6, :cond_3

    .line 269
    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mPositioners:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v6}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->size()I

    move-result v1

    .line 270
    .restart local v1    # "count":I
    const/4 v2, 0x0

    .restart local v2    # "i":I
    :goto_2
    if-lt v2, v1, :cond_8

    .line 274
    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mPositioners:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v6}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->removeAll()V

    .line 275
    iput-object v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mPositioners:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    .line 279
    .end local v1    # "count":I
    .end local v2    # "i":I
    :cond_3
    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenders:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    if-eqz v6, :cond_4

    .line 280
    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenders:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v6}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->size()I

    move-result v1

    .line 281
    .restart local v1    # "count":I
    const/4 v2, 0x0

    .restart local v2    # "i":I
    :goto_3
    if-lt v2, v1, :cond_9

    .line 285
    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenders:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v6}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->removeAll()V

    .line 286
    iput-object v9, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenders:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    .line 288
    .end local v1    # "count":I
    .end local v2    # "i":I
    :cond_4
    const-string v6, "AmbeintView.Engine"

    const-string v7, " onDestroy out: "

    invoke-static {v6, v7}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 289
    return-void

    .line 238
    :cond_5
    const-wide/16 v6, 0xa

    :try_start_1
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 239
    :catch_0
    move-exception v6

    goto :goto_0

    .line 249
    .restart local v1    # "count":I
    .restart local v2    # "i":I
    :cond_6
    :try_start_2
    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v6, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->get(I)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    move-result-object v3

    .line 250
    .local v3, "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    iget-object v0, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mObject:Ljava/lang/Object;

    check-cast v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;

    .line 251
    .local v0, "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mGLHelper:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    if-eqz v6, :cond_7

    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mGLHelper:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    iget-object v6, v6, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mGL:Ljavax/microedition/khronos/opengles/GL10;

    if-eqz v6, :cond_7

    .line 252
    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mGLHelper:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    iget-object v6, v6, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mGL:Ljavax/microedition/khronos/opengles/GL10;

    invoke-virtual {v0, v6}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->unloadTexture(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 254
    :cond_7
    invoke-virtual {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->destroy()V

    .line 248
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 245
    .end local v0    # "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    .end local v1    # "count":I
    .end local v2    # "i":I
    .end local v3    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    :catchall_0
    move-exception v6

    monitor-exit v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v6

    .line 271
    .restart local v1    # "count":I
    .restart local v2    # "i":I
    :cond_8
    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mPositioners:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v6, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->get(I)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    move-result-object v4

    .line 272
    .local v4, "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;>;"
    iget-object v6, v4, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mObject:Ljava/lang/Object;

    check-cast v6, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;

    invoke-virtual {v6}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;->destroy()V

    .line 270
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 282
    .end local v4    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;>;"
    :cond_9
    iget-object v6, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenders:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v6, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->get(I)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    move-result-object v5

    .line 283
    .local v5, "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;>;"
    iget-object v6, v5, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mObject:Ljava/lang/Object;

    check-cast v6, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;

    invoke-virtual {v6}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;->destroy()V

    .line 281
    add-int/lit8 v2, v2, 0x1

    goto :goto_3
.end method

.method public onRenderFinished(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V
    .locals 7
    .param p1, "helper"    # Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray",
            "<",
            "Ljava/lang/Integer;",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 569
    .local p2, "resources":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    const-string v4, "AmbientTime"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "st onRenderFinished object:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 571
    const/4 v1, 0x0

    .line 572
    .local v1, "count":I
    iget-object v5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbLock:Ljava/lang/Object;

    monitor-enter v5

    .line 573
    :try_start_0
    iget-object v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    if-eqz v4, :cond_0

    if-eqz p1, :cond_0

    .line 574
    iget-object v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v4}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->size()I

    move-result v1

    .line 575
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-lt v2, v1, :cond_3

    .line 572
    .end local v2    # "i":I
    :cond_0
    monitor-exit v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 583
    if-eqz p2, :cond_1

    .line 584
    invoke-virtual {p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->size()I

    move-result v1

    .line 585
    const/4 v2, 0x0

    .restart local v2    # "i":I
    :goto_1
    if-lt v2, v1, :cond_4

    .line 589
    invoke-virtual {p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->removeAll()V

    .line 592
    .end local v2    # "i":I
    :cond_1
    if-eqz p1, :cond_2

    .line 593
    invoke-virtual {p1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->destroy()V

    .line 594
    const/4 p1, 0x0

    .line 598
    :cond_2
    const/4 v4, 0x0

    iput-object v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    .line 600
    const-string v4, "AmbientTime"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "ed onRenderFinished object:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 601
    return-void

    .line 576
    .restart local v2    # "i":I
    :cond_3
    :try_start_1
    iget-object v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v4, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->get(I)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    move-result-object v3

    .line 577
    .local v3, "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    iget-object v0, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mObject:Ljava/lang/Object;

    check-cast v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;

    .line 578
    .local v0, "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    iget-object v4, p1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mGL:Ljavax/microedition/khronos/opengles/GL10;

    invoke-virtual {v0, v4}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->unloadTexture(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 575
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 572
    .end local v0    # "ap":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;
    .end local v2    # "i":I
    .end local v3    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    :catchall_0
    move-exception v4

    monitor-exit v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v4

    .line 586
    .restart local v2    # "i":I
    :cond_4
    invoke-virtual {p2, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->get(I)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    move-result-object v3

    .line 587
    .restart local v3    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    iget-object v4, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mObject:Ljava/lang/Object;

    check-cast v4, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;

    invoke-virtual {v4}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->destroy()V

    .line 585
    add-int/lit8 v2, v2, 0x1

    goto :goto_1
.end method

.method public onSurfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 4
    .param p1, "holder"    # Landroid/view/SurfaceHolder;
    .param p2, "format"    # I
    .param p3, "width"    # I
    .param p4, "height"    # I

    .prologue
    .line 466
    invoke-super {p0, p1, p2, p3, p4}, Landroid/service/wallpaper/WallpaperService$Engine;->onSurfaceChanged(Landroid/view/SurfaceHolder;III)V

    .line 467
    const-string v0, "AmbeintView.Engine"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "surface changed :"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " w:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " h:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " format:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 469
    iget v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mWidth:I

    if-ne v0, p3, :cond_0

    iget v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mHeight:I

    if-eq v0, p4, :cond_1

    .line 470
    :cond_0
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mSurfaceChangedLock:Ljava/lang/Object;

    monitor-enter v1

    .line 471
    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mSurfaceChanged:Z

    .line 470
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 475
    :cond_1
    iput p3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mWidth:I

    .line 476
    iput p4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mHeight:I

    .line 478
    if-ltz p3, :cond_2

    if-gez p4, :cond_3

    .line 495
    :cond_2
    :goto_0
    return-void

    .line 470
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 482
    :cond_3
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenderLock:Ljava/lang/Object;

    monitor-enter v1

    .line 483
    :try_start_2
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    if-eqz v0, :cond_need_render_surf

    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    invoke-virtual {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->isStoped()Z

    move-result v0

    if-nez v0, :cond_need_render_surf

    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_5

    :cond_need_render_surf

    .line 485
    iget-boolean v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIsViewCreate:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mGLHelper:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    if-nez v0, :cond_4

    .line 486
    new-instance v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    invoke-direct {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;-><init>()V

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mGLHelper:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    .line 488
    :cond_4
    const-string v2, "AmbeintView.Engine"

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, " create new render 2!! render:"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " state:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 489
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    invoke-static {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->access$0(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :goto_1
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 488
    invoke-static {v2, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 490
    new-instance v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    invoke-direct {v0, p0, p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;-><init>(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$RenderFinish;)V

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    .line 491
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    invoke-virtual {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->start()V

    .line 482
    :cond_5
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 494
    const-string v0, "AmbeintView.Engine"

    const-string v1, "surface changed out"

    invoke-static {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 489
    :cond_6
    :try_start_3
    const-string v0, "null"

    goto :goto_1

    .line 482
    :catchall_1
    move-exception v0

    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method

.method public onSurfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 3
    .param p1, "holder"    # Landroid/view/SurfaceHolder;

    .prologue
    .line 504
    invoke-super {p0, p1}, Landroid/service/wallpaper/WallpaperService$Engine;->onSurfaceCreated(Landroid/view/SurfaceHolder;)V

    .line 505
    const-string v0, "AmbeintView.Engine"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onSurfaceCreated object:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 507
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mGLHelper:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    if-nez v0, :cond_0

    .line 508
    new-instance v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    invoke-direct {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;-><init>()V

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mGLHelper:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    .line 511
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIsViewCreate:Z

    .line 512
    return-void
.end method

.method public onSurfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 3
    .param p1, "holder"    # Landroid/view/SurfaceHolder;

    .prologue
    .line 521
    const-string v0, "AmbeintView.Engine"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onSurfaceDestroyed object:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 522
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIsViewCreate:Z

    .line 524
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    invoke-virtual {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->isStoped()Z

    move-result v0

    if-nez v0, :cond_0

    .line 525
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRender:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;

    invoke-virtual {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->onStop()V

    .line 528
    :cond_0
    invoke-super {p0, p1}, Landroid/service/wallpaper/WallpaperService$Engine;->onSurfaceDestroyed(Landroid/view/SurfaceHolder;)V

    .line 529
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)V
    .locals 4
    .param p1, "evt"    # Landroid/view/MotionEvent;

    .prologue
    .line 961
    const-string v1, "AmbeintView.Engine"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onToucheEvent action:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " visible:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->isVisible()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 963
    iget-boolean v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIsViewCreate:Z

    if-nez v1, :cond_0

    .line 973
    :goto_0
    return-void

    .line 966
    :cond_0
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbLock:Ljava/lang/Object;

    monitor-enter v2

    .line 967
    :try_start_0
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    if-eqz v1, :cond_1

    .line 969
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mPositioners:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    iget-object v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    iget v3, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mNowMode:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;

    .line 970
    .local v0, "positioner":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    iget-object v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    iget-object v3, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mApplicationAttributes:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v0, p1, v1, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;->touchEvent(Landroid/view/MotionEvent;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)Z

    .line 966
    .end local v0    # "positioner":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;
    :cond_1
    monitor-exit v2

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public onVisibilityChanged(Z)V
    .locals 4
    .param p1, "visible"    # Z

    .prologue
    .line 296
    const-string v1, "AmbeintView.Engine"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " onVisibilityChanged : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 297
    iget-boolean v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mVisible:Z

    .line 298
    .local v0, "old":Z
    iput-boolean p1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mVisible:Z

    .line 299
    if-eq v0, p1, :cond_0

    .line 300
    if-eqz p1, :cond_1

    .line 301
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->onResume()V

    .line 306
    :cond_0
    :goto_0
    return-void

    .line 303
    :cond_1
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->onPause()V

    goto :goto_0
.end method

.method public onCommand(Ljava/lang/String;IIILandroid/os/Bundle;Z)Landroid/os/Bundle;
    .registers 15

    .prologue
    invoke-super/range {p0 .. p6}, Landroid/service/wallpaper/WallpaperService$Engine;->onCommand(Ljava/lang/String;IIILandroid/os/Bundle;Z)Landroid/os/Bundle;
    move-result-object v0

    if-nez p1, :cond_check
    return-object v0

    :cond_check
    const-string v1, "android.wallpaper.tap"
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :cond_tap

    const-string v1, "android.wallpaper.secondaryTap"
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :cond_tap

    return-object v0

    :cond_tap
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0

    # 1. ACTION_DOWN = 0
    move-wide v2, v0
    const/4 v4, 0x0
    int-to-float v5, p2
    int-to-float v6, p3
    const/4 v7, 0x0
    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;
    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->onTouchEvent(Landroid/view/MotionEvent;)V
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    # 2. ACTION_UP = 1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    const-wide/16 v2, 0x28
    add-long/2addr v2, v0
    const/4 v4, 0x1
    int-to-float v5, p2
    int-to-float v6, p3
    const/4 v7, 0x0
    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;
    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->onTouchEvent(Landroid/view/MotionEvent;)V
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    invoke-super/range {p0 .. p6}, Landroid/service/wallpaper/WallpaperService$Engine;->onCommand(Ljava/lang/String;IIILandroid/os/Bundle;Z)Landroid/os/Bundle;
    move-result-object v0
    return-object v0
.end method
