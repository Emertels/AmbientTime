# 🕰️ AmbientTime Live Wallpaper — Unified Android & Android TV Port

<p align="center">
  <img src="AmbientTime_unified/res/drawable-xhdpi-v4/tv_banner.png" alt="AmbientTime Banner" width="600"/>
</p>

<p align="center">
  <b>Lightweight unified Live Wallpaper based on AmbientTime Wallpaper by Sony Ericsson, modernized for Android 14+ and Android TV / TV Box with 10 languages.</b>
</p>

<p align="center">
  <a href="README.md"><b>🇺🇸 English Version</b></a> |
  <a href="README_PT-BR.md"><b>🇧🇷 Versão em Português</b></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Android-14%2B%20Compatible-brightgreen?style=for-the-badge&logo=android" alt="Android 14+"/>
  <img src="https://img.shields.io/badge/TargetSDK-33%20(UpsideDownCake)-blue?style=for-the-badge" alt="TargetSDK 33"/>
  <img src="https://img.shields.io/badge/Platform-Mobile%20%26%20Android%20TV-purple?style=for-the-badge" alt="Platform"/>
  <img src="https://img.shields.io/badge/Engineering-100%25%20Smali%20Dalvik-orange?style=for-the-badge" alt="Bytecode"/>
  <img src="https://img.shields.io/badge/Status-Fully%20Functional-success?style=for-the-badge" alt="Status"/>
</p>

---

## 📜 1. Historical Background & Origin

**AmbientTime** was originally designed and released by **Sony Ericsson** in 2011, shipped exclusively with the iconic Xperia smartphone family (*Xperia Arc, Xperia Play, Xperia Neo, Xperia Ray*), running **Android 2.1 Eclair and 2.3 Gingerbread**.

The wallpaper stood out for its signature visual design:
- An **elegant analog clock**, complemented by stylized date and hour indicators.
- **Floating orbs and energy beams** gliding smoothly across a pitch-black background, reacting organically to physical device movement (accelerometer/gyroscope) and interactive touch gestures on the screen.
- **Dynamic time-of-day coloring:** Throughout the day, the color palette morphs seamlessly across blue, cyan, purple, amber, and gold shades based on the system hour.

### ⚠️ Obsolescence & Modern Android Incompatibilities
Because it was engineered over 15 years ago for legacy Android environments:
1. **No Standalone Launcher:** The application lacked an application launcher activity. It was tied directly to proprietary Sony Ericsson Xperia settings. On modern non-Sony phones, it was completely hidden.
2. **Boot Surface Allocation Crash:** On modern Android (Android 10 to 14+), the WindowManager delays native surface buffers during initial boot. The original Sony engine treated this delay as a fatal error and terminated its rendering thread immediately upon device startup.
3. **Lockscreen Blanking:** The legacy 2011 codebase queried keyguard state and **forced opacity to zero (`alpha = 0.0`)** whenever the phone was locked, effectively making the wallpaper invisible on modern lockscreens.
4. **Intrusive Desktop Clock:** The original clock was fixed, clashing with modern desktop widgets, icon packs, and system clocks.
5. **No Android TV Support:** On Android TV devices, the app was hidden from the Leanback launcher, lacked rectangular TV banners, and buttons lacked D-Pad focus indicators for physical remote controls.

---

## ✨ 2. What Was Done (Reverse Engineering & Smali Patches)

Through Dalvik bytecode disassembly (`Smali`), static code analysis, and bytecode injection, the project was completely revived in two distinct target editions: **Mobile** and **Android TV**.

### 📱 A. Mobile Improvements (Android 14+)

#### 1. Modern Dedicated Launcher UI (`MainActivity`)
- Built an in-app launcher from scratch, eliminating the need to dig into obscure system wallpaper menus.
- OLED pitch-black interface (`Theme.DeviceDefault.NoActionBar`) with crisp iconography and high-contrast controls:
  - **`✨ Definir Live Wallpaper`**: Fires the native `CHANGE_LIVE_WALLPAPER` intent targeting `com.sonyericsson.androidapp.wallpaper.ambienttime.view.AmbientTime`, with automated fallback to `LIVE_WALLPAPER_CHOOSER`.
  - **`⚙️ Configurações do Relógio`**: Opens the live preference panel.

#### 2. Definite Boot Latency Fix (Zero Static Wallpaper Lag)
- **Root Cause:** In `AmbientRender.smali`, the rendering loop tested `surfaceHolder.getSurface().isValid()`. During modern boot, the GPU/WindowManager takes approximately 150-300ms to allocate the native surface. The 2011 code treated this as an unrecoverable failure (`mThreadState = 5`), deallocated video memory, and marked the thread as dead (`mThreadState = 65536 / DEAD`). The OS then fell back to displaying the device's static wallpaper for several seconds.
- **Solution:** Injected an **active tolerance retry loop** (`retry_init_surface`) with up to 60 iterations backed by `safeSleep(50L)` (3 seconds tolerance). The thread waits gracefully and renders the **first OpenGL frame instantly** the moment the WindowManager provides the surface buffer.

#### 3. Complete Lockscreen Visibility Restoration
- **Root Cause:** In `AmbientTimeEngine.smali`, `onResume()` evaluated `KeyguardManager.inKeyguardRestrictedInputMode()`. When locked, it set `mIsKeyLockScreen = true` and forced `APP_ATTRIB_FADE_ALPHA = 0.0f` (100% transparent).
- **Solution:** Permanently locked `mIsKeyLockScreen` to `false`, locked `APP_ATTRIB_FADE_ALPHA` to `1.0f` (100% visible), and cleaned unlock listener routines so the live animation runs seamlessly on both lockscreen and homescreen.

#### 4. Smart Clock Display Modes (Mobile)
Added an in-app preferences screen (`SettingsActivity` & `SettingsUtil`) offering customized clock visibility:
- **`[X] Exibir relógio apenas na tela de bloqueio`** *(Default)*:
  - On the Lockscreen: The classic analog clock is beautifully rendered.
  - Upon unlocking (fingerprint, face unlock, or PIN): The clock **disappears in real time**, leaving the homescreen clean and showcasing solely the glowing particles without overlapping desktop icons or widgets!
- **`[ ] Exibir relógio em ambas as telas`**:
  - Displays the clock on both homescreen and lockscreen.
- **Hide clock (No clock)**:
  - Disabling both toggles renders only the light particles and physics without any clock digits.
- **Engine Integration:** Every frame in the OpenGL loop queries `SettingsUtil.shouldShowClock(context)`, which checks `KeyguardManager.isKeyguardLocked()` in real time.
- **Mutual Exclusion:** Selecting one preference automatically unticks the opposite choice.

---

### 📺 B. Dedicated Android TV / TV Box Edition

Created a separate, specialized codebase branch for televisions and TV Boxes (`AmbientTime_tv_unpacked`), tailored for living room viewing:

1. **Official Leanback 16:9 Card Banner (`tv_banner.png`):**
   - High-resolution 320x180 px rectangular banner following official Google Android TV guidelines.
   - Declared `<category android:name="android.intent.category.LEANBACK_LAUNCHER" />` in the manifest. The app **shows up natively on the main Android TV home row**, requiring no Sideload Launchers!
2. **100% Remote Control (D-Pad) Navigation:**
   - Implemented a custom `StateListDrawable` selector for UI buttons.
   - When navigating with directional remote arrows, the active button **glows with an electric 4dp cyan neon border and vibrant blue fill**, providing instant visual clarity from across the room.
   - Button 1 automatically requests focus (`requestFocus()`) upon app launch.
   - Center button (`OK` / `DPAD_CENTER`) and `BACK` remote keys fully mapped.
3. **Neutral & Elegant Rest States:**
   - Both buttons feature a translucent dark gray resting background, eliminating visual confusion when moving focus.
4. **TV-Optimized Preferences (No Lockscreen):**
   - Because TV Boxes have no lockscreens, the settings screen features a simple, direct toggle:
     - `Live Wallpaper`
     - `[X] Exibir relógio` (*Show or hide the clock on the Live Wallpaper*).
5. **Clean Metadata:**
   - Internal `versionName` kept strictly clean as `1.2.12`.

---

## 🚫 3. What Was NOT Done (Current Limitations & Roadmap)

To preserve the historical authenticity of Sony's original rendering core, certain changes were intentionally postponed:

| Feature | Current Status | Rationale / Future Implementation |
| :--- | :---: | :--- |
| **Customizable Orb Color Palettes** | ❌ Not implemented | Uses original Sony color matrices indexed by hour of the day. A future update could add manual color locking (force blue, amber, emerald, etc.). |
| **Custom Background Image** | ❌ Not implemented | The OpenGL engine draws additive light particles directly over pitch-black (`0x000000`). Custom backgrounds require injecting a textured background quad behind the shaders. |
| **Native TV Screensaver (`DreamService`)** | ⚠️ Partial | Runs as a Live Wallpaper or active app. Appearing under Android TV's native *Settings > Screensaver* list requires registering a `DreamService` intent filter. |
| **High Refresh Rate (90Hz / 120Hz)** | ❌ Locked to 50ms | The render loop uses a hardcoded `50ms` (~20-30 FPS) frame delay, originally chosen in 2011 to conserve battery on single-core Qualcomm chips. |
| **Minor Languages Localizations** | ⚠️ Partial | New settings strings are localized in English and Portuguese (BR/PT). Legacy secondary languages (Russian, Japanese, Arabic) fall back to English. |

---

## 🔓 4. System Restrictions Troubleshooting (Xiaomi HyperOS / MIUI & ASUS ZenUI)

On devices with heavy custom skins (**Xiaomi HyperOS/MIUI** and **ASUS ZenUI**), aggressive background managers block third-party live wallpapers from the lockscreen and boot by default.

Follow these 4 steps to ensure 100% stable performance:

### 1. Disable Wallpaper Carousel (Glance)
- Go to **Settings > Lock Screen > Wallpaper Carousel** (or *Glance*).
- **Disable it completely.**  
  *(The Carousel hijacks the lockscreen to display rotating photos and advertisements, overriding any live wallpaper).*

### 2. Enable Autostart in Background
- Open the native Xiaomi **Security** app (green shield icon).
- Tap **Manage apps** (or **Permissions**) > **Autostart in background**.
- Locate **AmbientTime** and **toggle it ON**.  
  *(Authorizes the wallpaper service to initialize on the exact millisecond the phone turns on).*

### 3. Grant Lock Screen Display Permission
- Long-press the **AmbientTime** app icon > tap **App Info** `(i)`.
- Open **Other permissions** and set **Show on lock screen** to **Allowed**.

### 4. Remove Battery Restrictions
- In the same *App Info* screen, tap **Battery saver** and select **No restrictions**.

---

- **New Clean Package Name:** `com.ambienttime.livewallpaper` (completely detached from legacy Sony Ericsson paths; the app only notes it is based on AmbientTime Wallpaper by Sony Ericsson).
- **Unified Mobile + Android TV (Release 1.0.0 / 25-12-2026):** One single 325 KB APK automatically detects TV vs Mobile at runtime (`UiModeManager` / `android.software.leanback`).
- **10 Languages Built-In:** English, Português (Brasil), Português (Portugal), Español, Français, Deutsch, Italiano, 日本語, 简体中文, and Русский — including all launcher buttons, subtitles, toast messages, and settings!

## 📦 Available Release APKs (`_Versões/`)

| File | Target Platform | Size | Description |
| :--- | :---: | :---: | :--- |
| ⭐ **`AmbientTime (25-12-2026).apk`** | **Mobile + Android TV** | **325 KB** | **Unified edition** (`com.ambienttime.livewallpaper`), auto TV/Mobile UI, Leanback banner, D-Pad focus, **10 languages**. |
| 🛡️ **`AmbientTime v1.2.11 - Estável (03-09-2026_18h20).apk`** | Mobile | 261 KB | Restored classic release for smartphones. |
| 📱 **`AmbientTime v1.2.12 - Modificação Relógio (03-09-2026_18h20).apk`** | Mobile | 265 KB | Advanced mobile release (*Lockscreen-Only* or *Both Screens* clock modes). |
| 📺 **`AmbientTime v1.2.12 - Modificação Relógio Android TV (03-09-2026_18h30).apk`** | Android TV / TV Box | 317 KB | **Dedicated TV Box Release** with 16:9 Leanback Card, neutral buttons, and D-Pad focus. |

---

## 🛠️ 6. Build & Sign Instructions

### Prerequisites
- **Java JDK 17+** on PATH (`java -version`).
- **Python 3.10+** on PATH (`python --version`).
- Tools located in `C:\Projetos\Projetos APKS\Prime TV\tools\`:
  - `apktool.jar` (v2.10+)
  - `uber-apk-signer.jar` (v1.3+)

### Build Mobile Edition
```powershell
python "C:\Projetos\Projetos APKS\AmbientTime\build_ambienttime_mobile.py"
```

### Build Android TV Edition
```powershell
python "C:\Projetos\Projetos APKS\AmbientTime\build_ambienttime_tv.py"
```

### Deploy via ADB to Android TV Box
```powershell
adb connect 192.168.1.227:5555
adb -s 192.168.1.227:5555 install -r "_Versões\AmbientTime v1.2.12 - Modificação Relógio Android TV (03-09-2026_18h30).apk"
```

---

## ⚖️ 7. Legal Notice & Credits

- **Original Concept:** Based on AmbientTime Wallpaper by Sony Ericsson.
- **Reverse Engineering & Modern Port:** Emerson Teles (`Emertels`) & Antigravity (2026).
- **Licensing:** MIT License with Fair Use disclaimer. See [`LICENSE`](LICENSE) for complete details.

---

### 🛠️ Projects & Contributions

- [AI-Chat-Vault](https://github.com/Emertels/AI-Chat-Vault) — Portable backup and recovery of local conversations from 20+ AI tools and assistants.
- [AmbientTime Live Wallpaper](https://github.com/Emertels/AmbientTime) — Lightweight unified Live Wallpaper for Android 14+ and Android TV in 10 languages, based on AmbientTime Wallpaper by Sony Ericsson.
- [Antigravity — Tradução PT-BR](https://github.com/Emertels/Antigravity-Traducao-PTBR) — Complete Brazilian Portuguese localization for Google Antigravity Desktop.
- [ASUS Network Monitor](https://github.com/Emertels/ASUS-Network-Monitor) — Real-time network monitor and thermal diagnostics for ASUS routers on Windows and Android.
- [ICSee Desktop Viewer](https://github.com/Emertels/ICSee-Desktop-Viewer) — Modern portable desktop app for viewing and controlling ICSee and ONVIF cameras on Windows.
- [Nocturne Dock](https://github.com/Emertels/NocturneDock) — Modern, portable, minimalist dock for Windows with multiple independent docks.
- [PSBBN-Translator](https://github.com/Emertels/PSBBN-Translator) — Enterprise translation and localization suite for PSBBN Definitive Project (PlayStation 2) in 40 languages.

### 🌐 Connect with me & Official Communities

<div align="left">

[![GitHub](https://img.shields.io/badge/GitHub-Emertels-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/emertels)
[![Website](https://img.shields.io/badge/Website-Emerson_Teles-0070F3?style=for-the-badge&logo=googlechrome&logoColor=white)](https://emertels.github.io)
[![Discord](https://img.shields.io/badge/Discord-Emertels%20Server-5865F2?style=for-the-badge&logo=discord&logoColor=white)](https://emertels.github.io/discord)
[![X / Twitter](https://img.shields.io/badge/X_Twitter-@emertels-000000?style=for-the-badge&logo=x&logoColor=white)](https://x.com/emertels)
[![YouTube](https://img.shields.io/badge/YouTube-Emerson_Teles-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/@emersonteles2379)
[![Telegram](https://img.shields.io/badge/Telegram-Aplicativos%20Mods-2CA5E0?style=for-the-badge&logo=telegram&logoColor=white)](https://t.me/apksmodsandroid)
[![Ko-fi](https://img.shields.io/badge/Ko--fi-Support%20Project-FF5E5B?style=for-the-badge&logo=kofi&logoColor=white)](https://ko-fi.com/emertels)

</div>
