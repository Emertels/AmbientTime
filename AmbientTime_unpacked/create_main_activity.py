import os

SMALI_DIR = r"C:\Users\Emerson Teles\Desktop\AmbientTime_unpacked\smali\com\sonyericsson\androidapp\wallpaper\ambienttime"

# 1. MainActivity.smali
main_activity_smali = """.class public Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;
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

    new-instance v0, Landroid/widget/ScrollView;
    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    const v2, -0xefefd8
    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    new-instance v2, Landroid/widget/LinearLayout;
    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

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

    new-instance v6, Landroid/widget/TextView;
    invoke-direct {v6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v7, "Papel de Parede Animado Cl\u00e1ssico da Sony Ericsson"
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

    new-instance v6, Landroid/widget/Button;
    invoke-direct {v6, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v7, "\u2728 Definir Papel de Parede"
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

    new-instance v6, Landroid/widget/Button;
    invoke-direct {v6, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v10, "\u2699\ufe0f Configura\u00e7\u00f5es do Rel\u00f3gio"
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

# 2. MainActivity$1.smali (Set Wallpaper Click)
main_activity_1_smali = """.class Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;


# direct methods
.method constructor <init>(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity$1;->a:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.service.wallpaper.CHANGE_LIVE_WALLPAPER"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.service.wallpaper.extra.LIVE_WALLPAPER_COMPONENT"

    new-instance v2, Landroid/content/ComponentName;

    iget-object v3, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity$1;->a:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;

    const-string v4, "com.sonyericsson.androidapp.wallpaper.ambienttime.view.AmbientTime"

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity$1;->a:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;

    invoke-virtual {v1, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.service.wallpaper.LIVE_WALLPAPER_CHOOSER"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity$1;->a:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;

    invoke-virtual {v1, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity$1;->a:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;

    const-string v1, "Abra as configura\u00e7\u00f5es de tela do seu celular para aplicar o papel de parede."

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0
.end method
"""

# 3. MainActivity$2.smali (Settings Click)
main_activity_2_smali = """.class Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;


# direct methods
.method constructor <init>(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity$2;->a:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity$2;->a:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;

    const-class v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity$2;->a:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;

    invoke-virtual {v1, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
"""

with open(os.path.join(SMALI_DIR, "MainActivity.smali"), "w", encoding="utf-8") as f:
    f.write(main_activity_smali)

with open(os.path.join(SMALI_DIR, "MainActivity$1.smali"), "w", encoding="utf-8") as f:
    f.write(main_activity_1_smali)

with open(os.path.join(SMALI_DIR, "MainActivity$2.smali"), "w", encoding="utf-8") as f:
    f.write(main_activity_2_smali)

print("Created MainActivity.smali, MainActivity$1.smali, and MainActivity$2.smali successfully!")
