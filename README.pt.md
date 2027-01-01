<div align="center">

[**简体中文**](README.zh-CN.md) · [**English**](README.md) · [**繁體中文**](README.zh-TW.md) · [**繁體中文（香港）**](README.zh-HK.md) · [**日本語**](README.ja.md) · [**한국어**](README.ko.md) · [**Русский**](README.ru.md) · [**Español**](README.es.md) · [**Deutsch**](README.de.md) · [**Français**](README.fr.md) · [**Türkçe**](README.tr.md) · [**Português**](README.pt.md) · [**العربية**](README.ar.md) · [**فارسی**](README.fa.md)

<br />

<img src="assets/images/app_icon_256.png" width="88" height="88" alt="Logotipo do Wmimo" />

# Wmimo

**Cliente Proxy GUI Clash / Mihomo Multiplataforma de Nova Geração**

Desenvolvido com Flutter & Mihomo (`v1.19.36`) — zero telemetria, interface e logotipo com temas dinâmicos, encadeamento multi-hop, diagnóstico em tempo real e integração nativa com o sistema operacional.

<p>
  <a href="https://github.com/Wmimo/Wmimo/stargazers"><img src="https://img.shields.io/github/stars/Wmimo/Wmimo?color=F59E0B&label=Stars&logo=github&style=flat-square" alt="Stars" /></a>
  <a href="https://github.com/Wmimo/Wmimo/releases"><img src="https://img.shields.io/github/v/release/Wmimo/Wmimo?color=00BCDF&label=Release&logo=github&style=flat-square" alt="Release" /></a>
  <a href="https://github.com/Wmimo/Wmimo/actions/workflows/release.yml"><img src="https://img.shields.io/github/actions/workflow/status/Wmimo/Wmimo/release.yml?style=flat-square&logo=githubactions&label=Build&color=2ea44f" alt="CI Build" /></a>
  <a href="https://github.com/Wmimo/Wmimo/releases"><img src="https://img.shields.io/github/downloads/Wmimo/Wmimo/total?color=7952d2&style=flat-square&label=Downloads" alt="Downloads" /></a>
  <a href="https://github.com/MetaCubeX/mihomo"><img src="https://img.shields.io/badge/Mihomo-v1.19.36-FF6B6B?style=flat-square" alt="Mihomo" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-GPL--3.0-green?style=flat-square" alt="License" /></a>
  <a href="https://t.me/wmimoapp"><img src="https://img.shields.io/badge/Telegram-%40wmimoapp-2CA5E0?style=flat-square&logo=telegram&logoColor=white" alt="Telegram" /></a>
  <a href="https://t.me/WmimoReleases"><img src="https://img.shields.io/badge/Releases-%40WmimoReleases-2CA5E0?style=flat-square&logo=telegram&logoColor=white" alt="Telegram Releases" /></a>
</p>

<p>
  <a href="https://github.com/Wmimo/Wmimo/releases"><b>Baixar</b></a> ·
  <a href="#sec-platforms"><b>Plataformas</b></a> ·
  <a href="#sec-features"><b>Recursos</b></a> ·
  <a href="#sec-quickstart"><b>Início Rápido</b></a> ·
  <a href="#sec-build"><b>Compilar</b></a> ·
  <a href="#sec-security"><b>Privacidade e Licença</b></a> ·
  <a href="#sec-community"><b>Comunidade</b></a>
</p>

<br />

<img src="docs/preview_themes.png" alt="Vitrine de temas claros e escuros com cores de destaque do Wmimo" width="96%" />

<p><sub><em>Temas Claro e Escuro OLED · Cores de destaque dinâmicas e logotipo colorido em tempo real · Barra lateral recolhível · Gráfico de tráfego em tempo real</em></sub></p>

</div>

---

<a id="sec-platforms"></a>

## Plataformas Suportadas

- **Windows** (`x64`, `arm64`) — Instalador `.exe` / Portátil `.zip` · Proxy do Sistema, Wintun TUN, Modo Portátil, Bandeja adaptativa e Atalhos Globais
- **macOS** (`Universal`) — Instalador `.dmg` / Portátil `.zip` · Proxy do Sistema e TUN, Barra de Menus adaptativa, sincronização com iCloud Drive e Atalhos Globais
- **Linux** (`x64`, `arm64`) — `.deb`, `.rpm`, `.AppImage`, `PKGBUILD`, `.tar.gz` · `setcap` / serviço TUN, Proxy do Sistema, interface GTK3 e Atalhos Globais
- **Android** (`arm64-v8a`, `armeabi-v7a`, `x86_64`) — `.apk` `standard` e `fdroid` · Proxy por aplicativo com troca a quente, Widgets 1×1 e de Status, Bloco de Configurações Rápidas
- **iOS** (`arm64`) — `.ipa` não assinado (TrollStore / Sideload) · VPN Network Extension, Widgets e sincronização com iCloud Drive ([Guia](dev-docs/APPLE_DEVELOPMENT.md))

> [!TIP]
> Baixe os binários oficiais em [GitHub Releases](https://github.com/Wmimo/Wmimo/releases) e verifique as impressões digitais dos APKs e assinaturas Wintun em [SECURITY.md](SECURITY.md).

<a id="sec-features"></a>

## Principais Recursos

- **Núcleo Mihomo `v1.19.36`** — Suporta Shadowsocks, VMess, VLESS (Reality), Trojan, Hysteria 1/2, TUIC v5, WireGuard, SSH, Naive e Sudoku v2; o processamento em Isolate em segundo plano analisa `5.000` nós em `~163 ms`.
- **Temas Dinâmicos e Layout Adaptativo** — Modos Claro e Escuro OLED, 12 cores de destaque predefinidas + controles deslizantes HSL + pré-visualização ao vivo, contraste automático de texto, logotipo colorido em tempo real no aplicativo e barra lateral recolhível / autocompacta no desktop.
- **Proxy em Cadeia Multi-Hop** — Orquestração visual de `dialer-proxy` (`Entrada ➔ Trânsito ➔ Saída`) persistida em `chain_proxies.json`, independente das atualizações de assinatura.
- **Sobrescritas, Scripts JS e Estabilidade de Perfis** — Scripts YAML e JavaScript (`main(config, profileName)`) com criação a partir de modelos, detecção automática, destaque de sintaxe, salvamento com `Ctrl/Cmd+S`, pré-visualização em simulação (dry-run) com medição de tempo e encadeamento global ordenado de múltiplos scripts; gravação atômica de `profiles.json` com recuperação por `.bak`, reordenação por arrastar e soltar, logs do núcleo com correspondência de regras em tempo real e rotação de logs em 5 MB.
- **Diagnóstico e Teste de Velocidade** — Pipeline concorrente `NetCheck` de 5 etapas com reparo automático, além de `SpeedTest` multifluxo com gráfico de forma de onda ao vivo, Ping/Jitter e indicadores de latência de CDN.
- **Sincronização e Atualizações por Streaming** — Backups via WebDAV, iCloud Drive e arquivos `.zip` locais/URL com restauração atômica pré-preparada; atualizador por streaming com progresso em tempo real, cancelamento e verificação SHA-256.
- **Proxy por Aplicativo no Android e 14 Idiomas** — Lista de permissão/bloqueio com troca a quente da VPN e proteção contra lista de permissão vazia; **14 idiomas × 1.141 chaves** (`en`, `zh-CN`, `zh-TW`, `zh-HK`, `ja`, `ko`, `ru`, `de`, `es`, `fr`, `tr`, `pt`, `ar`, `fa`).

<a id="sec-quickstart"></a>

## Início Rápido

1. **Instalar** — Baixe o pacote correspondente ao seu sistema operacional em [GitHub Releases](https://github.com/Wmimo/Wmimo/releases).
2. **Importar** — Abra **Assinaturas** e cole uma URL Clash/Mihomo ou importe um arquivo YAML local.
3. **Conectar** — Ative o botão principal em **Visão Geral** para iniciar o roteamento.

<details>
<summary><b>Notas de Configuração por Plataforma</b></summary>

- **Windows**: O Proxy do Sistema funciona sem elevação de privilégios; execute como administrador para usar o **Modo TUN** com Wintun. Crie uma pasta `portable` ao lado de `wmimo.exe` para armazenamento autocontido.
- **Android**: Conceda permissão de VPN na primeira conexão e exclua o Wmimo da **Otimização de Bateria** para manter a execução confiável em segundo plano.
- **macOS e Linux**: Ativar o TUN solicita uma única vez a autorização do serviço do núcleo (`osascript` / `pkexec`).
- **iOS**: `.ipa` não assinado para TrollStore ou sideload pessoal; consulte [dev-docs/APPLE_DEVELOPMENT.md](dev-docs/APPLE_DEVELOPMENT.md).

</details>

<a id="sec-build"></a>

## Compilar a partir do Código-Fonte

Requer [Flutter SDK](https://flutter.dev/docs/get-started/install) (`>= 3.35.0`), [Dart SDK](https://dart.dev/get-dart) (`>= 3.12.2`) e o conjunto de ferramentas nativo do seu sistema operacional de destino.

```bash
git clone https://github.com/Wmimo/Wmimo.git && cd Wmimo
flutter pub get && dart run slang
dart run tool/download_all_cores.dart
flutter run

# Compilações de release
flutter build {windows|macos|linux} --release
flutter build apk --flavor standard --release
flutter build apk --flavor fdroid --dart-define=FDROID=true --release
```

<sub>Documentos: [Central de Desenvolvimento](dev-docs/DEVELOPMENT.md) · [Benchmarks](dev-docs/BENCHMARKS.md) · [Guia F-Droid](dev-docs/FDROID_SUBMISSION.md)</sub>

<a id="sec-security"></a>

## Privacidade, Segurança e Licença

- **Zero Telemetria** — Execução estritamente local, sem análises, relatórios de falhas ou SDKs de anúncios. Consulte [privacy_policy_en.txt](assets/txts/privacy_policy_en.txt).
- **Verificação** — As impressões digitais SHA-256 oficiais dos APKs Android e os avisos do Wintun estão documentados em [SECURITY.md](SECURITY.md).
- **Licença** — [GPL-3.0-or-later](LICENSE). Os crates independentes do workspace Rust têm licença dupla sob [MIT](rust/LICENSE-MIT) OU [Apache-2.0](rust/LICENSE-APACHE). Consulte [THIRDPARTY_LICENSES.md](THIRDPARTY_LICENSES.md).

## Histórico de Estrelas

<div align="center">
  <a href="https://www.star-history.com/?repos=Wmimo%2FWmimo&type=date&legend=top-left">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/image?repos=wmimo/wmimo&type=date&theme=dark&legend=top-left" />
      <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/image?repos=wmimo/wmimo&type=date&legend=top-left" />
      <img alt="Star History Chart" src="https://api.star-history.com/image?repos=wmimo/wmimo&type=date&legend=top-left" width="720" />
    </picture>
  </a>
</div>

---

<a id="sec-community"></a>

<div align="center">

[Site Oficial](https://wmimo.buzz) · [Canal do Telegram](https://t.me/wmimoapp) · [Canal de lançamentos](https://t.me/WmimoReleases) · [GitHub Issues](https://github.com/Wmimo/Wmimo/issues) · [aisaniya@proton.me](mailto:aisaniya@proton.me)

<br />

<sub>
  Desenvolvido com agradecimento a <a href="https://github.com/GooRingX"><b>GooRingX (vowe)</b></a> · <a href="https://github.com/MetaCubeX/mihomo"><b>Mihomo (MetaCubeX)</b></a> · <a href="https://flutter.dev/"><b>Flutter</b></a>
</sub>

</div>
