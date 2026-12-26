import os
import sys

# 1. Update apktool.yml
apktool_yml_path = r"C:\Users\Emerson Teles\Desktop\AmbientTime_unpacked\apktool.yml"
with open(apktool_yml_path, "r", encoding="utf-8") as f:
    yml = f.read()

yml = yml.replace("minSdkVersion: 7", "minSdkVersion: 21")
yml = yml.replace("targetSdkVersion: 14", "targetSdkVersion: 33")
yml = yml.replace("versionCode: 10211", "versionCode: 10212")
yml = yml.replace("versionName: 1.2.11", "versionName: 1.2.11 (Modern)")

with open(apktool_yml_path, "w", encoding="utf-8") as f:
    f.write(yml)
print("Updated apktool.yml with minSdk 21 and targetSdk 33!")

# 2. Update AndroidManifest.xml
manifest_path = r"C:\Users\Emerson Teles\Desktop\AmbientTime_unpacked\AndroidManifest.xml"
manifest_content = """<?xml version="1.0" encoding="utf-8" standalone="no"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    package="com.sonyericsson.androidapp.wallpaper.ambienttime">

    <uses-feature android:name="android.software.live_wallpaper" />
    <uses-feature android:glEsVersion="0x00010000" />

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
        android:debuggable="false"
        android:icon="@drawable/app_icon"
        android:label="@string/app_name">

        <activity
            android:name="com.sonyericsson.androidapp.wallpaper.ambienttime.MainActivity"
            android:exported="true"
            android:label="@string/app_name"
            android:theme="@android:style/Theme.DeviceDefault.NoActionBar">
            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
            </intent-filter>
        </activity>

        <service
            android:name="com.sonyericsson.androidapp.wallpaper.ambienttime.view.AmbientTime"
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
            android:name="com.sonyericsson.androidapp.wallpaper.ambienttime.setting.SettingsActivity"
            android:exported="true"
            android:label="@string/title_clock_group"
            android:theme="@style/AppTheme" />
    </application>
</manifest>
"""
with open(manifest_path, "w", encoding="utf-8") as f:
    f.write(manifest_content.strip())
print("Updated AndroidManifest.xml with exported=true, queries, and MainActivity!")

# 3. Add wallpaper_author and extra strings to strings.xml
strings_path = r"C:\Users\Emerson Teles\Desktop\AmbientTime_unpacked\res\values\strings.xml"
with open(strings_path, "r", encoding="utf-8") as f:
    strings = f.read()

if "wallpaper_author" not in strings:
    strings = strings.replace("</resources>", '    <string name="wallpaper_author">Sony Ericsson</string>\n</resources>')
    with open(strings_path, "w", encoding="utf-8") as f:
        f.write(strings)
    print("Added wallpaper_author to res/values/strings.xml")

pt_strings_path = r"C:\Users\Emerson Teles\Desktop\AmbientTime_unpacked\res\values-pt-rBR\strings.xml"
if os.path.exists(pt_strings_path):
    with open(pt_strings_path, "r", encoding="utf-8") as f:
        pt_strings = f.read()
    if "wallpaper_author" not in pt_strings:
        pt_strings = pt_strings.replace("</resources>", '    <string name="wallpaper_author">Sony Ericsson</string>\n</resources>')
        with open(pt_strings_path, "w", encoding="utf-8") as f:
            f.write(pt_strings)
        print("Added wallpaper_author to res/values-pt-rBR/strings.xml")

# 4. Fix TextureManager.smali memory leak on index 0
tm_path = r"C:\Users\Emerson Teles\Desktop\AmbientTime_unpacked\smali\com\sonyericsson\androidapp\wallpaper\ambienttime\util\TextureManager.smali"
with open(tm_path, "r", encoding="utf-8") as f:
    tm_smali = f.read()

tm_smali = tm_smali.replace("if-lez v1, :cond_0", "if-ltz v1, :cond_0")
with open(tm_path, "w", encoding="utf-8") as f:
    f.write(tm_smali)
print("Fixed TextureManager.smali deleteTexture index check!")
