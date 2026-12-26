# 🕰️ AmbientTime Live Wallpaper — Edição Unificada para Android & Android TV

<p align="center">
  <img src="AmbientTime_unified/res/drawable-xhdpi-v4/tv_banner.png" alt="AmbientTime Banner" width="600"/>
</p>

<p align="center">
  <b>Live Wallpaper leve e unificado baseado no AmbientTime Wallpaper da Sony Ericsson, modernizado para Android 14+ e Android TV / TV Box com 10 idiomas.</b>
</p>

<p align="center">
  <a href="README.md"><b>🇺🇸 English Version</b></a> |
  <a href="README_PT-BR.md"><b>🇧🇷 Versão em Português</b></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Android-14%2B%20Compatible-brightgreen?style=for-the-badge&logo=android" alt="Android 14+"/>
  <img src="https://img.shields.io/badge/TargetSDK-33%20(UpsideDownCake)-blue?style=for-the-badge" alt="TargetSDK 33"/>
  <img src="https://img.shields.io/badge/Plataforma-Mobile%20%26%20Android%20TV-purple?style=for-the-badge" alt="Plataforma"/>
  <img src="https://img.shields.io/badge/Engenharia-100%25%20Smali%20Dalvik-orange?style=for-the-badge" alt="Bytecode"/>
  <img src="https://img.shields.io/badge/Status-Totalmente%20Funcional-success?style=for-the-badge" alt="Status"/>
</p>

---

## 📜 1. Contexto Histórico e Origem

O **AmbientTime** foi originalmente desenvolvido e lançado pela **Sony Ericsson** em 2011, acompanhando os icônicos aparelhos da linha Xperia (*Xperia Arc, Xperia Play, Xperia Neo, Xperia Ray*), rodando sob o **Android 2.1 Eclair e 2.3 Gingerbread**.

O aplicativo se destacava pelo seu visual marcante e atemporal:
- Um **relógio analógico elegante**, acompanhado de marcadores de data e hora estilizados.
- **Orbs flutuantes** (esferas de luz e feixes de energia) que se deslocam suavemente pelo plano de fundo negro, reagindo à aceleração do dispositivo (giroscópio/acelerômetro) e aos toques físicos do usuário na tela.
- **Variação dinâmica de cores:** ao longo do dia, a paleta de cores das luzes se transforma conforme o horário (tons de azul, ciano, roxo, âmbar e dourado).

### ⚠️ O Abandono e os Problemas em Versões Modernas do Android
Por ter sido desenvolvido há mais de 15 anos para o ecossistema Android arcaico:
1. **Sem Inicializador (Launcher):** O app não possuía ícone de inicialização. Era acoplado diretamente à interface proprietária da Sony. Em celulares modernos, ele ficava oculto e inacessível.
2. **Crash e Incompatibilidade no Boot:** No Android moderno (Android 10 até o 14+), o sistema atrasa a alocação de superfícies gráficas na inicialização. O app da Sony falhava imediatamente e encerrava o processo no primeiro milissegundo de boot.
3. **Bloqueio na Tela de Bloqueio:** O código antigo verificava o estado de bloqueio e **forçava opacidade zero (`alpha = 0.0`)** na tela de bloqueio, tornando o papel de parede invisível.
4. **Relógio Invasivo na Tela Inicial:** O relógio analógico original era fixo e sobrepunha os ícones, pastas e widgets da tela inicial moderna.
5. **Incompatibilidade Total com TV Box:** Em dispositivos Android TV, o app não aparecia no menu principal e os botões não tinham foco visual nem suporte ao controle remoto físico (D-Pad).

---

## ✨ 2. O Que Foi Feito (Engenharia Reversa & Smali Patches)

Através de descompilação de bytecode Dalvik (`Smali`), análise estática reversa e injeção de novas classes e recursos, o projeto foi totalmente modernizado em duas vertentes dedicadas: **Mobile** e **Android TV**.

### 📱 A. Melhorias para Celulares (Android 14+)

#### 1. Criação do Launcher Oficial com Interface Moderna (`MainActivity`)
- Desenvolvido do zero um inicializador próprio para o aplicativo, dispensando a necessidade de vasculhar menus ocultos do sistema.
- Interface escura OLED de alto contraste (`Theme.DeviceDefault.NoActionBar`) com o ícone restaurado e botões estilizados:
  - **`✨ Definir Live Wallpaper`**: Dispara a intent nativa `CHANGE_LIVE_WALLPAPER` vinculada diretamente ao componente `com.sonyericsson.androidapp.wallpaper.ambienttime.view.AmbientTime`. Se o seletor padrão não responder, aciona em fallback o `LIVE_WALLPAPER_CHOOSER`.
  - **`⚙️ Configurações do Relógio`**: Abre a tela de preferências em tempo real.

#### 2. Correção Definitiva da Latência no Boot (Sem Tela Estática)
- **Causa Raiz Identificada:** No arquivo `AmbientRender.smali`, o loop de renderização verificava `surfaceHolder.getSurface().isValid()`. No boot moderno, a GPU/WindowManager leva cerca de 150 a 300ms para fornecer a superfície nativa. O código original interpretava esse intervalo como erro fatal (`mThreadState = 5`), liberava a memória de vídeo e marcava a thread como morta (`mThreadState = 65536 / DEAD`). O Android então exibia a imagem estática de fábrica do aparelho por vários segundos até que um toque forçasse a recriação da thread.
- **Solução Aplicada:** Implementado um **loop ativo de tolerância** (`retry_init_surface`) com até 60 tentativas intercaladas por `safeSleep(50L)` (até 3 segundos de tolerância). Se a superfície demorar para carregar, a thread aguarda sem morrer e desenha o **primeiro quadro OpenGL imediatamente** assim que a janela é liberada pelo sistema.

#### 3. Eliminação da Supressão na Tela de Bloqueio
- **Causa Raiz Identificada:** Em `AmbientTimeEngine.smali`, o método `onResume()` consultava `KeyguardManager.inKeyguardRestrictedInputMode()`. Quando bloqueado, setava `mIsKeyLockScreen = true` e forçava `APP_ATTRIB_FADE_ALPHA = 0.0f` (100% transparente), aguardando uma rotina arcaica de desbloqueio para fazer fade-in.
- **Solução Aplicada:** A variável `mIsKeyLockScreen` foi fixada em `false`, `APP_ATTRIB_FADE_ALPHA` foi travado em `1.0f` (visibilidade total) e as rotinas de verificação foram limpas, garantindo que o papel de parede anime continuamente tanto na tela inicial quanto na de bloqueio.

#### 4. Sistema Inteligente de Exibição do Relógio (Celular)
Adicionada uma tela de configurações (`SettingsActivity` e `SettingsUtil`) que permite selecionar onde o relógio analógico clássico deve aparecer:
- **`[X] Exibir relógio apenas na tela de bloqueio`** *(Ativada por padrão)*:
  - Na tela de bloqueio: o relógio analógico clássico é desenhado com perfeição.
  - Ao desbloquear o aparelho (digital, reconhecimento facial ou PIN): o relógio **desaparece instantaneamente em tempo real**, deixando a tela inicial limpa e destacando apenas as luzes e partículas flutuantes sem cobrir seus ícones!
- **`[ ] Exibir relógio em ambas as telas`**:
  - Exibe o relógio tanto na tela inicial quanto na tela de bloqueio.
- **Ocultar relógio (Sem relógio)**:
  - Desmarcando ambas as opções, o relógio não aparece em nenhuma tela (apenas o show de luzes e física dos orbs).
- **Mecanismo:** A cada quadro gerado no loop OpenGL, `AmbientRender` consulta `SettingsUtil.shouldShowClock(context)`, que verifica em tempo real o estado de `KeyguardManager.isKeyguardLocked()`.
- **Exclusão Mútua:** Ao marcar uma opção na interface, a outra é automaticamente desmarcada.

---

### 📺 B. Edição Dedicada para Android TV / TV Box

Criada uma ramificação de código dedicada especificamente para televisores e TV Boxes (`AmbientTime_tv_unpacked`), resolvendo as deficiências de navegabilidade de controle remoto:

1. **Card Banner Leanback 16:9 Oficial (`tv_banner.png`):**
   - Criado um banner retangular em alta resolução (320x180 px) seguindo as diretrizes oficiais do Google Leanback.
   - Declarada a categoria `<category android:name="android.intent.category.LEANBACK_LAUNCHER" />` no Manifesto. O app **aparece nativamente na fileira principal da Android TV**, sem depender de Sideload Launchers!
2. **Navegação 100% por Controle Remoto (D-Pad):**
   - Implementado um seletor dinâmico de estados (`StateListDrawable`) para os botões.
   - Ao navegar com as setas do controle remoto, o botão em foco **acende com uma moldura ciano neon de 4dp e fundo azul brilhante**, proporcionando contraste nítido mesmo a metros de distância.
   - O primeiro botão ganha foco automático (`requestFocus()`) logo ao abrir o aplicativo.
   - Botão central (`OK` / `DPAD_CENTER`) e botão de retorno (`BACK`) mapeados com resposta instantânea.
3. **Design Neutro e Elegante:**
   - Botões com fundo em cinza escuro translúcido quando em repouso e realce vibrante quando focados, evitando qualquer confusão visual.
4. **Configurações Próprias para TV (Sem Tela de Bloqueio):**
   - Como Android TV e TV Boxes não possuem tela de bloqueio, o menu foi simplificado para uma chave direta e intuitiva:
     - `Live Wallpaper`
     - `[X] Exibir relógio` (*Exiba ou oculte o relógio no Live Wallpaper*).
5. **Metadados Limpos:**
   - O `versionName` interno foi mantido rigorosamente limpo como `1.2.12`.

---

## 🚫 3. O Que Não Foi Feito (Limitações Atuais e Roadmap)

Para manter a fidelidade e integridade do motor original da Sony Ericsson, certas modificações foram deliberadamente postergadas para futuras iterações:

| Recurso | Status Atual | Motivo / Próximos Passos |
| :--- | :---: | :--- |
| **Paleta de Cores Customizável** | ❌ Não implementado | O app continua utilizando as matrizes de cor originais da Sony indexadas pelo horário do dia. Futuramente pode ser adicionado um seletor manual de cores (fixar azul, âmbar, verde, etc.). |
| **Imagem de Fundo Personalizada** | ❌ Não implementado | O motor OpenGL renderiza as luzes sobre um fundo preto absoluto (`0x000000`) com blending aditivo. Permitir fotos de fundo exigiria injetar um quad com textura estática atrás dos shaders. |
| **Serviço de Proteção de Tela (`DreamService`) na TV** | ⚠️ Parcial | Atualmente roda como Live Wallpaper ou app aberto. Para aparecer na lista de protetores de tela nativos do Android TV (*Configurações > Proteção de Tela*), é necessário estender um `DreamService` no manifesto. |
| **Taxa de Quadros Desbloqueada (90Hz / 120Hz)** | ❌ Mantido em 50ms | A thread de renderização utiliza um intervalo estático de `50ms` (~20-30 FPS), projetado em 2011 para economizar bateria em processadores mononúcleo. Pode ser adaptado para sincronização `Choreographer` a 60/120Hz. |
| **Tradução em Idiomas Menos Comuns** | ⚠️ Parcial | As novas opções adicionadas foram traduzidas em Português (Brasil/Portugal) e Inglês. Idiomas secundários legados (como japonês, russo ou árabe) mantêm o fallback em inglês. |

---

## 🔓 4. Guia de Travas de Sistema (Xiaomi HyperOS / MIUI e ASUS ZenUI)

Em aparelhos de marcas que aplicam forte modificação no Android (especialmente **Xiaomi** com MIUI/HyperOS e **ASUS** com ZenUI), existem travas de fábrica que bloqueiam papéis de parede animados de terceiros na tela de bloqueio ou no boot.

Para garantir que o AmbientTime funcione com 100% de estabilidade nesses dispositivos, siga estes passos:

### 1. Desativar o Carrossel de Planos de Fundo (Glance)
- Vá em **Configurações > Tela de Bloqueio > Carrossel de Planos de Fundo**.
- **Desative totalmente essa função.**  
  *(O Carrossel sequestra a tela de bloqueio para exibir fotos e anúncios da fabricante, impedindo a sobreposição de Live Wallpapers).*

### 2. Ativar o "Início Automático em Segundo Plano"
- Abra o aplicativo **Segurança** (escudo verde nativo da Xiaomi).
- Toque em **Gerenciar apps** (ou **Permissões**) > **Início automático em segundo plano**.
- Localize o **AmbientTime** e **ative a chave**.  
  *(Isso autoriza o app a inicializar no milissegundo em que o celular liga, sem sofrer atraso de inicialização).*

### 3. Liberar Permissão de Tela de Bloqueio
- Segure o dedo no ícone do **AmbientTime** > toque em **Informações do app** `(i)`.
- Entre em **Outras permissões** e marque como Permitido: **Exibir na tela de bloqueio**.

### 4. Remover Restrições de Bateria
- Na mesma tela de *Informações do app*, toque em **Economia de bateria** e escolha **Nenhuma restrição**.

---

- **Novo Pacote Limpo:** `com.ambienttime.livewallpaper` (totalmente desvinculado de caminhos antigos da Sony Ericsson; apenas menciona que foi baseado no AmbientTime Wallpaper da Sony Ericsson).
- **Unificado Celular + Android TV (Release 1.0.0 / 25-12-2026):** Um único APK de 325 KB detecta automaticamente se está em uma TV ou celular (`UiModeManager` / `android.software.leanback`).
- **10 Idiomas Integrados:** Inglês, Português (Brasil), Português (Portugal), Espanhol, Francês, Alemão, Italiano, Japonês, Chinês Simplificado e Russo — traduzindo botões, subtítulo, avisos e configurações!

## 📦 Arquivos de Versões Disponíveis (`_Versões/`)

| Arquivo | Plataforma | Tamanho | Descrição |
| :--- | :---: | :---: | :--- |
| ⭐ **`AmbientTime (25-12-2026).apk`** | **Celular + Android TV** | **325 KB** | **Edição unificada** (`com.ambienttime.livewallpaper`), detecção automática TV/Celular, banner Leanback, foco D-Pad e **10 idiomas**. |
| 🛡️ **`AmbientTime v1.2.11 - Estável (03-09-2026_18h20).apk`** | Celular | 261 KB | Versão clássica restaurada, direta e funcional para smartphones. |
| 📱 **`AmbientTime v1.2.12 - Modificação Relógio (03-09-2026_18h20).apk`** | Celular | 265 KB | Versão avançada com seletor de relógio (*Apenas na Tela de Bloqueio* ou *Em Ambas*). |
| 📺 **`AmbientTime v1.2.12 - Modificação Relógio Android TV (03-09-2026_18h30).apk`** | Android TV / TV Box | 317 KB | **Edição Exclusiva TV Box** com Card Leanback 16:9, botões neutros e controle remoto D-Pad. |

---

## 🛠️ 6. Como Compilar e Assinar

### Pré-requisitos
- **Java JDK 17+** no PATH (`java -version`).
- **Python 3.10+** no PATH (`python --version`).
- Ferramentas localizadas em `C:\Projetos\Projetos APKS\Prime TV\tools\`:
  - `apktool.jar` (v2.10+)
  - `uber-apk-signer.jar` (v1.3+)

### Compilar Versão Celular (Mobile)
```powershell
python "C:\Projetos\Projetos APKS\AmbientTime\build_ambienttime_mobile.py"
```

### Compilar Versão Android TV
```powershell
python "C:\Projetos\Projetos APKS\AmbientTime\build_ambienttime_tv.py"
```

### Instalar via ADB na TV Box
```powershell
adb connect 192.168.1.227:5555
adb -s 192.168.1.227:5555 install -r "_Versões\AmbientTime v1.2.12 - Modificação Relógio Android TV (03-09-2026_18h30).apk"
```

---

## ⚖️ 7. Créditos e Informações Legais

- **Conceito Original:** Baseado no AmbientTime Wallpaper da Sony Ericsson.
- **Engenharia Reversa & Modernização:** Emerson Teles (`Emertels`) & Antigravity (2026).
- **Uso:** Preservação histórica de software, restauração de legado e compatibilidade moderna sob fair-use educacional.

---

### 🛠️ Projetos & Contribuições

- [AI-Chat-Vault](https://github.com/Emertels/AI-Chat-Vault) — Backup portátil e recuperação de conversas locais de 20+ ferramentas e assistentes de IA.
- [AmbientTime Live Wallpaper](https://github.com/Emertels/AmbientTime) — Live Wallpaper leve e unificado para Android 14+ e Android TV em 10 idiomas, baseado no AmbientTime Wallpaper da Sony Ericsson.
- [Antigravity — Tradução PT-BR](https://github.com/Emertels/Antigravity-Traducao-PTBR) — Localização completa do Google Antigravity Desktop para Português do Brasil.
- [ASUS Network Monitor](https://github.com/Emertels/ASUS-Network-Monitor) — Monitor de rede e diagnóstico térmico em tempo real para roteadores ASUS no Windows e Android.
- [ICSee Desktop Viewer](https://github.com/Emertels/ICSee-Desktop-Viewer) — Aplicativo desktop moderno e portátil para visualização e controle de câmeras ICSee e ONVIF no Windows.
- [Nocturne Dock](https://github.com/Emertels/NocturneDock) — Dock moderno, portátil e minimalista para Windows com múltiplos docks independentes.
- [PSBBN-Translator](https://github.com/Emertels/PSBBN-Translator) — Suíte corporativa de tradução e localização para o PSBBN Definitive Project (PlayStation 2) em 40 idiomas.

### 🌐 Conecte-se comigo & Comunidades Oficiais

<div align="left">

[![GitHub](https://img.shields.io/badge/GitHub-Emertels-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/emertels)
[![Website](https://img.shields.io/badge/Website-Emerson_Teles-0070F3?style=for-the-badge&logo=googlechrome&logoColor=white)](https://emertels.github.io)
[![Discord](https://img.shields.io/badge/Discord-Emertels%20Server-5865F2?style=for-the-badge&logo=discord&logoColor=white)](https://emertels.github.io/discord)
[![X / Twitter](https://img.shields.io/badge/X_Twitter-@emertels-000000?style=for-the-badge&logo=x&logoColor=white)](https://x.com/emertels)
[![YouTube](https://img.shields.io/badge/YouTube-Emerson_Teles-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/@emersonteles2379)
[![Telegram](https://img.shields.io/badge/Telegram-Aplicativos%20Mods-2CA5E0?style=for-the-badge&logo=telegram&logoColor=white)](https://t.me/apksmodsandroid)
[![Ko-fi](https://img.shields.io/badge/Ko--fi-Apoiar%20Projeto-FF5E5B?style=for-the-badge&logo=kofi&logoColor=white)](https://ko-fi.com/emertels)

</div>
