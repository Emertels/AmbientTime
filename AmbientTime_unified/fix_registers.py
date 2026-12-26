import os

engine_smali_path = r"C:\Users\Emerson Teles\Desktop\AmbientTime_unpacked\smali\com\sonyericsson\androidapp\wallpaper\ambienttime\view\AmbientTime$AmbientTimeEngine.smali"

with open(engine_smali_path, "r", encoding="utf-8") as f:
    code = f.read()

idx = code.find(".method public onCommand(")
if idx != -1:
    code = code[:idx].rstrip()

on_command_and_offsets = """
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

    # ACTION_DOWN = 0
    const/4 v4, 0x0
    int-to-float v5, p2
    int-to-float v6, p3
    const/4 v7, 0x0
    move-wide v2, v0
    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFII)Landroid/view/MotionEvent;
    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->onTouchEvent(Landroid/view/MotionEvent;)V
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    # ACTION_UP = 1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    const-wide/16 v2, 0x14
    add-long/2addr v2, v0
    const/4 v4, 0x1
    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFII)Landroid/view/MotionEvent;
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
    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFII)Landroid/view/MotionEvent;
    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->onTouchEvent(Landroid/view/MotionEvent;)V
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    :cond_offsets_done
    return-void
.end method
"""

code += "\n\n" + on_command_and_offsets

with open(engine_smali_path, "w", encoding="utf-8") as f:
    f.write(code)

print("Updated with 6-param MotionEvent.obtain and .locals 8!")
