.class Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity$1;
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

    const-string v1, "Abra as configurações de tela do seu celular para aplicar o papel de parede."

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0
.end method
