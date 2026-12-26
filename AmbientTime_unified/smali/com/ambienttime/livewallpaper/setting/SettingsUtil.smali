.class public Lcom/ambienttime/livewallpaper/setting/SettingsUtil;
.super Ljava/lang/Object;
.source "SettingsUtil.java"


# static fields
.field public static final KEY_SHOW_CLOCK:Ljava/lang/String; = "show_clock"

.field public static final KEY_SHOW_CLOCK_BOTH:Ljava/lang/String; = "show_clock_both"

.field public static final KEY_SHOW_CLOCK_LOCKSCREEN:Ljava/lang/String; = "show_clock_lockscreen"

.field public static final SHARED_PREFS_NAME:Ljava/lang/String; = "ambient_time_live_wallpaper_settings"

.field protected static final TAG:Ljava/lang/String; = "SettingsUtil"

.field public static sShowClock:Z

.field public static sShowClockBoth:Z

.field public static sShowClockLockscreen:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    const/4 v0, 0x1
    const/4 v1, 0x0
    sput-boolean v0, Lcom/ambienttime/livewallpaper/setting/SettingsUtil;->sShowClock:Z
    sput-boolean v0, Lcom/ambienttime/livewallpaper/setting/SettingsUtil;->sShowClockLockscreen:Z
    sput-boolean v1, Lcom/ambienttime/livewallpaper/setting/SettingsUtil;->sShowClockBoth:Z
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static isTV(Landroid/content/Context;)Z
    .locals 3
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    const/4 v0, 0x0
    if-nez p0, :cond_check
    return v0

    :cond_check
    :try_start_0
    const-string v1, "uimode"
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/app/UiModeManager;
    if-eqz v1, :cond_pm
    invoke-virtual {v1}, Landroid/app/UiModeManager;->getCurrentModeType()I
    move-result v1
    const/4 v2, 0x4
    if-ne v1, v2, :cond_pm
    const/4 v0, 0x1
    return v0

    :cond_pm
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v1
    if-eqz v1, :cond_done
    const-string v2, "android.software.leanback"
    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z
    move-result v1
    return v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_done
    return v0
.end method

.method public static onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 3
    .param p0, "sharedPreferences"    # Landroid/content/SharedPreferences;
    .param p1, "key"    # Ljava/lang/String;

    .prologue
    if-eqz p0, :cond_done

    const-string v0, "show_clock"
    const/4 v1, 0x1
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    sput-boolean v0, Lcom/ambienttime/livewallpaper/setting/SettingsUtil;->sShowClock:Z

    const-string v0, "show_clock_lockscreen"
    const/4 v1, 0x1
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    sput-boolean v0, Lcom/ambienttime/livewallpaper/setting/SettingsUtil;->sShowClockLockscreen:Z

    const-string v0, "show_clock_both"
    const/4 v1, 0x0
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    sput-boolean v0, Lcom/ambienttime/livewallpaper/setting/SettingsUtil;->sShowClockBoth:Z

    :cond_done
    return-void
.end method

.method public static shouldShowClock(Landroid/content/Context;)Z
    .locals 3
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    const/4 v0, 0x0

    invoke-static {p0}, Lcom/ambienttime/livewallpaper/setting/SettingsUtil;->isTV(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :cond_mobile
    sget-boolean v0, Lcom/ambienttime/livewallpaper/setting/SettingsUtil;->sShowClock:Z
    return v0

    :cond_mobile
    sget-boolean v1, Lcom/ambienttime/livewallpaper/setting/SettingsUtil;->sShowClockBoth:Z
    if-eqz v1, :cond_lockscreen
    const/4 v0, 0x1
    return v0

    :cond_lockscreen
    sget-boolean v1, Lcom/ambienttime/livewallpaper/setting/SettingsUtil;->sShowClockLockscreen:Z
    if-nez v1, :cond_check_kg
    return v0

    :cond_check_kg
    if-nez p0, :cond_has_ctx
    return v0

    :cond_has_ctx
    :try_start_0
    const-string v1, "keyguard"
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/app/KeyguardManager;
    if-eqz v1, :cond_done
    invoke-virtual {v1}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z
    move-result v0
    return v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_done
    return v0
.end method

.method public static safeSleep(J)V
    .locals 1
    .param p0, "ms"    # J

    .prologue
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
