# 🤖 AGENTS.md — Arquitetura Técnica e Manual de Manutenção para Agentes Autônomos de IA (PT-BR)

> **Público-Alvo:** Este documento destina-se a Agentes Autônomos de IA (Google Antigravity, Claude Code, Cursor, Copilot) e engenheiros reversos que venham a manter, evoluir ou modificar o repositório do **Sony Ericsson AmbientTime Live Wallpaper**.

<p align="center">
  <a href="AGENTS.md"><b>🇺🇸 English Version</b></a> |
  <a href="AGENTS_PT-BR.md"><b>🇧🇷 Versão em Português</b></a>
</p>

---

## 🎯 1. Identidade e Escopo do Projeto

- **Nome da Aplicação:** `AmbientTime` (Baseado no AmbientTime Wallpaper da Sony Ericsson)
- **Pacote Oficial:** `com.ambienttime.livewallpaper` (caminhos legados da Sony Ericsson totalmente removidos)
- **Release Atual:** `1.0.0` (`versionCode: 10000`, arquivo APK: `AmbientTime (25-12-2026).apk`)
- **Idiomas Suportados (10):** `en`, `pt-BR`, `pt-PT`, `es`, `fr`, `de`, `it`, `ja`, `zh-CN`, `ru`
- **Natureza do Código-Fonte:** Bytecode Dalvik descompilado (**Smali v2.x**) gerenciado via `Apktool`, montado via `aapt2/Apktool` e assinado com `uber-apk-signer`.
- **Plataformas Suportadas:** Android 5.0 (API 21) até Android 14+ (API 34), em **um único APK unificado** que detecta automaticamente **Celular (Mobile)** ou **Android TV / TV Box (Leanback)** em tempo de execução via `SettingsUtil.isTV(Context)`.

---

## 🏗️ 2. Topologia do Repositório

```text
C:\Projetos\Projetos APKS\AmbientTime\
├── AmbientTime_unpacked/       # Código descompilado da versão Celular (Mobile)
│   ├── AndroidManifest.xml    # Manifesto Mobile (TargetSDK 33, DirectBoot aware)
│   ├── apktool.yml            # Configuração de montagem, versionCode 10213, versionName 1.2.12
│   ├── res/                   # Drawables, layouts, xmls, valores (pt-BR, pt-PT, default)
│   ├── smali/                 # Arquivos de bytecode Dalvik Smali
│   └── build_ambienttime.py   # Script de compilação da versão Mobile
│
├── AmbientTime_tv_unpacked/    # Código descompilado da versão Android TV / TV Box
│   ├── AndroidManifest.xml    # Manifesto TV (LEANBACK_LAUNCHER, tv_banner, touchscreen=false)
│   ├── apktool.yml            # Configuração de montagem, versionCode 10213, versionName 1.2.12
│   ├── res/                   # Banners Leanback 16:9, strings específicas de TV
│   ├── smali/                 # Smali com foco D-Pad para controle remoto e menu simplificado
│   └── build_ambienttime.py   # Cópia local do script de build de TV
│
├── _Versões/                  # Diretório de distribuição de APKs compilados e assinados
│   ├── AmbientTime v1.2.11 - Estável (03-09-2026_18h20).apk
│   ├── AmbientTime v1.2.12 - Modificação Relógio (03-09-2026_18h20).apk
│   ├── AmbientTime v1.2.12 - Modificação Relógio Android TV (03-09-2026_18h30).apk
│   └── _backup/               # Backups de compilações intermediárias
│
├── build_ambienttime_mobile.py# Script mestre de compilação Mobile na raiz
├── build_ambienttime_tv.py    # Script mestre de compilação Android TV na raiz
├── .gitignore                 # Filtro de arquivos temporários e caches
├── LICENSE                    # Licença MIT com cláusula de Fair Use
├── README.md                  # Documentação em Inglês
├── README_PT-BR.md            # Documentação em Português
├── AGENTS.md                  # Manual técnico para agentes em Inglês
└── AGENTS_PT-BR.md            # Este arquivo
```

---

## 🧠 3. Anatomia Detalhada do Bytecode Smali

### 1. `AmbientTime.smali` (`Lcom/.../view/AmbientTime;`)
- **Herança:** `android.service.wallpaper.WallpaperService`
- **Função:** Ponto de entrada do serviço no Android.
- **Pontos Críticos:**
  - `onCreateEngine()`: Deve invocar obrigatoriamente `initializeColorSet()` e `setDefaultAttributes()` antes de instanciar o `AmbientTimeEngine`. O Android moderno exige que os atributos padrão estejam carregados antes do primeiro callback de superfície.

### 2. `AmbientTime$AmbientTimeEngine.smali` (`Lcom/.../view/AmbientTime$AmbientTimeEngine;`)
- **Herança:** `android.service.wallpaper.WallpaperService$Engine`
- **Função:** Ciclo de vida da janela do wallpaper, visibilidade e eventos de toque.
- **Modificações Aplicadas:**
  - `onResume()`: Consulta `SettingsUtil.shouldShowClock(Context)` para atribuir `mIsShowTime`.
  - **Correção da Tela de Bloqueio:** `mIsKeyLockScreen` travado em `0` (`false`) e `APP_ATTRIB_FADE_ALPHA` travado em `1.0` (opacidade total). Nunca reintroduzir consultas a `KeyguardManager.inKeyguardRestrictedInputMode()` aqui.
  - `checkUnlock()`: Simplificado para não interferir no rendering contínuo.

### 3. `AmbientTime$AmbientTimeEngine$AmbientRender.smali` (`Lcom/.../view/AmbientTime$AmbientTimeEngine$AmbientRender;`)
- **Herança:** `java.lang.Thread`
- **Função:** Thread do loop de renderização contínua OpenGL ES 1.0/1.1.
- **Modificações Aplicadas:**
  - `run()`:
    - **Loop de Tolerância no Boot (`retry_init_surface`):**
      Verifica `surfaceHolder.getSurface().isValid()`. Em caso de falso, dorme 50ms via `SettingsUtil.safeSleep(50L)` e repete até 60 vezes (tolerância de até 3 segundos) antes de falhar, evitando a queda da thread no boot do Android 14.
    - **Filtro de Relógio em Tempo Real:**
      Antes de renderizar a camada do relógio (`timeRender.render(...)`), invoca `SettingsUtil.shouldShowClock(Context)`. Se retornar falso, pula a camada de texto/ponteiros e desenha apenas os orbs e luzes de fundo.

### 4. `SettingsUtil.smali` (`Lcom/.../setting/SettingsUtil;`)
- **Campos Estáticos:**
  - `sShowClock:Z` (Modo unificado / TV)
  - `sShowClockBoth:Z` (Exibir em ambas as telas)
  - `sShowClockLockscreen:Z` (Exibir apenas na tela de bloqueio)
- **Métodos Chave:**
  - `shouldShowClock(Context)`:
    - Retorna `true` se `sShowClockBoth == true`.
    - Se `sShowClockLockscreen == true`: obtém o `KeyguardManager` e retorna `keyguardManager.isKeyguardLocked()`.
    - Na versão de TV: retorna diretamente `sShowClock`.
  - `safeSleep(long)`: Isola a chamada a `Thread.sleep()` com try/catch interno sem gerar exceções Dalvik.

### 5. `MainActivity.smali` (`Lcom/.../MainActivity;`)
- **Herança:** `android.app.Activity`
- **Função:** Launcher principal.
- **Otimização para TV (D-Pad):**
  - Implementa `makeButtonSelector(normalColor, normalStroke)` retornando um `StateListDrawable`.
  - Estado Focado (`state_focused`): Fundo azul `0xFF0077EE` com **borda neon ciano de 4dp (`0xFF00FFFF`)**.
  - O primeiro botão ganha foco automático (`requestFocus()`).
  - Botões neutros em repouso (`0x33FFFFFF`, cinza escuro translúcido).

### 6. `SettingsActivity.smali` (`Lcom/.../setting/SettingsActivity;`)
- **Herança:** `android.preference.PreferenceActivity`
- **Suporte a Direct Boot:** `preferenceManager.setStorageDeviceProtected()`.
- **Mobile:** Exclusão mútua entre `show_clock_lockscreen` e `show_clock_both`.
- **TV:** CheckBoxPreference único (`show_clock`) e chamada a `getListView().requestFocus()`.

---

## ⚠️ 4. Regras Rígidas de Smali para Agentes de IA

1. **Rótulos (Labels) no `dexlib2` têm escopo estrito por método:**
   - Nunca declare saltos para labels inexistentes. Um pulo para `:cond_init_failed` quando a label é `:init_failed` trava a compilação com:
     `java.lang.IllegalStateException: Cannot get the location of a label that hasn't been placed yet.`
2. **Restrição de Registradores de 4 bits:**
   - Instruções de branch (`if-ge`, `if-nez`, `if-eqz`) só aceitam registradores entre `v0` e `v15`. Em métodos com `.locals 26`, nunca passe `v21` diretamente para `if-ge`. Mova antes para um registrador baixo (`move v1, v21`).
3. **Equilíbrio de Monitores Sincronizados:**
   - Qualquer saída ou branch para fora de blocos sincronizados DEVE executar `monitor-exit vReg` para evitar deadlocks e exceções de `IllegalMonitorStateException`.
4. **Preservação de IDs de Recursos (`public.xml`):**
   - Ao adicionar novos drawables (`tv_banner`) ou strings, registre os IDs explicitamente em `res/values/public.xml` para não deslocar as referências compiladas existentes.

---

## 🛠️ 5. Pipeline de Compilação e Deploy

### Compilar Mobile
```powershell
& "C:\Users\Emerson Teles\.local\bin\python.exe" "C:\Projetos\Projetos APKS\AmbientTime\build_ambienttime_mobile.py"
```

### Compilar Android TV
```powershell
& "C:\Users\Emerson Teles\.local\bin\python.exe" "C:\Projetos\Projetos APKS\AmbientTime\build_ambienttime_tv.py"
```

### Instalação Direta via ADB na TV Box
```powershell
adb connect 192.168.1.227:5555
adb -s 192.168.1.227:5555 install -r "C:\Projetos\Projetos APKS\AmbientTime\_Versões\AmbientTime v1.2.12 - Modificação Relógio Android TV (03-09-2026_18h30).apk"
```
