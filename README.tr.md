<div align="center">

[**简体中文**](README.zh-CN.md) · [**English**](README.md) · [**繁體中文**](README.zh-TW.md) · [**繁體中文（香港）**](README.zh-HK.md) · [**日本語**](README.ja.md) · [**한국어**](README.ko.md) · [**Русский**](README.ru.md) · [**Español**](README.es.md) · [**Deutsch**](README.de.md) · [**Français**](README.fr.md) · [**Türkçe**](README.tr.md) · [**Português**](README.pt.md) · [**العربية**](README.ar.md) · [**فارسی**](README.fa.md)

<br />

<img src="assets/images/app_icon_256.png" width="88" height="88" alt="Wmimo Logo" />

# Wmimo

**Yeni Nesil Çapraz Platform Clash / Mihomo GUI Proxy İstemcisi**

Flutter ve Mihomo (`v1.19.36`) ile geliştirildi — sıfır telemetri, dinamik temalı arayüz ve logo, çok atlamalı zincirleme, gerçek zamanlı tanılama ve yerel işletim sistemi entegrasyonu.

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
  <a href="https://github.com/Wmimo/Wmimo/releases"><b>İndir</b></a> ·
  <a href="#sec-platforms"><b>Platformlar</b></a> ·
  <a href="#sec-features"><b>Özellikler</b></a> ·
  <a href="#sec-quickstart"><b>Hızlı Başlangıç</b></a> ·
  <a href="#sec-build"><b>Derleme</b></a> ·
  <a href="#sec-security"><b>Gizlilik ve Lisans</b></a> ·
  <a href="#sec-community"><b>Topluluk</b></a>
</p>

<br />

<img src="docs/preview_themes.png" alt="Wmimo Açık ve Koyu Vurgu Temaları Vitrini" width="96%" />

<p><sub><em>Açık ve OLED Koyu temalar · Dinamik vurgu renkleri ve canlı renklendirilen logo · Daraltılabilir kenar çubuğu · Gerçek zamanlı trafik grafiği</em></sub></p>

</div>

---

<a id="sec-platforms"></a>

## Desteklenen Platformlar

- **Windows** (`x64`, `arm64`) — `.exe` Yükleyici / `.zip` Taşınabilir · Sistem Proxy'si, Wintun TUN, Taşınabilir Mod, uyarlanabilir Sistem Tepsisi ve Genel Kısayollar
- **macOS** (`Universal`) — `.dmg` Yükleyici / `.zip` Taşınabilir · Sistem Proxy'si ve TUN, uyarlanabilir Menü Çubuğu, iCloud Drive eşitleme ve Genel Kısayollar
- **Linux** (`x64`, `arm64`) — `.deb`, `.rpm`, `.AppImage`, `PKGBUILD`, `.tar.gz` · `setcap` / servis TUN, Sistem Proxy'si, GTK3 kabuğu ve Genel Kısayollar
- **Android** (`arm64-v8a`, `armeabi-v7a`, `x86_64`) — `standard` ve `fdroid` `.apk` · Çalışırken değiştirilebilir Uygulama Bazlı Proxy, 1×1 ve Durum Widget'ları, Hızlı Ayarlar Kutucuğu
- **iOS** (`arm64`) — İmzasız `.ipa` (TrollStore / Sideload) · Network Extension VPN, Widget'lar ve iCloud Drive eşitleme ([Kılavuz](dev-docs/APPLE_DEVELOPMENT.md))

> [!TIP]
> Resmi ikili dosyaları [GitHub Releases](https://github.com/Wmimo/Wmimo/releases) sayfasından indirin ve APK parmak izleri ile Wintun imzalarını [SECURITY.md](SECURITY.md) üzerinden doğrulayın.

<a id="sec-features"></a>

## Öne Çıkan Özellikler

- **Mihomo `v1.19.36` Çekirdeği** — Shadowsocks, VMess, VLESS (Reality), Trojan, Hysteria 1/2, TUIC v5, WireGuard, SSH, Naive ve Sudoku v2 protokollerini destekler; arka planda Isolate ayrıştırma ile `5.000` düğümü `~163 ms` içinde işler.
- **Dinamik Temalar ve Uyarlanabilir Düzen** — Açık ve OLED Koyu modlar, 12 ön tanımlı vurgu rengi + HSL kaydırıcıları + canlı önizleme, otomatik metin kontrastı, canlı renklendirilen uygulama içi logo ve daraltılabilir / otomatik kompakt masaüstü kenar çubuğu.
- **Çok Atlamalı Zincir Proxy** — Abonelik güncellemelerinden bağımsız olarak `chain_proxies.json` dosyasında saklanan görsel `dialer-proxy` orkestrasyonu (`Giriş ➔ Geçiş ➔ Çıkış`).
- **Geçersiz Kılmalar, JS Betikleri ve Profil Kararlılığı** — Şablon oluşturma, otomatik algılama, sözdizimi vurgulama, `Ctrl/Cmd+S` ile kaydetme, süre ölçümüyle deneme çalıştırması (dry-run) önizlemesi ve sıralı genel çoklu betik zincirleme özelliklerine sahip YAML ve JavaScript betikleri (`main(config, profileName)`); `.bak` kurtarmalı atomik `profiles.json` yazımları, sürükle-bırak ile yeniden sıralama, gerçek zamanlı kural eşleşmeli Çekirdek Günlükleri ve 5 MB günlük döndürme.
- **Tanılama ve Hız Testi** — Otomatik onarımlı eşzamanlı 5 adımlı `NetCheck` işlem hattı ve canlı dalga formu grafiği, Ping/Jitter ile CDN gecikme rozetlerine sahip çok akışlı `SpeedTest`.
- **Eşitleme ve Akışlı Güncellemeler** — Önceden hazırlanmış atomik geri yüklemeye sahip WebDAV, iCloud Drive ve yerel/URL `.zip` yedeklemeleri; canlı ilerleme, iptal ve SHA-256 doğrulamalı akışlı güncelleyici.
- **Android Uygulama Bazlı Proxy ve 14 Dil** — Canlı VPN sıcak geçişi ve boş beyaz liste korumasına sahip izin/engelleme listesi; **14 dil × 1.141 anahtar** (`en`, `zh-CN`, `zh-TW`, `zh-HK`, `ja`, `ko`, `ru`, `de`, `es`, `fr`, `tr`, `pt`, `ar`, `fa`).

<a id="sec-quickstart"></a>

## Hızlı Başlangıç

1. **Kurun** — İşletim sisteminize uygun paketi [GitHub Releases](https://github.com/Wmimo/Wmimo/releases) sayfasından edinin.
2. **İçe Aktarın** — **Abonelikler** bölümünü açın ve bir Clash/Mihomo URL'si yapıştırın veya yerel bir YAML dosyasını içe aktarın.
3. **Bağlanın** — Yönlendirmeyi başlatmak için **Genel Bakış** ekranındaki ana anahtarı açın.

<details>
<summary><b>Platform Kurulum Notları</b></summary>

- **Windows**: Sistem Proxy'si yükseltilmiş yetki olmadan çalışır; Wintun **TUN Modu** için yönetici olarak çalıştırın. Bağımsız depolama için `wmimo.exe` dosyasının yanında bir `portable` klasörü oluşturun.
- **Android**: İlk bağlantıda VPN iznini verin ve güvenilir arka plan çalışması için Wmimo'yu **Pil Optimizasyonu** dışında tutun.
- **macOS ve Linux**: TUN'u etkinleştirdiğinizde çekirdek servis yetkilendirmesi için bir kez onay istenir (`osascript` / `pkexec`).
- **iOS**: TrollStore veya kişisel sideloading için imzasız `.ipa`; bkz. [dev-docs/APPLE_DEVELOPMENT.md](dev-docs/APPLE_DEVELOPMENT.md).

</details>

<a id="sec-build"></a>

## Kaynak Koddan Derleme

[Flutter SDK](https://flutter.dev/docs/get-started/install) (`>= 3.35.0`), [Dart SDK](https://dart.dev/get-dart) (`>= 3.12.2`) ve hedef işletim sisteminiz için yerel araç zinciri gerektirir.

```bash
git clone https://github.com/Wmimo/Wmimo.git && cd Wmimo
flutter pub get && dart run slang
dart run tool/download_all_cores.dart
flutter run

# Sürüm (release) derlemeleri
flutter build {windows|macos|linux} --release
flutter build apk --flavor standard --release
flutter build apk --flavor fdroid --dart-define=FDROID=true --release
```

<sub>Belgeler: [Geliştirme Merkezi](dev-docs/DEVELOPMENT.md) · [Karşılaştırmalar](dev-docs/BENCHMARKS.md) · [F-Droid Kılavuzu](dev-docs/FDROID_SUBMISSION.md)</sub>

<a id="sec-security"></a>

## Gizlilik, Güvenlik ve Lisans

- **Sıfır Telemetri** — Analiz, çökme raporlama veya reklam SDK'sı olmadan tamamen yerel çalışma. Bkz. [privacy_policy_en.txt](assets/txts/privacy_policy_en.txt).
- **Doğrulama** — Resmi Android APK SHA-256 parmak izleri ve Wintun bildirimleri [SECURITY.md](SECURITY.md) dosyasında belgelenmiştir.
- **Lisans** — [GPL-3.0-or-later](LICENSE). Bağımsız Rust workspace crate'leri [MIT](rust/LICENSE-MIT) VEYA [Apache-2.0](rust/LICENSE-APACHE) altında çift lisanslıdır. Bkz. [THIRDPARTY_LICENSES.md](THIRDPARTY_LICENSES.md).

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

[Resmi Web Sitesi](https://wmimo.buzz) · [Telegram Kanalı](https://t.me/wmimoapp) · [Sürüm Kanalı](https://t.me/WmimoReleases) · [GitHub Issues](https://github.com/Wmimo/Wmimo/issues) · [aisaniya@proton.me](mailto:aisaniya@proton.me)

<br />

<sub>
  <a href="https://github.com/GooRingX"><b>GooRingX (vowe)</b></a> · <a href="https://github.com/MetaCubeX/mihomo"><b>Mihomo (MetaCubeX)</b></a> · <a href="https://flutter.dev/"><b>Flutter</b></a> projelerine teşekkürle geliştirildi
</sub>

</div>
