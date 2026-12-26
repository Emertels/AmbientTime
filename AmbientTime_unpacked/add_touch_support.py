import os

engine_smali_path = r"C:\Users\Emerson Teles\Desktop\AmbientTime_unpacked\smali\com\sonyericsson\androidapp\wallpaper\ambienttime\view\AmbientTime$AmbientTimeEngine.smali"

with open(engine_smali_path, "r", encoding="utf-8") as f:
    code = f.read()

# Add field for lastXOffset
if ".field private mLastXPixelOffset:I" not in code:
    code = code.replace(".field mVisible:Z", ".field mVisible:Z\n\n.field private mLastXPixelOffset:I")

# Check if onCommand already exists
if "onCommand(Ljava/lang/String;IIILandroid/os/Bundle;Z)" not in code:
    on_command_smali = """
.method public onCommand(Ljava/lang/String;IIILandroid/os/Bundle;Z)Landroid/os/Bundle;
    .locals 12
    .param p1, "action"    # Ljava/lang/String;
    .param p2, "x"    # I
    .param p3, "y"    # I
    .param p4, "z"    # I
    .param p5, "extras"    # Landroid/os/Bundle;
    .param p6, "resultRequested"    # Z

    .prologue
    invoke-super/range {p0 .. p6}, Landroid/service/wallpaper/WallpaperService$Engine;->onCommand(Ljava/lang/String;IIILandroid/os/Bundle;Z)Landroid/os/Bundle;
    move-result-object v11

    if-eqz p1, :cond_cmd_done

    const-string v0, "android.wallpaper.tap"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :cond_do_tap_down

    const-string v0, "android.wallpaper.secondaryTap"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :cond_do_tap_down

    goto :cond_cmd_done

    :cond_do_tap_down
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0

    # 1. ACTION_DOWN
    const/4 v4, 0x0    # ACTION_DOWN = 0
    int-to-float v5, p2
    int-to-float v6, p3
    const/4 v7, 0x0
    const/high16 v8, 0x3f800000    # 1.0f
    const/4 v9, 0x0
    const/4 v10, 0x0
    move-wide v2, v0
    invoke-static/range {v0 .. v10}, Landroid/view/MotionEvent;->obtain(JJIFFFFIII)Landroid/view/MotionEvent;
    move-result-object v1
    invoke-virtual {p0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->onTouchEvent(Landroid/view/MotionEvent;)V
    invoke-virtual {v1}, Landroid/view/MotionEvent;->recycle()V

    # 2. ACTION_UP
    const-wide/16 v2, 0x32
    add-long/2addr v2, v0
    const/4 v4, 0x1    # ACTION_UP = 1
    invoke-static/range {v0 .. v10}, Landroid/view/MotionEvent;->obtain(JJIFFFFIII)Landroid/view/MotionEvent;
    move-result-object v1
    invoke-virtual {p0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->onTouchEvent(Landroid/view/MotionEvent;)V
    invoke-virtual {v1}, Landroid/view/MotionEvent;->recycle()V

    :cond_cmd_done
    return-object v11
.end method

.method public onOffsetsChanged(FFFFII)V
    .locals 12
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
    # Convert offset to screen touch coordinates
    iget v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mWidth:I
    int-to-float v2, v2
    mul-float v5, p1, v2
    iget v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mHeight:I
    int-to-float v2, v2
    const/high16 v3, 0x3f000000    # 0.5f
    mul-float v6, v2, v3
    const/4 v7, 0x0
    const/high16 v8, 0x3f800000    # 1.0f
    const/4 v9, 0x0
    const/4 v10, 0x0
    move-wide v2, v0
    invoke-static/range {v0 .. v10}, Landroid/view/MotionEvent;->obtain(JJIFFFFIII)Landroid/view/MotionEvent;
    move-result-object v1
    invoke-virtual {p0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->onTouchEvent(Landroid/view/MotionEvent;)V
    invoke-virtual {v1}, Landroid/view/MotionEvent;->recycle()V

    :cond_offsets_done
    return-void
.end method
"""
    code += "\n" + on_command_smali

with open(engine_smali_path, "w", encoding="utf-8") as f:
    f.write(code)

print("Added onCommand and onOffsetsChanged to AmbientTimeEngine.smali!")
