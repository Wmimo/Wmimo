<div align="center">

[**简体中文**](README.zh-CN.md) · [**English**](README.md) · [**繁體中文**](README.zh-TW.md) · [**日本語**](README.ja.md) · [**한국어**](README.ko.md) · [**Русский**](README.ru.md) · [**Español**](README.es.md) · [**Deutsch**](README.de.md) · [**العربية**](README.ar.md) · [**فارسی**](README.fa.md)

<br />

<img src="assets/images/app_icon_256.png" width="96" height="96" alt="Wmimo Logo" />

# Wmimo

**新一代全平台 Clash / Mihomo 桌面与移动端代理客户端**

基于 Flutter 与 Mihomo (`v1.19.35`) 核心构建 —— 数据零遥测、多跳链式代理、并发链路诊断、实时波形测速与系统级原生融合。

<p>
  <a href="https://github.com/Wmimo/Wmimo/stargazers"><img src="https://img.shields.io/github/stars/Wmimo/Wmimo?color=F59E0B&label=Stars&logo=github&style=flat-square" alt="Stars" /></a>
  <a href="https://github.com/Wmimo/Wmimo/releases"><img src="https://img.shields.io/github/v/release/Wmimo/Wmimo?color=00BCDF&label=Release&logo=github&style=flat-square" alt="Release" /></a>
  <a href="https://github.com/Wmimo/Wmimo/actions/workflows/release.yml"><img src="https://img.shields.io/github/actions/workflow/status/Wmimo/Wmimo/release.yml?style=flat-square&logo=githubactions&label=Build&color=2ea44f" alt="CI Build" /></a>
  <a href="https://github.com/Wmimo/Wmimo/releases"><img src="https://img.shields.io/github/downloads/Wmimo/Wmimo/total?color=7952d2&style=flat-square&label=Downloads" alt="Downloads" /></a>
  <a href="https://github.com/MetaCubeX/mihomo"><img src="https://img.shields.io/badge/Mihomo-v1.19.35-FF6B6B?style=flat-square" alt="Mihomo" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-GPL--3.0-green?style=flat-square" alt="License" /></a>
  <a href="https://t.me/wmimoapp"><img src="https://img.shields.io/badge/Telegram-%40wmimoapp-2CA5E0?style=flat-square&logo=telegram&logoColor=white" alt="Telegram" /></a>
</p>

<p>
  <a href="https://github.com/Wmimo/Wmimo/releases"><b>下载发布版</b></a> ·
  <a href="#sec-platforms"><b>支持平台</b></a> ·
  <a href="#sec-features"><b>核心能力</b></a> ·
  <a href="#sec-quickstart"><b>快速上手</b></a> ·
  <a href="#sec-build"><b>源码编译</b></a> ·
  <a href="#sec-security"><b>安全与许可</b></a> ·
  <a href="#sec-community"><b>社区反馈</b></a>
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
<p><sub><em>桌面端与移动端自适应布局 · 浅色 / 深黑双主题 · 实时贝塞尔流量曲线 · TUN / 系统代理双引擎</em></sub></p>

</div>

---

<a id="sec-platforms"></a>

## 支持平台

| 操作系统 | 支持架构 | 官方发布包 | 平台原生集成 |
| :--- | :--- | :--- | :--- |
| **Windows** | `x64`, `arm64` | `.exe` 安装程序、`.zip` 便携包 | 免提权系统代理、WHQL Wintun TUN、UWP 回环豁免、深浅色托盘与实时网速、全局快捷键 |
| **macOS** | `Universal` (`arm64` + `x64`) | `.dmg` 镜像、`.zip` 便携包 | 安全服务提权、系统代理与 TUN、自适应菜单栏、iCloud Drive 同步、全局快捷键 |
| **Linux** | `x64`, `arm64` | `.deb`, `.rpm`, `.AppImage`, `PKGBUILD`, `.tar.gz` | `setcap` / 服务提权 TUN、系统代理、GTK3 桌面集成、全局快捷键 |
| **Android** | `arm64-v8a`, `armeabi-v7a`, `x86_64` | `standard` & `fdroid`（分架构 / 通用 `.apk`） | 不断流分应用代理热更新、电池优化保活、桌面小组件、快捷设置磁贴 |
| **iOS** | `arm64` | 未签名 `.ipa`（巨魔 / 侧载） | Network Extension VPN、桌面小组件与控制中心开关、iCloud Drive 同步（[指南](dev-docs/APPLE_DEVELOPMENT.md)） |

> [!TIP]
> 请前往 [GitHub Releases](https://github.com/Wmimo/Wmimo/releases) 下载对应平台安装包，并参考 [SECURITY.md](SECURITY.md) 校验 Android APK SHA-256 签名指纹与 Wintun 驱动签名。

<a id="sec-features"></a>

## 核心特性

### 内核与路由控制
- **Mihomo `v1.19.35` 引擎** — 完整支持 Shadowsocks、VMess、VLESS (Reality)、Trojan、Hysteria 1/2、TUIC v5、WireGuard、SSH 与 Direct；后台 Isolate 解析订阅（5,000 节点仅 ~163 ms）。
- **配置覆写与核心日志** — 支持 YAML 与 JavaScript（`main(config, profileName)`）覆写、保存前语法校验、Isolate 解析与原子写入、拖拽排序与平滑重载；实时核心日志支持 `match rule` 过滤、防抢滚动、划词/长按复制与 5 MB 自动轮转。
- **多跳链式代理 `[Beta]`** — 可视化 `dialer-proxy` 链式编排（入口 ➔ 中转 ➔ 出口），支持拖拽换序、重复校验，以及独立 `chain_proxies.json` 持久化（不受订阅更新覆盖）。
- **移动端分应用代理** — Android 黑白名单支持空列表防漏流保护、VPN 句柄不断流热替换，以及去重应用探测与常用免授权预设。

### 诊断、同步与交互体验
- **网络链路诊断 (`NetCheck`)** — 两阶段 5 步并发体检（网卡/网关、DNS 与 Fake-IP `198.18.0.0/15`、核心端口、代理/TUN 对齐、真实出口 204 探测）+ 单域名排查 + 一键自愈。
- **内置网络测速 (`SpeedTest`)** — 多流并发 HTTP 下载/上传测速、稳态 Ping/抖动采样、实时双线波形曲线、场景评级（电竞 / 8K / 会议）与并发 CDN 延迟徽标。
- **备份同步与流式更新** — 支持 WebDAV、iCloud Drive（iOS/macOS）及本地/URL `.zip` 原子备份恢复与防 Zip-Slip 校验；流式自动更新支持实时进度与网速、一键取消及后台 Isolate SHA-256 校验。
- **自适应界面与隐私保护** — 原生浅色 / 深黑双主题、可定制首页卡片、1m–60m 多尺度贝塞尔流量曲线、出口 IP 脱敏卡片、零遥测本地运行，以及 **10 种语言 × 1,022 词条（100% 完整对齐）**。

<a id="sec-quickstart"></a>

## 三步快速上手

1. **下载安装** — 前往 [GitHub Releases](https://github.com/Wmimo/Wmimo/releases) 获取对应操作系统安装包。
2. **导入配置** — 进入 **订阅配置**，粘贴 Clash/Mihomo 订阅链接或导入本地 YAML 文件。
3. **连接使用** — 打开 **概览** 页主连接开关即可启用代理分流。

<details>
<summary><b>各平台使用与排障贴士（Windows / Android / macOS & Linux / iOS）</b></summary>

- **Windows**：日常可直接使用免提权 **系统代理模式**；如需 **TUN 虚拟网卡** 全局接管，请右键「以管理员身份运行」。在 `wmimo.exe` 同级目录新建 `portable` 文件夹或在设置开启便携模式即可绿色运行。
- **Android**：建议在系统设置中将 Wmimo 设为「忽略电池优化」以保证后台保活；进入 **分应用代理** 修改黑白名单后直接热生效，无需断开内核重连。
- **macOS / Linux**：开启 TUN 虚拟网卡首次需要授予核心服务权限，应用已通过安全的环境变量与标准输入通道调用系统授权弹窗。
- **iOS**：发布产物为未签名 `.ipa`，可通过 TrollStore 巨魔或个人开发者证书重签安装，详见 [dev-docs/APPLE_DEVELOPMENT.md](dev-docs/APPLE_DEVELOPMENT.md)。

</details>

<a id="sec-build"></a>

## 本地源码编译

**环境要求**：[Flutter SDK](https://flutter.dev/docs/get-started/install) (`>= 3.35.0`)、[Dart SDK](https://dart.dev/get-dart) (`>= 3.12.2`)，以及对应平台工具链（Visual Studio 2022 C++、Xcode、GTK3/Clang/CMake/Ninja 或 Android SDK & NDK）。

```bash
git clone https://github.com/Wmimo/Wmimo.git && cd Wmimo
flutter pub get && dart run slang
dart run tool/download_all_cores.dart
flutter run

# Release 打包命令
flutter build {windows|macos|linux} --release
flutter build apk --flavor standard --release
flutter build apk --flavor fdroid --dart-define=FDROID=true --release
```

> [!NOTE]
> 完整开发文档中心：[dev-docs/DEVELOPMENT.md](dev-docs/DEVELOPMENT.md)（8 篇入门教程 & 26 篇模块指南）· F-Droid 纯源码构建指南：[dev-docs/FDROID_SUBMISSION.md](dev-docs/FDROID_SUBMISSION.md)。

## 性能基准与自动化验证

| 基准 / 验证项 | 实测表现 | 本地复现命令 |
| :--- | :--- | :--- |
| **高吞吐订阅解析** | `~30,670 节点/秒`（5,000 节点仅 ~163 ms，后台 Isolate） | `flutter test test/benchmark_profile_scale_test.dart` |
| **极速格式探测** | 1,000 节点规模仅耗时 `~1.4 ms` | `flutter test test/benchmark_profile_scale_test.dart` |
| **10 国语言对齐** | **10 语种 × 1,022 词条 = 100.0%**（零缺失） | `dart run tool/verify_i18n.dart` |
| **静态分析与单测** | 主工程、测试集与核心插件零报错 | `flutter analyze lib test third_party/libclash_vpn_service` |

完整基准测试方法与硬件环境说明请参阅 [dev-docs/BENCHMARKS.md](dev-docs/BENCHMARKS.md)。

<a id="sec-security"></a>

## 隐私承诺、安全校验与开源许可

- **隐私零收集**：所有路由、DNS 与诊断计算均在本机完成，无任何商业统计或追踪 SDK，详见 [assets/txts/privacy_policy_cn.txt](assets/txts/privacy_policy_cn.txt)。
- **官方产物验签**：请参阅 [SECURITY.md](SECURITY.md) 核对官方 Android APK SHA-256 签名指纹及 Wintun WHQL 签名说明。
- **开源协议**：依据 [GNU General Public License v3.0 (GPL-3.0-or-later)](LICENSE) 开源发布。Rust Workspace 独立使用时采用 [MIT](rust/LICENSE-MIT) OR [Apache-2.0](rust/LICENSE-APACHE) 双重许可；第三方组件详见 [THIRDPARTY_LICENSES.md](THIRDPARTY_LICENSES.md) 与 [dev-docs/LICENSES_AND_COMPONENTS.md](dev-docs/LICENSES_AND_COMPONENTS.md)。

## Star 增长趋势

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

### 社区交流与致谢

[官方网站](https://wmimo.buzz) · [Telegram 官方频道](https://t.me/wmimoapp) · [GitHub Issues](https://github.com/Wmimo/Wmimo/issues) · [aisaniya@proton.me](mailto:aisaniya@proton.me)

<sub>
  致谢 <a href="https://github.com/GooRingX"><b>GooRingX (vowe)</b></a> · <a href="https://github.com/MetaCubeX/mihomo"><b>Mihomo (MetaCubeX)</b></a> · <a href="https://flutter.dev/"><b>Flutter</b></a>
</sub>

</div>
