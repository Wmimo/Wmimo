<div align="center">

[**简体中文**](README.zh-CN.md) · [**English**](README.md) · [**繁體中文**](README.zh-TW.md) · [**繁體中文（香港）**](README.zh-HK.md) · [**日本語**](README.ja.md) · [**한국어**](README.ko.md) · [**Русский**](README.ru.md) · [**Español**](README.es.md) · [**Deutsch**](README.de.md) · [**Français**](README.fr.md) · [**Türkçe**](README.tr.md) · [**Português**](README.pt.md) · [**العربية**](README.ar.md) · [**فارسی**](README.fa.md)

<br />

<img src="assets/images/app_icon_256.png" width="88" height="88" alt="Wmimo Logo" />

# Wmimo

**Plattformübergreifender Clash / Mihomo GUI-Proxy-Client der nächsten Generation**

Entwickelt mit Flutter & Mihomo (`v1.19.36`) — null Telemetrie, dynamische Themes & Logo, Multi-Hop-Verkettung, Echtzeit-Diagnose und native OS-Integration.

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
  <a href="https://github.com/Wmimo/Wmimo/releases"><b>Download</b></a> ·
  <a href="#sec-platforms"><b>Plattformen</b></a> ·
  <a href="#sec-features"><b>Funktionen</b></a> ·
  <a href="#sec-quickstart"><b>Schnellstart</b></a> ·
  <a href="#sec-build"><b>Erstellen</b></a> ·
  <a href="#sec-security"><b>Datenschutz & Lizenz</b></a> ·
  <a href="#sec-community"><b>Community</b></a>
</p>

<br />

<img src="docs/preview_themes.png" alt="Wmimo Helle & Dunkle Akzent-Themes Vorschau" width="96%" />

<p><sub><em>Helle &amp; OLED-dunkle Themes · Dynamische Akzentfarben &amp; live eingefärbtes Logo · Einklappbare Seitenleiste · Echtzeit-Datenverkehrsdiagramm</em></sub></p>

</div>

---

<a id="sec-platforms"></a>

## Unterstützte Plattformen

- **Windows** (`x64`, `arm64`) — `.exe`-Installer / `.zip` Portabel · System-Proxy, Wintun TUN, Portabler Modus, adaptives Tray & Globale Tastenkombinationen
- **macOS** (`Universal`) — `.dmg`-Installer / `.zip` Portabel · System-Proxy & TUN, adaptive Menüleiste, iCloud Drive-Sync & Globale Tastenkombinationen
- **Linux** (`x64`, `arm64`) — `.deb`, `.rpm`, `.AppImage`, `PKGBUILD`, `.tar.gz` · `setcap` / Service-TUN, System-Proxy, GTK3-Shell & Globale Tastenkombinationen
- **Android** (`arm64-v8a`, `armeabi-v7a`, `x86_64`) — `standard` & `fdroid` `.apk` · Per-App-Proxy mit Hot-Swap, 1×1- & Status-Widgets, Schnelleinstellungs-Kachel
- **iOS** (`arm64`) — Unsignierte `.ipa` (TrollStore / Sideload) · Network Extension VPN, Widgets & iCloud Drive-Sync ([Leitfaden](dev-docs/APPLE_DEVELOPMENT.md))

> [!TIP]
> Laden Sie offizielle Binärdateien über [GitHub Releases](https://github.com/Wmimo/Wmimo/releases) herunter und überprüfen Sie APK-Fingerabdrücke & Wintun-Signaturen in [SECURITY.md](SECURITY.md).

<a id="sec-features"></a>

## Funktions-Highlights

- **Mihomo `v1.19.36`-Core** — Unterstützt Shadowsocks, VMess, VLESS (Reality), Trojan, Hysteria 1/2, TUIC v5, WireGuard, SSH, Naive und Sudoku v2; Hintergrund-Isolate-Parsing verarbeitet `5.000` Knoten in `~163 ms`.
- **Dynamische Themes & adaptives Layout** — Helle & OLED-dunkle Modi, 12 vordefinierte Akzentfarben + HSL-Schieberegler + Live-Vorschau, automatischer Textkontrast, live eingefärbtes In-App-Logo und einklappbare / automatisch kompakte Desktop-Seitenleiste.
- **Multi-Hop-Ketten-Proxy** — Visuelle `dialer-proxy`-Orchestrierung (`Einstieg ➔ Transit ➔ Ausstieg`), gespeichert in `chain_proxies.json`, unabhängig von Abonnement-Aktualisierungen.
- **Overrides, JS-Skripte & Profil-Stabilität** — YAML- & JavaScript-Skripte (`main(config, profileName)`) mit Vorlagenerstellung, automatischer Erkennung, Syntaxhervorhebung, Speichern per `Ctrl/Cmd+S`, Testlauf-Vorschau mit Zeitmessung und geordneter globaler Multi-Skript-Verkettung; atomare `profiles.json`-Schreibvorgänge mit `.bak`-Wiederherstellung, Drag-and-Drop-Sortierung, regelbasierte Echtzeit-Core-Logs und 5-MB-Log-Rotation.
- **Diagnose & Geschwindigkeitstest** — Nebenläufige 5-stufige `NetCheck`-Pipeline mit automatischer Reparatur sowie Multi-Stream-`SpeedTest` mit Live-Wellenformdiagramm, Ping/Jitter und CDN-Latenz-Badges.
- **Synchronisierung & Streaming-Updates** — WebDAV, iCloud Drive und lokale/URL-`.zip`-Backups mit vorgestufter atomarer Wiederherstellung; Streaming-Updater mit Live-Fortschritt, Abbruch und SHA-256-Verifizierung.
- **Android Per-App-Proxy & 14 Sprachen** — Positiv-/Negativliste mit Live-VPN-Hot-Swap und Schutz vor leerer Whitelist; **14 Sprachen × 1.141 Schlüssel** (`en`, `zh-CN`, `zh-TW`, `zh-HK`, `ja`, `ko`, `ru`, `de`, `es`, `fr`, `tr`, `pt`, `ar`, `fa`).

<a id="sec-quickstart"></a>

## Schnellstart

1. **Installieren** — Laden Sie das passende Paket für Ihr Betriebssystem von [GitHub Releases](https://github.com/Wmimo/Wmimo/releases) herunter.
2. **Importieren** — Öffnen Sie **Abonnements** und fügen Sie eine Clash/Mihomo-URL ein oder importieren Sie eine lokale YAML-Datei.
3. **Verbinden** — Aktivieren Sie den Hauptschalter unter **Übersicht**, um das Routing zu starten.

<details>
<summary><b>Hinweise zur Plattform-Einrichtung</b></summary>

- **Windows**: System-Proxy funktioniert ohne erhöhte Rechte; für den Wintun **TUN-Modus** als Administrator ausführen. Erstellen Sie einen Ordner `portable` neben `wmimo.exe` für eine eigenständige Datenspeicherung.
- **Android**: Erlauben Sie die VPN-Berechtigung beim ersten Verbinden und schließen Sie Wmimo von der **Akku-Optimierung** aus, um einen zuverlässigen Hintergrundbetrieb zu gewährleisten.
- **macOS & Linux**: Das Aktivieren von TUN fordert einmalig die Autorisierung für den Core-Dienst an (`osascript` / `pkexec`).
- **iOS**: Unsignierte `.ipa` für TrollStore oder persönliches Sideloading; siehe [dev-docs/APPLE_DEVELOPMENT.md](dev-docs/APPLE_DEVELOPMENT.md).

</details>

<a id="sec-build"></a>

## Aus dem Quellcode erstellen

Erfordert [Flutter SDK](https://flutter.dev/docs/get-started/install) (`>= 3.35.0`), [Dart SDK](https://dart.dev/get-dart) (`>= 3.12.2`) und die native Toolchain für Ihr Zielbetriebssystem.

```bash
git clone https://github.com/Wmimo/Wmimo.git && cd Wmimo
flutter pub get && dart run slang
dart run tool/download_all_cores.dart
flutter run

# Release-Builds
flutter build {windows|macos|linux} --release
flutter build apk --flavor standard --release
flutter build apk --flavor fdroid --dart-define=FDROID=true --release
```

<sub>Dokumentation: [Entwicklungs-Hub](dev-docs/DEVELOPMENT.md) · [Benchmarks](dev-docs/BENCHMARKS.md) · [F-Droid-Leitfaden](dev-docs/FDROID_SUBMISSION.md)</sub>

<a id="sec-security"></a>

## Datenschutz, Sicherheit & Lizenz

- **Null Telemetrie** — Strikt lokale Ausführung ohne Analyse-, Absturzberichts- oder Werbe-SDKs. Siehe [privacy_policy_de.txt](assets/txts/privacy_policy_de.txt).
- **Verifizierung** — Offizielle Android-APK SHA-256-Fingerabdrücke und Wintun-Hinweise sind in [SECURITY.md](SECURITY.md) dokumentiert.
- **Lizenz** — [GPL-3.0-or-later](LICENSE). Eigenständige Rust-Workspace-Crates stehen doppelt lizenziert unter [MIT](rust/LICENSE-MIT) ODER [Apache-2.0](rust/LICENSE-APACHE). Siehe [THIRDPARTY_LICENSES.md](THIRDPARTY_LICENSES.md).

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

[Offizielle Website](https://wmimo.buzz) · [Telegram-Kanal](https://t.me/wmimoapp) · [Release-Kanal](https://t.me/WmimoReleases) · [GitHub Issues](https://github.com/Wmimo/Wmimo/issues) · [aisaniya@proton.me](mailto:aisaniya@proton.me)

<br />

<sub>
  Erstellt mit Dank an <a href="https://github.com/GooRingX"><b>GooRingX (vowe)</b></a> · <a href="https://github.com/MetaCubeX/mihomo"><b>Mihomo (MetaCubeX)</b></a> · <a href="https://flutter.dev/"><b>Flutter</b></a>
</sub>

</div>
