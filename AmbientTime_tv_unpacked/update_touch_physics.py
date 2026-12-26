import os

# 1. Update ObjectParameter.smali hitRect to have generous padding (50.0px) for modern high-res touchscreens
op_path = r"C:\Users\Emerson Teles\Desktop\AmbientTime_unpacked\smali\com\sonyericsson\androidapp\wallpaper\ambienttime\fundation\ObjectParameter.smali"
with open(op_path, "r", encoding="utf-8") as f:
    op_smali = f.read()

hit_rect_old = """    iget-object v7, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v7, v7, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    div-float/2addr v7, v9

    float-to-double v7, v7

    sub-double v1, v5, v7"""

hit_rect_new = """    iget-object v7, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v7, v7, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mX:F

    div-float/2addr v7, v9

    float-to-double v7, v7

    # Add 50px touch padding for modern high-density screens
    const-wide/high16 v1, 0x4049000000000000L    # 50.0

    add-double/2addr v7, v1

    sub-double v1, v5, v7"""

op_smali = op_smali.replace(hit_rect_old, hit_rect_new)

# Also padding for Y
hit_rect_y_old = """    iget-object v7, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v7, v7, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mY:F

    div-float/2addr v7, v9

    float-to-double v7, v7

    sub-double v3, v5, v7"""

hit_rect_y_new = """    iget-object v7, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/fundation/ObjectParameter;->mLogicalSize:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;

    iget v7, v7, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PointF;->mY:F

    div-float/2addr v7, v9

    float-to-double v7, v7

    # Add 50px touch padding for modern high-density screens
    const-wide/high16 v3, 0x4049000000000000L    # 50.0

    add-double/2addr v7, v3

    sub-double v3, v5, v7"""

op_smali = op_smali.replace(hit_rect_y_old, hit_rect_y_new)

# Also padding for width & height checks
op_smali = op_smali.replace(
"""    add-double/2addr v5, v1

    cmpl-double v5, v5, p1""",
"""    add-double/2addr v5, v1

    const-wide/high16 v7, 0x4059000000000000L    # 100.0 (50*2 padding)
    add-double/2addr v5, v7

    cmpl-double v5, v5, p1"""
)

op_smali = op_smali.replace(
"""    add-double/2addr v5, v3

    cmpl-double v5, v5, p3""",
"""    add-double/2addr v5, v3

    const-wide/high16 v7, 0x4059000000000000L    # 100.0 (50*2 padding)
    add-double/2addr v5, v7

    cmpl-double v5, v5, p3"""
)

with open(op_path, "w", encoding="utf-8") as f:
    f.write(op_smali)

print("Updated ObjectParameter.smali hitRect with 50px touch padding!")

# 2. Update onCommand and onOffsetsChanged in AmbientTimeEngine.smali
engine_smali_path = r"C:\Users\Emerson Teles\Desktop\AmbientTime_unpacked\smali\com\sonyericsson\androidapp\wallpaper\ambienttime\view\AmbientTime$AmbientTimeEngine.smali"
with open(engine_smali_path, "r", encoding="utf-8") as f:
    engine_code = f.read()

idx = engine_code.find(".method public onCommand(")
if idx != -1:
    engine_code = engine_code[:idx].rstrip()

new_methods = """
.method public onCommand(Ljava/lang/String;IIILandroid/os/Bundle;Z)Landroid/os/Bundle;
    .locals 8
    .param p1, "action"    # Ljava/lang/String;
    .param p2, "x"    # I
    .param p3, "y"    # I
    .param p4, "z"    # I
    .param p5, "extras"    # Landroid/os/Bundle;
    .param p6, "resultRequested"    # Z

    .prologue
    invoke-super/range {p0 .. p6}, Landroid/service/wallpaper/WallpaperService$Engine;->onCommand(Ljava/lang/String;IIILandroid/os/Bundle;Z)Landroid/os/Bundle;
    move-result-object v0

    if-nez p1, :cond_chk_tap
    return-object v0

    :cond_chk_tap
    const-string v1, "android.wallpaper.tap"
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :cond_do_tap

    const-string v1, "android.wallpaper.secondaryTap"
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :cond_do_tap

    return-object v0

    :cond_do_tap
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0

    # 1. ACTION_DOWN
    move-wide v2, v0
    const/4 v4, 0x0
    int-to-float v5, p2
    int-to-float v6, p3
    const/4 v7, 0x0
    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;
    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->onTouchEvent(Landroid/view/MotionEvent;)V
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    # 2. ACTION_MOVE (slight displacement to trigger gesture velocity)
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    move-wide v2, v0
    const/4 v4, 0x2
    int-to-float v5, p2
    const/high16 v6, 0x40800000    # 4.0f
    add-float/2addr v5, v6
    int-to-float v6, p3
    const/high16 v7, 0x40800000    # 4.0f
    add-float/2addr v6, v7
    const/4 v7, 0x0
    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;
    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->onTouchEvent(Landroid/view/MotionEvent;)V
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    # 3. ACTION_UP
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    const-wide/16 v2, 0x14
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

.method public onOffsetsChanged(FFFFII)V
    .locals 8
    .param p1, "xOffset"    # F
    .param p2, "yOffset"    # F
    .param p3, "xOffsetStep"    # F
    .param p4, "yOffsetStep"    # F
    .param p5, "xPixelOffset"    # I
    .param p6, "yPixelOffset"    # I

    .prologue
    invoke-super/range {p0 .. p6}, Landroid/service/wallpaper/WallpaperService$Engine;->onOffsetsChanged(FFFFII)V

    iget v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mLastXPixelOffset:I
    if-eq v0, p5, :cond_offsets_done

    iput p5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mLastXPixelOffset:I

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0

    const/4 v4, 0x2    # ACTION_MOVE = 2
    iget v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mWidth:I
    int-to-float v2, v2
    mul-float v5, p1, v2
    iget v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mHeight:I
    int-to-float v2, v2
    const/high16 v3, 0x3f000000    # 0.5f
    mul-float v6, v2, v3
    const/4 v7, 0x0
    move-wide v2, v0
    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;
    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->onTouchEvent(Landroid/view/MotionEvent;)V
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    :cond_offsets_done
    return-void
.end method
"""

engine_code += "\n\n" + new_methods

with open(engine_smali_path, "w", encoding="utf-8") as f:
    f.write(engine_code)

print("Updated onCommand and onOffsetsChanged with full touch flow!")
