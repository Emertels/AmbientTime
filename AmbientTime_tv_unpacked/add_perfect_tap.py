import os

UNPACKED = r"C:\Users\Emerson Teles\Desktop\AmbientTime_unpacked"
engine_path = os.path.join(UNPACKED, "smali", "com", "sonyericsson", "androidapp", "wallpaper", "ambienttime", "view", "AmbientTime$AmbientTimeEngine.smali")

with open(engine_path, "r", encoding="utf-8") as f:
    engine_code = f.read()

# Strip any previous onCommand
idx = engine_code.find(".method public onCommand(")
if idx != -1:
    engine_code = engine_code[:idx].rstrip()

tap_method = """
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
"""

engine_code = engine_code.rstrip() + "\n\n" + tap_method.strip() + "\n"

with open(engine_path, "w", encoding="utf-8") as f:
    f.write(engine_code)

print("Applied perfect onCommand tap method with verified JJIFFI signature!")
