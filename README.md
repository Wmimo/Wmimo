<div align="center">

[**简体中文**](README.zh-CN.md) · [**English**](README.md) · [**繁體中文**](README.zh-TW.md) · [**日本語**](README.ja.md) · [**한국어**](README.ko.md) · [**Русский**](README.ru.md) · [**Español**](README.es.md) · [**Deutsch**](README.de.md) · [**العربية**](README.ar.md) · [**فارسی**](README.fa.md)

<br />

<img src="assets/images/app_icon_256.png" width="96" height="96" alt="Wmimo Logo" />

# Wmimo

**Next-Generation Cross-Platform Clash / Mihomo GUI Proxy Client**

Built with Flutter & Mihomo Core (`v1.19.36`) — zero telemetry, multi-hop chaining, real-time diagnostics, and native OS integration across desktop and mobile.

<p>
  <a href="https://github.com/Wmimo/Wmimo/stargazers"><img src="https://img.shields.io/github/stars/Wmimo/Wmimo?color=F59E0B&label=Stars&logo=github&style=flat-square" alt="Stars" /></a>
  <a href="https://github.com/Wmimo/Wmimo/releases"><img src="https://img.shields.io/github/v/release/Wmimo/Wmimo?color=00BCDF&label=Release&logo=github&style=flat-square" alt="Release" /></a>
  <a href="https://github.com/Wmimo/Wmimo/actions/workflows/release.yml"><img src="https://img.shields.io/github/actions/workflow/status/Wmimo/Wmimo/release.yml?style=flat-square&logo=githubactions&label=Build&color=2ea44f" alt="CI Build" /></a>
  <a href="https://github.com/Wmimo/Wmimo/releases"><img src="https://img.shields.io/github/downloads/Wmimo/Wmimo/total?color=7952d2&style=flat-square&label=Downloads" alt="Downloads" /></a>
  <a href="https://github.com/MetaCubeX/mihomo"><img src="https://img.shields.io/badge/Mihomo-v1.19.36-FF6B6B?style=flat-square" alt="Mihomo" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-GPL--3.0-green?style=flat-square" alt="License" /></a>
  <a href="https://t.me/wmimoapp"><img src="https://img.shields.io/badge/Telegram-%40wmimoapp-2CA5E0?style=flat-square&logo=telegram&logoColor=white" alt="Telegram" /></a>
</p>

<p>
  <a href="https://github.com/Wmimo/Wmimo/releases"><b>Download</b></a> ·
  <a href="#sec-platforms"><b>Platforms</b></a> ·
  <a href="#sec-features"><b>Features</b></a> ·
  <a href="#sec-quickstart"><b>Quick Start</b></a> ·
  <a href="#sec-build"><b>Build</b></a> ·
  <a href="#sec-security"><b>Security & License</b></a> ·
  <a href="#sec-community"><b>Community</b></a>
</p>

<br />

<p>
  <img src="docs/preview_desktop_light.png" alt="Wmimo Desktop Light Theme" width="47%" />
  &nbsp;&nbsp;
  <img src="docs/preview_desktop_dark.png" alt="Wmimo Desktop Dark Theme" width="47%" />
</p>
<p>
  <img src="docs/preview_mobile_light.png" alt="Wmimo Mobile Light Theme" width="23%" />
  &nbsp;&nbsp;&nbsp;&nbsp;
  <img src="docs/preview_mobile_dark.png" alt="Wmimo Mobile Dark Theme" width="23%" />
</p>
<p><sub><em>Adaptive desktop & mobile layouts · Light & OLED Dark themes · Live Bezier traffic graph · Dual TUN / System Proxy engines</em></sub></p>

</div>

---

<a id="sec-platforms"></a>

## Supported Platforms

| Platform | Architectures | Packages | Native Integration |
| :--- | :--- | :--- | :--- |
| **Windows** | `x64`, `arm64` | `.exe` Installer, `.zip` Portable | Unprivileged System Proxy, WHQL Wintun TUN, UWP Loopback, adaptive Tray & live speed, Global Hotkeys |
| **macOS** | `Universal` (`arm64` + `x64`) | `.dmg` Installer, `.zip` Portable | Safe service elevation, System Proxy & TUN, adaptive Menu Bar, iCloud Drive sync, Global Hotkeys |
| **Linux** | `x64`, `arm64` | `.deb`, `.rpm`, `.AppImage`, `PKGBUILD`, `.tar.gz` | `setcap` / service TUN, System Proxy, GTK3 desktop shell, Global Hotkeys |
| **Android** | `arm64-v8a`, `armeabi-v7a`, `x86_64` | `standard` & `fdroid` (Split ABI / Universal `.apk`) | Hot-swap Per-App Proxy, Battery Keep-Alive, Home Widget, Quick Settings Tile |
| **iOS** | `arm64` | Unsigned `.ipa` (TrollStore / Sideload) | Network Extension VPN, Home Widget & Control Center toggle, iCloud Drive sync ([Guide](dev-docs/APPLE_DEVELOPMENT.md)) |

> [!TIP]
> Download official binaries from [GitHub Releases](https://github.com/Wmimo/Wmimo/releases) and verify Android APK SHA-256 fingerprints & Wintun signatures against [SECURITY.md](SECURITY.md).

<a id="sec-features"></a>

## Feature Highlights

### Core & Routing
- **Mihomo `v1.19.36` Engine** — Full support for Shadowsocks, VMess, VLESS (Reality), Trojan, Hysteria 1/2, TUIC v5, WireGuard, SSH, and Direct, with background Isolate YAML parsing (`5,000` nodes in `~163 ms`).
- **Profile Overrides & Core Logs** — YAML & JavaScript (`main(config, profileName)`) overrides with pre-save syntax validation, Isolate processing, atomic writes, drag-to-reorder, and smooth core reload; real-time Core Logs with `match rule` filtering, scroll-safe history, text copy, and 5 MB log rotation.
- **Multi-Hop Chain Proxy `[Beta]`** — Visual `dialer-proxy` orchestration (`Entry ➔ Transit... ➔ Exit`) with drag/swap ordering, duplicate validation, and independent `chain_proxies.json` persistence across subscription updates.
- **Mobile Per-App Proxy** — Android allowlist/blocklist with empty-whitelist leak guard, live VPN interface hot-swap without restarting Mihomo, and deduplicated app discovery with presets.

### Diagnostics, Sync & Experience
- **Network Diagnostics (`NetCheck`)** — 2-phase concurrent 5-step pipeline (NIC/gateway, DNS & Fake-IP `198.18.0.0/15`, Core/Ports, Proxy/TUN, Active Node 204 probe) + Domain Query + One-Click Auto-Repair.
- **Speed Test (`SpeedTest`)** — Multi-stream HTTP download/upload, steady Ping & Jitter, live dual-series waveform chart, scenario grades (`Gaming / 8K / Calls`), and concurrent CDN latency badges.
- **Backup, Sync & Streaming Updates** — WebDAV, iCloud Drive (iOS/macOS), and local/URL `.zip` with pre-staged atomic restore & Zip-Slip protection; streaming auto-updater with real-time progress, instant cancel, and background Isolate SHA-256 verification.
- **Adaptive Dashboard & Privacy** — Light & OLED Dark themes, customizable Home Cards, multi-span Bezier throughput graph (`1m–60m`), egress IP/Geo/ISP with privacy masking, zero telemetry, and **10 languages × 1,022 keys (100% parity)**.

<a id="sec-quickstart"></a>

## Quick Start

1. **Install** — Download the package matching your OS from [GitHub Releases](https://github.com/Wmimo/Wmimo/releases).
2. **Import** — Open **Subscriptions** and paste a Clash/Mihomo URL or import a local YAML file.
3. **Connect** — Toggle the master switch on **Overview** to start routing immediately.

<details>
<summary><b>Platform-Specific Setup Notes (Windows / Android / macOS & Linux / iOS)</b></summary>

- **Windows**: Use **System Proxy Mode** without elevation, or right-click **Run as administrator** for WHQL Wintun **TUN Mode**. Create a `portable` folder beside `wmimo.exe` (or toggle Portable Mode in settings) for self-contained storage.
- **Android**: Grant VPN permission on first connect. Whitelist Wmimo from **Battery Optimization** for background keep-alive and configure **Per-App Proxy** (live hot-swap supported without reconnecting core).
- **macOS & Linux**: TUN mode requests one-time service authorization via secure stdin (`sudo -S`) or system prompt (`osascript` / `pkexec`).
- **iOS**: Distributed as unsigned `.ipa` for TrollStore or personal sideloading; see [dev-docs/APPLE_DEVELOPMENT.md](dev-docs/APPLE_DEVELOPMENT.md) for App Group & signing details.

</details>

<a id="sec-build"></a>

## Build from Source

**Prerequisites**: [Flutter SDK](https://flutter.dev/docs/get-started/install) (`>= 3.35.0`), [Dart SDK](https://dart.dev/get-dart) (`>= 3.12.2`), and the native toolchain for your target OS (Visual Studio 2022 C++, Xcode, GTK3/Clang/CMake/Ninja, or Android SDK & NDK).

```bash
git clone https://github.com/Wmimo/Wmimo.git && cd Wmimo
flutter pub get && dart run slang
dart run tool/download_all_cores.dart
flutter run

# Release Builds
flutter build {windows|macos|linux} --release
flutter build apk --flavor standard --release
flutter build apk --flavor fdroid --dart-define=FDROID=true --release
```

> [!NOTE]
> Full Developer Documentation Hub: [dev-docs/DEVELOPMENT.md](dev-docs/DEVELOPMENT.md) (8 tutorials & 26 module guides) · F-Droid pure-source guide: [dev-docs/FDROID_SUBMISSION.md](dev-docs/FDROID_SUBMISSION.md).

## Performance & Verification

| Benchmark / Check | Result | Reproduce Locally |
| :--- | :--- | :--- |
| **Subscription Parsing** | `~30,670 nodes/s` (`5,000` nodes in `~163 ms`, Isolate) | `flutter test test/benchmark_profile_scale_test.dart` |
| **Format Fast-Path** | `1,000` nodes detected in `~1.4 ms` | `flutter test test/benchmark_profile_scale_test.dart` |
| **Localization Parity** | **10 locales × 1,022 keys = 100.0%** (`0` missing) | `dart run tool/verify_i18n.dart` |
| **Static Analysis & Suite** | Zero lint errors across app, tests & core plugin | `flutter analyze lib test third_party/libclash_vpn_service` |

Full benchmark methodology & hardware specs: [dev-docs/BENCHMARKS.md](dev-docs/BENCHMARKS.md).

<a id="sec-security"></a>

## Security, Privacy & License

- **Zero Telemetry**: Strictly local execution with no analytics, crash reporting, or ad SDKs. Read full terms in [assets/txts/privacy_policy_en.txt](assets/txts/privacy_policy_en.txt).
- **Artifact Verification**: Verify official Android APK SHA-256 certificate fingerprints and WHQL Wintun notices in [SECURITY.md](SECURITY.md).
- **License**: [GNU General Public License v3.0 (GPL-3.0-or-later)](LICENSE). Standalone Rust workspace crates are dual-licensed under [MIT](rust/LICENSE-MIT) OR [Apache-2.0](rust/LICENSE-APACHE). See [THIRDPARTY_LICENSES.md](THIRDPARTY_LICENSES.md) and [dev-docs/LICENSES_AND_COMPONENTS.md](dev-docs/LICENSES_AND_COMPONENTS.md).

## Star History

<div align="center">
  <a href="https://www.star-history.com/#Wmimo/Wmimo&type=date">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/image?repos=wmimo/wmimo&type=date&theme=dark" />
      <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/image?repos=wmimo/wmimo&type=date" />
      <img alt="Star History Chart" src="https://api.star-history.com/image?repos=wmimo/wmimo&type=date" width="720" />
    </picture>
  </a>
</div>

---

<a id="sec-community"></a>

<div align="center">

### Community & Acknowledgements

[Official Website](https://wmimo.buzz) · [Telegram Channel](https://t.me/wmimoapp) · [GitHub Issues](https://github.com/Wmimo/Wmimo/issues) · [aisaniya@proton.me](mailto:aisaniya@proton.me)

<sub>
  Built with appreciation for <a href="https://github.com/GooRingX"><b>GooRingX (vowe)</b></a> · <a href="https://github.com/MetaCubeX/mihomo"><b>Mihomo (MetaCubeX)</b></a> · <a href="https://flutter.dev/"><b>Flutter</b></a>
</sub>

</div>
