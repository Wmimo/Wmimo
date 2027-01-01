<div align="center">

[**简体中文**](README.zh-CN.md) · [**English**](README.md) · [**繁體中文**](README.zh-TW.md) · [**繁體中文（香港）**](README.zh-HK.md) · [**日本語**](README.ja.md) · [**한국어**](README.ko.md) · [**Русский**](README.ru.md) · [**Español**](README.es.md) · [**Deutsch**](README.de.md) · [**Français**](README.fr.md) · [**Türkçe**](README.tr.md) · [**Português**](README.pt.md) · [**العربية**](README.ar.md) · [**فارسی**](README.fa.md)

<br />

<img src="assets/images/app_icon_256.png" width="88" height="88" alt="Wmimo Logo" />

# Wmimo

**次世代クロスプラットフォーム Clash / Mihomo GUI プロキシクライアント**

Flutter と Mihomo（`v1.19.36`）で構築 — ゼロテレメトリ、ダイナミックテーマ UI とロゴ、マルチホップチェーン、リアルタイム診断、ネイティブ OS 統合に対応。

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
  <a href="https://github.com/Wmimo/Wmimo/releases"><b>ダウンロード</b></a> ·
  <a href="#sec-platforms"><b>対応プラットフォーム</b></a> ·
  <a href="#sec-features"><b>主な機能</b></a> ·
  <a href="#sec-quickstart"><b>クイックスタート</b></a> ·
  <a href="#sec-build"><b>ビルド</b></a> ·
  <a href="#sec-security"><b>プライバシーとライセンス</b></a> ·
  <a href="#sec-community"><b>コミュニティ</b></a>
</p>

<br />

<img src="docs/preview_themes.png" alt="Wmimo Light & Dark Accent Themes Showcase" width="96%" />

<p><sub><em>ライト &amp; OLED ダークテーマ · ダイナミックアクセントカラーとリアルタイム着色ロゴ · 折りたたみ式サイドバー · リアルタイムトラフィックグラフ</em></sub></p>

</div>

---

<a id="sec-platforms"></a>

## 対応プラットフォーム

- **Windows**（`x64`, `arm64`）— `.exe` インストーラー / `.zip` ポータブル · システムプロキシ、Wintun TUN、ポータブルモード、適応型トレイ & グローバルホットキー
- **macOS**（`Universal`）— `.dmg` インストーラー / `.zip` ポータブル · システムプロキシ & TUN、適応型メニューバー、iCloud Drive 同期 & グローバルホットキー
- **Linux**（`x64`, `arm64`）— `.deb`, `.rpm`, `.AppImage`, `PKGBUILD`, `.tar.gz` · `setcap` / サービス TUN、システムプロキシ、GTK3 シェル & グローバルホットキー
- **Android**（`arm64-v8a`, `armeabi-v7a`, `x86_64`）— `standard` & `fdroid` `.apk` · ホットスワップ対応アプリ別プロキシ、1×1 & ステータスウィジェット、クイック設定タイル
- **iOS**（`arm64`）— 未署名 `.ipa`（TrollStore / サイドロード）· Network Extension VPN、ウィジェット & iCloud Drive 同期（[ガイド](dev-docs/APPLE_DEVELOPMENT.md)）

> [!TIP]
> 公式バイナリは [GitHub Releases](https://github.com/Wmimo/Wmimo/releases) からダウンロードし、APK フィンガープリントと Wintun 署名については [SECURITY.md](SECURITY.md) で確認してください。

<a id="sec-features"></a>

## 主な機能

- **Mihomo `v1.19.36` コア** — Shadowsocks、VMess、VLESS（Reality）、Trojan、Hysteria 1/2、TUIC v5、WireGuard、SSH、Naive、Sudoku v2 に対応。バックグラウンド Isolate パースにより `5,000` ノードを `~163 ms` で処理します。
- **ダイナミックテーマ & 適応型レイアウト** — ライト & OLED ダークモード、12 種類のプリセットアクセントカラー + HSL スライダー + ライブプレビュー、自動テキストコントラスト調整、リアルタイム着色アプリ内ロゴ、折りたたみ / 自動コンパクト対応のデスクトップサイドバー。
- **マルチホップチェーンプロキシ** — `chain_proxies.json` に永続化される視覚的な `dialer-proxy` オーケストレーション（`Entry ➔ Transit ➔ Exit`）。サブスクリプション更新から独立して保持されます。
- **オーバーライド、JS スクリプト & プロファイルの安定性** — テンプレート作成、自動検出、シンタックスハイライト、`Ctrl/Cmd+S` 保存、計測付きドライランプレビュー、順序付きグローバルマルチスクリプトチェーンを備えた YAML & JS スクリプト（`main(config, profileName)`）。`.bak` リカバリ付きの `profiles.json` アトミック書き込み、ドラッグによる並べ替え、リアルタイムルール一致コアログ、5 MB ログローテーション。
- **診断 & スピードテスト** — 自動修復を備えた 5 ステップ並列 `NetCheck` パイプラインと、ライブ波形チャート、Ping / ジッター、CDN レイテンシバッジ付きのマルチストリーム `SpeedTest`。
- **同期 & ストリーミング更新** — プリステージされたアトミック復元を備えた WebDAV、iCloud Drive、ローカル / URL `.zip` バックアップ。ライブ進捗、キャンセル、SHA-256 検証対応のストリーミングアップデーター。
- **Android アプリ別プロキシ & 14 言語対応** — ライブ VPN ホットスワップと空ホワイトリスト保護を備えた許可 / ブロックリスト。**14 言語 × 1,141 キー**（`en`, `zh-CN`, `zh-TW`, `zh-HK`, `ja`, `ko`, `ru`, `de`, `es`, `fr`, `tr`, `pt`, `ar`, `fa`）。

<a id="sec-quickstart"></a>

## クイックスタート

1. **インストール** — [GitHub Releases](https://github.com/Wmimo/Wmimo/releases) からお使いの OS に合ったパッケージを取得します。
2. **インポート** — **サブスクリプション** を開き、Clash / Mihomo の URL を貼り付けるか、ローカルの YAML ファイルをインポートします。
3. **接続** — **概要** のマスタースイッチを切り替えてルーティングを開始します。

<details>
<summary><b>プラットフォーム別セットアップノート</b></summary>

- **Windows**：システムプロキシは管理者権限なしで利用できます。Wintun **TUN モード** を使用する場合は管理者として実行してください。`wmimo.exe` と同じフォルダに `portable` フォルダを作成すると、データを自己完結して保存できます。
- **Android**：初回接続時に VPN 権限を許可し、バックグラウンドで安定して動作させるために Wmimo を**バッテリー最適化**の対象外に設定してください。
- **macOS & Linux**：TUN を有効にすると、コアサービス認証（`osascript` / `pkexec`）が初回に 1 度だけ求められます。
- **iOS**：TrollStore または個人サイドロード用の未署名 `.ipa` です。詳細は [dev-docs/APPLE_DEVELOPMENT.md](dev-docs/APPLE_DEVELOPMENT.md) を参照してください。

</details>

<a id="sec-build"></a>

## ソースからビルド

[Flutter SDK](https://flutter.dev/docs/get-started/install)（`>= 3.35.0`）、[Dart SDK](https://dart.dev/get-dart)（`>= 3.12.2`）、および対象 OS 向けのネイティブツールチェーンが必要です。

```bash
git clone https://github.com/Wmimo/Wmimo.git && cd Wmimo
flutter pub get && dart run slang
dart run tool/download_all_cores.dart
flutter run

# リリースビルド
flutter build {windows|macos|linux} --release
flutter build apk --flavor standard --release
flutter build apk --flavor fdroid --dart-define=FDROID=true --release
```

<sub>ドキュメント：[Development Hub](dev-docs/DEVELOPMENT.md) · [Benchmarks](dev-docs/BENCHMARKS.md) · [F-Droid Guide](dev-docs/FDROID_SUBMISSION.md)</sub>

<a id="sec-security"></a>

## プライバシー、セキュリティ、ライセンス

- **ゼロテレメトリ** — アナリティクス、クラッシュレポート、広告 SDK を一切含まない完全ローカル実行です。詳細は [privacy_policy_ja.txt](assets/txts/privacy_policy_ja.txt) をご覧ください。
- **検証** — 公式 Android APK の SHA-256 フィンガープリントと Wintun に関する注意事項は [SECURITY.md](SECURITY.md) に記載されています。
- **ライセンス** — [GPL-3.0-or-later](LICENSE)。スタンドアロンの Rust ワークスペースクレートは [MIT](rust/LICENSE-MIT) または [Apache-2.0](rust/LICENSE-APACHE) のデュアルライセンスです。詳細は [THIRDPARTY_LICENSES.md](THIRDPARTY_LICENSES.md) をご覧ください。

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

[公式サイト](https://wmimo.buzz) · [Telegram チャンネル](https://t.me/wmimoapp) · [リリースチャンネル](https://t.me/WmimoReleases) · [GitHub Issues](https://github.com/Wmimo/Wmimo/issues) · [aisaniya@proton.me](mailto:aisaniya@proton.me)

<br />

<sub>
  <a href="https://github.com/GooRingX"><b>GooRingX (vowe)</b></a> · <a href="https://github.com/MetaCubeX/mihomo"><b>Mihomo (MetaCubeX)</b></a> · <a href="https://flutter.dev/"><b>Flutter</b></a> への感謝を込めて開発されています
</sub>

</div>
