<div align="center">

[**简体中文**](README.zh-CN.md) · [**English**](README.md) · [**繁體中文**](README.zh-TW.md) · [**繁體中文（香港）**](README.zh-HK.md) · [**日本語**](README.ja.md) · [**한국어**](README.ko.md) · [**Русский**](README.ru.md) · [**Español**](README.es.md) · [**Deutsch**](README.de.md) · [**Français**](README.fr.md) · [**Türkçe**](README.tr.md) · [**Português**](README.pt.md) · [**العربية**](README.ar.md) · [**فارسی**](README.fa.md)

<br />

<img src="assets/images/app_icon_256.png" width="88" height="88" alt="Logo Wmimo" />

# Wmimo

**Client proxy graphique Clash / Mihomo multiplateforme de nouvelle génération**

Développé avec Flutter et Mihomo (`v1.19.36`) — zéro télémétrie, interface et logo à thème dynamique, chaînage multi-sauts, diagnostics en temps réel et intégration native au système d'exploitation.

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
  <a href="https://github.com/Wmimo/Wmimo/releases"><b>Télécharger</b></a> ·
  <a href="#sec-platforms"><b>Plateformes</b></a> ·
  <a href="#sec-features"><b>Fonctionnalités</b></a> ·
  <a href="#sec-quickstart"><b>Démarrage rapide</b></a> ·
  <a href="#sec-build"><b>Compilation</b></a> ·
  <a href="#sec-security"><b>Confidentialité &amp; Licence</b></a> ·
  <a href="#sec-community"><b>Communauté</b></a>
</p>

<br />

<img src="docs/preview_themes.png" alt="Aperçu des thèmes clairs et sombres à accentuation dynamique de Wmimo" width="96%" />

<p><sub><em>Thèmes Clair &amp; OLED Sombre · Couleurs d'accentuation dynamiques &amp; logo teinté en temps réel · Barre latérale rétractable · Graphique de trafic en temps réel</em></sub></p>

</div>

---

<a id="sec-platforms"></a>

## Plateformes prises en charge

- **Windows** (`x64`, `arm64`) — Installateur `.exe` / Archive portable `.zip` · Proxy système, TUN Wintun, mode portable, zone de notification adaptative et raccourcis globaux
- **macOS** (`Universal`) — Installateur `.dmg` / Archive portable `.zip` · Proxy système et TUN, barre de menus adaptative, synchronisation iCloud Drive et raccourcis globaux
- **Linux** (`x64`, `arm64`) — `.deb`, `.rpm`, `.AppImage`, `PKGBUILD`, `.tar.gz` · TUN via `setcap` / service, proxy système, interface GTK3 et raccourcis globaux
- **Android** (`arm64-v8a`, `armeabi-v7a`, `x86_64`) — `.apk` `standard` et `fdroid` · Proxy par application avec bascule à chaud, widgets 1×1 et de statut, tuile de réglages rapides
- **iOS** (`arm64`) — `.ipa` non signé (TrollStore / Sideload) · VPN Network Extension, widgets et synchronisation iCloud Drive ([Guide](dev-docs/APPLE_DEVELOPMENT.md))

> [!TIP]
> Téléchargez les binaires officiels depuis [GitHub Releases](https://github.com/Wmimo/Wmimo/releases) et vérifiez les empreintes APK ainsi que les signatures Wintun dans [SECURITY.md](SECURITY.md).

<a id="sec-features"></a>

## Fonctionnalités principales

- **Cœur Mihomo `v1.19.36`** — Prend en charge Shadowsocks, VMess, VLESS (Reality), Trojan, Hysteria 1/2, TUIC v5, WireGuard, SSH, Naive et Sudoku v2 ; l'analyse en arrière-plan via Isolate traite `5 000` nœuds en `~163 ms`.
- **Thèmes dynamiques &amp; mise en page adaptative** — Modes Clair et OLED Sombre, 12 couleurs d'accentuation prédéfinies + curseurs HSL + aperçu en direct, contraste de texte automatique, logo teinté en temps réel dans l'application et barre latérale rétractable / auto-compacte sur ordinateur.
- **Chaînage proxy multi-sauts** — Orchestration visuelle de `dialer-proxy` (`Entrée ➔ Transit ➔ Sortie`) persistée dans `chain_proxies.json`, indépendamment des mises à jour d'abonnements.
- **Surcharges, scripts JS &amp; stabilité des profils** — Scripts YAML et JavaScript (`main(config, profileName)`) avec création à partir de modèles, détection automatique, coloration syntaxique, sauvegarde via `Ctrl/Cmd+S`, aperçu en simulation (dry-run) avec mesure du temps d'exécution et chaînage global ordonné de plusieurs scripts ; écritures atomiques de `profiles.json` avec récupération `.bak`, réorganisation par glisser-déposer, journaux du cœur filtrés par règles en temps réel et rotation des journaux à 5 Mo.
- **Diagnostics &amp; test de débit** — Pipeline concurrent `NetCheck` en 5 étapes avec réparation automatique, ainsi que `SpeedTest` multi-flux avec graphique de forme d'onde en direct, Ping/Jitter et badges de latence CDN.
- **Synchronisation &amp; mises à jour en flux** — Sauvegardes WebDAV, iCloud Drive et `.zip` local/URL avec restauration atomique pré-préparée ; mise à jour en streaming avec progression en temps réel, annulation et vérification SHA-256.
- **Proxy par application Android &amp; 14 langues** — Liste autorisée/bloquée avec bascule VPN à chaud et protection contre les listes blanches vides ; **14 langues × 1 141 clés** (`en`, `zh-CN`, `zh-TW`, `zh-HK`, `ja`, `ko`, `ru`, `de`, `es`, `fr`, `tr`, `pt`, `ar`, `fa`).

<a id="sec-quickstart"></a>

## Démarrage rapide

1. **Installer** — Téléchargez le paquet correspondant à votre système d'exploitation depuis [GitHub Releases](https://github.com/Wmimo/Wmimo/releases).
2. **Importer** — Ouvrez **Abonnements** et collez une URL Clash/Mihomo ou importez un fichier YAML local.
3. **Connecter** — Activez l'interrupteur principal dans **Aperçu** pour démarrer le routage.

<details>
<summary><b>Notes de configuration par plateforme</b></summary>

- **Windows** : le proxy système fonctionne sans élévation ; exécutez en tant qu'administrateur pour le **mode TUN** Wintun. Créez un dossier `portable` à côté de `wmimo.exe` pour un stockage autonome.
- **Android** : autorisez la permission VPN lors de la première connexion et excluez Wmimo de l'**optimisation de la batterie** pour un maintien fiable en arrière-plan.
- **macOS &amp; Linux** : l'activation du mode TUN demande une seule fois l'autorisation du service central (`osascript` / `pkexec`).
- **iOS** : fichier `.ipa` non signé pour TrollStore ou installation manuelle (sideload) ; consultez [dev-docs/APPLE_DEVELOPMENT.md](dev-docs/APPLE_DEVELOPMENT.md).

</details>

<a id="sec-build"></a>

## Compiler depuis les sources

Nécessite [Flutter SDK](https://flutter.dev/docs/get-started/install) (`>= 3.35.0`), [Dart SDK](https://dart.dev/get-dart) (`>= 3.12.2`) et la chaîne d'outils native de votre système cible.

```bash
git clone https://github.com/Wmimo/Wmimo.git && cd Wmimo
flutter pub get && dart run slang
dart run tool/download_all_cores.dart
flutter run

# Builds release
flutter build {windows|macos|linux} --release
flutter build apk --flavor standard --release
flutter build apk --flavor fdroid --dart-define=FDROID=true --release
```

<sub>Documentation : [Centre de développement](dev-docs/DEVELOPMENT.md) · [Benchmarks](dev-docs/BENCHMARKS.md) · [Guide F-Droid](dev-docs/FDROID_SUBMISSION.md)</sub>

<a id="sec-security"></a>

## Confidentialité, sécurité &amp; licence

- **Zéro télémétrie** — Exécution strictement locale, sans outil d'analyse, ni rapport de plantage, ni SDK publicitaire. Consultez [privacy_policy_en.txt](assets/txts/privacy_policy_en.txt).
- **Vérification** — Les empreintes SHA-256 officielles des APK Android et les avis Wintun sont documentés dans [SECURITY.md](SECURITY.md).
- **Licence** — [GPL-3.0-or-later](LICENSE). Les crates Rust autonomes du workspace sont sous double licence [MIT](rust/LICENSE-MIT) OU [Apache-2.0](rust/LICENSE-APACHE). Consultez [THIRDPARTY_LICENSES.md](THIRDPARTY_LICENSES.md).

## Historique des étoiles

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

[Site officiel](https://wmimo.buzz) · [Canal Telegram](https://t.me/wmimoapp) · [Canal des versions](https://t.me/WmimoReleases) · [GitHub Issues](https://github.com/Wmimo/Wmimo/issues) · [aisaniya@proton.me](mailto:aisaniya@proton.me)

<br />

<sub>
  Développé avec reconnaissance envers <a href="https://github.com/GooRingX"><b>GooRingX (vowe)</b></a> · <a href="https://github.com/MetaCubeX/mihomo"><b>Mihomo (MetaCubeX)</b></a> · <a href="https://flutter.dev/"><b>Flutter</b></a>
</sub>

</div>
