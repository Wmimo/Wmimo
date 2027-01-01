<div align="center">

[**简体中文**](README.zh-CN.md) · [**English**](README.md) · [**繁體中文**](README.zh-TW.md) · [**繁體中文（香港）**](README.zh-HK.md) · [**日本語**](README.ja.md) · [**한국어**](README.ko.md) · [**Русский**](README.ru.md) · [**Español**](README.es.md) · [**Deutsch**](README.de.md) · [**Français**](README.fr.md) · [**Türkçe**](README.tr.md) · [**Português**](README.pt.md) · [**العربية**](README.ar.md) · [**فارسی**](README.fa.md)

<br />

<img src="assets/images/app_icon_256.png" width="88" height="88" alt="Wmimo Logo" />

# Wmimo

**Кроссплатформенный GUI-прокси-клиент Clash / Mihomo нового поколения**

Создан на Flutter и Mihomo (`v1.19.36`) — ноль телеметрии, динамические темы и логотип, многошаговые цепочки прокси, диагностика в реальном времени и нативная интеграция с ОС.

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
  <a href="https://github.com/Wmimo/Wmimo/releases"><b>Скачать</b></a> ·
  <a href="#sec-platforms"><b>Платформы</b></a> ·
  <a href="#sec-features"><b>Возможности</b></a> ·
  <a href="#sec-quickstart"><b>Быстрый старт</b></a> ·
  <a href="#sec-build"><b>Сборка</b></a> ·
  <a href="#sec-security"><b>Приватность и лицензия</b></a> ·
  <a href="#sec-community"><b>Сообщество</b></a>
</p>

<br />

<img src="docs/preview_themes.png" alt="Wmimo Light & Dark Accent Themes Showcase" width="96%" />

<p><sub><em>Светлая и OLED тёмная темы · Динамические акцентные цвета и логотип с живым оттенком · Сворачиваемая боковая панель · График трафика в реальном времени</em></sub></p>

</div>

---

<a id="sec-platforms"></a>

## Поддерживаемые платформы

- **Windows** (`x64`, `arm64`) — установщик `.exe` / портативный `.zip` · Системный прокси, Wintun TUN, портативный режим, адаптивный трей и глобальные горячие клавиши
- **macOS** (`Universal`) — установщик `.dmg` / портативный `.zip` · Системный прокси и TUN, адаптивная строка меню, синхронизация iCloud Drive и глобальные горячие клавиши
- **Linux** (`x64`, `arm64`) — `.deb`, `.rpm`, `.AppImage`, `PKGBUILD`, `.tar.gz` · TUN через `setcap` / службу, системный прокси, оболочка GTK3 и глобальные горячие клавиши
- **Android** (`arm64-v8a`, `armeabi-v7a`, `x86_64`) — `standard` и `fdroid` `.apk` · Прокси для отдельных приложений с горячим переключением, виджеты 1×1 и статуса, плитка быстрых настроек
- **iOS** (`arm64`) — неподписанный `.ipa` (TrollStore / Sideload) · Network Extension VPN, виджеты и синхронизация iCloud Drive ([Руководство](dev-docs/APPLE_DEVELOPMENT.md))

> [!TIP]
> Скачивайте официальные сборки из [GitHub Releases](https://github.com/Wmimo/Wmimo/releases) и проверяйте отпечатки APK и подписи Wintun в [SECURITY.md](SECURITY.md).

<a id="sec-features"></a>

## Основные возможности

- **Ядро Mihomo `v1.19.36`** — Поддерживает Shadowsocks, VMess, VLESS (Reality), Trojan, Hysteria 1/2, TUIC v5, WireGuard, SSH, Naive и Sudoku v2; фоновый парсинг в Isolate обрабатывает `5 000` узлов за `~163 мс`.
- **Динамические темы и адаптивный интерфейс** — Светлый и OLED тёмный режимы, 12 предустановленных акцентных цветов + ползунки HSL + предпросмотр в реальном времени, автоматический контраст текста, логотип с живым оттенком и сворачиваемая / автокомпактная боковая панель для десктопа.
- **Многошаговые цепочки прокси** — Визуальная оркестрация `dialer-proxy` (`Вход ➔ Транзит ➔ Выход`), сохраняемая в `chain_proxies.json` независимо от обновлений подписок.
- **Переопределения, JS-скрипты и стабильность профилей** — YAML- и JavaScript-скрипты (`main(config, profileName)`) с созданием шаблонов, автоопределением, подсветкой синтаксиса, сохранением по `Ctrl/Cmd+S`, тестовым запуском с замером времени и упорядоченной глобальной цепочкой скриптов; атомарная запись `profiles.json` с восстановлением из `.bak`, перетаскивание для сортировки, логи ядра с сопоставлением правил в реальном времени и ротацией по 5 МБ.
- **Диагностика и тест скорости** — Параллельный 5-шаговый конвейер `NetCheck` с автоисправлением, а также многопоточный `SpeedTest` с живым графиком волны, Ping/Jitter и значками задержки CDN.
- **Синхронизация и потоковые обновления** — Резервные копии в WebDAV, iCloud Drive и локальные/URL `.zip` с предварительным атомарным восстановлением; потоковый загрузчик обновлений с живым прогрессом, отменой и проверкой SHA-256.
- **Прокси для отдельных приложений Android и 14 языков** — Белый/чёрный список с горячим переключением VPN и защитой от пустого белого списка; **14 языков × 1 141 ключей** (`en`, `zh-CN`, `zh-TW`, `zh-HK`, `ja`, `ko`, `ru`, `de`, `es`, `fr`, `tr`, `pt`, `ar`, `fa`).

<a id="sec-quickstart"></a>

## Быстрый старт

1. **Установка** — Скачайте пакет для вашей ОС из [GitHub Releases](https://github.com/Wmimo/Wmimo/releases).
2. **Импорт** — Откройте **Подписки** и вставьте URL Clash/Mihomo или импортируйте локальный YAML-файл.
3. **Подключение** — Включите главный переключатель на странице **Обзор**, чтобы начать маршрутизацию.

<details>
<summary><b>Примечания по настройке платформ</b></summary>

- **Windows**: Системный прокси работает без повышения прав; для **режима TUN** (Wintun) запустите от имени администратора. Создайте папку `portable` рядом с `wmimo.exe` для автономного хранения данных.
- **Android**: Разрешите доступ к VPN при первом подключении и исключите Wmimo из **Оптимизации батареи** для стабильной работы в фоне.
- **macOS и Linux**: При включении TUN один раз запрашивается авторизация службы ядра (`osascript` / `pkexec`).
- **iOS**: Неподписанный `.ipa` для TrollStore или личного Sideloading; см. [dev-docs/APPLE_DEVELOPMENT.md](dev-docs/APPLE_DEVELOPMENT.md).

</details>

<a id="sec-build"></a>

## Сборка из исходников

Требуются [Flutter SDK](https://flutter.dev/docs/get-started/install) (`>= 3.35.0`), [Dart SDK](https://dart.dev/get-dart) (`>= 3.12.2`) и нативный тулчейн для вашей целевой ОС.

```bash
git clone https://github.com/Wmimo/Wmimo.git && cd Wmimo
flutter pub get && dart run slang
dart run tool/download_all_cores.dart
flutter run

# Релизные сборки
flutter build {windows|macos|linux} --release
flutter build apk --flavor standard --release
flutter build apk --flavor fdroid --dart-define=FDROID=true --release
```

<sub>Документация: [Development Hub](dev-docs/DEVELOPMENT.md) · [Бенчмарки](dev-docs/BENCHMARKS.md) · [Руководство F-Droid](dev-docs/FDROID_SUBMISSION.md)</sub>

<a id="sec-security"></a>

## Приватность, безопасность и лицензия

- **Ноль телеметрии** — Строго локальное выполнение без аналитики, отчётов о сбоях и рекламных SDK. См. [privacy_policy_ru.txt](assets/txts/privacy_policy_ru.txt).
- **Проверка** — Официальные отпечатки SHA-256 для Android APK и уведомления Wintun указаны в [SECURITY.md](SECURITY.md).
- **Лицензия** — [GPL-3.0-or-later](LICENSE). Отдельные крейты рабочего пространства Rust имеют двойную лицензию [MIT](rust/LICENSE-MIT) или [Apache-2.0](rust/LICENSE-APACHE). См. [THIRDPARTY_LICENSES.md](THIRDPARTY_LICENSES.md).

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

[Официальный сайт](https://wmimo.buzz) · [Канал Telegram](https://t.me/wmimoapp) · [Канал релизов](https://t.me/WmimoReleases) · [GitHub Issues](https://github.com/Wmimo/Wmimo/issues) · [aisaniya@proton.me](mailto:aisaniya@proton.me)

<br />

<sub>
  Создано с благодарностью к <a href="https://github.com/GooRingX"><b>GooRingX (vowe)</b></a> · <a href="https://github.com/MetaCubeX/mihomo"><b>Mihomo (MetaCubeX)</b></a> · <a href="https://flutter.dev/"><b>Flutter</b></a>
</sub>

</div>
