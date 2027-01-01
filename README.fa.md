<div align="center">

[**简体中文**](README.zh-CN.md) · [**English**](README.md) · [**繁體中文**](README.zh-TW.md) · [**繁體中文（香港）**](README.zh-HK.md) · [**日本語**](README.ja.md) · [**한국어**](README.ko.md) · [**Русский**](README.ru.md) · [**Español**](README.es.md) · [**Deutsch**](README.de.md) · [**Français**](README.fr.md) · [**Türkçe**](README.tr.md) · [**Português**](README.pt.md) · [**العربية**](README.ar.md) · [**فارسی**](README.fa.md)

<br />

<img src="assets/images/app_icon_256.png" width="88" height="88" alt="Wmimo Logo" />

# Wmimo

**کلاینت پروکسی گرافیکی چندپلتفرمی Clash / Mihomo نسل جدید**

ساخته‌شده با Flutter و Mihomo (`v1.19.36`) — بدون تله‌متری، رابط کاربری و لوگوی پویا، زنجیره‌سازی چندگامی، عیب‌یابی آنی و یکپارچگی بومی با سیستم‌عامل.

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
  <a href="https://github.com/Wmimo/Wmimo/releases"><b>دانلود</b></a> ·
  <a href="#sec-platforms"><b>پلتفرم‌ها</b></a> ·
  <a href="#sec-features"><b>ویژگی‌ها</b></a> ·
  <a href="#sec-quickstart"><b>شروع سریع</b></a> ·
  <a href="#sec-build"><b>ساخت از سورس</b></a> ·
  <a href="#sec-security"><b>حریم خصوصی و مجوز</b></a> ·
  <a href="#sec-community"><b>انجمن</b></a>
</p>

<br />

<img src="docs/preview_themes.png" alt="Wmimo Light & Dark Accent Themes Showcase" width="96%" />

<p><sub><em>پوسته‌های روشن و تاریک OLED · رنگ‌های تاکیدی پویا و لوگوی هم‌رنگ شونده زنده · نوار کناری جمع‌شونده · نمودار ترافیک آنی</em></sub></p>

</div>

---

<a id="sec-platforms"></a>

## پلتفرم‌های پشتیبانی‌شده

- **Windows** (`x64`, `arm64`) — نصاب `.exe` / نسخه پرتابل `.zip` · پروکسی سیستم، Wintun TUN، حالت پرتابل، آیکون سینی تطبیقی و کلیدهای میانبر سراسری
- **macOS** (`Universal`) — نصاب `.dmg` / نسخه پرتابل `.zip` · پروکسی سیستم و TUN، نوار منوی تطبیقی، همگام‌سازی iCloud Drive و کلیدهای میانبر سراسری
- **Linux** (`x64`, `arm64`) — `.deb`، `.rpm`، `.AppImage`، `PKGBUILD`، `.tar.gz` · حالت TUN از طریق `setcap` / سرویس، پروکسی سیستم، پوسته GTK3 و کلیدهای میانبر سراسری
- **Android** (`arm64-v8a`, `armeabi-v7a`, `x86_64`) — فایل‌های `.apk` نسخه `standard` و `fdroid` · پروکسی تفکیکی برنامه‌ها با تعویض زنده، ویجت‌های 1×1 و وضعیت، کاشی تنظیمات سریع
- **iOS** (`arm64`) — فایل `.ipa` امضانشده (TrollStore / نصب جانبی) · VPN با Network Extension، ویجت‌ها و همگام‌سازی iCloud Drive ([راهنما](dev-docs/APPLE_DEVELOPMENT.md))

> [!TIP]
> نسخه‌های رسمی را از [GitHub Releases](https://github.com/Wmimo/Wmimo/releases) دانلود کنید و اثرانگشت APK و امضای Wintun را در [SECURITY.md](SECURITY.md) بررسی نمایید.

<a id="sec-features"></a>

## ویژگی‌های برجسته

- **هسته Mihomo `v1.19.36`** — پشتیبانی از Shadowsocks، VMess، VLESS (Reality)، Trojan، Hysteria 1/2، TUIC v5، WireGuard، SSH، Naive و Sudoku v2؛ تجزیه پس‌زمینه در Isolate برای `5,000` نود در حدود `~163 ms`.
- **پوسته‌های پویا و چیدمان تطبیقی** — حالت‌های روشن و تاریک OLED، ۱۲ رنگ تاکیدی پیش‌فرض + اسلایدرهای HSL + پیش‌نمایش زنده، کنتراست خودکار متن، لوگوی داخلی هم‌رنگ‌شونده زنده و نوار کناری دسکتاپ جمع‌شونده / خودکار فشرده.
- **پروکسی زنجیره‌ای چندگامی** — چینش بصری `dialer-proxy` (`ورودی ➔ میانی ➔ خروجی`) ذخیره‌شده در `chain_proxies.json`، مستقل از به‌روزرسانی اشتراک‌ها.
- **بازنویسی‌ها، اسکریپت‌های JS و پایداری پروفایل** — اسکریپت‌های YAML و JavaScript (`main(config, profileName)`) با ساخت قالب، تشخیص خودکار، برجسته‌سازی نحو، ذخیره با `Ctrl/Cmd+S`، پیش‌نمایش آزمایشی با زمان‌سنجی و زنجیره‌سازی مرتب چنداسکریپتی سراسری؛ نوشتن اتمی `profiles.json` با بازیابی `.bak`، جابه‌جایی با کشیدن و رها کردن، لاگ‌های آنی هسته با تطبیق قانون و چرخش لاگ ۵ مگابایتی.
- **عیب‌یابی و تست سرعت** — خط لوله هم‌زمان ۵مرحله‌ای `NetCheck` با ترمیم خودکار، به‌همراه `SpeedTest` چندجریانی با نمودار موجی زنده، Ping/Jitter و نشانگرهای تأخیر CDN.
- **همگام‌سازی و به‌روزرسانی جریانی** — پشتیبان‌گیری WebDAV، iCloud Drive و فایل `.zip` محلی/آدرس اینترنتی با بازیابی اتمی پیش‌چیده؛ به‌روزرسان‌گر جریانی با پیشرفت زنده، امکان لغو و راستی‌آزمایی SHA-256.
- **پروکسی برنامه‌محور اندروید و ۱۴ زبان** — لیست مجاز/مسدود با تعویض زنده VPN و محافظت از لیست سفید خالی؛ **۱۴ زبان × ۱٬۱۴۱ کلید** (`en`, `zh-CN`, `zh-TW`, `zh-HK`, `ja`, `ko`, `ru`, `de`, `es`, `fr`, `tr`, `pt`, `ar`, `fa`).

<a id="sec-quickstart"></a>

## شروع سریع

1. **نصب** — بسته متناسب با سیستم‌عامل خود را از [GitHub Releases](https://github.com/Wmimo/Wmimo/releases) دریافت کنید.
2. **درون‌ریزی** — بخش **اشتراک‌ها (Subscriptions)** را باز کرده و لینک Clash/Mihomo را جای‌گذاری کنید یا یک فایل محلی YAML وارد نمایید.
3. **اتصال** — کلید اصلی را در بخش **نمای کلی (Overview)** روشن کنید تا مسیریابی آغاز شود.

<details>
<summary><b>نکات راه‌اندازی پلتفرم‌ها</b></summary>

- **Windows**: پروکسی سیستم بدون دسترسی مدیر کار می‌کند؛ برای **حالت TUN** مبتنی بر Wintun برنامه را با دسترسی مدیر اجرا کنید. برای ذخیره‌سازی خودکفا، پوشه‌ای با نام `portable` کنار `wmimo.exe` بسازید.
- **Android**: هنگام اولین اتصال مجوز VPN را تایید کنید و برای حفظ پایداری در پس‌زمینه، Wmimo را از **بهینه‌سازی باتری** مستثنی نمایید.
- **macOS و Linux**: فعال‌سازی TUN یک بار درخواست مجوز سرویس هسته را نمایش می‌دهد (`osascript` / `pkexec`).
- **iOS**: فایل `.ipa` امضانشده برای TrollStore یا نصب جانبی شخصی؛ به [dev-docs/APPLE_DEVELOPMENT.md](dev-docs/APPLE_DEVELOPMENT.md) مراجعه کنید.

</details>

<a id="sec-build"></a>

## ساخت از سورس

نیازمند [Flutter SDK](https://flutter.dev/docs/get-started/install) (`>= 3.35.0`)، [Dart SDK](https://dart.dev/get-dart) (`>= 3.12.2`) و ابزارهای ساخت بومی سیستم‌عامل هدف است.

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

<sub>مستندات: [مرکز توسعه](dev-docs/DEVELOPMENT.md) · [بنچمارک‌ها](dev-docs/BENCHMARKS.md) · [راهنمای F-Droid](dev-docs/FDROID_SUBMISSION.md)</sub>

<a id="sec-security"></a>

## حریم خصوصی، امنیت و مجوز

- **بدون تله‌متری** — اجرای کاملاً محلی بدون ابزارهای تحلیل، گزارش خطا یا SDKهای تبلیغاتی. مشاهده [privacy_policy_fa.txt](assets/txts/privacy_policy_fa.txt).
- **راستی‌آزمایی** — اثرانگشت‌های رسمی SHA-256 برای APK اندروید و اعلان‌های Wintun در [SECURITY.md](SECURITY.md) مستند شده‌اند.
- **مجوز** — [GPL-3.0-or-later](LICENSE). بسته‌های مستقل فضای کاری Rust تحت مجوز دوگانه [MIT](rust/LICENSE-MIT) یا [Apache-2.0](rust/LICENSE-APACHE) منتشر می‌شوند. مشاهده [THIRDPARTY_LICENSES.md](THIRDPARTY_LICENSES.md).

## تاریخچه ستاره‌ها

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

[وب‌سایت رسمی](https://wmimo.buzz) · [کانال تلگرام](https://t.me/wmimoapp) · [کانال انتشار نسخه‌ها](https://t.me/WmimoReleases) · [مسائل گیت‌هاب](https://github.com/Wmimo/Wmimo/issues) · [aisaniya@proton.me](mailto:aisaniya@proton.me)

<br />

<sub>
  ساخته‌شده با قدردانی از <a href="https://github.com/GooRingX"><b>GooRingX (vowe)</b></a> · <a href="https://github.com/MetaCubeX/mihomo"><b>Mihomo (MetaCubeX)</b></a> · <a href="https://flutter.dev/"><b>Flutter</b></a>
</sub>

</div>
