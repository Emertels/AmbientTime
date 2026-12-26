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

.method private dp(F)I
    .locals 1
    .param p1, "val"    # F

    .prologue
    invoke-virtual {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, p1
    float-to-int v0, v0
    return v0
.end method

.method private makeButtonSelector(II)Landroid/graphics/drawable/Drawable;
    .locals 5
    .param p1, "normalColor"    # I
    .param p2, "normalStroke"    # I

    .prologue
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;
    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    # Focused drawable: vibrant blue bg, 4dp cyan border
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const v2, -0xff8812    # #0077EE
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/high16 v2, 0x41400000    # 12.0f
    invoke-direct {p0, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->dp(F)I
    move-result v2
    int-to-float v2, v2
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    const/high16 v2, 0x40800000    # 4.0f
    invoke-direct {p0, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->dp(F)I
    move-result v2
    const v3, -0xff0001    # #00FFFF Cyan
    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    # Normal drawable
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    invoke-virtual {v2, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/high16 v3, 0x41400000    # 12.0f
    invoke-direct {p0, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->dp(F)I
    move-result v3
    int-to-float v3, v3
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    if-eqz p2, :cond_no_stroke
    const/high16 v3, 0x3f800000    # 1.0f
    invoke-direct {p0, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->dp(F)I
    move-result v3
    invoke-virtual {v2, v3, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_no_stroke
    # Add states
    const/4 v3, 0x1
    new-array v3, v3, [I
    const v4, 0x101009c    # state_focused
    const/4 v5, 0x0
    aput v4, v3, v5
    invoke-virtual {v0, v3, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const/4 v3, 0x1
    new-array v3, v3, [I
    const v4, 0x10100a7    # state_pressed
    aput v4, v3, v5
    invoke-virtual {v0, v3, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    new-array v1, v5, [I
    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private buildUI()Landroid/view/View;
    .locals 8

    .prologue
    # 1. Root ScrollView
    new-instance v0, Landroid/widget/ScrollView;
    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V
    const/high16 v1, -0x1000000    # Pure Black
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    # 2. LinearLayout Container
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/high16 v2, -0x1000000
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V
    const/16 v2, 0x11    # Gravity.CENTER
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x42000000    # 32.0f
    invoke-direct {p0, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->dp(F)I
    move-result v2
    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    # 3. ImageView Icon
    new-instance v2, Landroid/widget/ImageView;
    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    const v3, 0x7f020000    # @drawable/app_icon
    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    const/high16 v3, 0x42c00000    # 96.0f
    invoke-direct {p0, v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->dp(F)I
    move-result v3
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v4, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/16 v3, 0x11
    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    # 4. Title TextView: AmbientTime
    new-instance v2, Landroid/widget/TextView;
    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v3, "AmbientTime"
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v3, -0x1
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V
    const/high16 v3, 0x41b00000    # 22.0f
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    const/16 v3, 0x11
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -0x2
    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/high16 v4, 0x41800000    # 16.0f
    invoke-direct {p0, v4}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->dp(F)I
    move-result v4
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    # 5. Subtitle TextView: Android TV
    new-instance v2, Landroid/widget/TextView;
    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v3, "Papel de Parede Animado Clássico da Sony Ericsson"
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const v3, -0x555556
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V
    const/high16 v3, 0x41600000    # 14.0f
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V
    const/16 v3, 0x11
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -0x2
    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/high16 v4, 0x41000000    # 8.0f
    invoke-direct {p0, v4}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->dp(F)I
    move-result v4
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
    const/high16 v4, 0x42000000    # 32.0f
    invoke-direct {p0, v4}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->dp(F)I
    move-result v4
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    # Padding for buttons: 20dp x 16dp (larger for TV)
    const/high16 v2, 0x41a00000    # 20.0f
    invoke-direct {p0, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->dp(F)I
    move-result v5
    const/high16 v2, 0x41800000    # 16.0f
    invoke-direct {p0, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->dp(F)I
    move-result v6

    # 6. Button 1: ✨ Definir Live Wallpaper
    new-instance v2, Landroid/widget/Button;
    invoke-direct {v2, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v3, "✨ Definir Live Wallpaper"
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    const/4 v3, -0x1
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextColor(I)V
    const/high16 v3, 0x41800000    # 16.0f
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextSize(F)V
    const v3, 0x33ffffff
    const v4, 0x66ffffff
    invoke-direct {p0, v3, v4}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->makeButtonSelector(II)Landroid/graphics/drawable/Drawable;
    move-result-object v3
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {v2, v5, v6, v5, v6}, Landroid/widget/Button;->setPadding(IIII)V
    const/4 v3, 0x1
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setFocusable(Z)V
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setFocusableInTouchMode(Z)V
    new-instance v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity$1;
    invoke-direct {v3, p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity$1;-><init>(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;)V
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v4, 0x43a00000    # 320.0f
    invoke-direct {p0, v4}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->dp(F)I
    move-result v4
    const/4 v7, -0x2
    invoke-direct {v3, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/high16 v4, 0x41400000    # 12.0f
    invoke-direct {p0, v4}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->dp(F)I
    move-result v4
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    # Request focus on first button for TV Remote!
    invoke-virtual {v2}, Landroid/widget/Button;->requestFocus()Z

    # 7. Button 2: ⚙️ Configurações do Relógio
    new-instance v2, Landroid/widget/Button;
    invoke-direct {v2, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v3, "⚙️ Configurações do Relógio"
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    const/4 v3, -0x1
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextColor(I)V
    const/high16 v3, 0x41700000    # 15.0f
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextSize(F)V
    const v3, 0x33ffffff    # Semi-transparent dark
    const v4, 0x66ffffff    # Subtle white border
    invoke-direct {p0, v3, v4}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->makeButtonSelector(II)Landroid/graphics/drawable/Drawable;
    move-result-object v3
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {v2, v5, v6, v5, v6}, Landroid/widget/Button;->setPadding(IIII)V
    const/4 v3, 0x1
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setFocusable(Z)V
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setFocusableInTouchMode(Z)V
    new-instance v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity$2;
    invoke-direct {v3, p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity$2;-><init>(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;)V
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v4, 0x43a00000    # 320.0f
    invoke-direct {p0, v4}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->dp(F)I
    move-result v4
    invoke-direct {v3, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V
    return-object v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 v0, 0x1
    invoke-virtual {p0, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->requestWindowFeature(I)Z

    invoke-virtual {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    if-eqz v0, :cond_win
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;
    const/high16 v2, -0x1000000
    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_win
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->buildUI()Landroid/view/View;
    move-result-object v0
    invoke-virtual {p0, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity;->setContentView(Landroid/view/View;)V
    return-void
.end method
