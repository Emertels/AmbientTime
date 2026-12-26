.class public Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;
.super Landroid/service/wallpaper/WallpaperService;
.source "AmbientTime.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;,
        Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$RenderFinish;
    }
.end annotation


# static fields
.field private static final CLASS_NAME:Ljava/lang/String; = "AmbientTime"

.field private static final DEFAULT_OBJECT_COUNT:I = 0x6

.field private static final DRAW_MODE_END:I = 0x2

.field private static final DRAW_MODE_NORMAL:I = 0x1

.field private static final DRAW_MODE_NORMAL_SHADOW:I = 0x2

.field private static final DRAW_TIME_DATE:I = 0x10001


# instance fields
.field protected mApplicationAttributes:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field protected mColorSetData:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected mNowMode:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 45
    invoke-direct {p0}, Landroid/service/wallpaper/WallpaperService;-><init>()V

    return-void
.end method

.method private initializeColorSet()V
    .locals 4

    .prologue
    .line 129
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mColorSetData:Ljava/util/ArrayList;

    if-nez v2, :cond_0

    .line 130
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mColorSetData:Ljava/util/ArrayList;

    .line 136
    :goto_0
    sget-object v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/StaticField;->OBJECT_DEFAULT_COLORS:[I

    array-length v0, v2

    .line 137
    .local v0, "count":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    if-lt v1, v0, :cond_1

    .line 140
    return-void

    .line 132
    .end local v0    # "count":I
    .end local v1    # "i":I
    :cond_0
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mColorSetData:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    goto :goto_0

    .line 138
    .restart local v0    # "count":I
    .restart local v1    # "i":I
    :cond_1
    iget-object v2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mColorSetData:Ljava/util/ArrayList;

    sget-object v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/StaticField;->OBJECT_DEFAULT_COLORS:[I

    aget v3, v3, v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 137
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method private setDefaultAttributes()V
    .locals 3

    .prologue
    .line 114
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mApplicationAttributes:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    if-nez v0, :cond_0

    .line 115
    new-instance v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const-class v1, Ljava/lang/Integer;

    const-class v2, Ljava/lang/Object;

    invoke-direct {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;-><init>(Ljava/lang/Class;Ljava/lang/Class;)V

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mApplicationAttributes:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    .line 116
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mApplicationAttributes:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    const/16 v1, 0x50

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 121
    :goto_0
    const/4 v0, 0x2

    iput v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mNowMode:I

    .line 122
    return-void

    .line 118
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mApplicationAttributes:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->removeAll()V

    goto :goto_0
.end method


# virtual methods
.method public onCreate()V
    .locals 4

    .prologue
    const-string v1, "AmbientTime"

    const-string v2, "onCreate (DirectBoot Aware)"

    invoke-static {v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0}, Landroid/service/wallpaper/WallpaperService;->onCreate()V

    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->initializeColorSet()V

    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->setDefaultAttributes()V

    # Direct Boot Safe context selection
    move-object v1, p0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v3, 0x18
    if-lt v2, v3, :cond_std_ctx

    :try_start_dp
    invoke-virtual {p0}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;
    move-result-object v1
    :try_end_dp
    .catch Ljava/lang/Exception; {:try_start_dp .. :try_end_dp} :catch_dp

    goto :cond_std_ctx
    :catch_dp
    move-exception v2
    move-object v1, p0

    :cond_std_ctx
    const-string v2, "ambient_time_live_wallpaper_settings"
    const/4 v3, 0x0

    :try_start_prefs
    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0

    if-eqz v0, :cond_done
    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V
    const/4 v2, 0x0
    invoke-virtual {p0, v0, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    :try_end_prefs
    .catch Ljava/lang/Exception; {:try_start_prefs .. :try_end_prefs} :catch_prefs

    :cond_done
    :catch_prefs
    return-void
.end method

.method public onCreateEngine()Landroid/service/wallpaper/WallpaperService$Engine;
    .locals 2

    .prologue
    const-string v0, "AmbientTime"

    const-string v1, "Create Engine"

    invoke-static {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->initializeColorSet()V

    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->setDefaultAttributes()V

    new-instance v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;

    invoke-direct {v0, p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime$AmbientTimeEngine;-><init>(Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;)V

    return-object v0
.end method

.method public onDestroy()V
    .locals 2

    .prologue
    .line 91
    const-string v0, "AmbientTime"

    const-string v1, "onDestroy"

    invoke-static {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    invoke-super {p0}, Landroid/service/wallpaper/WallpaperService;->onDestroy()V

    .line 95
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mApplicationAttributes:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    if-eqz v0, :cond_0

    .line 96
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mApplicationAttributes:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    invoke-virtual {v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->removeAll()V

    .line 97
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/AmbientTime;->mApplicationAttributes:Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;

    .line 99
    :cond_0
    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 2
    .param p1, "sharedPreferences"    # Landroid/content/SharedPreferences;
    .param p2, "key"    # Ljava/lang/String;

    .prologue
    .line 1178
    const-string v0, "AmbientTime"

    const-string v1, "onSharedPreferenceChanged"

    invoke-static {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1179
    invoke-static {p1, p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsUtil;->onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    .line 1180
    return-void
.end method
