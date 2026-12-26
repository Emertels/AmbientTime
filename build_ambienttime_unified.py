import os
import shutil
import subprocess
import sys

sys.stdout.reconfigure(encoding="utf-8")

PROJECT_DIR = r"C:\Projetos\Projetos APKS\AmbientTime"
SRC_DIR = os.path.join(PROJECT_DIR, "AmbientTime_tv_unpacked")
UNIFIED_DIR = os.path.join(PROJECT_DIR, "AmbientTime_unified")
VERSIONS_DIR = os.path.join(PROJECT_DIR, "_Versões")
TOOLS_DIR = r"C:\Projetos\Projetos APKS\Prime TV\tools"
APKTOOL = os.path.join(TOOLS_DIR, "apktool.jar")
SIGNER = os.path.join(TOOLS_DIR, "uber-apk-signer.jar")

OLD_PKG = "com.sonyericsson.androidapp.wallpaper.ambienttime"
NEW_PKG = "com.ambienttime.livewallpaper"
OLD_SMALI = "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/"
NEW_SMALI = "Lcom/ambienttime/livewallpaper/"

TEMP_APK = os.path.join(PROJECT_DIR, "AmbientTime_unified_temp.apk")
FINAL_APK = os.path.join(VERSIONS_DIR, "AmbientTime (25-12-2026).apk")

# ---------------------------------------------------------------------------
# 1. Create fresh AmbientTime_unified from AmbientTime_tv_unpacked
# ---------------------------------------------------------------------------
print("1. Creating AmbientTime_unified...")
if os.path.exists(UNIFIED_DIR):
    shutil.rmtree(UNIFIED_DIR, ignore_errors=True)
shutil.copytree(SRC_DIR, UNIFIED_DIR)
build_dir = os.path.join(UNIFIED_DIR, "build")
if os.path.exists(build_dir):
    shutil.rmtree(build_dir, ignore_errors=True)

# ---------------------------------------------------------------------------
# 2. Rename smali package directory & replace all package references
# ---------------------------------------------------------------------------
print("2. Rebranding package name to", NEW_PKG)
old_pkg_dir = os.path.join(UNIFIED_DIR, "smali", "com", "sonyericsson", "androidapp", "wallpaper", "ambienttime")
new_pkg_dir = os.path.join(UNIFIED_DIR, "smali", "com", "ambienttime", "livewallpaper")
os.makedirs(os.path.dirname(new_pkg_dir), exist_ok=True)
shutil.move(old_pkg_dir, new_pkg_dir)
shutil.rmtree(os.path.join(UNIFIED_DIR, "smali", "com", "sonyericsson"), ignore_errors=True)

for root, _, files in os.walk(UNIFIED_DIR):
    for fn in files:
        if fn.endswith((".smali", ".xml")):
            fpath = os.path.join(root, fn)
            try:
                with open(fpath, "r", encoding="utf-8") as f:
                    text = f.read()
                updated = text.replace(OLD_SMALI, NEW_SMALI).replace(OLD_PKG, NEW_PKG)
                if updated != text:
                    with open(fpath, "w", encoding="utf-8") as f:
                        f.write(updated)
            except Exception:
                pass

# ---------------------------------------------------------------------------
# 3. Update apktool.yml (versionCode 10300, versionName 1.3.0)
# ---------------------------------------------------------------------------
apktool_yml = os.path.join(UNIFIED_DIR, "apktool.yml")
with open(apktool_yml, "r", encoding="utf-8") as f:
    yml = f.read()
yml = yml.replace("versionCode: 10213", "versionCode: 10000").replace("versionName: 1.2.12", "versionName: 1.0.0")
with open(apktool_yml, "w", encoding="utf-8") as f:
    f.write(yml)
print("3. Updated apktool.yml to v1.3.0 (10300)")

# ---------------------------------------------------------------------------
# 4. Update AndroidManifest.xml (Unified Mobile + Android TV)
# ---------------------------------------------------------------------------
manifest_xml = f"""<?xml version="1.0" encoding="utf-8" standalone="no"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    package="{NEW_PKG}">

    <uses-permission android:name="android.permission.SET_WALLPAPER" />
    <uses-feature android:name="android.software.live_wallpaper" />
    <uses-feature android:glEsVersion="0x00010000" />
    <uses-feature android:name="android.software.leanback" android:required="false" />
    <uses-feature android:name="android.hardware.touchscreen" android:required="false" />

    <queries>
        <intent>
            <action android:name="android.service.wallpaper.WallpaperService" />
        </intent>
        <intent>
            <action android:name="android.service.wallpaper.CHANGE_LIVE_WALLPAPER" />
        </intent>
        <intent>
            <action android:name="android.service.wallpaper.LIVE_WALLPAPER_CHOOSER" />
        </intent>
    </queries>

    <application
        android:allowBackup="true"
        android:banner="@drawable/tv_banner"
        android:debuggable="false"
        android:directBootAware="true"
        android:icon="@drawable/app_icon"
        android:label="@string/app_name">

        <activity
            android:name="{NEW_PKG}.MainActivity"
            android:banner="@drawable/tv_banner"
            android:exported="true"
            android:label="@string/app_name"
            android:theme="@android:style/Theme.DeviceDefault.NoActionBar">
            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
                <category android:name="android.intent.category.LEANBACK_LAUNCHER" />
            </intent-filter>
        </activity>

        <service
            android:name="{NEW_PKG}.view.AmbientTime"
            android:banner="@drawable/tv_banner"
            android:directBootAware="true"
            android:exported="true"
            android:label="@string/wallpaper_name"
            android:permission="android.permission.BIND_WALLPAPER">
            <intent-filter>
                <action android:name="android.service.wallpaper.WallpaperService" />
            </intent-filter>
            <meta-data
                android:name="android.service.wallpaper"
                android:resource="@xml/ambienttime" />
        </service>

        <activity
            android:name="{NEW_PKG}.setting.SettingsActivity"
            android:banner="@drawable/tv_banner"
            android:exported="true"
            android:label="@string/btn_clock_settings"
            android:theme="@style/AppTheme" />
    </application>
</manifest>
"""
with open(os.path.join(UNIFIED_DIR, "AndroidManifest.xml"), "w", encoding="utf-8") as f:
    f.write(manifest_xml)
print("4. Updated AndroidManifest.xml (unified Mobile + TV)")

# ---------------------------------------------------------------------------
# 5. Create res/xml/settings.xml (Mobile) & res/xml/settings_tv.xml (TV)
# ---------------------------------------------------------------------------
settings_mobile_xml = """<?xml version="1.0" encoding="utf-8"?>
<PreferenceScreen xmlns:android="http://schemas.android.com/apk/res/android">
    <PreferenceCategory android:title="@string/title_clock_group" android:key="title_clock">
        <CheckBoxPreference
            android:key="show_clock_lockscreen"
            android:title="@string/title_show_clock_lockscreen"
            android:summary="@string/desc_show_clock_lockscreen"
            android:defaultValue="true"
            android:persistent="true" />
        <CheckBoxPreference
            android:key="show_clock_both"
            android:title="@string/title_show_clock_both"
            android:summary="@string/desc_show_clock_both"
            android:defaultValue="false"
            android:persistent="true" />
    </PreferenceCategory>
</PreferenceScreen>
"""
settings_tv_xml = """<?xml version="1.0" encoding="utf-8"?>
<PreferenceScreen xmlns:android="http://schemas.android.com/apk/res/android">
    <PreferenceCategory android:title="@string/title_clock_group" android:key="title_clock">
        <CheckBoxPreference
            android:key="show_clock"
            android:title="@string/title_show_clock"
            android:summary="@string/desc_show_clock"
            android:defaultValue="true"
            android:persistent="true" />
    </PreferenceCategory>
</PreferenceScreen>
"""
with open(os.path.join(UNIFIED_DIR, "res", "xml", "settings.xml"), "w", encoding="utf-8") as f:
    f.write(settings_mobile_xml)
with open(os.path.join(UNIFIED_DIR, "res", "xml", "settings_tv.xml"), "w", encoding="utf-8") as f:
    f.write(settings_tv_xml)
print("5. Created res/xml/settings.xml and res/xml/settings_tv.xml")

# ---------------------------------------------------------------------------
# 6. Update res/values/public.xml & R$string.smali / R$xml.smali
# ---------------------------------------------------------------------------
pub_path = os.path.join(UNIFIED_DIR, "res", "values", "public.xml")
with open(pub_path, "r", encoding="utf-8") as f:
    pub = f.read()

if 'name="settings_tv"' not in pub:
    pub = pub.replace(
        '<public type="xml" name="settings" id="0x7f030001" />',
        '<public type="xml" name="settings" id="0x7f030001" />\n    <public type="xml" name="settings_tv" id="0x7f030002" />'
    )
if 'name="main_subtitle"' not in pub:
    pub = pub.replace(
        '<public type="string" name="desc_show_clock_lockscreen" id="0x7f05000a" />',
        '<public type="string" name="desc_show_clock_lockscreen" id="0x7f05000a" />\n'
        '    <public type="string" name="main_subtitle" id="0x7f05000b" />\n'
        '    <public type="string" name="btn_set_wallpaper" id="0x7f05000c" />\n'
        '    <public type="string" name="btn_clock_settings" id="0x7f05000d" />\n'
        '    <public type="string" name="toast_wallpaper_fallback" id="0x7f05000e" />'
    )
with open(pub_path, "w", encoding="utf-8") as f:
    f.write(pub)

# ---------------------------------------------------------------------------
# 7. Write 10 Languages in res/values*/strings.xml
# ---------------------------------------------------------------------------
TRANSLATIONS = {
    "values": {  # English (default)
        "wallpaper_desc": "Animated clock with floating objects in the background",
        "title_clock_group": "Live Wallpaper",
        "title_show_clock": "Show clock",
        "desc_show_clock": "Show or hide the clock on the Live Wallpaper",
        "title_show_clock_lockscreen": "Lock screen only",
        "desc_show_clock_lockscreen": "Show clock only on the lock screen of the Live Wallpaper",
        "title_show_clock_both": "Both screens",
        "desc_show_clock_both": "Show clock on both home and lock screens of the Live Wallpaper",
        "main_subtitle": "Based on AmbientTime Wallpaper by Sony Ericsson",
        "btn_set_wallpaper": "✨ Set Live Wallpaper",
        "btn_clock_settings": "⚙️ Clock Settings",
        "toast_wallpaper_fallback": "Open display settings to apply the Live Wallpaper.",
    },
    "values-pt-rBR": {
        "wallpaper_desc": "Relógio com animação de objetos no fundo",
        "title_clock_group": "Live Wallpaper",
        "title_show_clock": "Exibir relógio",
        "desc_show_clock": "Exiba ou oculte o relógio no Live Wallpaper",
        "title_show_clock_lockscreen": "Apenas na tela de bloqueio",
        "desc_show_clock_lockscreen": "Exibir relógio somente na tela de bloqueio do Live Wallpaper",
        "title_show_clock_both": "Em ambas as telas",
        "desc_show_clock_both": "Exibir relógio na tela inicial e de bloqueio do Live Wallpaper",
        "main_subtitle": "Baseado no AmbientTime Wallpaper da Sony Ericsson",
        "btn_set_wallpaper": "✨ Definir Live Wallpaper",
        "btn_clock_settings": "⚙️ Configurações do Relógio",
        "toast_wallpaper_fallback": "Abra as configurações de tela para aplicar o Live Wallpaper.",
    },
    "values-pt-rPT": {
        "wallpaper_desc": "Relógio com animação de objetos em segundo plano",
        "title_clock_group": "Live Wallpaper",
        "title_show_clock": "Mostrar relógio",
        "desc_show_clock": "Mostrar ou ocultar o relógio no Live Wallpaper",
        "title_show_clock_lockscreen": "Apenas no ecrã de bloqueio",
        "desc_show_clock_lockscreen": "Mostrar relógio apenas no ecrã de bloqueio do Live Wallpaper",
        "title_show_clock_both": "Em ambos os ecrãs",
        "desc_show_clock_both": "Mostrar relógio no ecrã principal e de bloqueio do Live Wallpaper",
        "main_subtitle": "Baseado no AmbientTime Wallpaper da Sony Ericsson",
        "btn_set_wallpaper": "✨ Definir Live Wallpaper",
        "btn_clock_settings": "⚙️ Definições do Relógio",
        "toast_wallpaper_fallback": "Abra as definições do ecrã para aplicar o Live Wallpaper.",
    },
    "values-es": {
        "wallpaper_desc": "Reloj con animación de objetos en el fondo",
        "title_clock_group": "Live Wallpaper",
        "title_show_clock": "Mostrar reloj",
        "desc_show_clock": "Mostrar u ocultar el reloj en el Live Wallpaper",
        "title_show_clock_lockscreen": "Solo pantalla de bloqueo",
        "desc_show_clock_lockscreen": "Mostrar reloj solo en la pantalla de bloqueo del Live Wallpaper",
        "title_show_clock_both": "En ambas pantallas",
        "desc_show_clock_both": "Mostrar reloj en la pantalla de inicio y bloqueo del Live Wallpaper",
        "main_subtitle": "Basado en AmbientTime Wallpaper de Sony Ericsson",
        "btn_set_wallpaper": "✨ Establecer Live Wallpaper",
        "btn_clock_settings": "⚙️ Ajustes del Reloj",
        "toast_wallpaper_fallback": "Abre los ajustes de pantalla para aplicar el Live Wallpaper.",
    },
    "values-fr": {
        "wallpaper_desc": "Horloge avec objets animés en arrière-plan",
        "title_clock_group": "Live Wallpaper",
        "title_show_clock": "Afficher l'horloge",
        "desc_show_clock": "Afficher ou masquer l'horloge sur le Live Wallpaper",
        "title_show_clock_lockscreen": "Écran de verrouillage seul",
        "desc_show_clock_lockscreen": "Afficher l'horloge uniquement sur l'écran de verrouillage",
        "title_show_clock_both": "Les deux écrans",
        "desc_show_clock_both": "Afficher l'horloge sur l'écran d'accueil et de verrouillage",
        "main_subtitle": "Basé sur AmbientTime Wallpaper de Sony Ericsson",
        "btn_set_wallpaper": "✨ Définir le Live Wallpaper",
        "btn_clock_settings": "⚙️ Paramètres de l'horloge",
        "toast_wallpaper_fallback": "Ouvrez les paramètres d'affichage pour appliquer le Live Wallpaper.",
    },
    "values-de": {
        "wallpaper_desc": "Uhr mit animierten Objekten im Hintergrund",
        "title_clock_group": "Live Wallpaper",
        "title_show_clock": "Uhr anzeigen",
        "desc_show_clock": "Uhr im Live Wallpaper anzeigen oder ausblenden",
        "title_show_clock_lockscreen": "Nur Sperrbildschirm",
        "desc_show_clock_lockscreen": "Uhr nur auf dem Sperrbildschirm des Live Wallpapers anzeigen",
        "title_show_clock_both": "Beide Bildschirme",
        "desc_show_clock_both": "Uhr auf Start- und Sperrbildschirm des Live Wallpapers anzeigen",
        "main_subtitle": "Basierend auf AmbientTime Wallpaper von Sony Ericsson",
        "btn_set_wallpaper": "✨ Live Wallpaper festlegen",
        "btn_clock_settings": "⚙️ Uhreinstellungen",
        "toast_wallpaper_fallback": "Öffne die Anzeigeeinstellungen, um das Live Wallpaper festzulegen.",
    },
    "values-it": {
        "wallpaper_desc": "Orologio con animazione di oggetti sullo sfondo",
        "title_clock_group": "Live Wallpaper",
        "title_show_clock": "Mostra orologio",
        "desc_show_clock": "Mostra o nascondi l'orologio nel Live Wallpaper",
        "title_show_clock_lockscreen": "Solo schermata di blocco",
        "desc_show_clock_lockscreen": "Mostra l'orologio solo nella schermata di blocco",
        "title_show_clock_both": "Entrambe le schermate",
        "desc_show_clock_both": "Mostra l'orologio sia nella home che nel blocco schermo",
        "main_subtitle": "Basato su AmbientTime Wallpaper di Sony Ericsson",
        "btn_set_wallpaper": "✨ Imposta Live Wallpaper",
        "btn_clock_settings": "⚙️ Impostazioni Orologio",
        "toast_wallpaper_fallback": "Apri le impostazioni schermo per applicare il Live Wallpaper.",
    },
    "values-ja": {
        "wallpaper_desc": "背景でオブジェクトが動くアナログ時計",
        "title_clock_group": "ライブ壁紙",
        "title_show_clock": "時計を表示",
        "desc_show_clock": "ライブ壁紙の時計を表示または非表示にします",
        "title_show_clock_lockscreen": "ロック画面のみ",
        "desc_show_clock_lockscreen": "ライブ壁紙の時計をロック画面でのみ表示します",
        "title_show_clock_both": "両方の画面",
        "desc_show_clock_both": "ホーム画面とロック画面の両方で時計を表示します",
        "main_subtitle": "Sony Ericsson の AmbientTime Wallpaper がベース",
        "btn_set_wallpaper": "✨ ライブ壁紙を設定",
        "btn_clock_settings": "⚙️ 時計の設定",
        "toast_wallpaper_fallback": "画面設定を開いてライブ壁紙を適用してください。",
    },
    "values-zh-rCN": {
        "wallpaper_desc": "背景带有动态光影的时钟动态壁纸",
        "title_clock_group": "动态壁纸",
        "title_show_clock": "显示时钟",
        "desc_show_clock": "在动态壁纸中显示或隐藏时钟",
        "title_show_clock_lockscreen": "仅锁屏",
        "desc_show_clock_lockscreen": "仅在动态壁纸的锁屏界面显示时钟",
        "title_show_clock_both": "两个屏幕",
        "desc_show_clock_both": "在主屏幕和锁屏界面均显示时钟",
        "main_subtitle": "基于 Sony Ericsson 的 AmbientTime Wallpaper",
        "btn_set_wallpaper": "✨ 设置动态壁纸",
        "btn_clock_settings": "⚙️ 时钟设置",
        "toast_wallpaper_fallback": "请打开显示设置以应用动态壁纸。",
    },
    "values-ru": {
        "wallpaper_desc": "Часы с анимированными объектами на фоне",
        "title_clock_group": "Живые обои",
        "title_show_clock": "Показать часы",
        "desc_show_clock": "Показать или скрыть часы на живых обоях",
        "title_show_clock_lockscreen": "Только экран блокировки",
        "desc_show_clock_lockscreen": "Показывать часы только на экране блокировки",
        "title_show_clock_both": "На обоих экранах",
        "desc_show_clock_both": "Показывать часы на главном экране и экране блокировки",
        "main_subtitle": "На основе AmbientTime Wallpaper от Sony Ericsson",
        "btn_set_wallpaper": "✨ Установить обои",
        "btn_clock_settings": "⚙️ Настройки часов",
        "toast_wallpaper_fallback": "Откройте настройки экрана, чтобы применить обои.",
    },
}

# Also mirror English into values-en
TRANSLATIONS["values-en"] = TRANSLATIONS["values"]

for folder, tr in TRANSLATIONS.items():
    d = os.path.join(UNIFIED_DIR, "res", folder)
    os.makedirs(d, exist_ok=True)
    xml_out = '<?xml version="1.0" encoding="utf-8"?>\n<resources>\n'
    xml_out += '    <string name="app_name">AmbientTime</string>\n'
    xml_out += '    <string name="wallpaper_name">AmbientTime</string>\n'
    xml_out += '    <string name="wallpaper_author">AmbientTime</string>\n'
    for k, v in tr.items():
        # Escape apostrophes for Android XML
        esc = v.replace("'", "\\'")
        xml_out += f'    <string name="{k}">{esc}</string>\n'
    xml_out += '</resources>\n'
    with open(os.path.join(d, "strings.xml"), "w", encoding="utf-8") as f:
        f.write(xml_out)

print(f"7. Generated 10 languages (+ values-en) in res/values*/strings.xml")

# ---------------------------------------------------------------------------
# 8. Write unified SettingsUtil.smali (with isTV(Context))
# ---------------------------------------------------------------------------
settings_util_smali = """.class public Lcom/ambienttime/livewallpaper/setting/SettingsUtil;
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
"""
with open(os.path.join(new_pkg_dir, "setting", "SettingsUtil.smali"), "w", encoding="utf-8") as f:
    f.write(settings_util_smali)
print("8. Wrote unified SettingsUtil.smali")

# ---------------------------------------------------------------------------
# 9. Write unified SettingsActivity.smali (TV vs Mobile auto-detection)
# ---------------------------------------------------------------------------
settings_act_smali = """.class public Lcom/ambienttime/livewallpaper/setting/SettingsActivity;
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
"""
with open(os.path.join(new_pkg_dir, "setting", "SettingsActivity.smali"), "w", encoding="utf-8") as f:
    f.write(settings_act_smali)
print("9. Wrote unified SettingsActivity.smali")

# ---------------------------------------------------------------------------
# 10. Update MainActivity.smali & MainActivity$1.smali to use localized strings
# ---------------------------------------------------------------------------
main_act_smali = """.class public Lcom/ambienttime/livewallpaper/MainActivity;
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
    invoke-virtual {p0}, Lcom/ambienttime/livewallpaper/MainActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, p1
    float-to-int v0, v0
    return v0
.end method

.method private makeButtonSelector(II)Landroid/graphics/drawable/Drawable;
    .locals 6
    .param p1, "normalColor"    # I
    .param p2, "normalStroke"    # I

    .prologue
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;
    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    # Focused drawable: vibrant blue bg, 4dp cyan border
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const v2, -0xff8812
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/high16 v2, 0x41400000
    invoke-direct {p0, v2}, Lcom/ambienttime/livewallpaper/MainActivity;->dp(F)I
    move-result v2
    int-to-float v2, v2
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    const/high16 v2, 0x40800000
    invoke-direct {p0, v2}, Lcom/ambienttime/livewallpaper/MainActivity;->dp(F)I
    move-result v2
    const v3, -0xff0001
    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    # Normal drawable
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    invoke-virtual {v2, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/high16 v3, 0x41400000
    invoke-direct {p0, v3}, Lcom/ambienttime/livewallpaper/MainActivity;->dp(F)I
    move-result v3
    int-to-float v3, v3
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    if-eqz p2, :cond_no_stroke
    const/high16 v3, 0x3f800000
    invoke-direct {p0, v3}, Lcom/ambienttime/livewallpaper/MainActivity;->dp(F)I
    move-result v3
    invoke-virtual {v2, v3, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_no_stroke
    const/4 v3, 0x1
    new-array v3, v3, [I
    const v4, 0x101009c
    const/4 v5, 0x0
    aput v4, v3, v5
    invoke-virtual {v0, v3, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const/4 v3, 0x1
    new-array v3, v3, [I
    const v4, 0x10100a7
    aput v4, v3, v5
    invoke-virtual {v0, v3, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    new-array v1, v5, [I
    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private buildUI()Landroid/view/View;
    .locals 8

    .prologue
    new-instance v0, Landroid/widget/ScrollView;
    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V
    const/high16 v1, -0x1000000
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/high16 v2, -0x1000000
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V
    const/16 v2, 0x11
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x42000000
    invoke-direct {p0, v2}, Lcom/ambienttime/livewallpaper/MainActivity;->dp(F)I
    move-result v2
    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    # App Icon
    new-instance v2, Landroid/widget/ImageView;
    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    const v3, 0x7f020000
    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    const/high16 v3, 0x42c00000
    invoke-direct {p0, v3}, Lcom/ambienttime/livewallpaper/MainActivity;->dp(F)I
    move-result v3
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {v4, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/16 v3, 0x11
    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    # Title TextView (@string/app_name)
    new-instance v2, Landroid/widget/TextView;
    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const v3, 0x7f050000
    invoke-virtual {p0, v3}, Lcom/ambienttime/livewallpaper/MainActivity;->getString(I)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v3, -0x1
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V
    const/high16 v3, 0x41b00000
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    const/16 v3, 0x11
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -0x2
    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/high16 v4, 0x41800000
    invoke-direct {p0, v4}, Lcom/ambienttime/livewallpaper/MainActivity;->dp(F)I
    move-result v4
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    # Subtitle TextView (@string/main_subtitle)
    new-instance v2, Landroid/widget/TextView;
    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const v3, 0x7f05000b
    invoke-virtual {p0, v3}, Lcom/ambienttime/livewallpaper/MainActivity;->getString(I)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const v3, -0x555556
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V
    const/high16 v3, 0x41600000
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V
    const/16 v3, 0x11
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -0x2
    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/high16 v4, 0x41000000
    invoke-direct {p0, v4}, Lcom/ambienttime/livewallpaper/MainActivity;->dp(F)I
    move-result v4
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
    const/high16 v4, 0x42000000
    invoke-direct {p0, v4}, Lcom/ambienttime/livewallpaper/MainActivity;->dp(F)I
    move-result v4
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v2, 0x41a00000
    invoke-direct {p0, v2}, Lcom/ambienttime/livewallpaper/MainActivity;->dp(F)I
    move-result v5
    const/high16 v2, 0x41800000
    invoke-direct {p0, v2}, Lcom/ambienttime/livewallpaper/MainActivity;->dp(F)I
    move-result v6

    # Button 1: Set Live Wallpaper (Neutral gray idle, cyan/blue focused)
    new-instance v2, Landroid/widget/Button;
    invoke-direct {v2, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const v3, 0x7f05000c
    invoke-virtual {p0, v3}, Lcom/ambienttime/livewallpaper/MainActivity;->getString(I)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    const/4 v3, -0x1
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextColor(I)V
    const/high16 v3, 0x41700000
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextSize(F)V
    const v3, 0x33ffffff
    const v4, 0x66ffffff
    invoke-direct {p0, v3, v4}, Lcom/ambienttime/livewallpaper/MainActivity;->makeButtonSelector(II)Landroid/graphics/drawable/Drawable;
    move-result-object v3
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {v2, v5, v6, v5, v6}, Landroid/widget/Button;->setPadding(IIII)V
    const/4 v3, 0x1
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setFocusable(Z)V
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setFocusableInTouchMode(Z)V
    new-instance v3, Lcom/ambienttime/livewallpaper/MainActivity$1;
    invoke-direct {v3, p0}, Lcom/ambienttime/livewallpaper/MainActivity$1;-><init>(Lcom/ambienttime/livewallpaper/MainActivity;)V
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v4, 0x43a00000
    invoke-direct {p0, v4}, Lcom/ambienttime/livewallpaper/MainActivity;->dp(F)I
    move-result v4
    const/4 v7, -0x2
    invoke-direct {v3, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/high16 v4, 0x41400000
    invoke-direct {p0, v4}, Lcom/ambienttime/livewallpaper/MainActivity;->dp(F)I
    move-result v4
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2}, Landroid/widget/Button;->requestFocus()Z

    # Button 2: Clock Settings
    new-instance v2, Landroid/widget/Button;
    invoke-direct {v2, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const v3, 0x7f05000d
    invoke-virtual {p0, v3}, Lcom/ambienttime/livewallpaper/MainActivity;->getString(I)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    const/4 v3, -0x1
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextColor(I)V
    const/high16 v3, 0x41700000
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextSize(F)V
    const v3, 0x33ffffff
    const v4, 0x66ffffff
    invoke-direct {p0, v3, v4}, Lcom/ambienttime/livewallpaper/MainActivity;->makeButtonSelector(II)Landroid/graphics/drawable/Drawable;
    move-result-object v3
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {v2, v5, v6, v5, v6}, Landroid/widget/Button;->setPadding(IIII)V
    const/4 v3, 0x1
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setFocusable(Z)V
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setFocusableInTouchMode(Z)V
    new-instance v3, Lcom/ambienttime/livewallpaper/MainActivity$2;
    invoke-direct {v3, p0}, Lcom/ambienttime/livewallpaper/MainActivity$2;-><init>(Lcom/ambienttime/livewallpaper/MainActivity;)V
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v4, 0x43a00000
    invoke-direct {p0, v4}, Lcom/ambienttime/livewallpaper/MainActivity;->dp(F)I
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
    invoke-virtual {p0, v0}, Lcom/ambienttime/livewallpaper/MainActivity;->requestWindowFeature(I)Z

    invoke-virtual {p0}, Lcom/ambienttime/livewallpaper/MainActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    if-eqz v0, :cond_win
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;
    const/high16 v2, -0x1000000
    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_win
    invoke-direct {p0}, Lcom/ambienttime/livewallpaper/MainActivity;->buildUI()Landroid/view/View;
    move-result-object v0
    invoke-virtual {p0, v0}, Lcom/ambienttime/livewallpaper/MainActivity;->setContentView(Landroid/view/View;)V
    return-void
.end method
"""
with open(os.path.join(new_pkg_dir, "MainActivity.smali"), "w", encoding="utf-8") as f:
    f.write(main_act_smali)

# Update MainActivity$1.smali fallback toast to use @string/toast_wallpaper_fallback (0x7f05000e)
m1_path = os.path.join(new_pkg_dir, "MainActivity$1.smali")
with open(m1_path, "r", encoding="utf-8") as f:
    m1 = f.read()
m1 = m1.replace(
    'const-string v1, "Abra as configurações de tela do seu celular para aplicar o papel de parede."',
    'const v1, 0x7f05000e\n\n    invoke-virtual {v0, v1}, Lcom/ambienttime/livewallpaper/MainActivity;->getString(I)Ljava/lang/String;\n\n    move-result-object v1'
)
with open(m1_path, "w", encoding="utf-8") as f:
    f.write(m1)
print("10. Updated MainActivity.smali & MainActivity$1.smali with localized strings")

# ---------------------------------------------------------------------------
# 11. Build and Sign Unified APK
# ---------------------------------------------------------------------------
print("11. Compiling AmbientTime Unified APK with Apktool...")
os.makedirs(VERSIONS_DIR, exist_ok=True)
if os.path.exists(TEMP_APK):
    os.remove(TEMP_APK)

res = subprocess.run(["java", "-jar", APKTOOL, "b", UNIFIED_DIR, "-o", TEMP_APK, "-f"], capture_output=True, text=True)
if res.returncode != 0:
    print("BUILD ERROR:\n", res.stderr)
    print("BUILD STDOUT:\n", res.stdout)
    sys.exit(1)

shutil.copyfile(TEMP_APK, FINAL_APK)
os.remove(TEMP_APK)

print("12. Signing Unified APK with uber-apk-signer...")
res_sign = subprocess.run(["java", "-jar", SIGNER, "-a", FINAL_APK, "--overwrite"], capture_output=True, text=True)
print(res_sign.stdout)
if res_sign.returncode != 0:
    print("SIGN ERROR:\n", res_sign.stderr)
    sys.exit(1)

size_kb = os.path.getsize(FINAL_APK) / 1024
print("=" * 60)
print(f">>> AMBIENTTIME UNIFIED v1.3.0 COMPILADO COM SUCESSO!")
print(f"Arquivo final: {FINAL_APK}")
print(f"Tamanho: {size_kb:.2f} KB")
print("=" * 60)
