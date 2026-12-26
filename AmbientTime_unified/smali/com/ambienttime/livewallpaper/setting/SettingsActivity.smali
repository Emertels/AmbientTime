.class public Lcom/ambienttime/livewallpaper/setting/SettingsActivity;
.super Landroid/preference/PreferenceActivity;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# instance fields
.field private mIsTV:Z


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

    invoke-static {p0}, Lcom/ambienttime/livewallpaper/setting/SettingsUtil;->isTV(Landroid/content/Context;)Z
    move-result v0
    iput-boolean v0, p0, Lcom/ambienttime/livewallpaper/setting/SettingsActivity;->mIsTV:Z

    invoke-virtual {p0}, Lcom/ambienttime/livewallpaper/setting/SettingsActivity;->getPreferenceManager()Landroid/preference/PreferenceManager;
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

    iget-boolean v1, p0, Lcom/ambienttime/livewallpaper/setting/SettingsActivity;->mIsTV:Z
    if-eqz v1, :cond_mobile_xml
    const v1, 0x7f030002    # @xml/settings_tv
    goto :cond_add_xml

    :cond_mobile_xml
    const v1, 0x7f030001    # @xml/settings

    :cond_add_xml
    invoke-virtual {p0, v1}, Lcom/ambienttime/livewallpaper/setting/SettingsActivity;->addPreferencesFromResource(I)V

    invoke-virtual {v0}, Landroid/preference/PreferenceManager;->getSharedPreferences()Landroid/content/SharedPreferences;
    move-result-object v1
    if-eqz v1, :cond_done
    invoke-interface {v1, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V
    const/4 v2, 0x0
    invoke-static {v1, v2}, Lcom/ambienttime/livewallpaper/setting/SettingsUtil;->onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    :cond_done
    :try_start_focus
    invoke-virtual {p0}, Lcom/ambienttime/livewallpaper/setting/SettingsActivity;->getListView()Landroid/widget/ListView;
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
    invoke-virtual {p0}, Lcom/ambienttime/livewallpaper/setting/SettingsActivity;->getPreferenceManager()Landroid/preference/PreferenceManager;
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
    .locals 5
    .param p1, "sharedPreferences"    # Landroid/content/SharedPreferences;
    .param p2, "key"    # Ljava/lang/String;

    .prologue
    iget-boolean v0, p0, Lcom/ambienttime/livewallpaper/setting/SettingsActivity;->mIsTV:Z
    if-nez v0, :cond_sync
    if-eqz p1, :cond_sync
    if-eqz p2, :cond_sync

    const-string v0, "show_clock_lockscreen"
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :cond_check_both
    const/4 v1, 0x0
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v1
    if-eqz v1, :cond_sync
    const-string v1, "show_clock_both"
    invoke-virtual {p0, v1}, Lcom/ambienttime/livewallpaper/setting/SettingsActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;
    move-result-object v2
    check-cast v2, Landroid/preference/CheckBoxPreference;
    if-eqz v2, :cond_sync
    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Landroid/preference/CheckBoxPreference;->setChecked(Z)V
    goto :cond_sync

    :cond_check_both
    const-string v0, "show_clock_both"
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :cond_sync
    const/4 v1, 0x0
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v1
    if-eqz v1, :cond_sync
    const-string v1, "show_clock_lockscreen"
    invoke-virtual {p0, v1}, Lcom/ambienttime/livewallpaper/setting/SettingsActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;
    move-result-object v2
    check-cast v2, Landroid/preference/CheckBoxPreference;
    if-eqz v2, :cond_sync
    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Landroid/preference/CheckBoxPreference;->setChecked(Z)V

    :cond_sync
    invoke-static {p1, p2}, Lcom/ambienttime/livewallpaper/setting/SettingsUtil;->onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    return-void
.end method
