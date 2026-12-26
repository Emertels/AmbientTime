import os

UNPACKED = r"C:\Users\Emerson Teles\Desktop\AmbientTime_unpacked"
tmp_path = os.path.join(UNPACKED, "smali", "com", "sonyericsson", "androidapp", "wallpaper", "ambienttime", "view", "TimeMovePositioner.smali")

with open(tmp_path, "r", encoding="utf-8") as f:
    content = f.read()

# Replace getLongPressTimeout() with 0ms so drag responds instantly without 500ms delay
old_block = """    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result v0

    sput v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->LONG_PRESS_TIMEOUT:I"""

new_block = """    const/4 v0, 0x0

    sput v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/TimeMovePositioner;->LONG_PRESS_TIMEOUT:I"""

if old_block in content:
    content = content.replace(old_block, new_block)
    with open(tmp_path, "w", encoding="utf-8") as f:
        f.write(content)
    print("Successfully set LONG_PRESS_TIMEOUT to 0ms in TimeMovePositioner.smali!")
else:
    print("Block not found!")
