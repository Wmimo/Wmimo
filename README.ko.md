<div align="center">

[**简体中文**](README.zh-CN.md) · [**English**](README.md) · [**繁體中文**](README.zh-TW.md) · [**繁體中文（香港）**](README.zh-HK.md) · [**日本語**](README.ja.md) · [**한국어**](README.ko.md) · [**Русский**](README.ru.md) · [**Español**](README.es.md) · [**Deutsch**](README.de.md) · [**Français**](README.fr.md) · [**Türkçe**](README.tr.md) · [**Português**](README.pt.md) · [**العربية**](README.ar.md) · [**فارسی**](README.fa.md)

<br />

<img src="assets/images/app_icon_256.png" width="88" height="88" alt="Wmimo 로고" />

# Wmimo

**차세대 크로스 플랫폼 Clash / Mihomo GUI 프록시 클라이언트**

Flutter & Mihomo (`v1.19.36`) 기반 — 제로 텔레메트리, 다이내믹 테마 UI 및 로고, 멀티 홉 체이닝, 실시간 진단, 네이티브 OS 통합을 제공합니다.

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
  <a href="https://github.com/Wmimo/Wmimo/releases"><b>다운로드</b></a> ·
  <a href="#sec-platforms"><b>지원 플랫폼</b></a> ·
  <a href="#sec-features"><b>주요 기능</b></a> ·
  <a href="#sec-quickstart"><b>빠른 시작</b></a> ·
  <a href="#sec-build"><b>소스 빌드</b></a> ·
  <a href="#sec-security"><b>개인정보 및 라이선스</b></a> ·
  <a href="#sec-community"><b>커뮤니티</b></a>
</p>

<br />

<img src="docs/preview_themes.png" alt="Wmimo 라이트 및 다크 포인트 컬러 테마 쇼케이스" width="96%" />

<p><sub><em>라이트 &amp; OLED 다크 테마 · 다이내믹 포인트 컬러 &amp; 실시간 틴트 로고 · 접이식 사이드바 · 실시간 트래픽 그래프</em></sub></p>

</div>

---

<a id="sec-platforms"></a>

## 지원 플랫폼

- **Windows** (`x64`, `arm64`) — `.exe` 설치 프로그램 / `.zip` 포터블 · 시스템 프록시, Wintun TUN, 포터블 모드, 적응형 트레이 및 전역 단축키
- **macOS** (`Universal`) — `.dmg` 설치 프로그램 / `.zip` 포터블 · 시스템 프록시 및 TUN, 적응형 메뉴 막대, iCloud Drive 동기화 및 전역 단축키
- **Linux** (`x64`, `arm64`) — `.deb`, `.rpm`, `.AppImage`, `PKGBUILD`, `.tar.gz` · `setcap` / 서비스 TUN, 시스템 프록시, GTK3 셸 및 전역 단축키
- **Android** (`arm64-v8a`, `armeabi-v7a`, `x86_64`) — `standard` & `fdroid` `.apk` · 핫스왑 앱별 프록시, 1×1 및 상태 위젯, 빠른 설정 타일
- **iOS** (`arm64`) — 미서명 `.ipa` (TrollStore / 사이드로딩) · Network Extension VPN, 위젯 및 iCloud Drive 동기화 ([가이드](dev-docs/APPLE_DEVELOPMENT.md))

> [!TIP]
> 공식 바이너리는 [GitHub Releases](https://github.com/Wmimo/Wmimo/releases)에서 다운로드하고, [SECURITY.md](SECURITY.md)에서 APK 지문 및 Wintun 서명을 확인하세요.

<a id="sec-features"></a>

## 주요 기능

- **Mihomo `v1.19.36` 코어** — Shadowsocks, VMess, VLESS (Reality), Trojan, Hysteria 1/2, TUIC v5, WireGuard, SSH, Naive, Sudoku v2를 지원하며, 백그라운드 Isolate 파싱으로 `5,000`개 노드를 약 `~163 ms` 만에 처리합니다.
- **다이내믹 테마 및 적응형 레이아웃** — 라이트 및 OLED 다크 모드, 12종 프리셋 포인트 컬러 + HSL 슬라이더 + 실시간 미리보기, 자동 텍스트 대비, 실시간 틴트 앱 로고, 접이식 / 자동 축소 데스크톱 사이드바를 제공합니다.
- **멀티 홉 체인 프록시** — 구독 업데이트와 독립적으로 `chain_proxies.json`에 저장되는 시각적 `dialer-proxy` 오케스트레이션(`Entry ➔ Transit ➔ Exit`)을 지원합니다.
- **오버라이드, JS 스크립트 및 프로필 안정성** — 템플릿 생성, 자동 감지, 구문 강조, `Ctrl/Cmd+S` 저장, 소요 시간이 표시되는 드라이런 미리보기 및 순서 지정 전역 멀티 스크립트 체이닝을 지원하는 YAML 및 JavaScript 스크립트(`main(config, profileName)`); `.bak` 복구를 갖춘 원자적 `profiles.json` 쓰기, 드래그 앤 드롭 재정렬, 실시간 규칙 매칭 코어 로그 및 5 MB 로그 로테이션을 제공합니다.
- **진단 및 속도 테스트** — 자동 복구를 지원하는 병렬 5단계 `NetCheck` 파이프라인과 실시간 파형 차트, Ping/Jitter 및 CDN 지연 시간 배지를 갖춘 멀티 스트림 `SpeedTest`를 제공합니다.
- **동기화 및 스트리밍 업데이트** — 사전 스테이징 원자적 복원을 지원하는 WebDAV, iCloud Drive 및 로컬/URL `.zip` 백업; 실시간 진행률, 취소 및 SHA-256 검증을 지원하는 스트리밍 업데이터를 제공합니다.
- **Android 앱별 프록시 및 14개 언어** — 실시간 VPN 핫스왑 및 빈 화이트리스트 보호가 포함된 허용/차단 목록; **14개 언어 × 1,141개 키**(`en`, `zh-CN`, `zh-TW`, `zh-HK`, `ja`, `ko`, `ru`, `de`, `es`, `fr`, `tr`, `pt`, `ar`, `fa`)를 지원합니다.

<a id="sec-quickstart"></a>

## 빠른 시작

1. **설치** — [GitHub Releases](https://github.com/Wmimo/Wmimo/releases)에서 OS에 맞는 패키지를 다운로드하세요.
2. **가져오기** — **구독(Subscriptions)** 메뉴를 열고 Clash/Mihomo URL을 붙여넣거나 로컬 YAML 파일을 가져오세요.
3. **연결** — **개요(Overview)** 화면에서 메인 스위치를 켜서 라우팅을 시작하세요.

<details>
<summary><b>플랫폼별 설정 안내</b></summary>

- **Windows**: 시스템 프록시는 관리자 권한 없이 작동하며, Wintun **TUN 모드**를 사용하려면 관리자 권한으로 실행하세요. `wmimo.exe` 옆에 `portable` 폴더를 생성하면 독립형 저장소로 사용할 수 있습니다.
- **Android**: 첫 연결 시 VPN 권한을 허용하고, 안정적인 백그라운드 유지를 위해 **배터리 최적화**에서 Wmimo를 제외하세요.
- **macOS & Linux**: TUN을 활성화하면 코어 서비스 권한 요청(`osascript` / `pkexec`)이 한 번 표시됩니다.
- **iOS**: TrollStore 또는 개인 사이드로딩용 미서명 `.ipa`이며, 자세한 내용은 [dev-docs/APPLE_DEVELOPMENT.md](dev-docs/APPLE_DEVELOPMENT.md)를 참고하세요.

</details>

<a id="sec-build"></a>

## 소스에서 빌드

[Flutter SDK](https://flutter.dev/docs/get-started/install) (`>= 3.35.0`), [Dart SDK](https://dart.dev/get-dart) (`>= 3.12.2`) 및 대상 OS용 네이티브 툴체인이 필요합니다.

```bash
git clone https://github.com/Wmimo/Wmimo.git && cd Wmimo
flutter pub get && dart run slang
dart run tool/download_all_cores.dart
flutter run

# 릴리스 빌드
flutter build {windows|macos|linux} --release
flutter build apk --flavor standard --release
flutter build apk --flavor fdroid --dart-define=FDROID=true --release
```

<sub>문서: [개발 허브](dev-docs/DEVELOPMENT.md) · [벤치마크](dev-docs/BENCHMARKS.md) · [F-Droid 가이드](dev-docs/FDROID_SUBMISSION.md)</sub>

<a id="sec-security"></a>

## 개인정보, 보안 및 라이선스

- **제로 텔레메트리** — 분석 도구, 크래시 리포팅 또는 광고 SDK 없이 엄격하게 로컬에서만 실행됩니다. [privacy_policy_ko.txt](assets/txts/privacy_policy_ko.txt)를 참고하세요.
- **검증** — 공식 Android APK SHA-256 지문 및 Wintun 안내는 [SECURITY.md](SECURITY.md)에 문서화되어 있습니다.
- **라이선스** — [GPL-3.0-or-later](LICENSE). 독립형 Rust 워크스페이스 크레이트는 [MIT](rust/LICENSE-MIT) 또는 [Apache-2.0](rust/LICENSE-APACHE) 듀얼 라이선스로 제공됩니다. [THIRDPARTY_LICENSES.md](THIRDPARTY_LICENSES.md)를 참고하세요.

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

[공식 웹사이트](https://wmimo.buzz) · [Telegram 채널](https://t.me/wmimoapp) · [릴리스 채널](https://t.me/WmimoReleases) · [GitHub Issues](https://github.com/Wmimo/Wmimo/issues) · [aisaniya@proton.me](mailto:aisaniya@proton.me)

<br />

<sub>
  Built with appreciation for <a href="https://github.com/GooRingX"><b>GooRingX (vowe)</b></a> · <a href="https://github.com/MetaCubeX/mihomo"><b>Mihomo (MetaCubeX)</b></a> · <a href="https://flutter.dev/"><b>Flutter</b></a>
</sub>

</div>
