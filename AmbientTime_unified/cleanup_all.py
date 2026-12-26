import os
import glob
import re

UNPACKED = r"C:\Users\Emerson Teles\Desktop\AmbientTime_unpacked"

# 1. Update AndroidManifest.xml: Hardcode android:label="AmbientTime" on everything!
manifest_path = os.path.join(UNPACKED, "AndroidManifest.xml")
with open(manifest_path, "r", encoding="utf-8") as f:
    manifest = f.read()

# Replace any android:label="@string/..." with android:label="AmbientTime"
manifest = re.sub(r'android:label="@[^"]+"', 'android:label="AmbientTime"', manifest)

with open(manifest_path, "w", encoding="utf-8") as f:
    f.write(manifest)
print("Updated AndroidManifest.xml labels to 'AmbientTime'!")

# 2. Update ALL res/values*/strings.xml
string_files = glob.glob(os.path.join(UNPACKED, "res", "values*", "strings.xml"))
for sf in string_files:
    with open(sf, "r", encoding="utf-8") as f:
        content = f.read()
    
    # Replace app_name, wallpaper_name, wallpaper_title, title_clock_group
    content = re.sub(r'<string name="app_name">[^<]+</string>', '<string name="app_name">AmbientTime</string>', content)
    content = re.sub(r'<string name="wallpaper_name">[^<]+</string>', '<string name="wallpaper_name">AmbientTime</string>', content)
    content = re.sub(r'<string name="wallpaper_title">[^<]+</string>', '<string name="wallpaper_title">AmbientTime</string>', content)
    content = re.sub(r'<string name="title_clock_group">[^<]+</string>', '<string name="title_clock_group">AmbientTime</string>', content)
    # Also replace any remaining "Papel de parede" in strings
    content = content.replace("Papel de parede AmbientTime", "AmbientTime")
    content = content.replace("Papel de parede", "Wallpaper")
    content = content.replace("papel de parede", "wallpaper")
    
    with open(sf, "w", encoding="utf-8") as f:
        f.write(content)
print(f"Updated all strings.xml across {len(string_files)} languages!")

# 3. Update MainActivity.smali:
# Set black background on window, view, and change subtitle & button labels
main_act_path = os.path.join(UNPACKED, "smali", "com", "sonyericsson", "androidapp", "wallpaper", "ambienttime", "MainActivity.smali")

main_smali_content = """
.class public Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 12
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    # Set Window Background to pure BLACK (0xFF000000)
    invoke-virtual {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    if-eqz v0, :cond_win_ok
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;
    const/high16 v2, -0x1000000    # Color.BLACK
    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    :cond_win_ok

    new-instance v0, Landroid/widget/ScrollView;
    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    const/high16 v2, -0x1000000
    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    new-instance v2, Landroid/widget/LinearLayout;
    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v3, -0x1000000
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/16 v3, 0x11
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v4
    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v4
    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x42000000    # 32.0f
    mul-float/2addr v5, v4
    float-to-int v5, v5
    invoke-virtual {v2, v5, v5, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    # App Icon
    new-instance v6, Landroid/widget/ImageView;
    invoke-direct {v6, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v7, 0x7f020000
    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setImageResource(I)V

    const/high16 v7, 0x42c00000    # 96.0f
    mul-float/2addr v7, v4
    float-to-int v7, v7

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v8, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    iput v3, v8, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
    invoke-virtual {v2, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    # App Title
    new-instance v6, Landroid/widget/TextView;
    invoke-direct {v6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v7, "AmbientTime"
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v7, -0x1
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v8, 0x41b00000    # 22.0f
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v8, 0x1
    invoke-static {v8}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;
    move-result-object v8
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v9, -0x2
    invoke-direct {v8, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v10, 0x41800000    # 16.0f
    mul-float/2addr v10, v4
    float-to-int v10, v10
    iput v10, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
    invoke-virtual {v2, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    # Subtitle
    new-instance v6, Landroid/widget/TextView;
    invoke-direct {v6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v7, "Sony Ericsson"
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v7, -0x555556
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41600000    # 14.0f
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v7, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v8, 0x41000000    # 8.0f
    mul-float/2addr v8, v4
    float-to-int v8, v8
    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/high16 v8, 0x42000000    # 32.0f
    mul-float/2addr v8, v4
    float-to-int v8, v8
    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
    invoke-virtual {v2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    # Button 1: Aplicar Wallpaper
    new-instance v6, Landroid/widget/Button;
    invoke-direct {v6, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v7, "✨ Aplicar Wallpaper"
    invoke-virtual {v6, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v7, -0x1
    invoke-virtual {v6, v7}, Landroid/widget/Button;->setTextColor(I)V

    const/high16 v7, 0x41800000    # 16.0f
    invoke-virtual {v6, v7}, Landroid/widget/Button;->setTextSize(F)V

    new-instance v7, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v8, -0xff4f01
    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v8, 0x41400000    # 12.0f
    mul-float/2addr v8, v4
    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v7, 0x41800000    # 16.0f
    mul-float/2addr v7, v4
    float-to-int v7, v7
    const/high16 v8, 0x41600000    # 14.0f
    mul-float/2addr v8, v4
    float-to-int v8, v8
    invoke-virtual {v6, v7, v8, v7, v8}, Landroid/widget/Button;->setPadding(IIII)V

    new-instance v10, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity$1;
    invoke-direct {v10, p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity$1;-><init>(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;)V
    invoke-virtual {v6, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v11, -0x1
    invoke-direct {v10, v11, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v11, 0x41400000    # 12.0f
    mul-float/2addr v11, v4
    float-to-int v11, v11
    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
    invoke-virtual {v2, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    # Button 2: Configurações do Relógio
    new-instance v6, Landroid/widget/Button;
    invoke-direct {v6, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v10, "⚙️ Configurações"
    invoke-virtual {v6, v10}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v10, -0x1
    invoke-virtual {v6, v10}, Landroid/widget/Button;->setTextColor(I)V

    const/high16 v10, 0x41700000    # 15.0f
    invoke-virtual {v6, v10}, Landroid/widget/Button;->setTextSize(F)V

    new-instance v10, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v10}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v11, 0x33ffffff
    invoke-virtual {v10, v11}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v11, 0x3f800000    # 1.0f
    mul-float/2addr v11, v4
    float-to-int v11, v11
    if-gtz v11, :cond_strk_ok
    const/4 v11, 0x1
    :cond_strk_ok
    const v1, 0x66ffffff
    invoke-virtual {v10, v11, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/high16 v1, 0x41400000    # 12.0f
    mul-float/2addr v1, v4
    invoke-virtual {v10, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v6, v10}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v6, v7, v8, v7, v8}, Landroid/widget/Button;->setPadding(IIII)V

    new-instance v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity$2;
    invoke-direct {v1, p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity$2;-><init>(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;)V
    invoke-virtual {v6, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -0x1
    invoke-direct {v1, v4, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v2, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {p0, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->setContentView(Landroid/view/View;)V

    return-void
.end method
"""

with open(main_act_path, "w", encoding="utf-8") as f:
    f.write(main_smali_content.strip())
print("Updated MainActivity.smali with solid black window background and clean titles!")
