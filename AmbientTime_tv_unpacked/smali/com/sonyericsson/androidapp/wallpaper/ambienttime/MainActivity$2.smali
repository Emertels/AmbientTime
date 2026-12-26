.class Lcom/sonyericsson/androidapp/wallpaper/ambienttime/MainActivity$2;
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
