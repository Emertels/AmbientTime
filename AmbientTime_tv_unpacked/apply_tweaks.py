import os
import glob
import re

UNPACKED = r"C:\Users\Emerson Teles\Desktop\AmbientTime_unpacked"

# 1. Update app_name to "AmbientTime" across ALL res/values*/strings.xml
string_files = glob.glob(os.path.join(UNPACKED, "res", "values*", "strings.xml"))
for sf in string_files:
    with open(sf, "r", encoding="utf-8") as f:
        content = f.read()
    
    # Replace any string name="app_name">...</string> with AmbientTime
    new_content = re.sub(r'<string name="app_name">[^<]+</string>', '<string name="app_name">AmbientTime</string>', content)
    if new_content != content:
        with open(sf, "w", encoding="utf-8") as f:
            f.write(new_content)
        print(f"Updated app_name in {sf}")

# 2. Update MainActivity.smali: Set background to pure BLACK (#000000)
main_act_path = os.path.join(UNPACKED, "smali", "com", "sonyericsson", "androidapp", "wallpaper", "ambienttime", "MainActivity.smali")
with open(main_act_path, "r", encoding="utf-8") as f:
    main_code = f.read()

# Replace -0xefefd8 with -0x1000000 (Color.BLACK / 0xFF000000)
main_code = main_code.replace("const v2, -0xefefd8", "const/high16 v2, -0x1000000")
with open(main_act_path, "w", encoding="utf-8") as f:
    f.write(main_code)
print("Updated MainActivity.smali background to pure BLACK!")

# 3. Update AmbientTime$AmbientTimeEngine.smali with continuous drag tracking
engine_path = os.path.join(UNPACKED, "smali", "com", "sonyericsson", "androidapp", "wallpaper", "ambienttime", "view", "AmbientTime$AmbientTimeEngine.smali")
with open(engine_path, "r", encoding="utf-8") as f:
    engine_code = f.read()

# Add field for mIsOffsetDragging if not present
if ".field private mIsOffsetDragging:Z" not in engine_code:
    engine_code = engine_code.replace(".field private mLastXPixelOffset:I", ".field private mLastXPixelOffset:I\n\n.field private mIsOffsetDragging:Z")

# Strip old onCommand and onOffsetsChanged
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
    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFII)Landroid/view/MotionEvent;
    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->onTouchEvent(Landroid/view/MotionEvent;)V
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    # 2. ACTION_MOVE (slight motion to give velocity)
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    move-wide v2, v0
    const/4 v4, 0x2
    int-to-float v5, p2
    const/high16 v6, 0x40c00000    # 6.0f
    add-float/2addr v5, v6
    int-to-float v6, p3
    const/high16 v7, 0x40c00000    # 6.0f
    add-float/2addr v6, v7
    const/4 v7, 0x0
    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFII)Landroid/view/MotionEvent;
    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->onTouchEvent(Landroid/view/MotionEvent;)V
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    # 3. ACTION_UP
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    const-wide/16 v2, 0x1e
    add-long/2addr v2, v0
    const/4 v4, 0x1
    int-to-float v5, p2
    int-to-float v6, p3
    const/4 v7, 0x0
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
    if-ne v0, p5, :cond_do_drag
    return-void

    :cond_do_drag
    iput p5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mLastXPixelOffset:I

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0

    # Calculate X position from offset
    iget v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mWidth:I
    int-to-float v2, v2
    const/high16 v3, 0x3f800000    # 1.0f
    sub-float/2addr v3, p1
    mul-float v5, v3, v2

    iget v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mHeight:I
    int-to-float v2, v2
    const/high16 v3, 0x3f000000    # 0.5f
    mul-float v6, v2, v3
    const/4 v7, 0x0

    iget-boolean v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIsOffsetDragging:Z
    if-nez v2, :cond_send_move

    # Start Drag: ACTION_DOWN (0)
    const/4 v2, 0x1
    iput-boolean v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->mIsOffsetDragging:Z
    move-wide v2, v0
    const/4 v4, 0x0
    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFII)Landroid/view/MotionEvent;
    move-result-object v2
    invoke-virtual {p0, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->onTouchEvent(Landroid/view/MotionEvent;)V
    invoke-virtual {v2}, Landroid/view/MotionEvent;->recycle()V

    :cond_send_move
    # Continue Drag: ACTION_MOVE (2)
    move-wide v2, v0
    const/4 v4, 0x2
    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFII)Landroid/view/MotionEvent;
    move-result-object v0
    invoke-virtual {p0, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;->onTouchEvent(Landroid/view/MotionEvent;)V
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    return-void
.end method
"""

engine_code += "\n\n" + new_methods

with open(engine_path, "w", encoding="utf-8") as f:
    f.write(engine_code)

print("Updated AmbientTimeEngine with continuous drag & slide tracking!")
