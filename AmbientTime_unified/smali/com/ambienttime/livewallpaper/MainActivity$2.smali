.class Lcom/ambienttime/livewallpaper/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ambienttime/livewallpaper/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ambienttime/livewallpaper/MainActivity;


# direct methods
.method constructor <init>(Lcom/ambienttime/livewallpaper/MainActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/ambienttime/livewallpaper/MainActivity$2;->a:Lcom/ambienttime/livewallpaper/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/ambienttime/livewallpaper/MainActivity$2;->a:Lcom/ambienttime/livewallpaper/MainActivity;

    const-class v2, Lcom/ambienttime/livewallpaper/setting/SettingsActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v1, p0, Lcom/ambienttime/livewallpaper/MainActivity$2;->a:Lcom/ambienttime/livewallpaper/MainActivity;

    invoke-virtual {v1, v0}, Lcom/ambienttime/livewallpaper/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
