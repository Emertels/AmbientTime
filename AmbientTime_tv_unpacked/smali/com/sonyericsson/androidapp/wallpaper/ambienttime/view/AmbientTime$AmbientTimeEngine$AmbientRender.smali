.class Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;
.super Ljava/lang/Thread;
.source "AmbientTime.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AmbientRender"
.end annotation


# static fields
.field private static final RENDER_PERIODIC_TIME:I = 0x32

.field private static final RENDER_SELEEP_TIME:I = 0xa

.field private static final RENDER_SELF_STOP_COUNT:I = 0x78

.field private static final RENDER_STATE_DEAD:I = 0x10000

.field private static final RENDER_STATE_INITIALIZE:I = 0x1

.field private static final RENDER_STATE_PAUSE:I = 0x3

.field private static final RENDER_STATE_PAUSED:I = 0x4

.field private static final RENDER_STATE_RUNNING:I = 0x2

.field private static final RENDER_STATE_STOP:I = 0x5

.field private static final RENDER_STATE_UNKNOWN:I = -0x10000000


# instance fields
.field private mCallback:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$RenderFinish;

.field private mCorrectionPeriod:I

.field private mSelfStopCounter:I

.field private mThreadState:I

.field final synthetic this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;


# direct methods
.method public constructor <init>(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$RenderFinish;)V
    .locals 1
    .param p2, "callback"    # Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$RenderFinish;

    .prologue
    .line 628
    iput-object p1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 618
    const/high16 v0, -0x10000000

    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mThreadState:I

    .line 622
    const/16 v0, 0x32

    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mCorrectionPeriod:I

    .line 629
    iput-object p2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mCallback:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$RenderFinish;

    .line 630
    return-void
.end method

.method static synthetic access$0(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;)I
    .locals 1

    .prologue
    .line 618
    iget v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mThreadState:I

    return v0
.end method

.method private clearCanvas()V
    .locals 2

    .prologue
    .line 684
    const-string v0, "AmbeintView.Engine"

    const-string v1, "clearCanvas in"

    invoke-static {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 685
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    iget-boolean v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIsViewCreate:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    invoke-static {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$2(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    invoke-static {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$2(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    move-result-object v0

    iget-boolean v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mIsinit:Z

    if-nez v0, :cond_1

    .line 691
    :cond_0
    :goto_0
    return-void

    .line 689
    :cond_1
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    invoke-static {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$2(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->startBuffer()V

    .line 690
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    invoke-static {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$2(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->endBuffer()V

    goto :goto_0
.end method


# virtual methods
.method isStoped()Z
    .locals 3

    .prologue
    const/4 v0, 0x1

    .line 637
    iget v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mThreadState:I

    const/high16 v2, 0x10000

    if-ne v1, v2, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    iget v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mThreadState:I

    const/4 v2, 0x5

    if-eq v1, v2, :cond_0

    const/4 v0, 0x0

    goto :goto_0
.end method

.method onPause()V
    .locals 3

    .prologue
    .line 663
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    invoke-static {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$1(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 664
    :try_start_0
    const-string v0, "AmbientRender"

    const-string v2, " state changed PAUSE."

    invoke-static {v0, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 665
    const/4 v0, 0x3

    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mThreadState:I

    .line 663
    monitor-exit v1

    .line 667
    return-void

    .line 663
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method onResume()V
    .locals 4

    .prologue
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    iget-object v1, v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    invoke-static {v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsUtil;->shouldShowClock(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_hide_clock

    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    iget-object v1, v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenders:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const v2, 0x10001

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;->setFade(I)V

    invoke-virtual {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;->resume()V

    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIsShowTime:Z

    goto :cond_0

    :cond_hide_clock
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIsShowTime:Z

    :cond_0
    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    invoke-static {v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$1(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 652
    :try_start_0
    iget v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mThreadState:I

    const/4 v3, 0x3

    if-eq v1, v3, :cond_1

    iget v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mThreadState:I

    const/4 v3, 0x4

    if-ne v1, v3, :cond_2

    .line 653
    :cond_1
    const-string v1, "AmbientRender"

    const-string v3, " state changed RUN."

    invoke-static {v1, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 654
    const/4 v1, 0x2

    iput v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mThreadState:I

    .line 651
    :cond_2
    monitor-exit v2

    .line 657
    return-void

    .line 651
    :catchall_0
    move-exception v1

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method onStop()V
    .locals 3

    .prologue
    .line 673
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    invoke-static {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$1(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 674
    :try_start_0
    const-string v0, "AmbientRender"

    const-string v2, " state changed STOP."

    invoke-static {v0, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 675
    const/4 v0, 0x5

    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mThreadState:I

    .line 673
    monitor-exit v1

    .line 677
    return-void

    .line 673
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public run()V
    .locals 26

    .prologue
    .line 699
    const-string v21, "AmbientRender"

    const-string v22, "run!!"

    invoke-static/range {v21 .. v22}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 700
    const/4 v4, 0x0

    .line 701
    .local v4, "backupGLHelper":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;
    const/4 v5, 0x0

    .line 703
    .local v5, "backupIR":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    :try_start_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v21

    const/16 v22, 0x5

    invoke-virtual/range {v21 .. v22}, Ljava/lang/Thread;->setPriority(I)V

    .line 708
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;
    move-object/from16 v21, v0
    invoke-static/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$2(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;
    move-result-object v21
    if-nez v21, :cond_check_isinit

    new-instance v21, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;
    invoke-direct/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;-><init>()V
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;
    move-object/from16 v22, v0
    move-object/from16 v0, v22
    move-object/from16 v1, v21
    invoke-static {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$3(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;)V

    :cond_check_isinit
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;
    move-object/from16 v21, v0
    invoke-static/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$2(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;
    move-result-object v21
    move-object/from16 v0, v21
    iget-boolean v1, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mIsinit:Z
    if-eqz v1, :cond_start_retry_init
    goto/16 :cond_2

    :cond_start_retry_init
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;
    move-object/from16 v21, v0
    invoke-static/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$1(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Ljava/lang/Object;
    move-result-object v22
    monitor-enter v22
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v21, 0x1
    :try_start_1
    move/from16 v0, v21
    move-object/from16 v1, p0
    iput v0, v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mThreadState:I
    monitor-exit v22
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v1, 0x0
    :retry_init_surface
    move-object/from16 v0, p0
    iget v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mThreadState:I
    const/4 v3, 0x5
    if-ne v2, v3, :cond_check_surf_valid
    goto :init_failed

    :cond_check_surf_valid
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;
    move-object/from16 v21, v0
    invoke-virtual/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->getSurfaceHolder()Landroid/view/SurfaceHolder;
    move-result-object v11
    .local v11, "holder":Landroid/view/SurfaceHolder;
    if-eqz v11, :cond_sleep_and_retry

    invoke-interface {v11}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;
    move-result-object v21
    if-eqz v21, :cond_sleep_and_retry

    invoke-virtual/range {v21 .. v21}, Landroid/view/Surface;->isValid()Z
    move-result v2
    if-eqz v2, :cond_sleep_and_retry

    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;
    move-object/from16 v21, v0
    invoke-static/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$2(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;
    move-result-object v21
    move-object/from16 v0, v21
    invoke-virtual {v0, v11}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->setSurfaceHolder(Landroid/view/SurfaceHolder;)V

    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;
    move-object/from16 v21, v0
    invoke-static/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$2(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;
    move-result-object v21
    invoke-virtual/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->init()V

    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;
    move-object/from16 v21, v0
    invoke-static/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$2(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;
    move-result-object v21
    move-object/from16 v0, v21
    iget-boolean v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mIsinit:Z
    if-eqz v2, :cond_sleep_and_retry
    goto/16 :cond_1

    :cond_sleep_and_retry
    const-wide/16 v2, 0x32

    invoke-static {v2, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsUtil;->safeSleep(J)V

    add-int/lit8 v1, v1, 0x1

    const/16 v2, 0x3c

    if-ge v1, v2, :init_failed

    goto/16 :retry_init_surface

    :init_failed
    :try_start_2
    const/4 v2, 0x5

    move-object/from16 v0, p0

    iput v2, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mThreadState:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 908
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$1(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Ljava/lang/Object;

    move-result-object v22

    monitor-enter v22

    .line 909
    :try_start_3
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    const/16 v23, 0x0

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-static {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$3(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;)V

    .line 910
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    const/16 v23, 0x0

    move-object/from16 v0, v23

    move-object/from16 v1, v21

    iput-object v0, v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIconResources:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    .line 911
    const/high16 v21, 0x10000

    move/from16 v0, v21

    move-object/from16 v1, p0

    iput v0, v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mThreadState:I

    .line 908
    monitor-exit v22
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 913
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mCallback:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$RenderFinish;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    invoke-interface {v0, v4, v5}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$RenderFinish;->onRenderFinished(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V

    .line 915
    .end local v11    # "holder":Landroid/view/SurfaceHolder;
    :goto_0
    return-void

    .line 709
    :catchall_0
    move-exception v21

    :try_start_4
    monitor-exit v22
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    throw v21
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 906
    :catchall_1
    move-exception v21

    .line 908
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v22, v0

    invoke-static/range {v22 .. v22}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$1(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Ljava/lang/Object;

    move-result-object v22

    monitor-enter v22

    .line 909
    :try_start_6
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v23, v0

    const/16 v24, 0x0

    invoke-static/range {v23 .. v24}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$3(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;)V

    .line 910
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v23, v0

    const/16 v24, 0x0

    move-object/from16 v0, v24

    move-object/from16 v1, v23

    iput-object v0, v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIconResources:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    .line 911
    const/high16 v23, 0x10000

    move/from16 v0, v23

    move-object/from16 v1, p0

    iput v0, v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mThreadState:I

    .line 908
    monitor-exit v22
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_9

    .line 913
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mCallback:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$RenderFinish;

    move-object/from16 v22, v0

    move-object/from16 v0, v22

    invoke-interface {v0, v4, v5}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$RenderFinish;->onRenderFinished(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V

    .line 914
    throw v21

    .line 908
    .restart local v11    # "holder":Landroid/view/SurfaceHolder;
    :catchall_2
    move-exception v21

    :try_start_7
    monitor-exit v22
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    throw v21

    .line 722
    :cond_1
    :try_start_8
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$2(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    move-result-object v4

    .line 725
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$4(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)V

    .line 726
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$5(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)V

    .line 728
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget-object v5, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIconResources:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    .line 730
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mPositioners:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    move-object/from16 v21, v0

    invoke-virtual/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->size()I

    move-result v6

    .line 732
    .local v6, "count":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$6(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Ljava/lang/Object;

    move-result-object v22

    monitor-enter v22
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 733
    const/4 v12, 0x0

    .local v12, "i":I
    :goto_1
    if-lt v12, v6, :cond_6

    .line 732
    :try_start_9
    monitor-exit v22
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 739
    :try_start_a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenders:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    move-object/from16 v21, v0

    invoke-virtual/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->size()I

    move-result v6

    .line 740
    const/4 v12, 0x0

    :goto_2
    if-lt v12, v6, :cond_7

    .line 746
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    move-object/from16 v21, v0

    invoke-virtual/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->size()I

    move-result v6

    .line 747
    const/4 v12, 0x0

    :goto_3
    if-lt v12, v6, :cond_8

    .line 752
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    invoke-static/range {v21 .. v22}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$9(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;Z)V

    .line 755
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenders:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    move-object/from16 v21, v0

    const v22, 0x10001

    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    invoke-virtual/range {v21 .. v22}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v20

    check-cast v20, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;

    .line 756
    .local v20, "timeRender":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$2(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    move-result-object v21

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mGL:Ljavax/microedition/khronos/opengles/GL10;

    move-object/from16 v21, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v22, v0

    invoke-static/range {v22 .. v22}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$16(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    move-result-object v22

    move-object/from16 v0, v22

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mApplicationAttributes:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    move-object/from16 v22, v0

    invoke-virtual/range {v20 .. v22}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;->initializeBuffer(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V

    .line 759
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenders:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    move-object/from16 v21, v0

    const/16 v22, 0x2

    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    invoke-virtual/range {v21 .. v22}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;

    .line 760
    .local v13, "moveRender":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$2(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    move-result-object v21

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mGL:Ljavax/microedition/khronos/opengles/GL10;

    move-object/from16 v21, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v22, v0

    invoke-static/range {v22 .. v22}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$16(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    move-result-object v22

    move-object/from16 v0, v22

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mApplicationAttributes:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    move-object/from16 v22, v0

    move-object/from16 v0, v21

    move-object/from16 v1, v22

    invoke-virtual {v13, v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;->initializeBuffer(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V

    .line 762
    invoke-direct/range {p0 .. p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->clearCanvas()V

    .line 765
    .end local v6    # "count":I
    .end local v11    # "holder":Landroid/view/SurfaceHolder;
    .end local v12    # "i":I
    .end local v13    # "moveRender":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMoveRender;
    .end local v20    # "timeRender":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeDateRender;
    :cond_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$1(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Ljava/lang/Object;

    move-result-object v22

    monitor-enter v22
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 766
    :try_start_b
    move-object/from16 v0, p0

    iget v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mThreadState:I

    move/from16 v21, v0

    const/16 v23, 0x1

    move/from16 v0, v21

    move/from16 v1, v23

    if-ne v0, v1, :cond_3

    .line 767
    const/16 v21, 0x2

    move/from16 v0, v21

    move-object/from16 v1, p0

    iput v0, v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mThreadState:I

    .line 765
    :cond_3
    monitor-exit v22
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 772
    :goto_4
    :try_start_c
    move-object/from16 v0, p0

    iget v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mThreadState:I

    move/from16 v21, v0

    const/16 v22, 0x2

    move/from16 v0, v21

    move/from16 v1, v22

    if-eq v0, v1, :cond_9

    move-object/from16 v0, p0

    iget v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mThreadState:I

    move/from16 v21, v0

    const/16 v22, 0x3

    move/from16 v0, v21

    move/from16 v1, v22

    if-eq v0, v1, :cond_9

    .line 773
    move-object/from16 v0, p0

    iget v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mThreadState:I

    move/from16 v21, v0

    const/16 v22, 0x4

    move/from16 v0, v21

    move/from16 v1, v22

    if-eq v0, v1, :cond_9

    .line 785
    :cond_4
    :goto_5
    move-object/from16 v0, p0

    iget v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mThreadState:I

    move/from16 v21, v0

    const/16 v22, 0x2

    move/from16 v0, v21

    move/from16 v1, v22

    if-eq v0, v1, :cond_b

    move-object/from16 v0, p0

    iget v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mThreadState:I

    move/from16 v21, v0

    const/16 v22, 0x3

    move/from16 v0, v21

    move/from16 v1, v22

    if-eq v0, v1, :cond_b

    .line 786
    move-object/from16 v0, p0

    iget v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mThreadState:I

    move/from16 v21, v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    const/16 v22, 0x4

    move/from16 v0, v21

    move/from16 v1, v22

    if-eq v0, v1, :cond_b

    .line 908
    :cond_5
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$1(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Ljava/lang/Object;

    move-result-object v22

    monitor-enter v22

    .line 909
    :try_start_d
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    const/16 v23, 0x0

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-static {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$3(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;)V

    .line 910
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    const/16 v23, 0x0

    move-object/from16 v0, v23

    move-object/from16 v1, v21

    iput-object v0, v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIconResources:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    .line 911
    const/high16 v21, 0x10000

    move/from16 v0, v21

    move-object/from16 v1, p0

    iput v0, v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mThreadState:I

    .line 908
    monitor-exit v22
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_a

    .line 913
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mCallback:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$RenderFinish;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    invoke-interface {v0, v4, v5}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$RenderFinish;->onRenderFinished(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V

    goto/16 :goto_0

    .line 734
    .restart local v6    # "count":I
    .restart local v11    # "holder":Landroid/view/SurfaceHolder;
    .restart local v12    # "i":I
    :cond_6
    :try_start_e
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mPositioners:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    invoke-virtual {v0, v12}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->get(I)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    move-result-object v15

    .line 735
    .local v15, "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;>;"
    iget-object v0, v15, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mObject:Ljava/lang/Object;

    move-object/from16 v21, v0

    check-cast v21, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v23, v0

    invoke-static/range {v23 .. v23}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$7(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)I

    move-result v23

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v24, v0

    invoke-static/range {v24 .. v24}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$8(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)I

    move-result v24

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v25, v0

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    move-object/from16 v25, v0

    move-object/from16 v0, v21

    move/from16 v1, v23

    move/from16 v2, v24

    move-object/from16 v3, v25

    invoke-virtual {v0, v1, v2, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;->setRound(IILcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V

    .line 733
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_1

    .line 732
    .end local v15    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;>;"
    :catchall_3
    move-exception v21

    monitor-exit v22
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    :try_start_f
    throw v21

    .line 741
    :cond_7
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenders:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    invoke-virtual {v0, v12}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->get(I)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    move-result-object v16

    .line 742
    .local v16, "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;>;"
    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mObject:Ljava/lang/Object;

    move-object/from16 v21, v0

    check-cast v21, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v22, v0

    invoke-static/range {v22 .. v22}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$7(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)I

    move-result v22

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v23, v0

    invoke-static/range {v23 .. v23}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$8(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)I

    move-result v23

    invoke-virtual/range {v21 .. v23}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;->setRound(II)V

    .line 740
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_2

    .line 748
    .end local v16    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;>;"
    :cond_8
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    invoke-virtual {v0, v12}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->get(I)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    move-result-object v14

    .line 749
    .local v14, "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    iget-object v0, v14, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mObject:Ljava/lang/Object;

    move-object/from16 v21, v0

    check-cast v21, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;

    invoke-virtual/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/AmbientParameter;->resetRandomObjectSize()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_1

    .line 747
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_3

    .line 765
    .end local v6    # "count":I
    .end local v11    # "holder":Landroid/view/SurfaceHolder;
    .end local v12    # "i":I
    .end local v14    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<Ljava/lang/Integer;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;>;"
    :catchall_4
    move-exception v21

    :try_start_10
    monitor-exit v22
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_4

    :try_start_11
    throw v21

    .line 774
    :cond_9
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget-boolean v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIsViewCreate:Z

    move/from16 v21, v0

    if-eqz v21, :cond_a

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget-boolean v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mVisible:Z

    move/from16 v21, v0

    if-eqz v21, :cond_a

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$10(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)I
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_1

    move-result v21

    const/16 v22, 0x2

    move/from16 v0, v21

    move/from16 v1, v22

    if-eq v0, v1, :cond_4

    .line 778
    :cond_a
    const-wide/16 v21, 0xa

    :try_start_12
    invoke-static/range {v21 .. v22}, Ljava/lang/Thread;->sleep(J)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_0
    .catchall {:try_start_12 .. :try_end_12} :catchall_1

    goto/16 :goto_4

    .line 779
    :catch_0
    move-exception v21

    goto/16 :goto_4

    .line 787
    :cond_b
    :try_start_13
    move-object/from16 v0, p0

    iget v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mThreadState:I

    move/from16 v21, v0

    const/16 v22, 0x4

    move/from16 v0, v21

    move/from16 v1, v22

    if-eq v0, v1, :cond_c

    move-object/from16 v0, p0

    iget v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mThreadState:I

    move/from16 v21, v0

    const/16 v22, 0x3

    move/from16 v0, v21

    move/from16 v1, v22

    if-ne v0, v1, :cond_10

    .line 788
    :cond_c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$1(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Ljava/lang/Object;

    move-result-object v22

    monitor-enter v22
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_1

    :try_start_14
    move-object/from16 v0, p0

    iget v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mThreadState:I

    move/from16 v21, v0

    const/16 v23, 0x3

    move/from16 v0, v21

    move/from16 v1, v23

    if-ne v0, v1, :cond_d

    const/16 v21, 0x4

    move/from16 v0, v21

    move-object/from16 v1, p0

    iput v0, v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mThreadState:I

    :cond_d
    monitor-exit v22
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_6

    const-wide/16 v21, 0x1f4

    :try_start_15
    invoke-static/range {v21 .. v22}, Ljava/lang/Thread;->sleep(J)V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_4
    .catchall {:try_start_15 .. :try_end_15} :catchall_1

    :catch_4
    goto/16 :goto_5

    :catchall_6
    move-exception v21

    monitor-exit v22

    :try_start_1a
    throw v21

    .line 820
    :cond_10
    move-object/from16 v0, p0

    iget v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mThreadState:I

    move/from16 v21, v0

    const/16 v22, 0x5

    move/from16 v0, v21

    move/from16 v1, v22

    if-eq v0, v1, :cond_5

    .line 823
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    .line 825
    .local v9, "firsttime":J
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$11(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Ljava/lang/Object;

    move-result-object v22

    monitor-enter v22
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_1

    .line 826
    :try_start_1b
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$12(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Z

    move-result v21

    if-eqz v21, :cond_11

    .line 827
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$13(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)V

    .line 828
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    const/16 v23, 0x0

    move-object/from16 v0, v21

    move/from16 v1, v23

    invoke-static {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$14(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;Z)V

    .line 829
    invoke-direct/range {p0 .. p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->clearCanvas()V

    .line 825
    :cond_11
    monitor-exit v22
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_7

    .line 835
    :try_start_1c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$6(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Ljava/lang/Object;

    move-result-object v22

    monitor-enter v22
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_1c} :catch_2
    .catch Ljava/lang/Error; {:try_start_1c .. :try_end_1c} :catch_3
    .catchall {:try_start_1c .. :try_end_1c} :catchall_1

    .line 836
    :try_start_1d
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$2(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->startBuffer()V

    .line 839
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mPositioners:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    move-object/from16 v21, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v23, v0

    invoke-static/range {v23 .. v23}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$16(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    move-result-object v23

    move-object/from16 v0, v23

    iget v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mNowMode:I

    move/from16 v23, v0

    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;

    .line 840
    .local v17, "positioner":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;
    if-eqz v17, :cond_12

    .line 841
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    move-object/from16 v21, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v23, v0

    invoke-static/range {v23 .. v23}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$16(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    move-result-object v23

    move-object/from16 v0, v23

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mApplicationAttributes:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    move-object/from16 v23, v0

    move-object/from16 v0, v17

    move-object/from16 v1, v21

    move-object/from16 v2, v23

    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;->calcPosition(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V

    .line 842
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    move-object/from16 v21, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v23, v0

    invoke-static/range {v23 .. v23}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$16(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    move-result-object v23

    move-object/from16 v0, v23

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mApplicationAttributes:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    move-object/from16 v23, v0

    move-object/from16 v0, v17

    move-object/from16 v1, v21

    move-object/from16 v2, v23

    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;->calcAttribute(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V

    .line 846
    :cond_12
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenders:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    move-object/from16 v21, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v23, v0

    invoke-static/range {v23 .. v23}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$16(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    move-result-object v23

    move-object/from16 v0, v23

    iget v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mNowMode:I

    move/from16 v23, v0

    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;

    .line 847
    .local v19, "render":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;
    if-eqz v19, :cond_13

    .line 848
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$2(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    move-result-object v21

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mGL:Ljavax/microedition/khronos/opengles/GL10;

    move-object/from16 v21, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mOrbParameter:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    move-object/from16 v23, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v24, v0

    invoke-static/range {v24 .. v24}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$16(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    move-result-object v24

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mApplicationAttributes:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    move-object/from16 v24, v0

    move-object/from16 v0, v19

    move-object/from16 v1, v21

    move-object/from16 v2, v23

    move-object/from16 v3, v24

    invoke-virtual {v0, v1, v2, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;->draw(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V

    .line 835
    :cond_13
    monitor-exit v22
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_8

    .line 854
    :try_start_1e
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mRenders:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    move-object/from16 v21, v0

    const v22, 0x10001

    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    invoke-virtual/range {v21 .. v22}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v20

    check-cast v20, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;

    .line 856
    .local v20, "timeRender":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;
    if-eqz v20, :cond_14

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->this$0:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    move-object/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsUtil;->shouldShowClock(Landroid/content/Context;)Z

    move-result v21

    if-eqz v21, :cond_14

    .line 857
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$2(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    move-result-object v21

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->mGL:Ljavax/microedition/khronos/opengles/GL10;

    move-object/from16 v21, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v22, v0

    move-object/from16 v0, v22

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIconResources:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    move-object/from16 v22, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v23, v0

    invoke-static/range {v23 .. v23}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$16(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;

    move-result-object v23

    move-object/from16 v0, v23

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mApplicationAttributes:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    move-object/from16 v23, v0

    invoke-virtual/range {v20 .. v23}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;->draw(Ljavax/microedition/khronos/opengles/GL10;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;)V

    .line 859
    :cond_14
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget-boolean v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIsKeyLockScreen:Z

    move/from16 v21, v0

    if-eqz v21, :cond_15

    .line 860
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$15(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)V

    .line 863
    :cond_15
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->this$1:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    move-object/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->access$2(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/GLHelper;->endBuffer()V
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_1e} :catch_2
    .catch Ljava/lang/Error; {:try_start_1e .. :try_end_1e} :catch_3
    .catchall {:try_start_1e .. :try_end_1e} :catchall_1

    .line 874
    .end local v17    # "positioner":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/PositionerInterface;
    .end local v19    # "render":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;
    .end local v20    # "timeRender":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/RenderInterface;
    :goto_7
    :try_start_1f
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v21

    sub-long v21, v21, v9

    move-wide/from16 v0, v21

    long-to-int v0, v0

    move/from16 v18, v0

    .line 875
    .local v18, "processTime":I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mCorrectionPeriod:I

    move/from16 v21, v0

    const/16 v22, 0x32

    move/from16 v0, v21

    move/from16 v1, v22

    if-le v0, v1, :cond_16

    const/16 v21, 0x32

    add-int/lit8 v22, v18, 0xa

    move/from16 v0, v21

    move/from16 v1, v22

    if-le v0, v1, :cond_16

    .line 876
    add-int/lit8 v21, v18, 0xa

    move/from16 v0, v21

    move-object/from16 v1, p0

    iput v0, v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mCorrectionPeriod:I

    .line 901
    :goto_8
    move-object/from16 v0, p0

    iget v0, v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mCorrectionPeriod:I

    move/from16 v21, v0

    sub-int v21, v21, v18

    move/from16 v0, v21

    int-to-long v0, v0

    move-wide/from16 v21, v0

    invoke-static/range {v21 .. v22}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_1f} :catch_1
    .catchall {:try_start_1f .. :try_end_1f} :catchall_1

    goto/16 :goto_5

    .line 902
    .end local v18    # "processTime":I
    :catch_1
    move-exception v21

    goto/16 :goto_5

    .line 825
    :catchall_7
    move-exception v21

    :try_start_20
    monitor-exit v22
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_7

    :try_start_21
    throw v21
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_1

    .line 835
    :catchall_8
    move-exception v21

    :try_start_22
    monitor-exit v22
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_8

    :try_start_23
    throw v21
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_23} :catch_2
    .catch Ljava/lang/Error; {:try_start_23 .. :try_end_23} :catch_3
    .catchall {:try_start_23 .. :try_end_23} :catchall_1

    .line 866
    :catch_2
    move-exception v8

    .line 867
    .local v8, "ex":Ljava/lang/Exception;
    :try_start_24
    const-string v21, "AmbeintView.Engine"

    move-object/from16 v0, v21

    invoke-static {v0, v8}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->traceException(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_7

    .line 868
    .end local v8    # "ex":Ljava/lang/Exception;
    :catch_3
    move-exception v7

    .line 869
    .local v7, "er":Ljava/lang/Error;
    const-string v21, "AmbeintView.Engine"

    move-object/from16 v0, v21

    invoke-static {v0, v7}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->traceError(Ljava/lang/String;Ljava/lang/Error;)V
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_1

    goto :goto_7

    .line 877
    .end local v7    # "er":Ljava/lang/Error;
    .restart local v18    # "processTime":I
    :cond_16
    const/16 v21, 0x32

    move/from16 v0, v18

    move/from16 v1, v21

    if-ge v0, v1, :cond_17

    .line 878
    const/16 v21, 0x32

    :try_start_25
    move/from16 v0, v21

    move-object/from16 v1, p0

    iput v0, v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mCorrectionPeriod:I

    goto :goto_8

    .line 880
    :cond_17
    add-int/lit8 v21, v18, 0x1

    move/from16 v0, v21

    move-object/from16 v1, p0

    iput v0, v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine$AmbientRender;->mCorrectionPeriod:I
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_25} :catch_1
    .catchall {:try_start_25 .. :try_end_25} :catchall_1

    goto :goto_8

    .line 908
    .end local v9    # "firsttime":J
    .end local v18    # "processTime":I
    :catchall_9
    move-exception v21

    :try_start_26
    monitor-exit v22
    :try_end_26
    .catchall {:try_start_26 .. :try_end_26} :catchall_9

    throw v21

    :catchall_a
    move-exception v21

    :try_start_27
    monitor-exit v22
    :try_end_27
    .catchall {:try_start_27 .. :try_end_27} :catchall_a

    throw v21
.end method
