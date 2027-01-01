<div align="center">

[**简体中文**](README.zh-CN.md) · [**English**](README.md) · [**繁體中文**](README.zh-TW.md) · [**繁體中文（香港）**](README.zh-HK.md) · [**日本語**](README.ja.md) · [**한국어**](README.ko.md) · [**Русский**](README.ru.md) · [**Español**](README.es.md) · [**Deutsch**](README.de.md) · [**Français**](README.fr.md) · [**Türkçe**](README.tr.md) · [**Português**](README.pt.md) · [**العربية**](README.ar.md) · [**فارسی**](README.fa.md)

<br />

<img src="assets/images/app_icon_256.png" width="88" height="88" alt="Wmimo Logo" />

# Wmimo

**新一代全平台 Clash / Mihomo 桌面與行動端代理用戶端**

基於 Flutter 與 Mihomo (`v1.19.36`) 核心打造 —— 零遙測、動態主題配色與 Logo 連動、多跳鏈式代理、即時鏈路診斷與作業系統級原生整合。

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
  <a href="https://github.com/Wmimo/Wmimo/releases"><b>下載發布版</b></a> ·
  <a href="#sec-platforms"><b>支援平台</b></a> ·
  <a href="#sec-features"><b>核心特色</b></a> ·
  <a href="#sec-quickstart"><b>快速上手</b></a> ·
  <a href="#sec-build"><b>原始碼編譯</b></a> ·
  <a href="#sec-security"><b>隱私與授權</b></a> ·
  <a href="#sec-community"><b>社群交流</b></a>
</p>

<br />

<img src="docs/preview_themes.png" alt="Wmimo 淺色與深色動態主題展示" width="96%" />

<p><sub><em>淺色 / 深黑雙主題 · 動態主題強調色與 Logo 連動 · 可收合側邊欄 · 即時貝茲流量曲線</em></sub></p>

</div>

---

<a id="sec-platforms"></a>

## 支援平台

- **Windows**（`x64`, `arm64`）— `.exe` 安裝檔 / `.zip` 可攜版 · 免提權系統代理、Wintun TUN、可攜模式、自適應系統匣與全域快速鍵
- **macOS**（`Universal`）— `.dmg` 映像檔 / `.zip` 可攜版 · 系統代理與 TUN、自適應選單列、iCloud Drive 同步與全域快速鍵
- **Linux**（`x64`, `arm64`）— `.deb`, `.rpm`, `.AppImage`, `PKGBUILD`, `.tar.gz` · `setcap` / 服務提權 TUN、系統代理、GTK3 桌面整合與全域快速鍵
- **Android**（`arm64-v8a`, `armeabi-v7a`, `x86_64`）— `standard` & `fdroid` `.apk` · 不斷線分應用代理熱切換、1×1 與狀態小工具、快速設定磚
- **iOS**（`arm64`）— 未簽章 `.ipa`（TrollStore / 側載）· Network Extension VPN、小工具與 iCloud Drive 同步（[指南](dev-docs/APPLE_DEVELOPMENT.md)）

> [!TIP]
> 請前往 [GitHub Releases](https://github.com/Wmimo/Wmimo/releases) 下載對應平台的安裝檔，並參考 [SECURITY.md](SECURITY.md) 驗證 Android APK SHA-256 指紋與 Wintun 簽章。

<a id="sec-features"></a>

## 核心特色

- **Mihomo `v1.19.36` 核心** — 完整支援 Shadowsocks、VMess、VLESS (Reality)、Trojan、Hysteria 1/2、TUIC v5、WireGuard、SSH、Naive 與 Sudoku v2；背景 Isolate 解析訂閱（5,000 個節點僅 ~163 ms）。
- **動態主題與自適應版面** — 原生淺色 / 深黑雙主題、12 套預設配色 + HSL 滑桿與即時預覽、自動對比度保護、應用內 Logo 即時隨主題變色，並支援可收合 / 窄螢幕自動縮合的桌面側邊欄。
- **多跳鏈式代理** — 視覺化 `dialer-proxy` 編排（入口 ➔ 中繼 ➔ 出口），獨立儲存於 `chain_proxies.json`，不受訂閱更新覆蓋。
- **設定覆寫、JS 腳本與穩定性** — 支援 YAML 覆寫與 JavaScript 腳本（`main(config, profileName)`），內建範本建立、自動識別、語法醒目提示、`Ctrl/Cmd+S` 儲存、一鍵試執行（含耗時）與全域多腳本依序疊加執行；`profiles.json` 原子寫入與 `.bak` 還原、拖曳排序、即時規則匹配日誌與 5 MB 自動輪轉。
- **鏈路診斷與網路測速** — 並行 5 步 `NetCheck` 體檢與一鍵自癒；多串流 `SpeedTest` 支援即時雙線波形圖、Ping/抖動與 CDN 延遲徽章。
- **備份同步與串流更新** — 支援 WebDAV、iCloud Drive 與本機/URL `.zip` 原子備份還原；串流自動更新支援即時進度、取消與 SHA-256 驗證。
- **分應用代理與 14 種語言** — Android 黑白名單支援不斷線熱生效與空清單防漏流保護；內建 **14 種語言 × 1,141 個詞條**（简体中文、繁體中文、繁體中文（香港）、English、日本語、한국어、Русский、Deutsch、Español、Français、Türkçe、Português、العربية、فارسی）。

<a id="sec-quickstart"></a>

## 快速上手

1. **下載安裝** — 前往 [GitHub Releases](https://github.com/Wmimo/Wmimo/releases) 下載對應作業系統的安裝套件。
2. **匯入設定** — 進入 **訂閱設定**，貼上 Clash/Mihomo 連結或匯入本機 YAML 檔案。
3. **連線使用** — 在 **概覽** 頁面開啟主連線開關即可啟用代理分流。

<details>
<summary><b>各平台使用提示</b></summary>

- **Windows**：日常可使用免提權 **系統代理模式**；使用 **TUN 模式** 請以系統管理員身分執行。在 `wmimo.exe` 同層建立 `portable` 資料夾即可啟用可攜模式。
- **Android**：首次連線請授予 VPN 權限，建議將 Wmimo 設為「忽略電池最佳化」以保持背景穩定運作。
- **macOS / Linux**：啟用 TUN 首次需授予核心服務權限（`osascript` / `pkexec`）。
- **iOS**：未簽章 `.ipa` 可透過 TrollStore 或個人憑證側載安裝，詳見 [dev-docs/APPLE_DEVELOPMENT.md](dev-docs/APPLE_DEVELOPMENT.md)。

</details>

<a id="sec-build"></a>

## 從原始碼編譯

需要 [Flutter SDK](https://flutter.dev/docs/get-started/install) (`>= 3.35.0`)、[Dart SDK](https://dart.dev/get-dart) (`>= 3.12.2`) 及對應平台的原生工具鏈。

```bash
git clone https://github.com/Wmimo/Wmimo.git && cd Wmimo
flutter pub get && dart run slang
dart run tool/download_all_cores.dart
flutter run

# Release 打包
flutter build {windows|macos|linux} --release
flutter build apk --flavor standard --release
flutter build apk --flavor fdroid --dart-define=FDROID=true --release
```

<sub>文件：[開發文件中心](dev-docs/DEVELOPMENT.md) · [效能基準](dev-docs/BENCHMARKS.md) · [F-Droid 建置指南](dev-docs/FDROID_SUBMISSION.md)</sub>

<a id="sec-security"></a>

## 隱私、安全與開源授權

- **零資料蒐集** — 所有路由、DNS 與診斷均在本機完成，無任何分析追蹤或廣告 SDK，詳見 [privacy_policy_zh_tw.txt](assets/txts/privacy_policy_zh_tw.txt)。
- **產物驗證** — 請在 [SECURITY.md](SECURITY.md) 核對官方 Android APK SHA-256 指紋與 Wintun 簽章說明。
- **開源授權** — 採 [GPL-3.0-or-later](LICENSE) 授權；獨立 Rust Workspace 採 [MIT](rust/LICENSE-MIT) OR [Apache-2.0](rust/LICENSE-APACHE) 雙授權，詳見 [THIRDPARTY_LICENSES.md](THIRDPARTY_LICENSES.md)。

## Star 成長趨勢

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

[官方網站](https://wmimo.buzz) · [Telegram 官方頻道](https://t.me/wmimoapp) · [版本發佈頻道](https://t.me/WmimoReleases) · [GitHub Issues](https://github.com/Wmimo/Wmimo/issues) · [aisaniya@proton.me](mailto:aisaniya@proton.me)

<br />

<sub>
  致謝 <a href="https://github.com/GooRingX"><b>GooRingX (vowe)</b></a> · <a href="https://github.com/MetaCubeX/mihomo"><b>Mihomo (MetaCubeX)</b></a> · <a href="https://flutter.dev/"><b>Flutter</b></a>
</sub>

</div>
