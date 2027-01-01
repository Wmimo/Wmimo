<div align="center">

[**简体中文**](README.zh-CN.md) · [**English**](README.md) · [**繁體中文**](README.zh-TW.md) · [**繁體中文（香港）**](README.zh-HK.md) · [**日本語**](README.ja.md) · [**한국어**](README.ko.md) · [**Русский**](README.ru.md) · [**Español**](README.es.md) · [**Deutsch**](README.de.md) · [**Français**](README.fr.md) · [**Türkçe**](README.tr.md) · [**Português**](README.pt.md) · [**العربية**](README.ar.md) · [**فارسی**](README.fa.md)

<br />

<img src="assets/images/app_icon_256.png" width="88" height="88" alt="Wmimo Logo" />

# Wmimo

**Next-Generation Cross-Platform Clash / Mihomo GUI Proxy Client**

Built with Flutter & Mihomo (`v1.19.36`) — zero telemetry, dynamic themed UI & logo, multi-hop chaining, real-time diagnostics, and native OS integration.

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
  <a href="#sec-platforms"><b>Platforms</b></a> ·
  <a href="#sec-features"><b>Features</b></a> ·
  <a href="#sec-quickstart"><b>Quick Start</b></a> ·
  <a href="#sec-build"><b>Build</b></a> ·
  <a href="#sec-security"><b>Privacy & License</b></a> ·
  <a href="#sec-community"><b>Community</b></a>
</p>

<br />

<img src="docs/preview_themes.png" alt="Wmimo Light & Dark Accent Themes Showcase" width="96%" />

<p><sub><em>Light &amp; OLED Dark themes · Dynamic accent colors &amp; live-tinted logo · Collapsible sidebar · Real-time traffic graph</em></sub></p>

</div>

---

<a id="sec-platforms"></a>

## Supported Platforms

- **Windows** (`x64`, `arm64`) — `.exe` Installer / `.zip` Portable · System Proxy, Wintun TUN, Portable Mode, adaptive Tray & Global Hotkeys
- **macOS** (`Universal`) — `.dmg` Installer / `.zip` Portable · System Proxy & TUN, adaptive Menu Bar, iCloud Drive sync & Global Hotkeys
- **Linux** (`x64`, `arm64`) — `.deb`, `.rpm`, `.AppImage`, `PKGBUILD`, `.tar.gz` · `setcap` / service TUN, System Proxy, GTK3 shell & Global Hotkeys
- **Android** (`arm64-v8a`, `armeabi-v7a`, `x86_64`) — `standard` & `fdroid` `.apk` · Hot-swap Per-App Proxy, 1×1 & Status Widgets, Quick Settings Tile
- **iOS** (`arm64`) — Unsigned `.ipa` (TrollStore / Sideload) · Network Extension VPN, Widgets & iCloud Drive sync ([Guide](dev-docs/APPLE_DEVELOPMENT.md))

> [!TIP]
> Download official binaries from [GitHub Releases](https://github.com/Wmimo/Wmimo/releases) and verify APK fingerprints & Wintun signatures in [SECURITY.md](SECURITY.md).

<a id="sec-features"></a>

## Feature Highlights

- **Mihomo `v1.19.36` Core** — Supports Shadowsocks, VMess, VLESS (Reality), Trojan, Hysteria 1/2, TUIC v5, WireGuard, SSH, Naive, and Sudoku v2; background Isolate parsing handles `5,000` nodes in `~163 ms`.
- **Dynamic Themes & Adaptive Layout** — Light & OLED Dark modes, 12 preset accent colors + HSL sliders + live preview, automatic text contrast, live-tinted in-app logo, and collapsible / auto-compact desktop sidebar.
- **Multi-Hop Chain Proxy** — Visual `dialer-proxy` orchestration (`Entry ➔ Transit ➔ Exit`) persisted in `chain_proxies.json`, independent of subscription updates.
- **Overrides, JS Scripts & Profile Stability** — YAML & JavaScript scripts (`main(config, profileName)`) with template creation, auto-detect, syntax highlighting, `Ctrl/Cmd+S` save, dry-run preview with timing, and ordered global multi-script chaining; atomic `profiles.json` writes with `.bak` recovery, drag-to-reorder, real-time rule-matched Core Logs, and 5 MB log rotation.
- **Diagnostics & Speed Test** — Concurrent 5-step `NetCheck` pipeline with auto-repair, plus multi-stream `SpeedTest` with live waveform chart, Ping/Jitter, and CDN latency badges.
- **Sync & Streaming Updates** — WebDAV, iCloud Drive, and local/URL `.zip` backups with pre-staged atomic restore; streaming updater with live progress, cancel, and SHA-256 verification.
- **Android Per-App Proxy & 14 Languages** — Allowlist/blocklist with live VPN hot-swap and empty-whitelist guard; **14 languages × 1,141 keys** (`en`, `zh-CN`, `zh-TW`, `zh-HK`, `ja`, `ko`, `ru`, `de`, `es`, `fr`, `tr`, `pt`, `ar`, `fa`).

<a id="sec-quickstart"></a>

## Quick Start

1. **Install** — Grab the package matching your OS from [GitHub Releases](https://github.com/Wmimo/Wmimo/releases).
2. **Import** — Open **Subscriptions** and paste a Clash/Mihomo URL or import a local YAML file.
3. **Connect** — Toggle the master switch on **Overview** to start routing.

<details>
<summary><b>Platform Setup Notes</b></summary>

- **Windows**: System Proxy works without elevation; run as administrator for Wintun **TUN Mode**. Create a `portable` folder beside `wmimo.exe` for self-contained storage.
- **Android**: Allow VPN permission on first connect and exclude Wmimo from **Battery Optimization** for reliable background keep-alive.
- **macOS & Linux**: Enabling TUN prompts once for core service authorization (`osascript` / `pkexec`).
- **iOS**: Unsigned `.ipa` for TrollStore or personal sideloading; see [dev-docs/APPLE_DEVELOPMENT.md](dev-docs/APPLE_DEVELOPMENT.md).

</details>

<a id="sec-build"></a>

## Build from Source

Requires [Flutter SDK](https://flutter.dev/docs/get-started/install) (`>= 3.35.0`), [Dart SDK](https://dart.dev/get-dart) (`>= 3.12.2`), and the native toolchain for your target OS.

```bash
git clone https://github.com/Wmimo/Wmimo.git && cd Wmimo
flutter pub get && dart run slang
dart run tool/download_all_cores.dart
flutter run

# Release builds
flutter build {windows|macos|linux} --release
flutter build apk --flavor standard --release
flutter build apk --flavor fdroid --dart-define=FDROID=true --release
```

<sub>Docs: [Development Hub](dev-docs/DEVELOPMENT.md) · [Benchmarks](dev-docs/BENCHMARKS.md) · [F-Droid Guide](dev-docs/FDROID_SUBMISSION.md)</sub>

<a id="sec-security"></a>

## Privacy, Security & License

- **Zero Telemetry** — Strictly local execution with no analytics, crash reporting, or ad SDKs. See [privacy_policy_en.txt](assets/txts/privacy_policy_en.txt).
- **Verification** — Official Android APK SHA-256 fingerprints and Wintun notices are documented in [SECURITY.md](SECURITY.md).
- **License** — [GPL-3.0-or-later](LICENSE). Standalone Rust workspace crates are dual-licensed under [MIT](rust/LICENSE-MIT) OR [Apache-2.0](rust/LICENSE-APACHE). See [THIRDPARTY_LICENSES.md](THIRDPARTY_LICENSES.md).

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

[Official Website](https://wmimo.buzz) · [Telegram Channel](https://t.me/wmimoapp) · [Releases Channel](https://t.me/WmimoReleases) · [GitHub Issues](https://github.com/Wmimo/Wmimo/issues) · [aisaniya@proton.me](mailto:aisaniya@proton.me)

<br />

<sub>
  Built with appreciation for <a href="https://github.com/GooRingX"><b>GooRingX (vowe)</b></a> · <a href="https://github.com/MetaCubeX/mihomo"><b>Mihomo (MetaCubeX)</b></a> · <a href="https://flutter.dev/"><b>Flutter</b></a>
</sub>

</div>
