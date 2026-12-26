import os

UNPACKED = r"C:\Users\Emerson Teles\Desktop\AmbientTime_unpacked"
main_act_path = os.path.join(UNPACKED, "smali", "com", "sonyericsson", "androidapp", "wallpaper", "ambienttime", "MainActivity.smali")

smali_code = """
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
    .registers 16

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

    # Get Display Density
    invoke-virtual {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v1, v0, Landroid/util/DisplayMetrics;->density:F    # v1 = density (Float)

    # Root ScrollView
    new-instance v2, Landroid/widget/ScrollView;
    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
    const/4 v0, 0x1
    invoke-virtual {v2, v0}, Landroid/widget/ScrollView;->setFillViewport(Z)V
    const/high16 v0, -0x1000000
    invoke-virtual {v2, v0}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    # LinearLayout Container
    new-instance v3, Landroid/widget/LinearLayout;
    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v0, 0x1
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/high16 v0, -0x1000000
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V
    const/16 v0, 0x11    # Gravity.CENTER
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    # Padding: 32dp
    const/high16 v0, 0x42000000    # 32.0f
    mul-float/2addr v0, v1
    float-to-int v0, v0
    invoke-virtual {v3, v0, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    # ImageView: App Icon (96dp x 96dp)
    new-instance v4, Landroid/widget/ImageView;
    invoke-direct {v4, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    const v0, 0x7f020000    # @drawable/app_icon
    invoke-virtual {v4, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    const/high16 v0, 0x42c00000    # 96.0f
    mul-float/2addr v0, v1
    float-to-int v0, v0
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v5, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/16 v0, 0x11
    iput v0, v5, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    # Title: AmbientTime
    new-instance v6, Landroid/widget/TextView;
    invoke-direct {v6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v0, "AmbientTime"
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v0, -0x1    # Color.WHITE
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setTextColor(I)V
    const/high16 v0, 0x41b00000    # 22.0f
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setTextSize(F)V
    const/4 v0, 0x1
    invoke-static {v0}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;
    move-result-object v0
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    const/16 v0, 0x11
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v0, -0x2
    invoke-direct {v7, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/high16 v0, 0x41800000    # 16.0f
    mul-float/2addr v0, v1
    float-to-int v0, v0
    iput v0, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
    invoke-virtual {v3, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    # Subtitle: Papel de Parede Animado Clássico da Sony Ericsson
    new-instance v8, Landroid/widget/TextView;
    invoke-direct {v8, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v0, "Papel de Parede Animado Cl\\u00e1ssico da Sony Ericsson"
    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const v0, -0x555556
    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setTextColor(I)V
    const/high16 v0, 0x41600000    # 14.0f
    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setTextSize(F)V
    const/16 v0, 0x11
    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v0, -0x2
    invoke-direct {v9, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/high16 v0, 0x41000000    # 8.0f
    mul-float/2addr v0, v1
    float-to-int v0, v0
    iput v0, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
    const/high16 v0, 0x42000000    # 32.0f
    mul-float/2addr v0, v1
    float-to-int v0, v0
    iput v0, v9, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
    invoke-virtual {v3, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    # Button 1: ✨ Definir Papel de Parede
    new-instance v10, Landroid/widget/Button;
    invoke-direct {v10, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v0, "✨ Definir Papel de Parede"
    invoke-virtual {v10, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    const/4 v0, -0x1
    invoke-virtual {v10, v0}, Landroid/widget/Button;->setTextColor(I)V
    const/high16 v0, 0x41800000    # 16.0f
    invoke-virtual {v10, v0}, Landroid/widget/Button;->setTextSize(F)V

    # Button 1 Background Drawable
    new-instance v11, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v11}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const v0, -0xff4f01    # #00B0FF Cyan/Blue
    invoke-virtual {v11, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/high16 v0, 0x41400000    # 12.0f
    mul-float/2addr v0, v1
    float-to-int v0, v0
    invoke-virtual {v11, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    invoke-virtual {v10, v11}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    # Button 1 Padding: 16dp x 14dp
    const/high16 v0, 0x41800000    # 16.0f
    mul-float/2addr v0, v1
    float-to-int v12, v0
    const/high16 v0, 0x41600000    # 14.0f
    mul-float/2addr v0, v1
    float-to-int v13, v0
    invoke-virtual {v10, v12, v13, v12, v13}, Landroid/widget/Button;->setPadding(IIII)V

    # Button 1 Listener
    new-instance v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity$1;
    invoke-direct {v0, p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity$1;-><init>(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;)V
    invoke-virtual {v10, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v5, -0x1
    const/4 v6, -0x2
    invoke-direct {v0, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/high16 v5, 0x41400000    # 12.0f
    mul-float/2addr v5, v1
    float-to-int v5, v5
    iput v5, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
    invoke-virtual {v3, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    # Button 2: ⚙️ Configurações do Relógio
    new-instance v10, Landroid/widget/Button;
    invoke-direct {v10, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v0, "⚙️ Configurações do Relógio"
    invoke-virtual {v10, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    const/4 v0, -0x1
    invoke-virtual {v10, v0}, Landroid/widget/Button;->setTextColor(I)V
    const/high16 v0, 0x41700000    # 15.0f
    invoke-virtual {v10, v0}, Landroid/widget/Button;->setTextSize(F)V

    # Button 2 Background Drawable
    new-instance v11, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v11}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const v0, 0x33ffffff
    invoke-virtual {v11, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/high16 v0, 0x41400000    # 12.0f
    mul-float/2addr v0, v1
    float-to-int v0, v0
    invoke-virtual {v11, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    const/high16 v0, 0x3f800000    # 1.0f
    mul-float/2addr v0, v1
    float-to-int v0, v0
    if-gtz v0, :cond_strk_ok
    const/4 v0, 0x1
    :cond_strk_ok
    const v5, 0x66ffffff
    invoke-virtual {v11, v0, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    invoke-virtual {v10, v11}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v10, v12, v13, v12, v13}, Landroid/widget/Button;->setPadding(IIII)V

    # Button 2 Listener
    new-instance v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity$2;
    invoke-direct {v0, p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity$2;-><init>(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;)V
    invoke-virtual {v10, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v5, -0x1
    const/4 v6, -0x2
    invoke-direct {v0, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v3, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    # Finish View Hierarchy
    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V
    invoke-virtual {p0, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->setContentView(Landroid/view/View;)V

    return-void
.end method
"""

with open(main_act_path, "w", encoding="utf-8") as f:
    f.write(smali_code.strip())

print("Saved .registers 16 MainActivity.smali!")
