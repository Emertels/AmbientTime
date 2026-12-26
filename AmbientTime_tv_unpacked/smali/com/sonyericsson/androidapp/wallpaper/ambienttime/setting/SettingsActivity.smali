.class public Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsActivity;
.super Landroid/preference/PreferenceActivity;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    invoke-direct {p0}, Landroid/preference/PreferenceActivity;-><init>()V
    return-void
.end method


# virtual methods
.method public final onCreate(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsActivity;->getPreferenceManager()Landroid/preference/PreferenceManager;
    move-result-object v0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 0x18
    if-lt v1, v2, :cond_std_pm
    :try_start_pm
    invoke-virtual {v0}, Landroid/preference/PreferenceManager;->setStorageDeviceProtected()V
    :try_end_pm
    .catch Ljava/lang/Exception; {:try_start_pm .. :try_end_pm} :catch_pm

    :catch_pm
    :cond_std_pm
    const-string v1, "ambient_time_live_wallpaper_settings"
    invoke-virtual {v0, v1}, Landroid/preference/PreferenceManager;->setSharedPreferencesName(Ljava/lang/String;)V

    const v1, 0x7f030001
    invoke-virtual {p0, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsActivity;->addPreferencesFromResource(I)V

    invoke-virtual {v0}, Landroid/preference/PreferenceManager;->getSharedPreferences()Landroid/content/SharedPreferences;
    move-result-object v1
    if-eqz v1, :cond_done
    invoke-interface {v1, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V
    const-string v2, "show_clock"
    invoke-static {v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsUtil;->onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    :cond_done
    # Make sure ListView receives focus for remote control navigation
    :try_start_focus
    invoke-virtual {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsActivity;->getListView()Landroid/widget/ListView;
    move-result-object v0
    if-eqz v0, :cond_done_focus
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setFocusable(Z)V
    invoke-virtual {v0}, Landroid/widget/ListView;->requestFocus()Z
    :try_end_focus
    .catch Ljava/lang/Exception; {:try_start_focus .. :try_end_focus} :catch_focus

    :catch_focus
    :cond_done_focus
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .prologue
    invoke-virtual {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsActivity;->getPreferenceManager()Landroid/preference/PreferenceManager;
    move-result-object v0
    if-eqz v0, :cond_done
    invoke-virtual {v0}, Landroid/preference/PreferenceManager;->getSharedPreferences()Landroid/content/SharedPreferences;
    move-result-object v1
    if-eqz v1, :cond_done
    invoke-interface {v1, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    :cond_done
    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onDestroy()V
    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 0
    .param p1, "sharedPreferences"    # Landroid/content/SharedPreferences;
    .param p2, "key"    # Ljava/lang/String;

    .prologue
    invoke-static {p1, p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsUtil;->onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    return-void
.end method
