.class public Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsUtil;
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
    .locals 1

    .prologue
    const/4 v0, 0x0
    sput-boolean v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsUtil;->sShowClockBoth:Z

    const/4 v0, 0x1
    sput-boolean v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsUtil;->sShowClockLockscreen:Z

    sput-boolean v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsUtil;->sShowClock:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 3
    .param p0, "sharedPreferences"    # Landroid/content/SharedPreferences;
    .param p1, "key"    # Ljava/lang/String;

    .prologue
    if-eqz p0, :cond_done

    const-string v0, "show_clock_both"
    const/4 v1, 0x0
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    sput-boolean v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsUtil;->sShowClockBoth:Z

    const-string v0, "show_clock_lockscreen"
    const/4 v1, 0x1
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    sput-boolean v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsUtil;->sShowClockLockscreen:Z

    sget-boolean v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsUtil;->sShowClockBoth:Z
    if-nez v0, :cond_or_true
    sget-boolean v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsUtil;->sShowClockLockscreen:Z
    if-eqz v0, :cond_or_false

    :cond_or_true
    const/4 v0, 0x1
    goto :cond_or_end

    :cond_or_false
    const/4 v0, 0x0

    :cond_or_end
    sput-boolean v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsUtil;->sShowClock:Z

    const-string v0, "SettingsUtil"
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "onSharedPreferenceChanged both:"
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    sget-boolean v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsUtil;->sShowClockBoth:Z
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " lock:"
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    sget-boolean v2, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsUtil;->sShowClockLockscreen:Z
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static {v0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_done
    return-void
.end method

.method public static shouldShowClock(Landroid/content/Context;)Z
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    sget-boolean v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsUtil;->sShowClockBoth:Z
    if-eqz v0, :cond_check_lockscreen
    const/4 v0, 0x1
    return v0

    :cond_check_lockscreen
    sget-boolean v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsUtil;->sShowClockLockscreen:Z
    if-eqz v0, :cond_return_false

    if-eqz p0, :cond_return_false

    :try_start_kg
    const-string v0, "keyguard"
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/KeyguardManager;
    if-eqz v0, :cond_return_false

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z
    move-result v0
    return v0
    :try_end_kg
    .catch Ljava/lang/Exception; {:try_start_kg .. :try_end_kg} :catch_kg

    :catch_kg
    :cond_return_false
    const/4 v0, 0x0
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
