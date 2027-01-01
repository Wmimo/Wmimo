<div align="center">

[**简体中文**](README.zh-CN.md) · [**English**](README.md) · [**繁體中文**](README.zh-TW.md) · [**繁體中文（香港）**](README.zh-HK.md) · [**日本語**](README.ja.md) · [**한국어**](README.ko.md) · [**Русский**](README.ru.md) · [**Español**](README.es.md) · [**Deutsch**](README.de.md) · [**Français**](README.fr.md) · [**Türkçe**](README.tr.md) · [**Português**](README.pt.md) · [**العربية**](README.ar.md) · [**فارسی**](README.fa.md)

<br />

<img src="assets/images/app_icon_256.png" width="88" height="88" alt="Wmimo Logo" />

# Wmimo

**Cliente proxy GUI multiplataforma Clash / Mihomo de nueva generación**

Desarrollado con Flutter y Mihomo (`v1.19.36`): cero telemetría, interfaz y logotipo con temas dinámicos, encadenamiento multisalto, diagnóstico en tiempo real e integración nativa con el sistema operativo.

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
  <a href="https://github.com/Wmimo/Wmimo/releases"><b>Descargar</b></a> ·
  <a href="#sec-platforms"><b>Plataformas</b></a> ·
  <a href="#sec-features"><b>Características</b></a> ·
  <a href="#sec-quickstart"><b>Inicio rápido</b></a> ·
  <a href="#sec-build"><b>Compilar</b></a> ·
  <a href="#sec-security"><b>Privacidad y licencia</b></a> ·
  <a href="#sec-community"><b>Comunidad</b></a>
</p>

<br />

<img src="docs/preview_themes.png" alt="Muestra de temas claros y oscuros con colores de acento de Wmimo" width="96%" />

<p><sub><em>Temas claro y oscuro OLED · Colores de acento dinámicos y logotipo teñido en vivo · Barra lateral plegable · Gráfico de tráfico en tiempo real</em></sub></p>

</div>

---

<a id="sec-platforms"></a>

## Plataformas compatibles

- **Windows** (`x64`, `arm64`) — Instalador `.exe` / Portable `.zip` · Proxy del sistema, Wintun TUN, modo portátil, bandeja adaptable y atajos globales
- **macOS** (`Universal`) — Instalador `.dmg` / Portable `.zip` · Proxy del sistema y TUN, barra de menú adaptable, sincronización con iCloud Drive y atajos globales
- **Linux** (`x64`, `arm64`) — `.deb`, `.rpm`, `.AppImage`, `PKGBUILD`, `.tar.gz` · TUN mediante `setcap` / servicio, proxy del sistema, interfaz GTK3 y atajos globales
- **Android** (`arm64-v8a`, `armeabi-v7a`, `x86_64`) — `.apk` `standard` y `fdroid` · Proxy por aplicación con cambio en caliente, widgets 1×1 y de estado, mosaico de ajustes rápidos
- **iOS** (`arm64`) — `.ipa` sin firmar (TrollStore / Sideload) · VPN con Network Extension, widgets y sincronización con iCloud Drive ([Guía](dev-docs/APPLE_DEVELOPMENT.md))

> [!TIP]
> Descarga los binarios oficiales desde [GitHub Releases](https://github.com/Wmimo/Wmimo/releases) y verifica las huellas de los APK y las firmas de Wintun en [SECURITY.md](SECURITY.md).

<a id="sec-features"></a>

## Características destacadas

- **Núcleo Mihomo `v1.19.36`** — Compatible con Shadowsocks, VMess, VLESS (Reality), Trojan, Hysteria 1/2, TUIC v5, WireGuard, SSH, Naive y Sudoku v2; el análisis en Isolate en segundo plano procesa `5,000` nodos en `~163 ms`.
- **Temas dinámicos y diseño adaptable** — Modos claro y oscuro OLED, 12 colores de acento predefinidos + controles deslizantes HSL + vista previa en vivo, contraste de texto automático, logotipo teñido en tiempo real y barra lateral de escritorio plegable / autocompacta.
- **Proxy en cadena multisalto** — Orquestación visual de `dialer-proxy` (`Entrada ➔ Tránsito ➔ Salida`) persistida en `chain_proxies.json`, independiente de las actualizaciones de suscripción.
- **Anulaciones, scripts JS y estabilidad de perfiles** — Scripts YAML y JavaScript (`main(config, profileName)`) con creación desde plantillas, autodetección, resaltado de sintaxis, guardado con `Ctrl/Cmd+S`, vista previa en seco con medición de tiempo y encadenamiento global ordenado de múltiples scripts; escrituras atómicas en `profiles.json` con recuperación `.bak`, reordenamiento por arrastre, registros del núcleo en tiempo real con reglas coincidentes y rotación de registros de 5 MB.
- **Diagnóstico y prueba de velocidad** — Canalización concurrente `NetCheck` de 5 pasos con autorreparación, además de `SpeedTest` multiflujo con gráfico de forma de onda en vivo, Ping/Jitter y distintivos de latencia CDN.
- **Sincronización y actualizaciones en flujo** — Copias de seguridad en WebDAV, iCloud Drive y `.zip` local/URL con restauración atómica preparada previamente; actualizador en flujo continuo con progreso en vivo, cancelación y verificación SHA-256.
- **Proxy por aplicación en Android y 14 idiomas** — Lista de permitidos/bloqueados con cambio en caliente de VPN y protección contra lista blanca vacía; **14 idiomas × 1,141 claves** (`en`, `zh-CN`, `zh-TW`, `zh-HK`, `ja`, `ko`, `ru`, `de`, `es`, `fr`, `tr`, `pt`, `ar`, `fa`).

<a id="sec-quickstart"></a>

## Inicio rápido

1. **Instalar** — Descarga el paquete correspondiente a tu sistema operativo desde [GitHub Releases](https://github.com/Wmimo/Wmimo/releases).
2. **Importar** — Abre **Suscripciones** y pega una URL de Clash/Mihomo o importa un archivo YAML local.
3. **Conectar** — Activa el interruptor principal en **Resumen** para empezar a enrutar el tráfico.

<details>
<summary><b>Notas de configuración por plataforma</b></summary>

- **Windows**: El proxy del sistema funciona sin elevación; ejecuta como administrador para el **modo TUN** con Wintun. Crea una carpeta `portable` junto a `wmimo.exe` para almacenamiento autónomo.
- **Android**: Concede el permiso de VPN al conectar por primera vez y excluye Wmimo de la **optimización de batería** para mantener el proceso activo en segundo plano.
- **macOS y Linux**: Activar TUN solicita autorización una sola vez para el servicio del núcleo (`osascript` / `pkexec`).
- **iOS**: `.ipa` sin firmar para TrollStore o sideloading personal; consulta [dev-docs/APPLE_DEVELOPMENT.md](dev-docs/APPLE_DEVELOPMENT.md).

</details>

<a id="sec-build"></a>

## Compilar desde el código fuente

Requiere [Flutter SDK](https://flutter.dev/docs/get-started/install) (`>= 3.35.0`), [Dart SDK](https://dart.dev/get-dart) (`>= 3.12.2`) y la cadena de herramientas nativa del sistema operativo de destino.

```bash
git clone https://github.com/Wmimo/Wmimo.git && cd Wmimo
flutter pub get && dart run slang
dart run tool/download_all_cores.dart
flutter run

# Compilaciones de lanzamiento
flutter build {windows|macos|linux} --release
flutter build apk --flavor standard --release
flutter build apk --flavor fdroid --dart-define=FDROID=true --release
```

<sub>Documentación: [Centro de desarrollo](dev-docs/DEVELOPMENT.md) · [Benchmarks](dev-docs/BENCHMARKS.md) · [Guía de F-Droid](dev-docs/FDROID_SUBMISSION.md)</sub>

<a id="sec-security"></a>

## Privacidad, seguridad y licencia

- **Cero telemetría** — Ejecución estrictamente local sin análisis, informes de fallos ni SDK de publicidad. Consulta [privacy_policy_es.txt](assets/txts/privacy_policy_es.txt).
- **Verificación** — Las huellas SHA-256 oficiales de los APK de Android y los avisos de Wintun están documentados en [SECURITY.md](SECURITY.md).
- **Licencia** — [GPL-3.0-or-later](LICENSE). Los crates independientes del espacio de trabajo de Rust tienen doble licencia bajo [MIT](rust/LICENSE-MIT) o [Apache-2.0](rust/LICENSE-APACHE). Consulta [THIRDPARTY_LICENSES.md](THIRDPARTY_LICENSES.md).

## Star History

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

[Sitio web oficial](https://wmimo.buzz) · [Canal de Telegram](https://t.me/wmimoapp) · [Canal de lanzamientos](https://t.me/WmimoReleases) · [GitHub Issues](https://github.com/Wmimo/Wmimo/issues) · [aisaniya@proton.me](mailto:aisaniya@proton.me)

<br />

<sub>
  Desarrollado con agradecimiento a <a href="https://github.com/GooRingX"><b>GooRingX (vowe)</b></a> · <a href="https://github.com/MetaCubeX/mihomo"><b>Mihomo (MetaCubeX)</b></a> · <a href="https://flutter.dev/"><b>Flutter</b></a>
</sub>

</div>
