<div align="center">

[**简体中文**](README.zh-CN.md) · [**English**](README.md) · [**繁體中文**](README.zh-TW.md) · [**繁體中文（香港）**](README.zh-HK.md) · [**日本語**](README.ja.md) · [**한국어**](README.ko.md) · [**Русский**](README.ru.md) · [**Español**](README.es.md) · [**Deutsch**](README.de.md) · [**Français**](README.fr.md) · [**Türkçe**](README.tr.md) · [**Português**](README.pt.md) · [**العربية**](README.ar.md) · [**فارسی**](README.fa.md)

<br />

<img src="assets/images/app_icon_256.png" width="88" height="88" alt="Wmimo Logo" />

# Wmimo

**عميل وكيل Clash / Mihomo الرسومي متعدد المنصات من الجيل الجديد**

مبني باستخدام Flutter ونواة Mihomo (`v1.19.36`) — بدون أي تتبع، واجهة وشعار بسمات ديناميكية، وكيل متسلسل متعدد القفزات، تشخيص فوري للشبكة، وتكامل أصيل مع نظام التشغيل.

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
  <a href="https://github.com/Wmimo/Wmimo/releases"><b>التحميل</b></a> ·
  <a href="#sec-platforms"><b>المنصات</b></a> ·
  <a href="#sec-features"><b>المميزات</b></a> ·
  <a href="#sec-quickstart"><b>البدء السريع</b></a> ·
  <a href="#sec-build"><b>البناء</b></a> ·
  <a href="#sec-security"><b>الخصوصية والترخيص</b></a> ·
  <a href="#sec-community"><b>المجتمع</b></a>
</p>

<br />

<img src="docs/preview_themes.png" alt="Wmimo Light & Dark Accent Themes Showcase" width="96%" />

<p><sub><em>الوضع الفاتح ووضع OLED الداكن · ألوان تمييز ديناميكية وشعار متلون فورياً · شريط جانبي قابل للطي · رسم بياني حي لحركة البيانات</em></sub></p>

</div>

---

<a id="sec-platforms"></a>

## المنصات المدعومة

- **Windows** (`x64`, `arm64`) — مثبّت `.exe` / نسخة محمولة `.zip` · وكيل النظام، Wintun TUN، الوضع المحمول، أيقونة شريط مهام متكيفة واختصارات عامة
- **macOS** (`Universal`) — مثبّت `.dmg` / نسخة محمولة `.zip` · وكيل النظام وTUN، أيقونة شريط قوائم متكيفة، مزامنة iCloud Drive واختصارات عامة
- **Linux** (`x64`, `arm64`) — `.deb`, `.rpm`, `.AppImage`, `PKGBUILD`, `.tar.gz` · وضع TUN عبر `setcap` / الخدمة، وكيل النظام، واجهة GTK3 واختصارات عامة
- **Android** (`arm64-v8a`, `armeabi-v7a`, `x86_64`) — `.apk` بنكهتي `standard` و`fdroid` · تبديل فوري لوكيل التطبيقات، ودجات 1×1 والحالة، وإطار الإعدادات السريعة
- **iOS** (`arm64`) — ملف `.ipa` غير موقّع (TrollStore / Sideload) · نفق Network Extension VPN، ودجات ومزامنة iCloud Drive ([الدليل](dev-docs/APPLE_DEVELOPMENT.md))

> [!TIP]
> حمّل الملفات التنفيذية الرسمية من [GitHub Releases](https://github.com/Wmimo/Wmimo/releases) وتحقق من بصمات APK وتواقيع Wintun في [SECURITY.md](SECURITY.md).

<a id="sec-features"></a>

## أبرز المميزات

- **نواة Mihomo `v1.19.36`** — تدعم Shadowsocks وVMess وVLESS (Reality) وTrojan وHysteria 1/2 وTUIC v5 وWireGuard وSSH وNaive وSudoku v2؛ يعالج التحليل عبر Isolate في الخلفية `5,000` عقدة خلال `~163 ms`.
- **سمات ديناميكية وتخطيط متكيف** — الوضع الفاتح ووضع OLED الداكن، و12 لون تمييز جاهزاً + منزلقات HSL + معاينة حية، وتباين نص تلقائي، وشعار داخل التطبيق متلون فورياً، وشريط جانبي لسطح المكتب قابل للطي والتصغير التلقائي.
- **الوكيل المتسلسل متعدد القفزات** — تنظيم مرئي لـ `dialer-proxy` (`دخول ➔ عبور ➔ خروج`) محفوظ في `chain_proxies.json` بشكل مستقل عن تحديثات الاشتراكات.
- **التجاوزات ونصوص JS واستقرار الملفات** — نصوص YAML وJavaScript (`main(config, profileName)`) مع إنشاء القوالب، والكشف التلقائي، وتلوين الصياغة، والحفظ عبر `Ctrl/Cmd+S`، ومعاينة التجربة المسبقة مع قياس الوقت، وتسلسل عالمي مرتّب لعدة نصوص؛ كتابة ذرّية لـ `profiles.json` مع الاستعادة من `.bak`، وإعادة الترتيب بالسحب والإفلات، وسجلات نواة فورية مطابقة للقواعد، وتدوير السجلات عند 5 MB.
- **التشخيص واختبار السرعة** — مسار `NetCheck` متزامن من 5 خطوات مع إصلاح تلقائي، بالإضافة إلى اختبار سرعة متعدد التدفقات `SpeedTest` مع رسم بياني موجي حي وقياس Ping/Jitter وشارات زمن استجابة CDN.
- **المزامنة والتحديثات المتدفقة** — نسخ احتياطي عبر WebDAV وiCloud Drive وملفات `.zip` محلية أو عبر رابط مع استعادة ذرّية مسبقة التجهيز؛ محدّث متدفق بتقدم حي وإمكانية الإلغاء والتحقق عبر SHA-256.
- **وكيل التطبيقات لـ Android و14 لغة** — قائمة سماح/حظر مع تبديل فوري أثناء تشغيل VPN وحماية من القائمة البيضاء الفارغة؛ **14 لغة × 1,141 مفتاحاً** (`en`, `zh-CN`, `zh-TW`, `zh-HK`, `ja`, `ko`, `ru`, `de`, `es`, `fr`, `tr`, `pt`, `ar`, `fa`).

<a id="sec-quickstart"></a>

## البدء السريع

1. **التثبيت** — احصل على الحزمة المناسبة لنظامك من [GitHub Releases](https://github.com/Wmimo/Wmimo/releases).
2. **الاستيراد** — افتح قسم **الاشتراكات** والصق رابط Clash/Mihomo أو استورد ملف YAML محلياً.
3. **الاتصال** — فعّل المفتاح الرئيسي في صفحة **نظرة عامة** لبدء التوجيه.

<details>
<summary><b>ملاحظات إعداد المنصات</b></summary>

- **Windows**: يعمل وكيل النظام دون صلاحيات مسؤول؛ شغّل البرنامج كمسؤول لتفعيل **وضع TUN** عبر Wintun. أنشئ مجلد `portable` بجانب `wmimo.exe` للتخزين الذاتي المحمول.
- **Android**: اسمح بصلاحية VPN عند الاتصال الأول واستثنِ Wmimo من **تحسين البطارية** لضمان استمرار العمل في الخلفية بشكل موثوق.
- **macOS وLinux**: عند تفعيل TUN سيُطلب منك مرة واحدة تفويض خدمة النواة (`osascript` / `pkexec`).
- **iOS**: ملف `.ipa` غير موقّع لـ TrollStore أو التثبيت الجانبي الشخصي؛ راجع [dev-docs/APPLE_DEVELOPMENT.md](dev-docs/APPLE_DEVELOPMENT.md).

</details>

<a id="sec-build"></a>

## البناء من المصدر

يتطلب [Flutter SDK](https://flutter.dev/docs/get-started/install) (`>= 3.35.0`) و[Dart SDK](https://dart.dev/get-dart) (`>= 3.12.2`) وأدوات البناء الأصلية لنظام التشغيل المستهدف.

```bash
git clone https://github.com/Wmimo/Wmimo.git && cd Wmimo
flutter pub get && dart run slang
dart run tool/download_all_cores.dart
flutter run

# بناء الإصدارات
flutter build {windows|macos|linux} --release
flutter build apk --flavor standard --release
flutter build apk --flavor fdroid --dart-define=FDROID=true --release
```

<sub>التوثيق: [مركز التطوير](dev-docs/DEVELOPMENT.md) · [معايير الأداء](dev-docs/BENCHMARKS.md) · [دليل F-Droid](dev-docs/FDROID_SUBMISSION.md)</sub>

<a id="sec-security"></a>

## الخصوصية والأمان والترخيص

- **بدون تتبع** — تنفيذ محلي بالكامل بدون تحليلات أو تقارير أعطال أو حزم إعلانات. راجع [privacy_policy_ar.txt](assets/txts/privacy_policy_ar.txt).
- **التحقق** — بصمات SHA-256 الرسمية لملفات Android APK وإشعارات Wintun موثّقة في [SECURITY.md](SECURITY.md).
- **الترخيص** — [GPL-3.0-or-later](LICENSE). حزم مساحة عمل Rust المستقلة مرخّصة بشكل مزدوج بموجب [MIT](rust/LICENSE-MIT) أو [Apache-2.0](rust/LICENSE-APACHE). راجع [THIRDPARTY_LICENSES.md](THIRDPARTY_LICENSES.md).

## تاريخ النجوم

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

[الموقع الرسمي](https://wmimo.buzz) · [قناة Telegram](https://t.me/wmimoapp) · [قناة الإصدارات](https://t.me/WmimoReleases) · [GitHub Issues](https://github.com/Wmimo/Wmimo/issues) · [aisaniya@proton.me](mailto:aisaniya@proton.me)

<br />

<sub>
  بُني بكل تقدير لـ <a href="https://github.com/GooRingX"><b>GooRingX (vowe)</b></a> · <a href="https://github.com/MetaCubeX/mihomo"><b>Mihomo (MetaCubeX)</b></a> · <a href="https://flutter.dev/"><b>Flutter</b></a>
</sub>

</div>
