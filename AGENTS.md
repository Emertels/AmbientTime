# 🤖 AGENTS.md — Technical Architecture & Maintenance Guide for Autonomous AI Agents

> **Audience:** This document is designed for AI Coding Agents (such as Google Antigravity, Claude Code, Cursor, Copilot) and reverse-engineering developers who will maintain, extend, or build upon the **Sony Ericsson AmbientTime Live Wallpaper** codebase.

<p align="center">
  <a href="AGENTS.md"><b>🇺🇸 English Version</b></a> |
  <a href="AGENTS_PT-BR.md"><b>🇧🇷 Versão em Português</b></a>
</p>

---

## 🎯 1. Mission and Project Identity

- **Application Name:** `AmbientTime` (Based on AmbientTime Wallpaper by Sony Ericsson)
- **Target Package Name:** `com.ambienttime.livewallpaper` (legacy Sony Ericsson paths completely removed)
- **Current Release:** `1.0.0` (`versionCode: 10000`, APK filename: `AmbientTime (25-12-2026).apk`)
- **Supported Languages (10):** `en`, `pt-BR`, `pt-PT`, `es`, `fr`, `de`, `it`, `ja`, `zh-CN`, `ru`
- **Source Nature:** Decompiled Dalvik Bytecode (**Smali v2.x**) manipulated via `Apktool`, compiled with `aapt2/Apktool`, and signed with `uber-apk-signer`.
- **Target Platform:** Android 5.0 (API 21) up to Android 14+ (API 34), **unified single APK** automatically detecting **Mobile (Smartphones/Tablets)** vs **Android TV / Leanback TV Boxes** at runtime via `SettingsUtil.isTV(Context)`.

---

## 🏗️ 2. Repository Topology

```text
C:\Projetos\Projetos APKS\AmbientTime\
├── AmbientTime_unpacked/       # Decompiled source tree for Mobile edition
│   ├── AndroidManifest.xml    # Mobile manifest (TargetSDK 33, DirectBoot aware)
│   ├── apktool.yml            # Assembly config, versionCode (10213), versionName (1.2.12)
│   ├── res/                   # Drawables, layouts, xmls, values (pt-BR, pt-PT, default)
│   ├── smali/                 # Dalvik Smali bytecode files
│   └── build_ambienttime.py   # Automated assembly and signing script for Mobile
│
├── AmbientTime_tv_unpacked/    # Decompiled source tree for Android TV edition
│   ├── AndroidManifest.xml    # TV manifest (LEANBACK_LAUNCHER, tv_banner, touchscreen=false)
│   ├── apktool.yml            # Assembly config, versionCode (10213), versionName (1.2.12)
│   ├── res/                   # Leanback 16:9 banners, TV-specific string resources
│   ├── smali/                 # Smali with D-Pad focus handling and TV settings
│   └── build_ambienttime.py   # TV-specific build script copy
│
├── _Versões/                  # Target distribution directory for signed release APKs
│   ├── AmbientTime v1.2.11 - Estável (03-09-2026_18h20).apk
│   ├── AmbientTime v1.2.12 - Modificação Relógio (03-09-2026_18h20).apk
│   ├── AmbientTime v1.2.12 - Modificação Relógio Android TV (03-09-2026_18h30).apk
│   └── _backup/               # Archived prior builds and intermediate artifacts
│
├── build_ambienttime_mobile.py# Master Mobile build script at repository root
├── build_ambienttime_tv.py    # Master Android TV build script at repository root
├── .gitignore                 # Git ignore file for temp files and build caches
├── LICENSE                    # MIT License with Fair Use disclaimer
├── README.md                  # English user and developer documentation
├── README_PT-BR.md            # Portuguese user and developer documentation
├── AGENTS.md                  # This file
└── AGENTS_PT-BR.md            # Portuguese technical architecture manual for agents
```

---

## 🧠 3. Critical Smali Bytecode Breakdown

### 1. `AmbientTime.smali` (`Lcom/.../view/AmbientTime;`)
- **Extends:** `android.service.wallpaper.WallpaperService`
- **Role:** Main Android Service entry point.
- **Key Methods:**
  - `onCreateEngine()`: Must always invoke `initializeColorSet()` and `setDefaultAttributes()` before constructing the `AmbientTimeEngine`. Modern Android requires default attributes to be resident in memory prior to the initial surface callback.

### 2. `AmbientTime$AmbientTimeEngine.smali` (`Lcom/.../view/AmbientTime$AmbientTimeEngine;`)
- **Extends:** `android.service.wallpaper.WallpaperService$Engine`
- **Role:** Handles the surface lifecycle, window dimensioning, input dispatching, and engine state.
- **Key Modifications Made:**
  - `onResume()`: Queries `SettingsUtil.shouldShowClock(Context)` dynamically to determine `mIsShowTime`.
  - **Lockscreen Fix:** Hardcoded `mIsKeyLockScreen` to `0` (false) and `APP_ATTRIB_FADE_ALPHA` to `1.0` (full opacity). Never re-introduce `KeyguardManager.inKeyguardRestrictedInputMode()` checks here, as it blanks out the wallpaper on Android 14 keyguard.
  - `checkUnlock()`: Converted to a clean, non-destructive pass-through.

### 3. `AmbientTime$AmbientTimeEngine$AmbientRender.smali` (`Lcom/.../view/AmbientTime$AmbientTimeEngine$AmbientRender;`)
- **Extends:** `java.lang.Thread`
- **Role:** OpenGL ES 1.0/1.1 rendering loop.
- **Key Modifications Made:**
  - `run()`:
    - **Boot Tolerance Loop (`retry_init_surface`):**
      ```smali
      :retry_init_surface
      invoke-virtual {v0}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;
      move-result-object v1
      if-eqz v1, :cond_check_retry
      invoke-virtual {v1}, Landroid/view/Surface;->isValid()Z
      move-result v1
      if-nez v1, :cond_surface_ready

      :cond_check_retry
      # Sleep 50ms via SettingsUtil.safeSleep(50L)
      const-wide/16 v1, 0x32
      invoke-static {v1, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsUtil;->safeSleep(J)V
      # Retry counter up to 60 iterations (3 seconds)
      add-int/lit8 v1, v1, 0x1
      const/16 v2, 0x3c
      if-ge v1, v2, :init_failed
      goto/16 :retry_init_surface
      ```
    - **Real-Time Clock Rendering Filter:**
      Before dispatching `timeRender.render(...)`:
      ```smali
      # Queries SettingsUtil.shouldShowClock(context)
      invoke-static {v21}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/setting/SettingsUtil;->shouldShowClock(Landroid/content/Context;)Z
      move-result v21
      if-eqz v21, :cond_skip_clock
      # ... render clock layer ...
      :cond_skip_clock
      ```

### 4. `SettingsUtil.smali` (`Lcom/.../setting/SettingsUtil;`)
- **Static Fields:**
  - `sShowClock:Z` (Global toggle / TV mode)
  - `sShowClockBoth:Z` (Show clock on both Lockscreen and Homescreen)
  - `sShowClockLockscreen:Z` (Show clock exclusively on Lockscreen)
- **Key Logic:**
  - `shouldShowClock(Context)`:
    - Returns `true` if `sShowClockBoth == true`.
    - If `sShowClockLockscreen == true`: inspects `(KeyguardManager) context.getSystemService("keyguard")` and returns `keyguardManager.isKeyguardLocked()`.
    - In TV edition: directly returns `sShowClock`.
  - `safeSleep(long)`: Contains an internal `try/catch` wrapping `Thread.sleep()`. Enables sleeping anywhere in smali without adding outer `.catch` blocks.

### 5. `MainActivity.smali` (`Lcom/.../MainActivity;`)
- **Extends:** `android.app.Activity`
- **Role:** Standalone user launcher interface.
- **TV D-Pad Focus Optimization:**
  - Uses `makeButtonSelector(normalColor, normalStroke)` returning a `StateListDrawable`.
  - Focused state: `0xFF0077EE` background with `0xFF00FFFF` (4dp stroke) neon glow.
  - Initial focus requested on Button 1 via `button.requestFocus()`.
  - Translucent neutral gray backgrounds (`0x33FFFFFF`) when unfocused.

### 6. `SettingsActivity.smali` (`Lcom/.../setting/SettingsActivity;`)
- **Extends:** `android.preference.PreferenceActivity`
- **Features:** Direct boot support via `preferenceManager.setStorageDeviceProtected()`.
- **Mobile Edition:** Enforces mutual exclusion between `show_clock_lockscreen` and `show_clock_both`.
- **TV Edition:** Targets single `show_clock` toggle and calls `getListView().requestFocus()` on `onCreate()`.

---

## ⚠️ 4. Hard Dalvik / Smali Bytecode Rules for Agents

When editing or injecting `.smali` instructions, autonomous agents **MUST** follow these rules to avoid compilation failure:

### Rule 1: Method-Scoped Labels in Dexlib2
- Dalvik branch targets (`:label_name`) are strictly scoped to their containing method.
- **NEVER** jump across method boundaries.
- **Ensure Label Declaration:** If you write `if-ge v1, v2, :init_failed`, the label `:init_failed` **MUST** exist in that exact method. A typo like `:cond_init_failed` will cause Apktool to fail with:
  `java.lang.IllegalStateException: Cannot get the location of a label that hasn't been placed yet.`

### Rule 2: 4-Bit Register Limits on Comparison Instructions
- Conditional branch instructions (`if-eqz`, `if-nez`, `if-ge`, `if-lt`, `if-eq`, `if-ne`) only take **4-bit register indices** (`v0` through `v15`).
- In methods with `.locals 26`, passing `v21` to `if-ge` is illegal bytecode. Always move high registers to low registers (`move v1, v21`) before comparing.

### Rule 3: Monitor Lock Balance (`monitor-enter` / `monitor-exit`)
- Any execution path exiting a synchronized block (including exception returns or conditional escapes) **MUST** execute `monitor-exit vReg` before branching out. Failure to release monitors causes system deadlocks or runtime `IllegalMonitorStateException`.

### Rule 4: Resource ID Preservation (`public.xml`)
- When adding new drawables (like `tv_banner.png`) or strings, register them explicitly in `res/values/public.xml` to prevent Apktool from shifting existing resource ID mappings.
- Existing base IDs:
  - `app_icon`: `0x7f020000`
  - `thumbnail_icon`: `0x7f020036`
  - `tv_banner`: `0x7f020037`

---

## 🔄 5. Mobile vs Android TV Differential Matrix

| Feature / File | Mobile (`AmbientTime_unpacked`) | Android TV (`AmbientTime_tv_unpacked`) |
| :--- | :--- | :--- |
| **`AndroidManifest.xml`** | Standard Launcher intent filter | `LEANBACK_LAUNCHER` + `android:banner="@drawable/tv_banner"` |
| **Hardware Features** | Default touchscreen | `touchscreen=false`, `leanback=false` (non-blocking) |
| **`res/xml/settings.xml`** | Dual CheckBoxPreferences (`both`, `lockscreen`) | Single CheckBoxPreference (`show_clock`) |
| **`SettingsUtil.smali`** | Evaluates `isKeyguardLocked()` in real time | Directly returns `sShowClock` |
| **Button 1 Idle Color** | Cyan Accent (`0xFF00B0FF`) | Neutral Dark Gray (`0x33FFFFFF`, matching Button 2) |
| **Button Focus State** | Standard touch ripple | 4dp Cyan Glow (`0xFF00FFFF`) + Royal Blue (`0xFF0077EE`) |
| **`apktool.yml`** | `versionName: 1.2.12` | `versionName: 1.2.12` |

---

## 🛠️ 6. Build, Sign, and Deploy Pipeline

### Build Tools Paths
- **Apktool:** `C:\Projetos\Projetos APKS\Prime TV\tools\apktool.jar`
- **Signer:** `C:\Projetos\Projetos APKS\Prime TV\tools\uber-apk-signer.jar`

### Executing Builds via Python
```powershell
# Mobile Build
& "C:\Users\Emerson Teles\.local\bin\python.exe" "C:\Projetos\Projetos APKS\AmbientTime\build_ambienttime_mobile.py"

# Android TV Build
& "C:\Users\Emerson Teles\.local\bin\python.exe" "C:\Projetos\Projetos APKS\AmbientTime\build_ambienttime_tv.py"
```

### Automated ADB Testing on TV Box
```powershell
adb connect 192.168.1.227:5555
adb -s 192.168.1.227:5555 install -r "C:\Projetos\Projetos APKS\AmbientTime\_Versões\AmbientTime v1.2.12 - Modificação Relógio Android TV (03-09-2026_18h30).apk"
adb -s 192.168.1.227:5555 shell am start -n com.sonyericsson.androidapp.wallpaper.ambienttime/.MainActivity
```

---

## 📋 7. Agent Checklist for Future Features

If you are an agent tasked with extending this project, ensure you complete this checklist:

1. [ ] **Identify the scope:** Does the change affect Mobile, Android TV, or both? Maintain file isolation between `AmbientTime_unpacked` and `AmbientTime_tv_unpacked`.
2. [ ] **Smali Syntax Validation:** Run `debug_labels.py` logic to verify that all branch targets and catch blocks exist before assembling.
3. [ ] **Dual-Platform Build:** Run both build scripts and ensure `uber-apk-signer` reports `[v1, v2, v3] signature verified`.
4. [ ] **Direct Boot Compatibility:** Any new preference or service component must maintain `android:directBootAware="true"`.
5. [ ] **Versioning Integrity:** Keep the internal `versionName` in `apktool.yml` numeric/clean (e.g., `1.2.13`), leaving human-readable descriptors only in the `.apk` filename inside `_Versões/`.
