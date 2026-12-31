///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsFr with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsFr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.fr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <fr>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	late final TranslationsFr _root = this; // ignore: unused_field

	@override 
	TranslationsFr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsFr(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$WelcomeLanguageScreen$fr WelcomeLanguageScreen = _Translations$WelcomeLanguageScreen$fr._(_root);
	@override late final _Translations$BackupAndSyncWebdavScreen$fr BackupAndSyncWebdavScreen = _Translations$BackupAndSyncWebdavScreen$fr._(_root);
	@override late final _Translations$LaunchFailedScreen$fr LaunchFailedScreen = _Translations$LaunchFailedScreen$fr._(_root);
	@override late final _Translations$PerAppAndroidScreen$fr PerAppAndroidScreen = _Translations$PerAppAndroidScreen$fr._(_root);
	@override late final _Translations$UserAgreementScreen$fr UserAgreementScreen = _Translations$UserAgreementScreen$fr._(_root);
	@override late final _Translations$VersionUpdateScreen$fr VersionUpdateScreen = _Translations$VersionUpdateScreen$fr._(_root);
	@override late final _Translations$NetCheckScreen$fr NetCheckScreen = _Translations$NetCheckScreen$fr._(_root);
	@override late final _Translations$SpeedTestScreen$fr SpeedTestScreen = _Translations$SpeedTestScreen$fr._(_root);
	@override late final _Translations$loginScreen$fr loginScreen = _Translations$loginScreen$fr._(_root);
	@override late final _Translations$main$fr main = _Translations$main$fr._(_root);
	@override late final _Translations$meta$fr meta = _Translations$meta$fr._(_root);
	@override late final _Translations$permission$fr permission = _Translations$permission$fr._(_root);
	@override late final _Translations$tls$fr tls = _Translations$tls$fr._(_root);
	@override late final _Translations$tun$fr tun = _Translations$tun$fr._(_root);
	@override late final _Translations$dns$fr dns = _Translations$dns$fr._(_root);
	@override late final _Translations$sniffer$fr sniffer = _Translations$sniffer$fr._(_root);
	@override late final _Translations$profilePatchMode$fr profilePatchMode = _Translations$profilePatchMode$fr._(_root);
	@override String get protocolSniff => 'Analyse de protocole';
	@override String get protocolSniffOverrideDestination => 'Le nom de domaine détecté remplace l\'adresse cible de la connexion';
	@override String get edgeRuntimeNotInstalled => 'L\'appareil actuel n\'a pas installé l\'environnement d\'exécution Edge WebView2, la page ne peut donc pas s\'afficher. Veuillez télécharger et installer Edge WebView2 Runtime (x64), redémarrer l\'application et réessayer.';
	@override Map<String, String> get locales => {
		'en': 'English',
		'zh-CN': '简体中文',
		'zh-TW': '繁體中文',
		'ja': '日本語',
		'ko': '한국어',
		'ar': 'العربية',
		'ru': 'Русский',
		'fa': 'فارسی',
		'es': 'Español',
		'de': 'Deutsch',
		'fr': 'Français',
		'tr': 'Türkçe',
		'pt': 'Português',
		'zh-HK': '繁體中文（香港）',
	};
	@override late final _Translations$hotkeys$fr hotkeys = _Translations$hotkeys$fr._(_root);
	@override late final _Translations$chain_proxy$fr chain_proxy = _Translations$chain_proxy$fr._(_root);
	@override late final _Translations$widget$fr widget = _Translations$widget$fr._(_root);
	@override late final _Translations$script$fr script = _Translations$script$fr._(_root);
	@override late final _Translations$settingTips$fr settingTips = _Translations$settingTips$fr._(_root);
	@override late final _Translations$uiCustom$fr uiCustom = _Translations$uiCustom$fr._(_root);
}

// Path: WelcomeLanguageScreen
class _Translations$WelcomeLanguageScreen$fr implements Translations$WelcomeLanguageScreen$en {
	_Translations$WelcomeLanguageScreen$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get welcomeTitle => 'Bienvenue dans Wmimo';
	@override String get selectLanguage => 'Choisir la langue';
	@override String get subtitle => 'Veuillez sélectionner votre langue préférée. Vous pourrez la modifier à tout moment dans les paramètres.';
	@override String get start => 'Commencer';
}

// Path: BackupAndSyncWebdavScreen
class _Translations$BackupAndSyncWebdavScreen$fr implements Translations$BackupAndSyncWebdavScreen$en {
	_Translations$BackupAndSyncWebdavScreen$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get webdavServerUrl => 'URL du serveur';
	@override String get webdavRequired => 'Ne peut pas être vide';
	@override String get webdavLoginFailed => 'Échec de la connexion :';
	@override String get webdavListFailed => 'Impossible de récupérer la liste des fichiers :';
	@override String get noBackupsYet => 'Aucune sauvegarde cloud pour le moment. Appuyez sur Téléverser ci-dessus pour en créer une.';
	@override String deleteConfirm({required Object name}) => 'Supprimer définitivement la sauvegarde cloud [${name}] ?';
	@override String get backupSuccess => 'Sauvegarde téléversée avec succès';
}

// Path: LaunchFailedScreen
class _Translations$LaunchFailedScreen$fr implements Translations$LaunchFailedScreen$en {
	_Translations$LaunchFailedScreen$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get invalidProcess => 'L\'application n\'a pas pu démarrer [Nom de processus invalide], veuillez la réinstaller dans un répertoire séparé';
	@override String get invalidProfile => 'L\'application n\'a pas pu démarrer [Impossible d\'accéder au profil], veuillez la réinstaller';
	@override String get invalidVersion => 'L\'application n\'a pas pu démarrer [Version invalide], veuillez la réinstaller';
	@override String get systemVersionLow => 'L\'application n\'a pas pu démarrer [Version du système trop ancienne]';
	@override String get invalidInstallPath => 'Le chemin d\'installation est invalide, veuillez réinstaller l\'application dans un chemin valide';
}

// Path: PerAppAndroidScreen
class _Translations$PerAppAndroidScreen$fr implements Translations$PerAppAndroidScreen$en {
	_Translations$PerAppAndroidScreen$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Proxy par application';
	@override String get whiteListMode => 'Mode liste blanche';
	@override String get whiteListModeTip => 'Activé : seules les applications cochées utilisent le proxy ; désactivé : seules les applications non cochées utilisent le proxy';
	@override String get manualAddPackage => 'Ajouter un nom de paquet manuellement';
	@override String get manualAddPackageHint => 'Saisissez les noms de paquets à faire passer par le proxy (plusieurs autorisés, séparés par des espaces, des virgules ou des sauts de ligne, ex. : org.telegram.messenger, com.google.android.youtube) :';
	@override String get quickAddPresets => 'Ajout rapide d\'applications courantes';
	@override String get saveSelected => 'Enregistrer la sélection';
	@override String get permissionRestrictedTip => 'Le système restreint la lecture de la liste des applications. Veuillez appuyer sur 【Ouvrir les paramètres d\'autorisation】 ci-dessous pour activer « Obtenir les applications installées », ou utilisez directement les applications prédéfinies sans autorisation.';
	@override String get openSystemPermission => 'Ouvrir les paramètres d\'autorisation';
	@override String get presetApps => 'Ajout rapide d\'applications courantes (Préréglages)';
	@override String get requestPermissionPopup => 'Demander l\'autorisation (Boîte de dialogue système)';
	@override String get rulesAppliedLive => 'Règles de proxy par application appliquées à chaud';
	@override String get rulesChangedBanner => 'Les règles de routage ont changé. Appliquez-les pour qu\'elles prennent effet immédiatement';
	@override String get applyNow => 'Appliquer maintenant';
	@override String get partialPermissionBanner => 'L\'autorisation de liste d\'applications est restreinte ; seules les applications partiellement visibles sont affichées';
	@override String get grantPermission => 'Autoriser';
	@override String get searchHint => 'Nom de l\'application / ID du paquet';
	@override String get emptyWhitelistWarning => 'Une liste blanche vide n\'achemine aucune application via le proxy. Veuillez sélectionner au moins 1 application';
	@override String cleanupInvalidItems({required Object p}) => 'Nettoyer ${p} invalide(s)';
	@override String get uninstalledBadge => 'Désinstallée';
	@override String get systemGuideTitle => 'Guide d\'autorisations système';
	@override String get systemGuideBody => '• Xiaomi / HyperOS / MIUI : appuyez sur [Ouvrir les paramètres d\'autorisation] ci-dessous pour activer « Obtenir les applications installées ».\n• Huawei / Honor : Paramètres -> Applications -> Wmimo -> Autorisations -> activez « Lire la liste des applications installées ».\n• OPPO / vivo : activez « Lire la liste des applications » dans les autorisations d\'application.\n• Revenez dans Wmimo après avoir accordé l\'autorisation pour recharger automatiquement.';
	@override String configuredAppsCount({required Object p}) => '${p} application(s) configurée(s)';
}

// Path: UserAgreementScreen
class _Translations$UserAgreementScreen$fr implements Translations$UserAgreementScreen$en {
	_Translations$UserAgreementScreen$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get privacyFirst => 'Conditions d\'utilisation et politique de confidentialité';
	@override String get subtitle => 'Veuillez consulter et accepter les conditions ci-dessous pour continuer';
	@override String get agreeAndContinue => 'Accepter et continuer';
	@override String get disagreeAndExit => 'Refuser et quitter';
	@override String get zeroData => 'Aucune collecte de données';
	@override String get localExecution => 'Exécution locale uniquement';
	@override String get zeroTelemetry => 'Aucune télémétrie commerciale';
	@override String get loading => 'Chargement du contrat...';
	@override String get privacySubtitle => 'Politique de confidentialité : aucune collecte de données et exécution locale';
	@override String get copied => 'Copié dans le presse-papiers';
}

// Path: VersionUpdateScreen
class _Translations$VersionUpdateScreen$fr implements Translations$VersionUpdateScreen$en {
	_Translations$VersionUpdateScreen$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String versionReady({required Object p}) => 'La nouvelle version [${p}] est prête';
	@override String get update => 'Redémarrer pour mettre à jour';
	@override String get cancel => 'Plus tard';
	@override String get dpkgNotFoundError => 'dpkg n\'a pas été détecté sur ce système, les paquets .deb ne peuvent donc pas être installés.\nLes fichiers en cache incompatibles ont été effacés. Veuillez relancer la recherche de mises à jour pour récupérer un paquet compatible (ex. : pacman / AppImage).';
}

// Path: NetCheckScreen
class _Translations$NetCheckScreen$fr implements Translations$NetCheckScreen$en {
	_Translations$NetCheckScreen$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Diagnostic réseau';
	@override String get fullDiagnosticsTab => 'Diagnostic complet';
	@override String get advancedCheckTab => 'Requête de domaine avancée';
	@override String get startDiagnostics => 'Lancer le diagnostic';
	@override String get reDiagnostics => 'Retester';
	@override String get diagnosing => 'Diagnostic de la chaîne réseau en cours...';
	@override String get healthScore => 'Score de santé';
	@override String get scorePerfect => 'Excellent';
	@override String get scoreGood => 'Bon';
	@override String get scoreWarning => 'Attention';
	@override String get scoreCritical => 'Bloqué';
	@override String get oneClickRepair => 'Réparation automatique en un clic';
	@override String get repairSuccess => 'Réparation automatique réussie, réseau rétabli';
	@override String get repairFailed => 'Réparation appliquée, une vérification manuelle peut être nécessaire';
	@override String get repairing => 'Réparation automatique en cours...';
	@override String issueFound({required Object count}) => '${count} problème(s) détecté(s)';
	@override String get noIssue => 'Toutes les vérifications ont réussi';
	@override String get details => 'Détails techniques';
	@override String get copyDetails => 'Copier les détails';
	@override String get detailsCopied => 'Journal de diagnostic copié dans le presse-papiers';
	@override String get stepPhysical => 'Réseau physique et passerelle';
	@override String get stepDns => 'DNS et moteur Fake-IP';
	@override String get stepCore => 'Processus du noyau et ports';
	@override String get stepProxy => 'Configuration du proxy système';
	@override String get stepHandshake => 'Négociation Internet de bout en bout';
	@override String get suggestedAction => 'Suggestion';
	@override String get autoRepairAction => 'Réparer maintenant';
	@override String get enterDomain => 'Veuillez saisir un domaine';
	@override String get checking => 'Vérification en cours...';
	@override String aQueryFailed({required Object p}) => 'Échec de la requête A : ${p}';
	@override String aaaaQueryFailed({required Object p}) => 'Échec de la requête AAAA : ${p}';
	@override String get success => 'Succès';
	@override String get failed => 'Échec';
	@override String get suspectedPollution => 'Pollution DNS suspectée';
	@override String get domainLabel => 'Domaine';
	@override String get checkButton => 'Vérifier';
	@override String get dnsSection => '1. Requête DNS';
	@override String get directHttpSection => '2. HTTP (via TUN, activez d\'abord TUN)';
	@override String proxyHttpSection({required Object p}) => '3. HTTP (via proxy, port : ${p})';
	@override String get tunNotEnabled => 'TUN n\'est pas activé';
	@override String get routeTableSection => '4. Table de routage';
	@override String get stepPhysicalDesc => 'Vérifie l\'adaptateur réseau physique, l\'IP locale et la connectivité à la passerelle';
	@override String get stepDnsDesc => 'Vérifie la latence de résolution DNS locale et l\'état du moteur DNS du noyau';
	@override String get stepCoreDesc => 'Vérifie l\'état du processus Mihomo et les ports d\'écoute Mixed-Port / API';
	@override String get stepProxyDesc => 'Vérifie les paramètres du proxy système et recherche d\'éventuels proxys résiduels';
	@override String get stepHandshakeDesc => 'Teste la latence et l\'accessibilité de bout en bout vers un CDN mondial via le nœud actif';
	@override String get shortStepPhysical => 'NIC';
	@override String get shortStepDns => 'DNS';
	@override String get shortStepCore => 'Noyau';
	@override String get shortStepProxy => 'Proxy';
	@override String get shortStepHandshake => 'WAN';
	@override String valNicNormal({required Object p}) => 'Réseau connecté (${p})';
	@override String get valNicNone => 'Aucune interface réseau disponible détectée';
	@override String get valNicGatewayTimeout => 'IP locale obtenue, mais la passerelle externe ne répond pas';
	@override String get valNicError => 'Erreur lors de la vérification de l\'interface réseau';
	@override String valDnsNormal({required Object p}) => 'Réponse DNS normale (${p})';
	@override String get valDnsEmpty => 'La requête DNS a renvoyé une liste vide';
	@override String get valDnsTimeout => 'Délai d\'attente dépassé ou échec de la requête DNS';
	@override String valCoreNormal({required Object port, required Object mode}) => 'Noyau opérationnel (Port mixte : ${port}, Mode : ${mode})';
	@override String get valCoreNotRunning => 'Le service du noyau n\'est pas en cours d\'exécution';
	@override String valCorePortConflict({required Object p}) => 'Le port ${p} est occupé par un autre programme';
	@override String get valCoreApiFailed => 'Le noyau ne répond pas (échec de communication avec l\'API)';
	@override String get valCoreError => 'Erreur lors de la vérification du noyau';
	@override String valProxyActive({required Object port}) => 'Proxy système actif (127.0.0.1:${port})';
	@override String get valProxyDisabled => 'Proxy système désactivé (mode Direct / TUN / Manuel)';
	@override String get valProxyZombie => 'Proxy système résiduel détecté (bloque l\'accès à Internet)';
	@override String get valProxyFailed => 'Impossible d\'activer le proxy système';
	@override String get valProxyWarning => 'Avertissement sur l\'état du proxy système';
	@override String valHandshakeNormal({required Object node, required Object delay}) => 'Négociation Internet normale (${node} • ${delay} ms)';
	@override String valHandshakeFailed({required Object node, required Object err}) => 'Échec de négociation du nœud actuel [${node}] (${err})';
	@override String get valHandshakeSkipped => 'Noyau arrêté, test de négociation Internet ignoré';
	@override String get valHandshakeError => 'Erreur lors de la négociation Internet';
	@override String get issueNicDisconnected => 'Carte réseau déconnectée (câble débranché, Wi-Fi désactivé ou mode avion)';
	@override String get suggestNicCheck => 'Veuillez vérifier votre câble Ethernet, votre connexion Wi-Fi ou l\'état de la carte réseau';
	@override String get suggestNicReset => 'Essayez de désactiver puis réactiver la carte réseau dans les paramètres système';
	@override String get issueNicGatewayUnreachable => 'Connecté au LAN, mais passerelle externe inaccessible (portail captif, authentification requise ou routeur hors ligne)';
	@override String get suggestNicGateway => 'Vérifiez l\'état du routeur ou ouvrez le navigateur pour valider le portail captif / l\'authentification web';
	@override String get issueDnsPollution => 'Le service DNS local ne répond pas ; possible pollution DNS ou détournement de passerelle';
	@override String get suggestDnsReset => 'Réinitialisez le DNS système ou activez le DNS chiffré intelligent (DoH/DoT) dans Wmimo';
	@override String get actionFlushDns => 'Vider le cache DNS système';
	@override String get suggestDnsSlow => 'La latence DNS est élevée ; envisagez d\'activer le DNS chiffré intelligent';
	@override String get issueDnsFailed => 'Échec de la résolution DNS locale ; impossible de résoudre les noms de domaine en adresses IP';
	@override String get suggestDnsFlush => 'Cliquez pour vider le cache DNS ou activez le DNS chiffré dans les paramètres de Wmimo';
	@override String get issueCorePortConflict => 'Conflit de port détecté ! Une autre application ou un autre service proxy occupe le port';
	@override String get suggestCoreChangePort => 'Fermez complètement les autres clients proxy ou modifiez le port dans les paramètres de Wmimo';
	@override String get actionRestartCore => 'Redémarrer le noyau';
	@override String get issueCoreStopped => 'Le processus du noyau Wmimo est actuellement arrêté';
	@override String get suggestCoreStart => 'Cliquez sur l\'interrupteur de connexion sur l\'écran d\'accueil ou sur Démarrer le noyau ci-dessous';
	@override String get actionStartCore => 'Démarrer le processus du noyau';
	@override String get issueCoreFrozen => 'Le processus du noyau ne répond pas ou l\'authentification API ne correspond pas';
	@override String get suggestCoreRestart => 'Redémarrez le noyau pour rétablir le service';
	@override String get suggestCoreReinstall => 'Essayez de redémarrer le noyau ou de réinstaller les pilotes du service';
	@override String get issueProxyZombie => 'Un proxy système résiduel redirige le trafic vers un port inactif, provoquant une perte d\'accès à Internet';
	@override String get suggestProxyReset => 'Cliquez sur Nettoyer et réinitialiser le proxy système ci-dessous pour rétablir immédiatement Internet';
	@override String get actionResetProxy => 'Nettoyer et réinitialiser le proxy système';
	@override String get issueProxyBlocked => 'Le proxy système n\'a pas été appliqué, probablement bloqué par un antivirus ou un manque de droits';
	@override String get suggestProxyReapply => 'Cliquez ci-dessous pour réenregistrer et forcer l\'application du proxy système';
	@override String get actionReapplyProxy => 'Réappliquer le proxy système';
	@override String get issueProxyRead => 'Exception non fatale lors de la lecture des paramètres du proxy système';
	@override String get issueHandshakeBlocked => 'Le nœud proxy actuel ne peut pas accéder à Internet ; négociation échouée ou bloquée';
	@override String get suggestHandshakeSwitch => 'Le nœud est peut-être hors ligne ou inaccessible ; veuillez en choisir un autre';
	@override String suggestHandshakeSlow({required Object delay}) => 'Latence élevée du nœud (${delay} ms) ; essayez de tester et sélectionner un nœud plus proche';
	@override String get suggestHandshakeCheck => 'Vérifiez la configuration du nœud ou changez la cible du test de latence';
	@override String get conclusionPerfect => 'Chaîne réseau excellente ! Tous les nœuds réseau et configurations proxy sont pleinement opérationnels.';
	@override String get conclusionGood => 'Chaîne réseau globalement normale, légère latence ou avertissements mineurs non critiques détectés.';
	@override String get conclusionWarning => 'Des problèmes ont été détectés dans la chaîne réseau ou proxy ; utilisez la réparation en un clic ci-dessous.';
	@override String get conclusionCritical => 'Blocage réseau sévère ! Réseau local déconnecté ou noyau proxy bloqué.';
	@override String valProxyTunActive({required Object mode}) => 'Adaptateur virtuel TUN actif (${mode})';
	@override String fakeIpActive({required Object ip}) => 'Fake-IP actif (${ip})';
}

// Path: SpeedTestScreen
class _Translations$SpeedTestScreen$fr implements Translations$SpeedTestScreen$en {
	_Translations$SpeedTestScreen$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Test de vitesse';
	@override String get startTest => 'Démarrer le test';
	@override String get stopTest => 'Arrêter le test';
	@override String get reTest => 'Retester';
	@override String get ready => 'Prêt';
	@override String get testingPing => 'Test du ping et de la gigue...';
	@override String get testingDownload => 'Test de la vitesse de téléchargement...';
	@override String get testingUpload => 'Test de la vitesse de téléversement...';
	@override String get completed => 'Test terminé';
	@override String get stopped => 'Arrêté';
	@override String get ping => 'Ping';
	@override String get jitter => 'Gigue';
	@override String get download => 'Téléchargement';
	@override String get upload => 'Téléversement';
	@override String get currentProxy => 'Proxy actuel';
	@override String get directConnection => 'Mode direct';
	@override String get server => 'Serveur de test';
	@override String get serverLocation => 'Emplacement du serveur';
	@override String get realtimeSpeed => 'Courbe de débit en temps réel';
	@override String get peakSpeed => 'Débit maximal';
	@override String get avgSpeed => 'Débit moyen';
	@override String get testHistory => 'Historique';
	@override String get clearHistory => 'Effacer l\'historique';
	@override String get proxyNotRunningTip => 'Le noyau proxy n\'est pas en cours d\'exécution. Connectez-vous d\'abord ou passez en mode direct.';
	@override String get switchToDirect => 'Utiliser le mode direct';
	@override String get testFailedNoData => 'Échec du test de vitesse : serveur inaccessible. Vérifiez votre réseau ou changez de serveur.';
	@override String get activeNode => 'Nœud de sortie actif';
	@override String get serverRegionCloudflare => 'CDN Anycast mondial';
	@override String get serverRegionFast => 'Dorsale de streaming multimédia';
	@override String get serverRegionApple => 'CDN périphérique Apple / Akamai';
	@override String get serverRegionCachefly => 'CDN dorsal mondial';
	@override String get gradeS => 'Rang S';
	@override String get gradeSDesc => 'E-sport pro / Ultra fluide';
	@override String get gradeA => 'Rang A';
	@override String get gradeADesc => 'Stable et fluide / Sans accroc';
	@override String get gradeB => 'Rang B';
	@override String get gradeBDesc => 'Légère latence / Jeu occasionnel';
	@override String get gradeC => 'Rang C';
	@override String get gradeCDesc => 'Latence élevée / Meilleur nœud recommandé';
	@override String get stream8k => '8K Ultra HD';
	@override String get stream8kDesc => 'Chargement instantané / Qualité sans perte';
	@override String get stream4k => '4K UHD';
	@override String get stream4kDesc => 'Lecture fluide / Dolby Vision';
	@override String get stream1080pDesc => 'Full HD / Lecture sans interruption';
	@override String get streamSd => 'SD';
	@override String get streamSdDesc => 'Mise en mémoire tampon mineure / Web de base';
	@override String get meetingExcellent => 'Excellent';
	@override String get meetingExcellentDesc => 'Appel vidéo HD / Aucun décalage';
	@override String get meetingGood => 'Bon';
	@override String get meetingGoodDesc => 'Voix/vidéo claires et stables';
	@override String get meetingFair => 'Passable';
	@override String get meetingFairDesc => 'Téléversement lent / Audio recommandé';
	@override String get reportTitle => 'Rapport de test de vitesse Wmimo';
	@override String get reportTestNode => 'Nœud testé';
	@override String get reportModeProxy => 'Proxy';
	@override String get reportModeDirect => 'Direct';
	@override String get reportGaming => 'Jeux';
	@override String get reportStreaming => 'Streaming';
	@override String get reportMeeting => 'Visioconférence';
	@override String get reportTestTime => 'Heure du test';
}

// Path: loginScreen
class _Translations$loginScreen$fr implements Translations$loginScreen$en {
	_Translations$loginScreen$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get login => 'Connexion';
	@override String get register => 'Créer un compte';
	@override String get forgotPassword => 'Mot de passe oublié';
	@override String get provider => 'Fournisseur';
	@override String get providerName => 'Code/Alias/URL du ${_root.loginScreen.provider}';
	@override String get providerNameRequired => 'Veuillez saisir le code/alias/URL du ${_root.loginScreen.provider}';
	@override String get account => 'Compte';
	@override String get accountRequired => 'Veuillez saisir votre compte';
	@override String get email => 'E-mail';
	@override String get emailRequired => 'Veuillez saisir votre adresse e-mail';
	@override String get password => 'Mot de passe';
	@override String get passwordRequired => 'Veuillez saisir votre mot de passe';
	@override String get validEmailRequired => 'Veuillez saisir une adresse e-mail valide';
	@override String passwordMinLength({required Object minLength}) => 'Le mot de passe doit contenir au moins ${minLength} caractères';
	@override String get unsupportedProvider => '${_root.loginScreen.provider} non pris en charge';
	@override String get unsupportedProviderType => 'Type de ${_root.loginScreen.provider} non pris en charge';
	@override String get unActivedProvider => 'La fonctionnalité de connexion n\'est pas activée';
	@override String providerLoginSupportRequired({required Object p}) => 'Veuillez demander le code/alias du fournisseur auprès de votre ${_root.loginScreen.provider}.\nPour l\'intégration du ${_root.loginScreen.provider}, veuillez consulter : ${p}';
	@override String get providerDisclaimer => 'Avertissement : ${_root.loginScreen.provider} est un service tiers sans affiliation avec cette application';
	@override String get createSessionFailed => 'Impossible de créer la session, vérifiez le fournisseur ou le compte';
}

// Path: main
class _Translations$main$fr implements Translations$main$en {
	_Translations$main$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$main$tray$fr tray = _Translations$main$tray$fr._(_root);
}

// Path: meta
class _Translations$meta$fr implements Translations$meta$en {
	_Translations$meta$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get enable => 'Activer';
	@override String get disable => 'Désactiver';
	@override String get open => 'Ouvrir';
	@override String get close => 'Fermer';
	@override String get quit => 'Quitter';
	@override String get add => 'Ajouter';
	@override String get addSuccess => 'Ajouté avec succès';
	@override String addFailed({required Object p}) => 'Échec de l\'ajout : ${p}';
	@override String get remove => 'Supprimer';
	@override String get removeConfirm => 'Voulez-vous vraiment supprimer ?';
	@override String get edit => 'Modifier';
	@override String get view => 'Afficher';
	@override String get remark => 'Remarque';
	@override String get byDefault => 'Par défaut';
	@override String get editRemark => 'Modifier la remarque';
	@override String get more => 'Plus';
	@override String get tips => 'Info';
	@override String get selectAll => 'Tout sélectionner';
	@override String get copy => 'Copier';
	@override String get paste => 'Coller';
	@override String get cut => 'Couper';
	@override String get save => 'Enregistrer';
	@override String get ok => 'OK';
	@override String get cancel => 'Annuler';
	@override String get faq => 'FAQ';
	@override String get doc => 'Documentation';
	@override String get htmlTools => 'Outils HTML';
	@override String get download => 'Télécharger';
	@override String get loading => 'Chargement...';
	@override String get days => 'Jours';
	@override String get hours => 'Heures';
	@override String get minutes => 'Minutes';
	@override String get seconds => 'Secondes';
	@override String get milliseconds => 'Millisecondes';
	@override String get protocol => 'Protocole';
	@override String get search => 'Rechercher';
	@override String get custom => 'Personnalisé';
	@override String get connect => 'Connecter';
	@override String get disconnect => 'Déconnecter';
	@override String get connected => 'Connecté';
	@override String get disconnected => 'Déconnecté';
	@override String get connecting => 'Connexion en cours';
	@override String get connectTimeout => 'Délai de connexion dépassé';
	@override String get timeout => 'Délai dépassé';
	@override String get timeoutDuration => 'Durée d\'expiration';
	@override String get latency => 'Latence';
	@override String get latencyTest => 'Test de latence';
	@override String get networkCheck => 'Vérification réseau';
	@override String get speedTest => 'Test de vitesse';
	@override String get language => 'Langue';
	@override String get next => 'Suivant';
	@override String get done => 'Terminé';
	@override String get apply => 'Appliquer';
	@override String get refresh => 'Actualiser';
	@override String get retry => 'Réessayer ?';
	@override String get update => 'Mettre à jour';
	@override String get updateInterval => 'Intervalle de mise à jour';
	@override String updateFailed({required Object p}) => 'Échec de la mise à jour : ${p}';
	@override String get updateInterval5mTips => 'Minimum : 5 min';
	@override String get updateIntervalPreferByProfile => 'Préférer les paramètres du fournisseur';
	@override String get none => 'Aucun';
	@override String get reset => 'Réinitialiser';
	@override String get resetConfirm => 'Voulez-vous vraiment réinitialiser tous les paramètres de l\'application ?';
	@override String get resetSuccess => 'Les paramètres de l\'application ont été réinitialisés par défaut';
	@override String get resetCoreConfirm => 'Voulez-vous vraiment réinitialiser les paramètres du noyau et les surcharges ?';
	@override String get resetCoreSuccess => 'Les paramètres du noyau ont été réinitialisés par défaut';
	@override String get authentication => 'Authentification';
	@override String get submit => 'Soumettre';
	@override String get user => 'Utilisateur';
	@override String get account => 'Compte';
	@override String get password => 'Mot de passe';
	@override String get decryptPassword => 'Mot de passe de déchiffrement';
	@override String get required => 'Requis';
	@override String get go => 'Continuer';
	@override String get sudoPassword => 'Mot de passe sudo (requis pour le mode TUN)';
	@override String get other => 'Autre';
	@override String get dns => 'DNS';
	@override String get url => 'URL';
	@override String get urlInvalid => 'URL invalide';
	@override String get urlCannotEmpty => 'Le lien ne peut pas être vide';
	@override String get urlTooLong => 'L\'URL est trop longue (>8182)';
	@override String get copyUrl => 'Copier le lien';
	@override String get openUrl => 'Ouvrir le lien';
	@override String get shareUrl => 'Partager le lien';
	@override String get coreSettingTips => 'Remarque : après modification de la configuration, reconnectez-vous pour appliquer les changements';
	@override String get overwrite => 'Surcharge';
	@override String get overwriteCustom => 'Surcharge personnalisée';
	@override String get overwriteAppend => 'Surcharge en ajout';
	@override String get overwriteTips => 'Profil original <- Surcharge personnalisée <- Surcharge de l\'application';
	@override String get noOverwrite => 'Ne pas surcharger';
	@override String get overwriteSettings => 'Paramètres de surcharge';
	@override String get diversionTemplates => 'Modèles de routage';
	@override String get ruleProviders => 'Ensembles de règles (RuleSet)';
	@override String get ruleTemplates => 'Modèles de règles';
	@override String get proxyGroupsTemplates => 'Modèles de groupes';
	@override String get proxyGroups => 'Groupes de proxy';
	@override String get proxyNodeList => 'Liste des nœuds proxy';
	@override String proxyNodeFailure({required Object p}) => 'Les nœuds proxy suivants ont expiré et ont été automatiquement supprimés : ${p}';
	@override String get externalController => 'Contrôleur externe';
	@override String get secret => 'Secret';
	@override String get tcpConcurrent => 'Négociation TCP concurrente';
	@override String get globalClientFingerprint => 'Empreinte TLS globale';
	@override String get allowLanAccess => 'Accès depuis les appareils LAN';
	@override String get mixedPort => 'Port proxy mixte';
	@override String get logLevel => 'Niveau de journalisation';
	@override String get findProcessMode => 'Mode de détection de processus';
	@override String get tcpkeepAliveInterval => 'Intervalle de maintien TCP (keep-alive)';
	@override String get delayTestUrl => 'URL de test de latence';
	@override String get delayTestTimeout => 'Délai max. de test de latence (ms)';
	@override String get tun => 'TUN';
	@override String get ntp => 'NTP';
	@override String get tls => 'TLS';
	@override String get geo => 'GEO';
	@override String get geoDownloadByProxy => 'Télécharger les RuleSet Geo via le proxy';
	@override String get geoRulesetTips => 'GeoSite/GeoIP seront convertis en ensembles de règles correspondants';
	@override String get asnNotSupportInIosTips => 'En raison des limitations mémoire d\'iOS, les règles IP-ASN et SRC-IP-ASN seront ignorées sur iOS.';
	@override String get sniffer => 'Analyseur (Sniffer)';
	@override String get userAgent => 'User-Agent';
	@override String get launchAtStartup => 'Lancer au démarrage';
	@override String get launchAtStartupRunAsAdmin => 'Veuillez redémarrer Wmimo en tant qu\'administrateur';
	@override String get launchAtStartupMacTips => 'Enregistre un LaunchAgent utilisateur (~/Library/LaunchAgents). Sous macOS 13+, s\'il ne démarre pas automatiquement, autorisez Wmimo dans Réglages Système → Général → Ouverture.';
	@override String get launchAtStartupLinuxTips => 'Crée une entrée XDG autostart (~/.config/autostart). Si vous utilisez un AppImage, conservez le fichier à un emplacement permanent.';
	@override String get launchAtStartupOpenSystemSettings => 'Gérer l\'entrée de démarrage automatique';
	@override String get launchAtStartupMacTranslocationError => 'Wmimo s\'exécute depuis un chemin temporaire App Translocation de macOS. Veuillez déplacer Wmimo.app dans le dossier Applications avant d\'activer le lancement au démarrage.';
	@override String get tunModeRunAsAdmin => 'Le mode TUN nécessite les privilèges d\'administrateur, veuillez redémarrer l\'application en tant qu\'administrateur';
	@override String get tunSwitchToSystemProxy => 'Voulez-vous passer temporairement en [Mode proxy système] pour continuer la connexion ?';
	@override String get tunCreateAdapterFailedAdmin => 'Impossible de créer l\'adaptateur virtuel TUN : accès refusé.\nLe mode TUN nécessite des privilèges d\'administrateur. Faites un clic droit et choisissez [Exécuter en tant qu\'administrateur], ou désactivez le mode TUN dans l\'écran principal / les paramètres du noyau et connectez-vous via le proxy système.';
	@override String get portableMode => 'Mode portable';
	@override String get portableModeDisableTips => 'Pour quitter le mode portable, fermez [Wmimo] et supprimez manuellement le dossier [portable] situé dans le même répertoire que [wmimo.exe]';
	@override String get systemProxy => 'Proxy système';
	@override String get autoConnectAfterLaunch => 'Connexion automatique après le lancement';
	@override String get autoConnectAtBoot => 'Connexion automatique au démarrage du système';
	@override String get autoConnectAtBootTips => 'Nécessite la prise en charge du système ; certains systèmes exigent également l\'activation du [démarrage automatique].';
	@override String get hideAfterLaunch => 'Masquer la fenêtre après le démarrage';
	@override String get autoSetSystemProxy => 'Définir automatiquement le proxy système une fois connecté';
	@override String get bypassSystemProxy => 'Domaines autorisés à contourner le proxy système';
	@override String get excludeFromRecent => 'Masquer des [Applications récentes]';
	@override String get wakeLock => 'Verrouillage de veille (Wake Lock)';
	@override String get hideVpn => 'Masquer l\'icône VPN';
	@override String get hideVpnTips => 'L\'activation d\'IPv6 désactivera cette fonctionnalité';
	@override String get hideDockIcon => 'Masquer l\'icône du Dock';
	@override String get showTrayTraffic => 'Afficher le trafic dans la barre système';
	@override String get website => 'Site web';
	@override String get homePage => 'Page d\'accueil';
	@override String get rule => 'Règles';
	@override String get global => 'Global';
	@override String get direct => 'Direct';
	@override String get block => 'Bloquer';
	@override String get qrcode => 'Code QR';
	@override String get qrcodeTooLong => 'Le texte est trop long pour être affiché';
	@override String get qrcodeShare => 'Partager le code QR';
	@override String get textToQrcode => 'Texte en code QR';
	@override String get qrcodeScan => 'Scanner un code QR';
	@override String get qrcodeScanResult => 'Résultat du scan';
	@override String get qrcodeScanFromImage => 'Scanner depuis une image';
	@override String get qrcodeScanFromClipboard => 'Depuis le presse-papiers';
	@override String get qrcodeRecognized => 'Code QR reconnu';
	@override String get qrcodeDropHint => 'Cliquez sur les boutons ci-dessus pour capturer l\'écran ou choisir une image';
	@override String get confirmImport => 'Confirmer l\'importation';
	@override String get reScan => 'Scanner à nouveau';
	@override String get qrcodeScanResultFailed => 'Échec de l\'analyse de l\'image, assurez-vous que la capture contient un code QR valide';
	@override String get qrcodeScanResultEmpty => 'Le résultat du scan est vide';
	@override String get screenshot => 'Capture d\'écran';
	@override String get backupAndSync => 'Sauvegarde et synchronisation';
	@override String get importSuccess => 'Importation réussie';
	@override String get rewriteConfirm => 'Ce fichier va écraser la configuration locale existante. Voulez-vous continuer ?';
	@override String get importAndExport => 'Importer et exporter';
	@override String get import => 'Importer';
	@override String get importFromUrl => 'Importer depuis une URL';
	@override String get export => 'Exporter';
	@override String get send => 'Envoyer';
	@override String get receive => 'Recevoir';
	@override String get sendConfirm => 'Confirmer l\'envoi ?';
	@override String get continueConnectConfirm => 'Continuer la connexion ?';
	@override String get termOfUse => 'Conditions d\'utilisation';
	@override String get privacyPolicy => 'Confidentialité';
	@override String get log => 'Journal';
	@override String get coreLog => 'Journaux du noyau';
	@override String get core => 'Noyau';
	@override String get help => 'Aide';
	@override String get tutorial => 'Tutoriel';
	@override String get board => 'Tableau de bord';
	@override String get boardOnline => 'Utiliser le tableau de bord en ligne';
	@override String get boardOnlineUrl => 'URL du tableau de bord en ligne';
	@override String get boardLocalPort => 'Port local du tableau de bord';
	@override String get connections => 'Connexions';
	@override String get closeAllConnections => 'Fermer toutes les connexions';
	@override String get searchConnections => 'Rechercher des connexions (Domaine/IP/Règle/Processus)';
	@override String get noFilterResults => 'Aucune connexion correspondante';
	@override String get searchRules => 'Rechercher des règles (Type/Cible/Proxy)';
	@override String get searchProfiles => 'Rechercher des profils (Nom/URL/Remarque)';
	@override String get searchProxies => 'Rechercher des proxys (Nom/Région/Regex)';
	@override String get noMatchingProfiles => 'Aucun profil correspondant trouvé';
	@override String get rules => 'Règles de routage';
	@override String get clear => 'Effacer';
	@override String get copySuccess => 'Copié dans le presse-papiers';
	@override String get alwayOnVPN => 'Connexion permanente';
	@override String get disableFontScaler => 'Désactiver la mise à l\'échelle de la police (redémarrage requis)';
	@override String get autoOrientation => 'Pivoter avec l\'écran';
	@override String get restartTakesEffect => 'Prend effet après redémarrage';
	@override String get reconnectTakesEffect => 'Prend effet après reconnexion';
	@override String get runtimeProfile => 'Profil d\'exécution';
	@override String get willCompleteAfterRebootInstall => 'Veuillez redémarrer votre appareil pour terminer l\'installation de l\'extension système';
	@override String get willCompleteAfterRebootUninstall => 'Veuillez redémarrer votre appareil pour terminer la désinstallation de l\'extension système';
	@override String get requestNeedsUserApproval => '1. Veuillez [Autoriser] Wmimo à installer des extensions système dans [Réglages Système]-[Confidentialité et sécurité]\n2. [Réglages Système]-[Général]-[Ouverture et extensions]-[Extension réseau] activez [wmimoServiceSE]\nreconnectez-vous ensuite';
	@override String get FullDiskAccessPermissionRequired => 'Veuillez activer l\'autorisation wmimoServiceSE dans [Réglages Système]-[Confidentialité et sécurité]-[Accès complet au disque] puis reconnectez-vous.';
	@override String get proxy => 'Proxy';
	@override String get theme => 'Thème';
	@override String get themeLight => 'Clair';
	@override String get themeDark => 'Sombre';
	@override String get themeSystem => 'Système';
	@override String get tvMode => 'Mode TV';
	@override String get autoUpdate => 'Mise à jour automatique';
	@override String get updateChannel => 'Canal de mise à jour automatique';
	@override String get onlineCustomerService => 'Service client en ligne';
	@override String get subscriptionChannel => 'Canal d\'abonnement';
	@override String hasNewVersion({required Object p}) => 'Mettre à jour vers la version ${p}';
	@override String get autoDownloadPkg => 'Télécharger automatiquement les mises à jour';
	@override String get devOptions => 'Options développeur';
	@override String get joinUs => 'Nous rejoindre';
	@override String get about => 'À propos';
	@override String get name => 'Nom';
	@override String get version => 'Version';
	@override String get notice => 'Avis';
	@override String get sort => 'Réorganiser';
	@override String get recommended => 'Recommandé';
	@override String innerError({required Object p}) => 'Erreur interne : ${p}';
	@override String get share => 'Partager';
	@override String get importFromClipboard => 'Importer depuis le presse-papiers';
	@override String get exportToClipboard => 'Exporter vers le presse-papiers';
	@override String get server => 'Serveur';
	@override String get port => 'Port';
	@override String get donate => 'Faire un don';
	@override String get setting => 'Paramètres';
	@override String get settingCore => 'Paramètres du noyau';
	@override String get settingApp => 'Paramètres de l\'application';
	@override String get coreOverwrite => 'Surcharge du noyau';
	@override String get iCloud => 'iCloud';
	@override String get webdav => 'WebDAV';
	@override String get lanSync => 'Synchronisation LAN';
	@override String get lanSyncNotQuitTips => 'Ne quittez pas cette interface avant la fin de la synchronisation';
	@override String get deviceNoSpace => 'Espace disque insuffisant';
	@override String get hideSystemApp => 'Masquer les applications système';
	@override String get hideAppIcon => 'Masquer les icônes d\'application';
	@override String get openDir => 'Ouvrir le répertoire des fichiers';
	@override String get type => 'Type';
	@override String get fileChoose => 'Sélectionner un fichier';
	@override String get filePathCannotEmpty => 'Le chemin du fichier ne peut pas être vide';
	@override String fileNotExist({required Object p}) => 'Le fichier n\'existe pas : ${p}';
	@override String fileTypeInvalid({required Object p}) => 'Type de fichier invalide : ${p}';
	@override String get uwpExemption => 'Exemptions d\'isolation réseau UWP';
	@override String get getProfile => 'Obtenir un abonnement';
	@override String get buyProfile => 'Acheter un abonnement';
	@override String get addProfile => 'Ajouter un abonnement';
	@override String get myProfiles => 'Abonnements';
	@override String get profileEdit => 'Modifier le profil';
	@override String get profileNeedActive => 'Veuillez d\'abord définir ce profil comme profil actif, puis démarrer/reconnecter';
	@override String get profileDownloadBackupChannel => 'Activer le canal de téléchargement de secours';
	@override String get profileDownloadBackupChannelTips => 'Canal de téléchargement proxy fourni par Wmimo (aucune donnée n\'est conservée)';
	@override String get profileEditReloadAfterProfileUpdate => 'Recharger après la mise à jour du profil';
	@override String get profileRulesAppendApplePush => 'Ajouter les règles de notifications push Apple';
	@override String get profileRulesAppendProxyTips => 'Les règles seront automatiquement associées au premier proxy dans [proxy-groups] de la config d\'origine de type [url-test] ou [select]';
	@override String get profileImport => 'Importer un profil';
	@override String get profileAddUrlOrContent => 'Ajouter une URL d\'abonnement';
	@override String get profileUrlOrContent => 'URL / Contenu d\'abonnement';
	@override String get profileUrlOrContentHit => 'URL ou contenu d\'abonnement [Requis]';
	@override String get profileUrlOrContentCannotEmpty => 'L\'URL ou le contenu d\'abonnement ne peut pas être vide';
	@override String get overview => 'Aperçu';
	@override String get trafficStats => 'Statistiques de trafic';
	@override String get realtimeMonitor => 'Moniteur en temps réel';
	@override String get realtimeUpload => 'Téléversement en temps réel';
	@override String get realtimeDownload => 'Téléchargement en temps réel';
	@override String get sessionUpload => 'Téléversement de la session';
	@override String get sessionDownload => 'Téléchargement de la session';
	@override String get planUsage => 'Utilisation du forfait';
	@override String get memoryUsage => 'Mémoire';
	@override String get remaining => 'Restant';
	@override String get expireTime => 'Date d\'expiration';
	@override String get tunMode => 'Mode TUN';
	@override String daysAgo({required Object p}) => 'Il y a ${p} jours';
	@override String hoursAgo({required Object p}) => 'Il y a ${p} heures';
	@override String get lessThanOneHourAgo => 'Il y a moins d\'1 heure';
	@override String get inUse => 'Utilisé';
	@override String get remoteSubscription => 'Abonnement distant';
	@override String get noTrafficData => 'Aucune statistique d\'utilisation fournie';
	@override String get localProfile => 'Fichier local';
	@override String get viewYamlConfig => 'Voir la config YAML';
	@override String get editYamlConfig => 'Modifier la config YAML';
	@override String get copySubscriptionUrl => 'Copier l\'URL d\'abonnement';
	@override String get qrCode => 'Code QR';
	@override String get deleteProfile => 'Supprimer le profil';
	@override String get noProfilesYet => 'Aucun abonnement pour le moment';
	@override String get addProfilePrompt => 'Cliquez sur + en haut à droite pour ajouter une URL ou importer un fichier';
	@override String get subscriptionUrlCopied => 'URL d\'abonnement copiée dans le presse-papiers';
	@override String autoGroupTip({required Object group, required Object type}) => '[${group}] est un groupe automatique (${type}), qui sélectionne automatiquement les nœuds selon la latence/disponibilité. Pour choisir un nœud manuellement, utilisez un groupe manuel.';
	@override String switchNodeFailed({required Object p}) => 'Échec du changement de nœud : ${p}';
	@override String nodeSelected({required Object p}) => 'Nœud sélectionné : ${p}';
	@override String get startingCoreAndTesting => 'Démarrage du noyau et test de latence...';
	@override String chartMinutes({required Object p}) => '${p} min';
	@override String get chartUpload => 'Téléversement';
	@override String get chartDownload => 'Téléchargement';
	@override String get author => 'Auteur';
	@override String get githubRepo => 'Dépôt open source';
	@override String get openSourceLicense => 'Licence';
	@override String get submitFeedback => 'Commentaires et problèmes';
	@override String get copiedToClipboard => 'Copié dans le presse-papiers';
	@override String get autoScrollEnabled => 'Défilement automatique activé';
	@override String get autoScrollDisabled => 'Défilement automatique désactivé';
	@override String get pauseLogs => 'Mettre les journaux en pause';
	@override String get resumeLogs => 'Reprendre les journaux';
	@override String get scrollToLatest => 'Aller aux derniers';
	@override String get scrollToBottom => 'Défiler en bas';
	@override String newLogsCount({required Object p}) => '(${p} nouveaux journaux)';
	@override String get copiedLogContent => 'Contenu du journal copié';
	@override String get copyLog => 'Copier le journal';
	@override String get noLogsPrompt => 'Aucun journal pour l\'instant. Les journaux du noyau apparaîtront après le démarrage du proxy.';
	@override String get searchLogsHint => ' (IP, Domaine, Règle, Erreur...)';
	@override String get offlinePreviewPrompt => 'Mode aperçu hors ligne. Démarrez le proxy pour activer le routage et les tests de latence.';
	@override String get manualSelect => 'Manuel';
	@override String get autoSelect => 'Sélection auto';
	@override String get speedTestGroup => 'Tester la latence du groupe';
	@override String get pause => 'Pause';
	@override String get resume => 'Reprendre';
	@override String get ipInfo => 'Infos IP';
	@override String get ipFetching => 'Récupération des infos IP...';
	@override String get ipCopied => 'Adresse IP copiée dans le presse-papiers';
	@override String get ipLocation => 'Emplacement';
	@override String get ipIsp => 'Fournisseur';
	@override String get ipTapToFetch => 'Appuyez pour récupérer les infos IP';
	@override String get ipProxy => 'Sortie proxy';
	@override String get ipDirect => 'Direct local';
	@override String get ipAsn => 'ASN';
	@override String get ipOrg => 'Organisation';
	@override String get ipTimezone => 'Fuseau horaire';
	@override String get ipCoordinates => 'Coordonnées';
	@override String get ipMoreDetails => 'Plus de détails';
	@override String get ipLessDetails => 'Réduire';
	@override String get collapseAll => 'Tout réduire';
	@override String get expandAll => 'Tout développer';
	@override String get donateTitle => 'Soutenir Wmimo';
	@override String get donateThankYou => 'Wmimo est gratuit et open source. S\'il améliore votre expérience réseau, votre soutien aide à poursuivre son développement et sa maintenance.';
	@override String get tokenCurrency => 'Jeton';
	@override String get networkChain => 'Réseau';
	@override String get depositAddress => 'Adresse de dépôt APTOS';
	@override String get clickToCopy => 'Cliquer pour copier';
	@override String get copyAddressBtn => 'Copier l\'adresse';
	@override String get donateAddressCopied => 'Adresse copiée. Merci pour votre soutien.';
	@override String get donateTip => 'Assurez-vous que le réseau sélectionné est bien APTOS avant d\'effectuer le transfert. Compatible avec Bybit et tout portefeuille Aptos.';
	@override String get qrcodeParsing => 'Analyse du code QR...';
	@override String get qrcodeNotFound => 'Aucun code QR détecté';
	@override String get qrcodeSupportHint => 'Prend en charge les codes QR d\'abonnement, de nœud et de configuration';
	@override String get qrcodeCameraHint => 'Alignez le code QR dans le cadre pour le scanner automatiquement';
	@override String get flashlight => 'Lampe torche';
	@override String get screenshotDesc => 'Capturer l\'écran';
	@override String get fromImageDesc => 'Image locale';
	@override String get fromClipboardDesc => 'Lire le presse-papiers';
	@override String get errorPrompt => 'Erreur';
	@override String get copied => 'Copié';
	@override String get sortAndFilterNodes => 'Trier et filtrer les nœuds';
	@override String get sortOptions => 'Options de tri';
	@override String get sortDefault => 'Par défaut';
	@override String get sortLatency => 'Latence';
	@override String get sortName => 'Nom A-Z';
	@override String get sortRegion => 'Région';
	@override String get filterOptions => 'Options de filtrage';
	@override String portableUpdateTip({required Object version}) => 'Mode portable détecté :\nLa mise à jour automatique intégrée n\'est pas prise en charge en mode portable. Téléchargez la dernière archive ZIP portable depuis le dépôt et extrayez-la par-dessus.\n\nDernière version : v${version}';
	@override String get portableModeTipTitle => 'Avis sur le mode portable';
	@override String get noNodesToSpeedTest => 'Aucun nœud disponible à tester';
	@override String alreadyLatestVersion({required Object version}) => 'Déjà la dernière version (v${version})';
	@override String get checkUpdateFailed => 'Échec de la recherche de mises à jour, veuillez vérifier votre connexion réseau';
	@override String get hideTimeoutNodes => 'Masquer les nœuds expirés et hors ligne';
	@override String get hideTimeoutNodesDesc => 'Filtrer automatiquement les nœuds inaccessibles';
	@override String get speedtestScenario => 'Scénario cible de test de latence';
	@override String get speedtestScenarioSwitch => 'Scénario cible de test de latence';
	@override String get speedtestScenarioDesc => 'Sélectionnez les cibles pour tester la connectivité et la latence réelles';
	@override String get speedtestAllNodes => 'Tester tous les nœuds';
	@override String get retestTimeoutNodes => 'Retester les nœuds expirés';
	@override String switchedTargetScenario({required Object target}) => 'Scénario cible changé : ${target}';
	@override String get notTested => 'Non testé';
	@override String get timeoutOrFailed => 'Expiré / Inaccessible';
	@override String get identifiedRegion => 'Région';
	@override String get nodeProtocol => 'Protocole';
	@override String get currentLatency => 'Latence';
	@override String get testScenario => 'Scénario de test';
	@override String get belongsToGroup => 'Groupe';
	@override String get copyNodeName => 'Copier le nom';
	@override String get nodeNameCopied => 'Nom du nœud copié';
	@override String get testSingleNode => 'Tester le nœud';
	@override String get selectThisNode => 'Sélectionner ce nœud';
	@override String get allNodesNormal => 'Tous les nœuds sont disponibles, aucun nouveau test nécessaire';
	@override String get customUrlPrompt => 'URL personnalisée (ex. http://...)';
	@override String get customTarget => 'Cible personnalisée';
	@override String get downloadFailedTip => 'Échec du téléchargement du paquet de mise à jour. Vérifiez le réseau ou téléchargez depuis le site web.';
	@override String discoveredNewVersion({required Object version}) => 'Nouvelle version détectée : v${version}';
	@override String get preparingUpdate => 'Préparation de la mise à jour...';
	@override String get downloadingPackage => 'Téléchargement du paquet de mise à jour, veuillez patienter...';
	@override String get downloadUpdateNow => 'Télécharger la mise à jour';
	@override String get downloadFromWeb => 'Télécharger depuis le site web';
	@override String get switchSource => 'Changer';
	@override String get serverSwitch => 'Serveur de test';
	@override String get autoDetectBest => 'Détection auto du meilleur';
	@override String get serverSwitchDesc => 'Sélectionnez un CDN ou une cible personnalisée pour tester la connectivité';
	@override String autoSelectedBest({required Object server, required Object ping}) => 'Meilleur serveur sélectionné automatiquement : ${server} (${ping} ms)';
	@override String get networkGradeTitle => 'Score de qualité réseau';
	@override String get copyReport => 'Copier le rapport';
	@override String get reportCopied => 'Rapport copié dans le presse-papiers, prêt à partager';
	@override String get gamingExperience => 'Jeux';
	@override String get streamingExperience => 'Streaming';
	@override String get meetingExperience => 'Visioconférence';
	@override String get customSpeedtestUrl => 'URL de téléchargement personnalisée (https://...)';
	@override String get customSpeedtestSource => 'Serveur personnalisé';
	@override String get userSpecifiedUrl => 'URL spécifiée par l\'utilisateur';
	@override String cannotBeEmpty({required Object item}) => '${item} ne peut pas être vide';
	@override String alreadyExists({required Object item}) => '${item} existe déjà';
	@override String installFailedWithCode({required Object installer, required Object code}) => 'Échec de l\'installation de ${installer}, code de sortie : ${code}';
	@override String get resetSystemProxy => 'Réparer le réseau / Réinitialiser le proxy système';
	@override String get resetSystemProxyDesc => 'Efface les paramètres résiduels du proxy système et actualise le réseau après une fermeture anormale';
	@override String get resetSystemProxySuccess => 'Proxy système effacé et réinitialisé, réseau rétabli';
	@override String get networkDiagnostics => 'Diagnostic réseau et réparation auto';
	@override String get networkDiagnosticsDesc => 'Diagnostique l\'interface réseau, le DNS, les ports du noyau et le proxy avec réparation en un clic';
	@override String get sortLatencyDesc => 'Latence décroissante';
	@override String get sortNameDesc => 'Nom Z-A';
	@override String get sortMultiplier => 'Multiplicateur le plus bas';
	@override String get uwpLoopback => 'Utilitaire d\'exemption de bouclage UWP';
	@override String get uwpLoopbackDesc => 'Exempte Microsoft Store, Xbox, Minecraft et les applications UWP pour utiliser le proxy local';
	@override String get uwpExemptAllCommon => 'Exempter les recommandées';
	@override String get uwpApplySuccess => 'Exemptions de bouclage UWP appliquées avec succès';
	@override String get common => 'Courantes';
	@override String get exempted => 'Exemptées';
	@override String get notExempted => 'Non exemptées';
	@override String get deselectAll => 'Tout désélectionner';
	@override String get userApps => 'Applications utilisateur';
	@override String get systemApps => 'Applications système';
	@override String get selectedOnly => 'Sélectionnées';
	@override String get proxySelectedMode => 'Proxy pour les applications sélectionnées uniquement';
	@override String get proxySelectedModeDesc => 'Les applications sélectionnées passent par le proxy, les autres se connectent directement';
	@override String get bypassSelectedMode => 'Contourner pour les applications sélectionnées';
	@override String get bypassSelectedModeDesc => 'Les applications sélectionnées se connectent directement, les autres passent par le proxy';
	@override String get invertSelection => 'Inverser la sélection';
	@override String get all => 'Toutes';
	@override String get showAppIcon => 'Afficher l\'icône de l\'application';
	@override String get proxySelection => 'Sélection du proxy';
	@override String get regionHk => '🇭🇰 Hong Kong';
	@override String get regionJp => '🇯🇵 Japon';
	@override String get regionSg => '🇸🇬 Singapour';
	@override String get regionTw => '🇹🇼 Taïwan';
	@override String get regionUs => '🇺🇸 États-Unis';
	@override String get regionKr => '🇰🇷 Corée du Sud';
	@override String get macMoveToApplications => 'Veuillez déplacer Wmimo dans le dossier Applications avant de le lancer';
	@override String get notifCurrentNode => 'Nœud';
	@override String get notifMode => 'Mode';
	@override String get notifPort => 'Port';
	@override String get notifProfile => 'Profil';
	@override String get notifDisconnect => 'Déconnecter';
	@override String get notifSwitchNode => 'Changer de nœud';
	@override String get notifVpnConnected => 'Proxy VPN connecté';
	@override String get connectionDetails => 'Détails de la connexion';
	@override String get sourceAddress => 'Adresse source';
	@override String get destinationAddress => 'Adresse de destination';
	@override String get host => 'Hôte';
	@override String get process => 'Processus';
	@override String get processPath => 'Chemin du processus';
	@override String get proxyChain => 'Chaîne proxy';
	@override String get networkProtocol => 'Protocole';
	@override String get trafficUpload => 'Trafic montant';
	@override String get trafficDownload => 'Trafic descendant';
	@override String get connectionDuration => 'Durée';
	@override String get connectionStart => 'Heure de début';
	@override String get copyHost => 'Copier l\'hôte';
	@override String get copyAllDetails => 'Copier tous les détails';
	@override String get closeThisConnection => 'Fermer la connexion';
	@override String get sortByDownload => 'Par téléchargement';
	@override String get sortByUpload => 'Par téléversement';
	@override String get sortBySpeed => 'Par vitesse';
	@override String get sortByDuration => 'Par durée';
	@override String get sortByHost => 'Par hôte';
	@override String get realtimeSpeed => 'Vitesse en temps réel';
	@override String get totalUpload => 'Téléversement total';
	@override String get totalDownload => 'Téléchargement total';
	@override String get activeConnections => 'Actives';
	@override String get openInFolder => 'Afficher dans le dossier';
	@override String get openProfilesDir => 'Ouvrir le dossier des profils';
	@override String get profilePatches => 'Surcharges du profil';
	@override String nodeCount({required Object p}) => '${p} nœuds';
	@override String get copyFilePath => 'Copier le chemin du fichier';
	@override String get duplicateProfile => 'Dupliquer le profil';
	@override String get useThisProfile => 'Utiliser ce profil';
	@override String get websiteTest => 'Test de sites web';
	@override String get testAll => 'Tout tester';
	@override String get addTestWebsite => 'Ajouter un site de test';
	@override String get websiteName => 'Nom du site';
	@override String get websiteUrl => 'URL de test';
	@override String get websiteNameHint => 'Nom du site (ex. Cloudflare)';
	@override String get websiteInputEmpty => 'Veuillez saisir le nom et l\'URL du site';
	@override String get autoRefresh => 'Actualisation auto';
	@override String get currentProfile => 'Profil actuel';
	@override String get quickActions => 'Actions rapides';
	@override String get fastest => 'Le plus rapide';
	@override String get hideTimeout => 'Masquer les expirés';
	@override String get filteredTimeout => 'Expirés filtrés';
	@override String get tunDeviceCreateFailed => 'Impossible de créer l\'adaptateur réseau virtuel TUN';
	@override String get test => 'Tester';
	@override String get addWebsite => 'Ajouter un site';
	@override String get maxWebsitesReached => 'Vous pouvez ajouter jusqu\'à 6 sites de test';
	@override String get sideBySideLayout => 'Disposition côte à côte';
	@override String get sideBySideLayoutTips => 'Afficher les cartes du tableau de bord et la liste des abonnements côte à côte sur grand écran';
	@override String get uiAnimations => 'Animations de l\'interface';
	@override String get uiAnimationsTips => 'Activer des transitions fluides lors des changements de page, indicateurs d\'état et pliage de cartes';
	@override String get homeCardsManage => 'Cartes du tableau de bord';
	@override String get homeCardsManageTips => 'Personnaliser la visibilité des cartes sur le tableau de bord principal';
	@override String get cardTrafficChart => 'Statistiques de trafic';
	@override String get cardWebsiteTest => 'Test de latence de sites web';
	@override String get cardIpInfo => 'Infos IP et sortie';
	@override String get cardSubscription => 'Abonnement et quota';
	@override String get cardQuickActions => 'Outils d\'action rapide';
	@override String get resetDefaultCards => 'Réinitialiser';
	@override String get collapseAllCards => 'Tout réduire';
	@override String get expandAllCards => 'Tout développer';
	@override String get sectionGeneral => 'Général et noyau';
	@override String get sectionRoutingTools => 'Routage, chaîne et diagnostic';
	@override String get sectionData => 'Données et synchronisation';
	@override String get sectionSupport => 'Aide et à propos';
	@override String get sectionAppearance => 'Apparence et comportement';
	@override String get sectionNetworkSub => 'Tests et requêtes';
	@override String get sectionDesktop => 'Intégration bureau (Démarrage, barre système et proxy)';
	@override String get sectionMobile => 'Maintien en vie et autorisations mobiles';
	@override String get sectionLaunchConnect => 'Démarrage et connexion';
	@override String get sectionUpdates => 'Mises à jour';
	@override String get sectionReset => 'Réinitialisation';
	@override String get sectionCoreBasic => 'Écoute et contrôle';
	@override String get sectionCoreRouting => 'Routage, TUN et accès';
	@override String get sectionCoreRules => 'Règles et surcharges';
	@override String get sectionCoreProtocol => 'Transport et protocoles';
	@override String get sectionCoreServices => 'Services du noyau';
	@override String get batteryOptimization => 'Optimisation de la batterie (Maintien actif)';
	@override String get batteryOptimizationExempted => 'Exemptée';
	@override String get batteryOptimizationRestricted => 'Restreinte (appuyer pour autoriser)';
	@override String get appPermissionsSettings => 'Autorisations système de l\'application';
	@override String get previewFinalConfig => 'Aperçu de la configuration finale du noyau';
	@override String filterCategory({required Object p}) => 'Filtrer ${p}';
	@override String get directModeBannerTip => 'Le mode direct est actif. Tout le trafic se connecte directement sans utiliser les nœuds proxy.';
	@override String get iconUrlOptional => 'URL de l\'icône (laisser vide pour récupérer automatiquement le favicon)';
	@override String get schemeConnectConfirm => 'Une requête externe souhaite connecter le proxy. Autoriser ?';
	@override String get schemeDisconnectConfirm => 'Une requête externe souhaite déconnecter le proxy. Autoriser ?';
	@override String get schemeReconnectConfirm => 'Une requête externe souhaite reconnecter le proxy. Autoriser ?';
	@override String get schemeInstallConfirm => 'Une requête externe souhaite importer un abonnement. Autoriser ?';
	@override String get tvModeTips => 'Optimisé pour Android TV et télécommandes D-pad : protection du focus, saisie en fenêtre contextuelle et anneau de focus contrasté';
	@override String get tapQrToEnlarge => 'Appuyez sur le code QR pour l\'agrandir';
	@override String get keepVpnOnTaskRemoved => 'Rester connecté lors de la fermeture de la tâche';
	@override String get keepVpnOnTaskRemovedTips => 'Maintient le VPN connecté lorsque vous balayez l\'application depuis les récentes ; appuyez sur Déconnecter dans la notification pour arrêter';
	@override String get tunMtuTips => 'Recommandé 1280-1500 (1500 par défaut), jusqu\'à 9000 pour les trames jumbo ; reconnectez TUN après modification';
	@override String get mergeProfiles => 'Fusionner des abonnements';
	@override String get mergeProfilesDesc => 'Combiner les nœuds de plusieurs abonnements dans un profil unifié avec filtrage par source';
	@override String get mergeProfilesBadge => 'Fusionné';
	@override String get mergeSelectSources => 'Sélectionner les profils sources (au moins 2)';
	@override String get mergeMinTwoError => 'Veuillez sélectionner au moins 2 profils sources';
	@override String get mergeRuleSource => 'Source des règles de routage';
	@override String get mergeRuleDefault => 'Règles par défaut intégrées';
	@override String get loadBalanceStrategy => 'Stratégie d\'équilibrage de charge';
	@override String get loadBalanceRoundRobin => 'Round-Robin (Alternance)';
	@override String get loadBalanceConsistentHash => 'Hachage cohérent (Fixé par cible)';
	@override String get loadBalanceRoundRobinTip => 'Répartit séquentiellement les requêtes entre les nœuds sains ; le hachage cohérent associe une même destination à un seul nœud';
	@override String get allSources => 'Toutes les sources';
	@override String get sortProfiles => 'Réorganiser les profils';
	@override String get sortProfilesTips => 'Faites glisser la poignée à droite pour réorganiser librement les profils';
	@override String get pinToTop => 'Placer en haut';
	@override String get accentColor => 'Couleur d\'accentuation';
	@override String get accentColorTips => 'Personnaliser la couleur d\'accentuation principale de l\'application';
	@override String get accentColorCustomHex => 'Code hexadécimal personnalisé (ex. #00BCDF)';
	@override String get accentColorInvalidHex => 'Couleur hexadécimale invalide';
	@override String get layoutMode => 'Mode de disposition';
	@override String get layoutModeTips => 'Verrouiller la barre latérale (bureau) ou la barre inférieure (mobile) afin que le redimensionnement de la fenêtre ne change pas la disposition';
	@override String get layoutModeAuto => 'Automatique (selon la fenêtre)';
	@override String get layoutModeDesktop => 'Bureau (barre latérale)';
	@override String get layoutModeMobile => 'Mobile (barre inférieure)';
	@override String get delayTestConcurrency => 'Concurrence des tests de latence';
	@override String get delayTestConcurrencyTips => 'Nombre max. de tests de latence en parallèle (1-64). Des valeurs plus faibles réduisent les pics CPU/mémoire et les délais dépassés';
	@override String get hosts => 'Hôtes (Hosts)';
	@override String get httpPort => 'Port HTTP';
	@override String get socksPort => 'Port SOCKS';
	@override String get bindAddress => 'Adresse d\'écoute';
	@override String get globalUa => 'UA global';
	@override String get etagSupport => 'Prise en charge ETag';
	@override String get endpointIndependentNat => 'NAT indépendant du point de terminaison';
	@override String get udpTimeout => 'Délai UDP (s)';
	@override String get ntpInterval => 'Intervalle (min)';
	@override String get ntpWriteToSystem => 'Écrire dans le système';
	@override String get forceDnsMapping => 'Forcer le mappage DNS';
	@override String get parsePureIp => 'Analyser les IP pures';
	@override String get geodataMode => 'Mode Geodata';
	@override String get geoAutoUpdate => 'Mise à jour auto Geo';
	@override String get geoUpdateInterval => 'Intervalle de mise à jour Geo (h)';
}

// Path: permission
class _Translations$permission$fr implements Translations$permission$en {
	_Translations$permission$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get camera => 'Appareil photo';
	@override String get screen => 'Enregistrement d\'écran';
	@override String get appQuery => 'Obtenir la liste des applications';
	@override String request({required Object p}) => 'Activer l\'autorisation [${p}]';
	@override String requestNeed({required Object p}) => 'Veuillez activer l\'autorisation [${p}]';
}

// Path: tls
class _Translations$tls$fr implements Translations$tls$en {
	_Translations$tls$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get insecure => 'Ignorer la vérification du certificat';
	@override String get certificate => 'Certificat';
	@override String get privateKey => 'Clé privée';
	@override String get customTrustCert => 'Certificats personnalisés';
}

// Path: tun
class _Translations$tun$fr implements Translations$tun$en {
	_Translations$tun$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get stack => 'Pile réseau';
	@override String get stackGvisor => 'gVisor';
	@override String get stackGvisorDesc => 'Pile réseau en espace utilisateur, haute stabilité et compatibilité';
	@override String get stackSystem => 'Système';
	@override String get stackSystemDesc => 'Pile réseau native du système d\'exploitation, hautes performances mais dépendante du système';
	@override String get stackMixed => 'Mixte';
	@override String get stackMixedDesc => 'Mode pile mixte, équilibrant performances et compatibilité';
	@override String get stackMips => 'MIPS (Mihomo IP Stack)';
	@override String get stackMipsDesc => 'Pile IP haute performance de Mihomo avec débit élevé et faible latence';
	@override String get inet4Address => 'Adresse passerelle IPv4';
	@override String get inet6Address => 'Adresse passerelle IPv6';
	@override String get dnsHijack => 'Interception DNS';
	@override String get strictRoute => 'Routage strict';
	@override String get tunDefaultRoute => 'Route par défaut';
	@override String get icmpForward => 'Transfert ICMP';
	@override String get allowBypass => 'Autoriser les applications à contourner le VPN';
	@override String get appendHttpProxy => 'Ajouter le proxy HTTP au VPN';
	@override String get bypassHttpProxyDomain => 'Domaines autorisés à contourner le proxy HTTP';
}

// Path: dns
class _Translations$dns$fr implements Translations$dns$en {
	_Translations$dns$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get listen => 'Écoute';
	@override String get fakeIp => 'fake-ip';
	@override String get fallback => 'Secours';
	@override String get preferH3 => 'Préférer DoH H3';
	@override String get useHosts => 'Utiliser Hosts';
	@override String get useSystemHosts => 'Utiliser le fichier Hosts système';
	@override String get enhancedMode => 'Mode avancé';
	@override String get fakeIPFilterMode => 'Mode de filtrage ${_root.dns.fakeIp}';
	@override String get fakeIPFilter => 'Filtre ${_root.dns.fakeIp}';
	@override String get respectRules => 'Respecter les règles';
	@override String get nameServer => 'Serveur de noms';
	@override String get defaultNameServer => '${_root.dns.nameServer} ${_root.meta.byDefault}';
	@override String get proxyNameServer => '${_root.dns.nameServer} ${_root.meta.proxy}';
	@override String get directNameServer => '${_root.dns.nameServer} ${_root.meta.direct}';
	@override String get fallbackNameServer => '${_root.dns.nameServer} de ${_root.dns.fallback}';
	@override String get fallbackGeoIp => '${_root.dns.fallback} GeoIP';
	@override String get fallbackGeoIpCode => '${_root.dns.fallback} GeoIpCode';
	@override String get flushCache => 'Vider le cache DNS';
	@override String get flushCacheSuccess => 'Caches DNS et Fake-IP vidés avec succès';
	@override String get presets => 'Préréglages DNS rapides';
	@override String get presetSpeed => 'Double pile haute vitesse';
	@override String get presetSpeedDesc => 'AliDNS DoH3 + DNSPod DoH : connexion domestique instantanée, routage sélectif intelligent';
	@override String get presetSecure => 'Anti-pollution et confidentialité';
	@override String get presetSecureDesc => 'Cloudflare DoH3 + Google DoH : élimine le détournement et la censure DNS';
	@override String get presetAdGuard => 'AdGuard Anti-pub et propre';
	@override String get presetAdGuardDesc => 'AdGuard DoQ + AliDNS DoH : filtrage approfondi des requêtes et protection de la vie privée';
	@override String get overwriteDesc => 'Remplacer la configuration DNS des profils d\'abonnement';
	@override String get enableDesc => 'Activer le résolveur DNS personnalisé';
	@override String get resetFakeIpFilter => 'Restaurer les valeurs par défaut';
	@override String get resetFakeIpFilterConfirm => 'Voulez-vous vraiment restaurer la liste recommandée de filtres Fake-IP ?';
	@override String get dnsTester => 'Diagnostic de requête DNS en direct';
	@override String get testQuery => 'Tester';
	@override String get fakeIpDetected => 'Correspondance Fake-IP';
	@override String get realIpDetected => 'IP publique réelle';
	@override String get addServer => 'Ajouter un serveur DNS';
	@override String get geoAssetsTitle => 'Bases de données hors ligne GEO';
	@override String get geoAssetsDesc => 'Gérer les ensembles de règles de domaines GeoSite, les bases GeoIP et ASN';
	@override String get cdnSource => 'Miroir CDN de téléchargement';
	@override String get updateAll => 'Tout mettre à jour';
	@override String get updateSuccess => 'Mise à jour réussie';
	@override String get updateFailed => 'Échec de la mise à jour';
	@override String get addPresetServer => 'Ajouter un DNS prédéfini';
	@override String manageFakeIpFilter({required Object p}) => 'Gérer la liste des filtres (${p})';
	@override String fakeIpFilterDesc({required Object p}) => '${p} règles de domaine contournent la résolution Fake-IP pour éviter les problèmes d\'isolation réseau.';
	@override String get geoInstalled => 'Installé';
	@override String get geoNotInstalled => 'Non installé';
	@override String get geoNeverUpdated => 'Jamais';
	@override String get geoDownloading => 'Téléchargement...';
	@override String geoIntervalHours({required Object p}) => '${p} h';
	@override String geoIntervalDays({required Object p}) => '${p} j';
	@override String get cdnJsdelivrName => 'CDN mondial jsDelivr (Recommandé)';
	@override String get cdnJsdelivrDesc => 'CDN accéléré en périphérie par Cloudflare, idéal pour le téléchargement direct';
	@override String get cdnFastgitName => 'Miroir GitHub haute vitesse (Direct)';
	@override String get cdnFastgitDesc => 'Miroir proxy inverse pour GitHub Releases sans proxy';
	@override String get cdnGithubName => 'GitHub officiel (MetaCubeX)';
	@override String get cdnGithubDesc => 'Dépôt officiel des versions MetaCubeX';
	@override String get assetGeositeName => 'Base de règles de domaines GeoSite';
	@override String get assetGeositeDesc => 'Catégories de domaines pour un routage précis avec les règles GEOSITE';
	@override String get assetGeoipName => 'Base de routage GeoIP';
	@override String get assetGeoipDesc => 'Données mondiales de sous-réseaux IP pour la correspondance des règles GEOIP';
	@override String get assetCountryName => 'Base GeoLite2 Country (MMDB)';
	@override String get assetCountryDesc => 'Base MaxMind essentielle pour la localisation par pays DNS et le routage du noyau';
	@override String get assetAsnName => 'Base d\'opérateurs GeoLite2 ASN';
	@override String get assetAsnDesc => 'Identifie l\'opérateur et le numéro de système autonome de l\'IP cible (règles IP-ASN)';
	@override String get advanced => 'DNS Avancé';
	@override String get proxyServerNameServer => 'DNS du serveur proxy';
	@override String entriesCount({required Object n}) => '${n} entrées';
}

// Path: sniffer
class _Translations$sniffer$fr implements Translations$sniffer$en {
	_Translations$sniffer$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get overrideDest => 'Remplacer';
}

// Path: profilePatchMode
class _Translations$profilePatchMode$fr implements Translations$profilePatchMode$en {
	_Translations$profilePatchMode$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get currentSelected => 'Sélection actuelle';
	@override String get overwrite => 'Surcharge intégrée';
	@override String get noOverwrite => 'Intégré - sans surcharge';
}

// Path: hotkeys
class _Translations$hotkeys$fr implements Translations$hotkeys$en {
	_Translations$hotkeys$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Paramètres des raccourcis clavier';
	@override String get enableGlobal => 'Activer les raccourcis globaux';
	@override String get enableGlobalTip => 'Réagir aux raccourcis même en arrière-plan ou lorsque l\'application est inactive';
	@override String get shortcutsList => 'Liste des raccourcis';
	@override String get shortcutsDesc => 'Configurer les raccourcis globaux et bascules à l\'échelle du système';
	@override String get toggleWindow => 'Afficher / Masquer la fenêtre principale';
	@override String get toggleWindowTip => 'Basculer rapidement la visibilité entre le bureau et la barre système';
	@override String get toggleProxy => 'Connecter / Déconnecter le proxy';
	@override String get toggleProxyTip => 'Basculer en une touche l\'état de connexion du noyau proxy';
	@override String get toggleSystemProxy => 'Basculer le proxy système';
	@override String get toggleSystemProxyTip => 'Activer ou désactiver rapidement le proxy système';
	@override String get cycleMode => 'Changer le mode de routage';
	@override String get cycleModeTip => 'Parcourir séquentiellement : Règles ➔ Global ➔ Direct';
	@override String get resetDefault => 'Réinitialiser par défaut';
	@override String get toggleTun => 'Basculer le mode TUN';
	@override String get toggleTunTip => 'Activer ou désactiver rapidement le mode adaptateur virtuel TUN';
	@override String get pressShortcut => 'Appuyez sur un raccourci...';
	@override String get recordHint => 'Cliquez sur un raccourci pour le redéfinir. Échap pour annuler, Retour arrière pour effacer.';
	@override String get unbound => 'Non défini';
	@override String conflictTip({required Object action}) => 'Le raccourci est en conflit avec « ${action} »';
	@override String get modifierRequired => 'Incluez au moins une touche de modification (Ctrl / Alt / Shift / ⌘)';
	@override String get registerFailed => 'Échec de l\'enregistrement (peut-être déjà utilisé)';
	@override String get clearShortcut => 'Effacer le raccourci';
}

// Path: chain_proxy
class _Translations$chain_proxy$fr implements Translations$chain_proxy$en {
	_Translations$chain_proxy$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Proxy en chaîne';
	@override String get desc => 'Enchaînez 2 nœuds ou plus (Relais d\'entrée ➔ Transit ➔ Sortie) via dialer-proxy pour combiner faible latence et IP résidentielle, avec synchronisation automatique dans les groupes de sélection.';
	@override String get add => 'Nouveau proxy en chaîne';
	@override String get edit => 'Modifier le proxy en chaîne';
	@override String get delete => 'Supprimer';
	@override String get delete_confirm => 'Voulez-vous vraiment supprimer ce proxy en chaîne ?';
	@override String get name => 'Nom du proxy en chaîne';
	@override String get name_hint => 'ex. : Relais HK ➔ Résidentiel US';
	@override String get hop1 => 'Saut 1 : Relais d\'entrée (Transit)';
	@override String get hop1_select_title => 'Sélectionner le nœud du saut 1 (Relais d\'entrée)';
	@override String get hop1_placeholder => 'Nœud saut 1';
	@override String get hop2 => 'Saut 2 : Sortie finale (Cible)';
	@override String get hop2_select_title => 'Sélectionner le nœud du saut 2 (Sortie finale)';
	@override String get hop2_placeholder => 'Nœud saut 2';
	@override String get select_node => 'Appuyez pour choisir un nœud';
	@override String get preview => 'Aperçu de la topologie';
	@override String get local_device => 'Appareil';
	@override String get internet => 'Internet';
	@override String get save_success => 'Proxy en chaîne enregistré et synchronisé avec les groupes de sélection';
	@override String get empty_tip => 'Aucun proxy en chaîne pour l\'instant. Appuyez ci-dessus pour en créer un.';
	@override String get test_latency => 'Ping';
	@override String get node_missing_warning => 'Certains sauts n\'existent pas dans le profil actuel et ont été ignorés en toute sécurité.';
	@override String get name_empty_warning => 'Veuillez saisir un nom pour le proxy en chaîne';
	@override String get hop1_empty_warning => 'Veuillez sélectionner le nœud d\'entrée';
	@override String get hop2_empty_warning => 'Veuillez sélectionner le nœud de sortie';
	@override String get hop_same_warning => 'Les sauts d\'une même chaîne ne peuvent pas répéter le même nœud';
	@override String active_count({required Object active, required Object total}) => '${active} / ${total} actifs';
	@override String hop_count_badge({required Object count}) => '${count} sauts';
	@override String get hop_entry => 'Saut 1 : Relais d\'entrée';
	@override String hop_transit({required Object index}) => 'Saut ${index} : Transit';
	@override String hop_exit({required Object index}) => 'Saut ${index} : Sortie finale';
	@override String get add_transit_hop => 'Ajouter un saut de transit';
	@override String get swap_hops => 'Inverser les sauts adjacents';
	@override String get remove_hop => 'Supprimer le saut';
	@override String get reset_name => 'Nommer auto selon les sauts';
	@override String get use_now => 'Utiliser maintenant';
	@override String switched_to_chain({required Object group, required Object name}) => '« ${group} » basculé vers « ${name} »';
	@override String get enable_before_use => 'Veuillez d\'abord activer ce proxy en chaîne';
	@override String get enable_before_test => 'Veuillez activer ce proxy en chaîne avant de tester la latence';
	@override String get hop_duplicate_warning => 'Impossible de sélectionner des nœuds en double dans la même chaîne';
	@override String get hop_group_not_exit_warning => 'Les sauts de transit et de sortie doivent être des nœuds proxy concrets, pas des groupes de politiques';
	@override String get picker_entry_hint => 'Le saut d\'entrée accepte à la fois les nœuds proxy et les groupes de politiques';
	@override String get picker_node_only_hint => 'Les sauts de transit et de sortie acceptent uniquement des nœuds proxy concrets';
	@override String get hops_label => 'Séquence des sauts (Glisser pour réorganiser / Inverser)';
	@override String get all_nodes => 'Tous';
}

// Path: widget
class _Translations$widget$fr implements Translations$widget$en {
	_Translations$widget$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get statusTitle => 'État du nœud';
	@override String get statusDesc => 'Consultez l\'état VPN, la latence du nœud et activez/désactivez le proxy en un appui';
	@override String get trafficTitle => 'Trafic en direct';
	@override String get trafficDesc => 'Surveillez les vitesses montant/descendant, le trafic de session et le quota du forfait';
	@override String get quickSwitchTitle => 'Changement rapide';
	@override String get quickSwitchDesc => 'Changez de nœud proxy, de mode de sortie et de profil depuis l\'écran d\'accueil';
	@override String get upload => 'Téléversement';
	@override String get download => 'Téléchargement';
	@override String get sessionTotal => 'Session';
	@override String get quota => 'Quota du forfait';
	@override String get remaining => 'Restant';
	@override String get noProfile => 'Aucun profil';
	@override String get noNodes => 'Aucun nœud';
	@override String get tapToConnect => 'Appuyer pour connecter';
	@override String get tapToDisconnect => 'Appuyer pour arrêter';
	@override String get modeRule => 'Règles';
	@override String get modeGlobal => 'Global';
	@override String get modeDirect => 'Direct';
	@override String get refresh => 'Actualiser';
	@override String get switchNode => 'Changer de nœud';
	@override String get switchProfile => 'Changer de profil';
}

// Path: script
class _Translations$script$fr implements Translations$script$en {
	_Translations$script$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get newScript => 'Nouveau script JS (Modèle)';
	@override String get createFailed => 'Échec de la création du script';
	@override String get dryRun => 'Tester l\'exécution du script';
	@override String get dryRunFailed => 'Échec du test d\'exécution du script';
	@override String dryRunSuccess({required Object profile, required Object ms}) => 'Test d\'exécution réussi (${profile} · ${ms}ms)';
	@override String truncated({required Object total}) => '... (tronqué, ${total} caractères au total)';
	@override String get overlay => 'Superposition';
	@override String overlayOrder({required Object order}) => 'Superposition #${order}';
	@override String get overlayOnTip => 'Superposition globale activée (appuyer pour désactiver)';
	@override String get overlayOffTip => 'Activer la superposition globale (exécuter plusieurs scripts dans l\'ordre)';
	@override String get bannerTip => 'Prend en charge les surcharges YAML et les scripts JS (main(config, profileName)). Activez « Superposition » pour exécuter plusieurs scripts JS globalement dans l\'ordre de la liste.';
}

// Path: settingTips
class _Translations$settingTips$fr implements Translations$settingTips$en {
	_Translations$settingTips$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get redirPort => 'redir-port\nPort proxy transparent Linux REDIRECT (vide = désactivé).';
	@override String get tproxyPort => 'tproxy-port\nPort proxy transparent Linux TPROXY TCP/UDP (vide = désactivé).';
	@override String get globalUa => 'global-ua\nUser-Agent HTTP global pour les abonnements et règles.';
	@override String get etagSupport => 'etag-support\nActiver le cache HTTP ETag pour éviter les retéléchargements.';
	@override String get inboundTfo => 'inbound-tfo\nActiver TCP Fast Open entrant (support noyau requis).';
	@override String get inboundMptcp => 'inbound-mptcp\nActiver MultiPath TCP entrant (support noyau requis).';
	@override String get interfaceName => 'interface-name\nInterface physique de sortie (ex. eth0, en0).';
	@override String get routingMark => 'routing-mark\nMarque fwmark pour le routage Linux.';
	@override String get geodataLoader => 'geodata-loader\nChargeur Geo :\n• memconservative : faible mémoire\n• standard : plus rapide';
	@override String get geositeMatcher => 'geosite-matcher\nMoteur GeoSite :\n• succinct : compact\n• mph : plus rapide sur grandes listes';
	@override String get skipAuthPrefixes => 'skip-auth-prefixes\nPlages IP CIDR exemptées d’authentification LAN.';
	@override String get lanAllowedIps => 'lan-allowed-ips\nListe blanche IP CIDR pour le proxy LAN.';
	@override String get lanDisallowedIps => 'lan-disallowed-ips\nListe noire IP CIDR pour le proxy LAN.';
	@override String get gso => 'gso\nActiver Linux GSO pour améliorer le débit TUN.';
	@override String get gsoMaxSize => 'gso-max-size\nTaille maximale GSO en octets (défaut 65536).';
	@override String get routeAddress => 'route-address\nPlages IP CIDR routées vers TUN.';
	@override String get routeExcludeAddress => 'route-exclude-address\nPlages IP CIDR exclues de TUN.';
	@override String get includeInterface => 'include-interface\nCapturer uniquement ces interfaces.';
	@override String get excludeInterface => 'exclude-interface\nExclure ces interfaces de TUN.';
	@override String get includeUid => 'include-uid\nRouter uniquement ces UID (séparés par des virgules).';
	@override String get excludeUid => 'exclude-uid\nExclure ces UID (séparés par des virgules).';
	@override String get includeAllNetworks => 'includeAllNetworks (iOS / macOS)\nForcer tout le trafic dans le tunnel NetworkExtension.';
	@override String get excludeLocalNetworks => 'excludeLocalNetworks (iOS / macOS)\nGarder le trafic LAN (AirPlay, AirDrop) direct.';
	@override String get excludeCellularServices => 'excludeCellularServices (iOS / macOS)\nExclure les services cellulaires du VPN.';
	@override String get excludeApns => 'excludeApns (iOS / macOS)\nExclure Apple Push (APNs) pour les notifications.';
	@override String get excludeDeviceCommunication => 'excludeDeviceCommunication (iOS / macOS)\nExclure la communication P2P entre appareils.';
	@override String get enforceRoutes => 'enforceRoutes (iOS / macOS)\nAppliquer strictement les routes du tunnel.';
	@override String get autoRouteUseSubRangesByDefault => 'autoRouteUseSubRangesByDefault (iOS / macOS)\nUtiliser des sous-réseaux découpés au lieu de 0.0.0.0/0.';
	@override String get ntpDialerProxy => 'dialer-proxy\nProxy/groupe pour NTP (vide = direct).';
	@override String get snifferForceDomain => 'force-domain\nDomaines à analyser systématiquement.';
	@override String get snifferSkipDomain => 'skip-domain\nDomaines exclus du sniffing.';
	@override String get snifferSkipSrcAddress => 'skip-src-address\nPlages IP CIDR source exclues.';
	@override String get snifferSkipDstAddress => 'skip-dst-address\nPlages IP CIDR destination exclues.';
	@override String get snifferPortWhitelist => 'port-whitelist\nPorts/plages à analyser (ex. 80, 443, 8080-8880).';
}

// Path: uiCustom
class _Translations$uiCustom$fr implements Translations$uiCustom$en {
	_Translations$uiCustom$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get sectionGlobal => 'Apparence et taille';
	@override String get sectionHome => 'Style des cartes d\'accueil';
	@override String get density => 'Densité de l\'interface';
	@override String get densityCompact => 'Compacte';
	@override String get densityStandard => 'Standard';
	@override String get densityComfortable => 'Confortable';
	@override String get densityLarge => 'Grande';
	@override String get fontScale => 'Échelle de police';
	@override String get cardRadius => 'Rayon des cartes';
	@override String get radiusSmall => 'Petit (6px)';
	@override String get radiusMedium => 'Moyen (14px)';
	@override String get radiusDefault => 'Défaut (18px)';
	@override String get radiusLarge => 'Grand (24px)';
	@override String get cardStyle => 'Style de carte';
	@override String get cardStyleOutlined => 'Contour';
	@override String get cardStyleElevated => 'Ombre';
	@override String get cardStyleFlat => 'Plat';
	@override String get amoledDark => 'Noir pur (AMOLED)';
	@override String get amoledDarkTips => 'Utiliser un fond noir pur en mode sombre';
	@override String get sidebarDefaultCollapsed => 'Réduire la barre latérale par défaut';
	@override String get sidebarWidth => 'Largeur de la barre latérale';
	@override String get listRowDensity => 'Densité des lignes';
	@override String get homeTopDensity => 'Taille de la carte supérieure';
	@override String get homeConnectStyle => 'Contrôle de connexion';
	@override String get connectStyleButton => 'Bouton';
	@override String get connectStyleSwitch => 'Interrupteur';
	@override String get homeTopLayout => 'Disposition supérieure';
	@override String get topLayoutAuto => 'Auto';
	@override String get topLayoutSplit => 'Double colonne';
	@override String get topLayoutStacked => 'Empilé';
	@override String get homeCardSpacing => 'Espacement des cartes';
	@override String get homeSplitRatio => 'Ratio des colonnes';
	@override String get ratioLeftNarrow => '42:58';
	@override String get ratioBalanced => '50:50';
	@override String get ratioLeftWide => '58:42';
}

// Path: main.tray
class _Translations$main$tray$fr implements Translations$main$tray$en {
	_Translations$main$tray$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get menuOpen => 'Afficher la fenêtre';
	@override String get menuExit => 'Quitter';
	@override String get coreDisconnected => 'Déconnecté';
	@override String get coreRunning => 'Connecté';
	@override String get startProxy => 'Connecter';
	@override String get stopProxy => 'Déconnecter';
	@override String get restartCore => 'Redémarrer le noyau';
	@override String get systemProxyItem => 'Proxy système';
	@override String get tunModeItem => 'Mode TUN';
	@override String get outboundMode => 'Mode proxy';
	@override String get modeRule => 'Règles';
	@override String get modeGlobal => 'Global';
	@override String get modeDirect => 'Direct';
	@override String get profilesMenu => 'Profils';
	@override String get updateAllProfiles => 'Mettre à jour tous les profils';
	@override String get proxyNodes => 'Nœuds proxy';
	@override String get tools => 'Outils';
	@override String get copyProxyCmd => 'Copier la commande proxy';
	@override String get delayTestAll => 'Tester la latence de tous les nœuds';
	@override String get openDashboard => 'Ouvrir le tableau de bord';
	@override String get resetSystemProxy => 'Réparer le réseau / Réinitialiser le proxy système';
	@override String get copyCmdPowerShell => 'Commande PowerShell';
	@override String get copyCmdCmd => 'Commande CMD';
	@override String get copyCmdBash => 'Commande Bash/Zsh';
}

/// The flat map containing all translations for locale <fr>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsFr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'WelcomeLanguageScreen.welcomeTitle' => 'Bienvenue dans Wmimo',
			'WelcomeLanguageScreen.selectLanguage' => 'Choisir la langue',
			'WelcomeLanguageScreen.subtitle' => 'Veuillez sélectionner votre langue préférée. Vous pourrez la modifier à tout moment dans les paramètres.',
			'WelcomeLanguageScreen.start' => 'Commencer',
			'BackupAndSyncWebdavScreen.webdavServerUrl' => 'URL du serveur',
			'BackupAndSyncWebdavScreen.webdavRequired' => 'Ne peut pas être vide',
			'BackupAndSyncWebdavScreen.webdavLoginFailed' => 'Échec de la connexion :',
			'BackupAndSyncWebdavScreen.webdavListFailed' => 'Impossible de récupérer la liste des fichiers :',
			'BackupAndSyncWebdavScreen.noBackupsYet' => 'Aucune sauvegarde cloud pour le moment. Appuyez sur Téléverser ci-dessus pour en créer une.',
			'BackupAndSyncWebdavScreen.deleteConfirm' => ({required Object name}) => 'Supprimer définitivement la sauvegarde cloud [${name}] ?',
			'BackupAndSyncWebdavScreen.backupSuccess' => 'Sauvegarde téléversée avec succès',
			'LaunchFailedScreen.invalidProcess' => 'L\'application n\'a pas pu démarrer [Nom de processus invalide], veuillez la réinstaller dans un répertoire séparé',
			'LaunchFailedScreen.invalidProfile' => 'L\'application n\'a pas pu démarrer [Impossible d\'accéder au profil], veuillez la réinstaller',
			'LaunchFailedScreen.invalidVersion' => 'L\'application n\'a pas pu démarrer [Version invalide], veuillez la réinstaller',
			'LaunchFailedScreen.systemVersionLow' => 'L\'application n\'a pas pu démarrer [Version du système trop ancienne]',
			'LaunchFailedScreen.invalidInstallPath' => 'Le chemin d\'installation est invalide, veuillez réinstaller l\'application dans un chemin valide',
			'PerAppAndroidScreen.title' => 'Proxy par application',
			'PerAppAndroidScreen.whiteListMode' => 'Mode liste blanche',
			'PerAppAndroidScreen.whiteListModeTip' => 'Activé : seules les applications cochées utilisent le proxy ; désactivé : seules les applications non cochées utilisent le proxy',
			'PerAppAndroidScreen.manualAddPackage' => 'Ajouter un nom de paquet manuellement',
			'PerAppAndroidScreen.manualAddPackageHint' => 'Saisissez les noms de paquets à faire passer par le proxy (plusieurs autorisés, séparés par des espaces, des virgules ou des sauts de ligne, ex. : org.telegram.messenger, com.google.android.youtube) :',
			'PerAppAndroidScreen.quickAddPresets' => 'Ajout rapide d\'applications courantes',
			'PerAppAndroidScreen.saveSelected' => 'Enregistrer la sélection',
			'PerAppAndroidScreen.permissionRestrictedTip' => 'Le système restreint la lecture de la liste des applications. Veuillez appuyer sur 【Ouvrir les paramètres d\'autorisation】 ci-dessous pour activer « Obtenir les applications installées », ou utilisez directement les applications prédéfinies sans autorisation.',
			'PerAppAndroidScreen.openSystemPermission' => 'Ouvrir les paramètres d\'autorisation',
			'PerAppAndroidScreen.presetApps' => 'Ajout rapide d\'applications courantes (Préréglages)',
			'PerAppAndroidScreen.requestPermissionPopup' => 'Demander l\'autorisation (Boîte de dialogue système)',
			'PerAppAndroidScreen.rulesAppliedLive' => 'Règles de proxy par application appliquées à chaud',
			'PerAppAndroidScreen.rulesChangedBanner' => 'Les règles de routage ont changé. Appliquez-les pour qu\'elles prennent effet immédiatement',
			'PerAppAndroidScreen.applyNow' => 'Appliquer maintenant',
			'PerAppAndroidScreen.partialPermissionBanner' => 'L\'autorisation de liste d\'applications est restreinte ; seules les applications partiellement visibles sont affichées',
			'PerAppAndroidScreen.grantPermission' => 'Autoriser',
			'PerAppAndroidScreen.searchHint' => 'Nom de l\'application / ID du paquet',
			'PerAppAndroidScreen.emptyWhitelistWarning' => 'Une liste blanche vide n\'achemine aucune application via le proxy. Veuillez sélectionner au moins 1 application',
			'PerAppAndroidScreen.cleanupInvalidItems' => ({required Object p}) => 'Nettoyer ${p} invalide(s)',
			'PerAppAndroidScreen.uninstalledBadge' => 'Désinstallée',
			'PerAppAndroidScreen.systemGuideTitle' => 'Guide d\'autorisations système',
			'PerAppAndroidScreen.systemGuideBody' => '• Xiaomi / HyperOS / MIUI : appuyez sur [Ouvrir les paramètres d\'autorisation] ci-dessous pour activer « Obtenir les applications installées ».\n• Huawei / Honor : Paramètres -> Applications -> Wmimo -> Autorisations -> activez « Lire la liste des applications installées ».\n• OPPO / vivo : activez « Lire la liste des applications » dans les autorisations d\'application.\n• Revenez dans Wmimo après avoir accordé l\'autorisation pour recharger automatiquement.',
			'PerAppAndroidScreen.configuredAppsCount' => ({required Object p}) => '${p} application(s) configurée(s)',
			'UserAgreementScreen.privacyFirst' => 'Conditions d\'utilisation et politique de confidentialité',
			'UserAgreementScreen.subtitle' => 'Veuillez consulter et accepter les conditions ci-dessous pour continuer',
			'UserAgreementScreen.agreeAndContinue' => 'Accepter et continuer',
			'UserAgreementScreen.disagreeAndExit' => 'Refuser et quitter',
			'UserAgreementScreen.zeroData' => 'Aucune collecte de données',
			'UserAgreementScreen.localExecution' => 'Exécution locale uniquement',
			'UserAgreementScreen.zeroTelemetry' => 'Aucune télémétrie commerciale',
			'UserAgreementScreen.loading' => 'Chargement du contrat...',
			'UserAgreementScreen.privacySubtitle' => 'Politique de confidentialité : aucune collecte de données et exécution locale',
			'UserAgreementScreen.copied' => 'Copié dans le presse-papiers',
			'VersionUpdateScreen.versionReady' => ({required Object p}) => 'La nouvelle version [${p}] est prête',
			'VersionUpdateScreen.update' => 'Redémarrer pour mettre à jour',
			'VersionUpdateScreen.cancel' => 'Plus tard',
			'VersionUpdateScreen.dpkgNotFoundError' => 'dpkg n\'a pas été détecté sur ce système, les paquets .deb ne peuvent donc pas être installés.\nLes fichiers en cache incompatibles ont été effacés. Veuillez relancer la recherche de mises à jour pour récupérer un paquet compatible (ex. : pacman / AppImage).',
			'NetCheckScreen.title' => 'Diagnostic réseau',
			'NetCheckScreen.fullDiagnosticsTab' => 'Diagnostic complet',
			'NetCheckScreen.advancedCheckTab' => 'Requête de domaine avancée',
			'NetCheckScreen.startDiagnostics' => 'Lancer le diagnostic',
			'NetCheckScreen.reDiagnostics' => 'Retester',
			'NetCheckScreen.diagnosing' => 'Diagnostic de la chaîne réseau en cours...',
			'NetCheckScreen.healthScore' => 'Score de santé',
			'NetCheckScreen.scorePerfect' => 'Excellent',
			'NetCheckScreen.scoreGood' => 'Bon',
			'NetCheckScreen.scoreWarning' => 'Attention',
			'NetCheckScreen.scoreCritical' => 'Bloqué',
			'NetCheckScreen.oneClickRepair' => 'Réparation automatique en un clic',
			'NetCheckScreen.repairSuccess' => 'Réparation automatique réussie, réseau rétabli',
			'NetCheckScreen.repairFailed' => 'Réparation appliquée, une vérification manuelle peut être nécessaire',
			'NetCheckScreen.repairing' => 'Réparation automatique en cours...',
			'NetCheckScreen.issueFound' => ({required Object count}) => '${count} problème(s) détecté(s)',
			'NetCheckScreen.noIssue' => 'Toutes les vérifications ont réussi',
			'NetCheckScreen.details' => 'Détails techniques',
			'NetCheckScreen.copyDetails' => 'Copier les détails',
			'NetCheckScreen.detailsCopied' => 'Journal de diagnostic copié dans le presse-papiers',
			'NetCheckScreen.stepPhysical' => 'Réseau physique et passerelle',
			'NetCheckScreen.stepDns' => 'DNS et moteur Fake-IP',
			'NetCheckScreen.stepCore' => 'Processus du noyau et ports',
			'NetCheckScreen.stepProxy' => 'Configuration du proxy système',
			'NetCheckScreen.stepHandshake' => 'Négociation Internet de bout en bout',
			'NetCheckScreen.suggestedAction' => 'Suggestion',
			'NetCheckScreen.autoRepairAction' => 'Réparer maintenant',
			'NetCheckScreen.enterDomain' => 'Veuillez saisir un domaine',
			'NetCheckScreen.checking' => 'Vérification en cours...',
			'NetCheckScreen.aQueryFailed' => ({required Object p}) => 'Échec de la requête A : ${p}',
			'NetCheckScreen.aaaaQueryFailed' => ({required Object p}) => 'Échec de la requête AAAA : ${p}',
			'NetCheckScreen.success' => 'Succès',
			'NetCheckScreen.failed' => 'Échec',
			'NetCheckScreen.suspectedPollution' => 'Pollution DNS suspectée',
			'NetCheckScreen.domainLabel' => 'Domaine',
			'NetCheckScreen.checkButton' => 'Vérifier',
			'NetCheckScreen.dnsSection' => '1. Requête DNS',
			'NetCheckScreen.directHttpSection' => '2. HTTP (via TUN, activez d\'abord TUN)',
			'NetCheckScreen.proxyHttpSection' => ({required Object p}) => '3. HTTP (via proxy, port : ${p})',
			'NetCheckScreen.tunNotEnabled' => 'TUN n\'est pas activé',
			'NetCheckScreen.routeTableSection' => '4. Table de routage',
			'NetCheckScreen.stepPhysicalDesc' => 'Vérifie l\'adaptateur réseau physique, l\'IP locale et la connectivité à la passerelle',
			'NetCheckScreen.stepDnsDesc' => 'Vérifie la latence de résolution DNS locale et l\'état du moteur DNS du noyau',
			'NetCheckScreen.stepCoreDesc' => 'Vérifie l\'état du processus Mihomo et les ports d\'écoute Mixed-Port / API',
			'NetCheckScreen.stepProxyDesc' => 'Vérifie les paramètres du proxy système et recherche d\'éventuels proxys résiduels',
			'NetCheckScreen.stepHandshakeDesc' => 'Teste la latence et l\'accessibilité de bout en bout vers un CDN mondial via le nœud actif',
			'NetCheckScreen.shortStepPhysical' => 'NIC',
			'NetCheckScreen.shortStepDns' => 'DNS',
			'NetCheckScreen.shortStepCore' => 'Noyau',
			'NetCheckScreen.shortStepProxy' => 'Proxy',
			'NetCheckScreen.shortStepHandshake' => 'WAN',
			'NetCheckScreen.valNicNormal' => ({required Object p}) => 'Réseau connecté (${p})',
			'NetCheckScreen.valNicNone' => 'Aucune interface réseau disponible détectée',
			'NetCheckScreen.valNicGatewayTimeout' => 'IP locale obtenue, mais la passerelle externe ne répond pas',
			'NetCheckScreen.valNicError' => 'Erreur lors de la vérification de l\'interface réseau',
			'NetCheckScreen.valDnsNormal' => ({required Object p}) => 'Réponse DNS normale (${p})',
			'NetCheckScreen.valDnsEmpty' => 'La requête DNS a renvoyé une liste vide',
			'NetCheckScreen.valDnsTimeout' => 'Délai d\'attente dépassé ou échec de la requête DNS',
			'NetCheckScreen.valCoreNormal' => ({required Object port, required Object mode}) => 'Noyau opérationnel (Port mixte : ${port}, Mode : ${mode})',
			'NetCheckScreen.valCoreNotRunning' => 'Le service du noyau n\'est pas en cours d\'exécution',
			'NetCheckScreen.valCorePortConflict' => ({required Object p}) => 'Le port ${p} est occupé par un autre programme',
			'NetCheckScreen.valCoreApiFailed' => 'Le noyau ne répond pas (échec de communication avec l\'API)',
			'NetCheckScreen.valCoreError' => 'Erreur lors de la vérification du noyau',
			'NetCheckScreen.valProxyActive' => ({required Object port}) => 'Proxy système actif (127.0.0.1:${port})',
			'NetCheckScreen.valProxyDisabled' => 'Proxy système désactivé (mode Direct / TUN / Manuel)',
			'NetCheckScreen.valProxyZombie' => 'Proxy système résiduel détecté (bloque l\'accès à Internet)',
			'NetCheckScreen.valProxyFailed' => 'Impossible d\'activer le proxy système',
			'NetCheckScreen.valProxyWarning' => 'Avertissement sur l\'état du proxy système',
			'NetCheckScreen.valHandshakeNormal' => ({required Object node, required Object delay}) => 'Négociation Internet normale (${node} • ${delay} ms)',
			'NetCheckScreen.valHandshakeFailed' => ({required Object node, required Object err}) => 'Échec de négociation du nœud actuel [${node}] (${err})',
			'NetCheckScreen.valHandshakeSkipped' => 'Noyau arrêté, test de négociation Internet ignoré',
			'NetCheckScreen.valHandshakeError' => 'Erreur lors de la négociation Internet',
			'NetCheckScreen.issueNicDisconnected' => 'Carte réseau déconnectée (câble débranché, Wi-Fi désactivé ou mode avion)',
			'NetCheckScreen.suggestNicCheck' => 'Veuillez vérifier votre câble Ethernet, votre connexion Wi-Fi ou l\'état de la carte réseau',
			'NetCheckScreen.suggestNicReset' => 'Essayez de désactiver puis réactiver la carte réseau dans les paramètres système',
			'NetCheckScreen.issueNicGatewayUnreachable' => 'Connecté au LAN, mais passerelle externe inaccessible (portail captif, authentification requise ou routeur hors ligne)',
			'NetCheckScreen.suggestNicGateway' => 'Vérifiez l\'état du routeur ou ouvrez le navigateur pour valider le portail captif / l\'authentification web',
			'NetCheckScreen.issueDnsPollution' => 'Le service DNS local ne répond pas ; possible pollution DNS ou détournement de passerelle',
			'NetCheckScreen.suggestDnsReset' => 'Réinitialisez le DNS système ou activez le DNS chiffré intelligent (DoH/DoT) dans Wmimo',
			'NetCheckScreen.actionFlushDns' => 'Vider le cache DNS système',
			'NetCheckScreen.suggestDnsSlow' => 'La latence DNS est élevée ; envisagez d\'activer le DNS chiffré intelligent',
			'NetCheckScreen.issueDnsFailed' => 'Échec de la résolution DNS locale ; impossible de résoudre les noms de domaine en adresses IP',
			'NetCheckScreen.suggestDnsFlush' => 'Cliquez pour vider le cache DNS ou activez le DNS chiffré dans les paramètres de Wmimo',
			'NetCheckScreen.issueCorePortConflict' => 'Conflit de port détecté ! Une autre application ou un autre service proxy occupe le port',
			'NetCheckScreen.suggestCoreChangePort' => 'Fermez complètement les autres clients proxy ou modifiez le port dans les paramètres de Wmimo',
			'NetCheckScreen.actionRestartCore' => 'Redémarrer le noyau',
			'NetCheckScreen.issueCoreStopped' => 'Le processus du noyau Wmimo est actuellement arrêté',
			'NetCheckScreen.suggestCoreStart' => 'Cliquez sur l\'interrupteur de connexion sur l\'écran d\'accueil ou sur Démarrer le noyau ci-dessous',
			'NetCheckScreen.actionStartCore' => 'Démarrer le processus du noyau',
			'NetCheckScreen.issueCoreFrozen' => 'Le processus du noyau ne répond pas ou l\'authentification API ne correspond pas',
			'NetCheckScreen.suggestCoreRestart' => 'Redémarrez le noyau pour rétablir le service',
			'NetCheckScreen.suggestCoreReinstall' => 'Essayez de redémarrer le noyau ou de réinstaller les pilotes du service',
			'NetCheckScreen.issueProxyZombie' => 'Un proxy système résiduel redirige le trafic vers un port inactif, provoquant une perte d\'accès à Internet',
			'NetCheckScreen.suggestProxyReset' => 'Cliquez sur Nettoyer et réinitialiser le proxy système ci-dessous pour rétablir immédiatement Internet',
			'NetCheckScreen.actionResetProxy' => 'Nettoyer et réinitialiser le proxy système',
			'NetCheckScreen.issueProxyBlocked' => 'Le proxy système n\'a pas été appliqué, probablement bloqué par un antivirus ou un manque de droits',
			'NetCheckScreen.suggestProxyReapply' => 'Cliquez ci-dessous pour réenregistrer et forcer l\'application du proxy système',
			'NetCheckScreen.actionReapplyProxy' => 'Réappliquer le proxy système',
			'NetCheckScreen.issueProxyRead' => 'Exception non fatale lors de la lecture des paramètres du proxy système',
			'NetCheckScreen.issueHandshakeBlocked' => 'Le nœud proxy actuel ne peut pas accéder à Internet ; négociation échouée ou bloquée',
			'NetCheckScreen.suggestHandshakeSwitch' => 'Le nœud est peut-être hors ligne ou inaccessible ; veuillez en choisir un autre',
			'NetCheckScreen.suggestHandshakeSlow' => ({required Object delay}) => 'Latence élevée du nœud (${delay} ms) ; essayez de tester et sélectionner un nœud plus proche',
			'NetCheckScreen.suggestHandshakeCheck' => 'Vérifiez la configuration du nœud ou changez la cible du test de latence',
			'NetCheckScreen.conclusionPerfect' => 'Chaîne réseau excellente ! Tous les nœuds réseau et configurations proxy sont pleinement opérationnels.',
			'NetCheckScreen.conclusionGood' => 'Chaîne réseau globalement normale, légère latence ou avertissements mineurs non critiques détectés.',
			'NetCheckScreen.conclusionWarning' => 'Des problèmes ont été détectés dans la chaîne réseau ou proxy ; utilisez la réparation en un clic ci-dessous.',
			'NetCheckScreen.conclusionCritical' => 'Blocage réseau sévère ! Réseau local déconnecté ou noyau proxy bloqué.',
			'NetCheckScreen.valProxyTunActive' => ({required Object mode}) => 'Adaptateur virtuel TUN actif (${mode})',
			'NetCheckScreen.fakeIpActive' => ({required Object ip}) => 'Fake-IP actif (${ip})',
			'SpeedTestScreen.title' => 'Test de vitesse',
			'SpeedTestScreen.startTest' => 'Démarrer le test',
			'SpeedTestScreen.stopTest' => 'Arrêter le test',
			'SpeedTestScreen.reTest' => 'Retester',
			'SpeedTestScreen.ready' => 'Prêt',
			'SpeedTestScreen.testingPing' => 'Test du ping et de la gigue...',
			'SpeedTestScreen.testingDownload' => 'Test de la vitesse de téléchargement...',
			'SpeedTestScreen.testingUpload' => 'Test de la vitesse de téléversement...',
			'SpeedTestScreen.completed' => 'Test terminé',
			'SpeedTestScreen.stopped' => 'Arrêté',
			'SpeedTestScreen.ping' => 'Ping',
			'SpeedTestScreen.jitter' => 'Gigue',
			'SpeedTestScreen.download' => 'Téléchargement',
			'SpeedTestScreen.upload' => 'Téléversement',
			'SpeedTestScreen.currentProxy' => 'Proxy actuel',
			'SpeedTestScreen.directConnection' => 'Mode direct',
			'SpeedTestScreen.server' => 'Serveur de test',
			'SpeedTestScreen.serverLocation' => 'Emplacement du serveur',
			'SpeedTestScreen.realtimeSpeed' => 'Courbe de débit en temps réel',
			'SpeedTestScreen.peakSpeed' => 'Débit maximal',
			'SpeedTestScreen.avgSpeed' => 'Débit moyen',
			'SpeedTestScreen.testHistory' => 'Historique',
			'SpeedTestScreen.clearHistory' => 'Effacer l\'historique',
			'SpeedTestScreen.proxyNotRunningTip' => 'Le noyau proxy n\'est pas en cours d\'exécution. Connectez-vous d\'abord ou passez en mode direct.',
			'SpeedTestScreen.switchToDirect' => 'Utiliser le mode direct',
			'SpeedTestScreen.testFailedNoData' => 'Échec du test de vitesse : serveur inaccessible. Vérifiez votre réseau ou changez de serveur.',
			'SpeedTestScreen.activeNode' => 'Nœud de sortie actif',
			'SpeedTestScreen.serverRegionCloudflare' => 'CDN Anycast mondial',
			'SpeedTestScreen.serverRegionFast' => 'Dorsale de streaming multimédia',
			'SpeedTestScreen.serverRegionApple' => 'CDN périphérique Apple / Akamai',
			'SpeedTestScreen.serverRegionCachefly' => 'CDN dorsal mondial',
			'SpeedTestScreen.gradeS' => 'Rang S',
			'SpeedTestScreen.gradeSDesc' => 'E-sport pro / Ultra fluide',
			'SpeedTestScreen.gradeA' => 'Rang A',
			'SpeedTestScreen.gradeADesc' => 'Stable et fluide / Sans accroc',
			'SpeedTestScreen.gradeB' => 'Rang B',
			'SpeedTestScreen.gradeBDesc' => 'Légère latence / Jeu occasionnel',
			'SpeedTestScreen.gradeC' => 'Rang C',
			'SpeedTestScreen.gradeCDesc' => 'Latence élevée / Meilleur nœud recommandé',
			'SpeedTestScreen.stream8k' => '8K Ultra HD',
			'SpeedTestScreen.stream8kDesc' => 'Chargement instantané / Qualité sans perte',
			'SpeedTestScreen.stream4k' => '4K UHD',
			'SpeedTestScreen.stream4kDesc' => 'Lecture fluide / Dolby Vision',
			'SpeedTestScreen.stream1080pDesc' => 'Full HD / Lecture sans interruption',
			'SpeedTestScreen.streamSd' => 'SD',
			'SpeedTestScreen.streamSdDesc' => 'Mise en mémoire tampon mineure / Web de base',
			'SpeedTestScreen.meetingExcellent' => 'Excellent',
			'SpeedTestScreen.meetingExcellentDesc' => 'Appel vidéo HD / Aucun décalage',
			'SpeedTestScreen.meetingGood' => 'Bon',
			'SpeedTestScreen.meetingGoodDesc' => 'Voix/vidéo claires et stables',
			'SpeedTestScreen.meetingFair' => 'Passable',
			'SpeedTestScreen.meetingFairDesc' => 'Téléversement lent / Audio recommandé',
			'SpeedTestScreen.reportTitle' => 'Rapport de test de vitesse Wmimo',
			'SpeedTestScreen.reportTestNode' => 'Nœud testé',
			'SpeedTestScreen.reportModeProxy' => 'Proxy',
			'SpeedTestScreen.reportModeDirect' => 'Direct',
			'SpeedTestScreen.reportGaming' => 'Jeux',
			'SpeedTestScreen.reportStreaming' => 'Streaming',
			'SpeedTestScreen.reportMeeting' => 'Visioconférence',
			'SpeedTestScreen.reportTestTime' => 'Heure du test',
			'loginScreen.login' => 'Connexion',
			'loginScreen.register' => 'Créer un compte',
			'loginScreen.forgotPassword' => 'Mot de passe oublié',
			'loginScreen.provider' => 'Fournisseur',
			'loginScreen.providerName' => 'Code/Alias/URL du ${_root.loginScreen.provider}',
			'loginScreen.providerNameRequired' => 'Veuillez saisir le code/alias/URL du ${_root.loginScreen.provider}',
			'loginScreen.account' => 'Compte',
			'loginScreen.accountRequired' => 'Veuillez saisir votre compte',
			'loginScreen.email' => 'E-mail',
			'loginScreen.emailRequired' => 'Veuillez saisir votre adresse e-mail',
			'loginScreen.password' => 'Mot de passe',
			'loginScreen.passwordRequired' => 'Veuillez saisir votre mot de passe',
			'loginScreen.validEmailRequired' => 'Veuillez saisir une adresse e-mail valide',
			'loginScreen.passwordMinLength' => ({required Object minLength}) => 'Le mot de passe doit contenir au moins ${minLength} caractères',
			'loginScreen.unsupportedProvider' => '${_root.loginScreen.provider} non pris en charge',
			'loginScreen.unsupportedProviderType' => 'Type de ${_root.loginScreen.provider} non pris en charge',
			'loginScreen.unActivedProvider' => 'La fonctionnalité de connexion n\'est pas activée',
			'loginScreen.providerLoginSupportRequired' => ({required Object p}) => 'Veuillez demander le code/alias du fournisseur auprès de votre ${_root.loginScreen.provider}.\nPour l\'intégration du ${_root.loginScreen.provider}, veuillez consulter : ${p}',
			'loginScreen.providerDisclaimer' => 'Avertissement : ${_root.loginScreen.provider} est un service tiers sans affiliation avec cette application',
			'loginScreen.createSessionFailed' => 'Impossible de créer la session, vérifiez le fournisseur ou le compte',
			'main.tray.menuOpen' => 'Afficher la fenêtre',
			'main.tray.menuExit' => 'Quitter',
			'main.tray.coreDisconnected' => 'Déconnecté',
			'main.tray.coreRunning' => 'Connecté',
			'main.tray.startProxy' => 'Connecter',
			'main.tray.stopProxy' => 'Déconnecter',
			'main.tray.restartCore' => 'Redémarrer le noyau',
			'main.tray.systemProxyItem' => 'Proxy système',
			'main.tray.tunModeItem' => 'Mode TUN',
			'main.tray.outboundMode' => 'Mode proxy',
			'main.tray.modeRule' => 'Règles',
			'main.tray.modeGlobal' => 'Global',
			'main.tray.modeDirect' => 'Direct',
			'main.tray.profilesMenu' => 'Profils',
			'main.tray.updateAllProfiles' => 'Mettre à jour tous les profils',
			'main.tray.proxyNodes' => 'Nœuds proxy',
			'main.tray.tools' => 'Outils',
			'main.tray.copyProxyCmd' => 'Copier la commande proxy',
			'main.tray.delayTestAll' => 'Tester la latence de tous les nœuds',
			'main.tray.openDashboard' => 'Ouvrir le tableau de bord',
			'main.tray.resetSystemProxy' => 'Réparer le réseau / Réinitialiser le proxy système',
			'main.tray.copyCmdPowerShell' => 'Commande PowerShell',
			'main.tray.copyCmdCmd' => 'Commande CMD',
			'main.tray.copyCmdBash' => 'Commande Bash/Zsh',
			'meta.enable' => 'Activer',
			'meta.disable' => 'Désactiver',
			'meta.open' => 'Ouvrir',
			'meta.close' => 'Fermer',
			'meta.quit' => 'Quitter',
			'meta.add' => 'Ajouter',
			'meta.addSuccess' => 'Ajouté avec succès',
			'meta.addFailed' => ({required Object p}) => 'Échec de l\'ajout : ${p}',
			'meta.remove' => 'Supprimer',
			'meta.removeConfirm' => 'Voulez-vous vraiment supprimer ?',
			'meta.edit' => 'Modifier',
			'meta.view' => 'Afficher',
			'meta.remark' => 'Remarque',
			'meta.byDefault' => 'Par défaut',
			'meta.editRemark' => 'Modifier la remarque',
			'meta.more' => 'Plus',
			'meta.tips' => 'Info',
			'meta.selectAll' => 'Tout sélectionner',
			'meta.copy' => 'Copier',
			'meta.paste' => 'Coller',
			'meta.cut' => 'Couper',
			'meta.save' => 'Enregistrer',
			'meta.ok' => 'OK',
			'meta.cancel' => 'Annuler',
			'meta.faq' => 'FAQ',
			'meta.doc' => 'Documentation',
			'meta.htmlTools' => 'Outils HTML',
			'meta.download' => 'Télécharger',
			'meta.loading' => 'Chargement...',
			'meta.days' => 'Jours',
			'meta.hours' => 'Heures',
			'meta.minutes' => 'Minutes',
			'meta.seconds' => 'Secondes',
			'meta.milliseconds' => 'Millisecondes',
			'meta.protocol' => 'Protocole',
			'meta.search' => 'Rechercher',
			'meta.custom' => 'Personnalisé',
			'meta.connect' => 'Connecter',
			'meta.disconnect' => 'Déconnecter',
			'meta.connected' => 'Connecté',
			'meta.disconnected' => 'Déconnecté',
			'meta.connecting' => 'Connexion en cours',
			'meta.connectTimeout' => 'Délai de connexion dépassé',
			'meta.timeout' => 'Délai dépassé',
			'meta.timeoutDuration' => 'Durée d\'expiration',
			'meta.latency' => 'Latence',
			'meta.latencyTest' => 'Test de latence',
			'meta.networkCheck' => 'Vérification réseau',
			'meta.speedTest' => 'Test de vitesse',
			'meta.language' => 'Langue',
			'meta.next' => 'Suivant',
			'meta.done' => 'Terminé',
			'meta.apply' => 'Appliquer',
			'meta.refresh' => 'Actualiser',
			'meta.retry' => 'Réessayer ?',
			'meta.update' => 'Mettre à jour',
			'meta.updateInterval' => 'Intervalle de mise à jour',
			'meta.updateFailed' => ({required Object p}) => 'Échec de la mise à jour : ${p}',
			'meta.updateInterval5mTips' => 'Minimum : 5 min',
			'meta.updateIntervalPreferByProfile' => 'Préférer les paramètres du fournisseur',
			'meta.none' => 'Aucun',
			'meta.reset' => 'Réinitialiser',
			'meta.resetConfirm' => 'Voulez-vous vraiment réinitialiser tous les paramètres de l\'application ?',
			'meta.resetSuccess' => 'Les paramètres de l\'application ont été réinitialisés par défaut',
			'meta.resetCoreConfirm' => 'Voulez-vous vraiment réinitialiser les paramètres du noyau et les surcharges ?',
			'meta.resetCoreSuccess' => 'Les paramètres du noyau ont été réinitialisés par défaut',
			'meta.authentication' => 'Authentification',
			'meta.submit' => 'Soumettre',
			'meta.user' => 'Utilisateur',
			'meta.account' => 'Compte',
			'meta.password' => 'Mot de passe',
			'meta.decryptPassword' => 'Mot de passe de déchiffrement',
			'meta.required' => 'Requis',
			'meta.go' => 'Continuer',
			'meta.sudoPassword' => 'Mot de passe sudo (requis pour le mode TUN)',
			'meta.other' => 'Autre',
			'meta.dns' => 'DNS',
			'meta.url' => 'URL',
			'meta.urlInvalid' => 'URL invalide',
			'meta.urlCannotEmpty' => 'Le lien ne peut pas être vide',
			'meta.urlTooLong' => 'L\'URL est trop longue (>8182)',
			'meta.copyUrl' => 'Copier le lien',
			'meta.openUrl' => 'Ouvrir le lien',
			'meta.shareUrl' => 'Partager le lien',
			'meta.coreSettingTips' => 'Remarque : après modification de la configuration, reconnectez-vous pour appliquer les changements',
			'meta.overwrite' => 'Surcharge',
			'meta.overwriteCustom' => 'Surcharge personnalisée',
			'meta.overwriteAppend' => 'Surcharge en ajout',
			'meta.overwriteTips' => 'Profil original <- Surcharge personnalisée <- Surcharge de l\'application',
			'meta.noOverwrite' => 'Ne pas surcharger',
			'meta.overwriteSettings' => 'Paramètres de surcharge',
			'meta.diversionTemplates' => 'Modèles de routage',
			'meta.ruleProviders' => 'Ensembles de règles (RuleSet)',
			'meta.ruleTemplates' => 'Modèles de règles',
			'meta.proxyGroupsTemplates' => 'Modèles de groupes',
			'meta.proxyGroups' => 'Groupes de proxy',
			'meta.proxyNodeList' => 'Liste des nœuds proxy',
			'meta.proxyNodeFailure' => ({required Object p}) => 'Les nœuds proxy suivants ont expiré et ont été automatiquement supprimés : ${p}',
			'meta.externalController' => 'Contrôleur externe',
			'meta.secret' => 'Secret',
			'meta.tcpConcurrent' => 'Négociation TCP concurrente',
			'meta.globalClientFingerprint' => 'Empreinte TLS globale',
			'meta.allowLanAccess' => 'Accès depuis les appareils LAN',
			'meta.mixedPort' => 'Port proxy mixte',
			'meta.logLevel' => 'Niveau de journalisation',
			'meta.findProcessMode' => 'Mode de détection de processus',
			'meta.tcpkeepAliveInterval' => 'Intervalle de maintien TCP (keep-alive)',
			'meta.delayTestUrl' => 'URL de test de latence',
			'meta.delayTestTimeout' => 'Délai max. de test de latence (ms)',
			'meta.tun' => 'TUN',
			'meta.ntp' => 'NTP',
			'meta.tls' => 'TLS',
			'meta.geo' => 'GEO',
			'meta.geoDownloadByProxy' => 'Télécharger les RuleSet Geo via le proxy',
			'meta.geoRulesetTips' => 'GeoSite/GeoIP seront convertis en ensembles de règles correspondants',
			'meta.asnNotSupportInIosTips' => 'En raison des limitations mémoire d\'iOS, les règles IP-ASN et SRC-IP-ASN seront ignorées sur iOS.',
			'meta.sniffer' => 'Analyseur (Sniffer)',
			'meta.userAgent' => 'User-Agent',
			'meta.launchAtStartup' => 'Lancer au démarrage',
			'meta.launchAtStartupRunAsAdmin' => 'Veuillez redémarrer Wmimo en tant qu\'administrateur',
			'meta.launchAtStartupMacTips' => 'Enregistre un LaunchAgent utilisateur (~/Library/LaunchAgents). Sous macOS 13+, s\'il ne démarre pas automatiquement, autorisez Wmimo dans Réglages Système → Général → Ouverture.',
			'meta.launchAtStartupLinuxTips' => 'Crée une entrée XDG autostart (~/.config/autostart). Si vous utilisez un AppImage, conservez le fichier à un emplacement permanent.',
			'meta.launchAtStartupOpenSystemSettings' => 'Gérer l\'entrée de démarrage automatique',
			'meta.launchAtStartupMacTranslocationError' => 'Wmimo s\'exécute depuis un chemin temporaire App Translocation de macOS. Veuillez déplacer Wmimo.app dans le dossier Applications avant d\'activer le lancement au démarrage.',
			'meta.tunModeRunAsAdmin' => 'Le mode TUN nécessite les privilèges d\'administrateur, veuillez redémarrer l\'application en tant qu\'administrateur',
			'meta.tunSwitchToSystemProxy' => 'Voulez-vous passer temporairement en [Mode proxy système] pour continuer la connexion ?',
			'meta.tunCreateAdapterFailedAdmin' => 'Impossible de créer l\'adaptateur virtuel TUN : accès refusé.\nLe mode TUN nécessite des privilèges d\'administrateur. Faites un clic droit et choisissez [Exécuter en tant qu\'administrateur], ou désactivez le mode TUN dans l\'écran principal / les paramètres du noyau et connectez-vous via le proxy système.',
			'meta.portableMode' => 'Mode portable',
			'meta.portableModeDisableTips' => 'Pour quitter le mode portable, fermez [Wmimo] et supprimez manuellement le dossier [portable] situé dans le même répertoire que [wmimo.exe]',
			'meta.systemProxy' => 'Proxy système',
			'meta.autoConnectAfterLaunch' => 'Connexion automatique après le lancement',
			'meta.autoConnectAtBoot' => 'Connexion automatique au démarrage du système',
			'meta.autoConnectAtBootTips' => 'Nécessite la prise en charge du système ; certains systèmes exigent également l\'activation du [démarrage automatique].',
			'meta.hideAfterLaunch' => 'Masquer la fenêtre après le démarrage',
			'meta.autoSetSystemProxy' => 'Définir automatiquement le proxy système une fois connecté',
			'meta.bypassSystemProxy' => 'Domaines autorisés à contourner le proxy système',
			'meta.excludeFromRecent' => 'Masquer des [Applications récentes]',
			'meta.wakeLock' => 'Verrouillage de veille (Wake Lock)',
			'meta.hideVpn' => 'Masquer l\'icône VPN',
			'meta.hideVpnTips' => 'L\'activation d\'IPv6 désactivera cette fonctionnalité',
			'meta.hideDockIcon' => 'Masquer l\'icône du Dock',
			'meta.showTrayTraffic' => 'Afficher le trafic dans la barre système',
			'meta.website' => 'Site web',
			'meta.homePage' => 'Page d\'accueil',
			'meta.rule' => 'Règles',
			'meta.global' => 'Global',
			'meta.direct' => 'Direct',
			'meta.block' => 'Bloquer',
			'meta.qrcode' => 'Code QR',
			'meta.qrcodeTooLong' => 'Le texte est trop long pour être affiché',
			'meta.qrcodeShare' => 'Partager le code QR',
			'meta.textToQrcode' => 'Texte en code QR',
			'meta.qrcodeScan' => 'Scanner un code QR',
			'meta.qrcodeScanResult' => 'Résultat du scan',
			'meta.qrcodeScanFromImage' => 'Scanner depuis une image',
			'meta.qrcodeScanFromClipboard' => 'Depuis le presse-papiers',
			'meta.qrcodeRecognized' => 'Code QR reconnu',
			'meta.qrcodeDropHint' => 'Cliquez sur les boutons ci-dessus pour capturer l\'écran ou choisir une image',
			'meta.confirmImport' => 'Confirmer l\'importation',
			'meta.reScan' => 'Scanner à nouveau',
			'meta.qrcodeScanResultFailed' => 'Échec de l\'analyse de l\'image, assurez-vous que la capture contient un code QR valide',
			'meta.qrcodeScanResultEmpty' => 'Le résultat du scan est vide',
			'meta.screenshot' => 'Capture d\'écran',
			'meta.backupAndSync' => 'Sauvegarde et synchronisation',
			'meta.importSuccess' => 'Importation réussie',
			'meta.rewriteConfirm' => 'Ce fichier va écraser la configuration locale existante. Voulez-vous continuer ?',
			'meta.importAndExport' => 'Importer et exporter',
			'meta.import' => 'Importer',
			'meta.importFromUrl' => 'Importer depuis une URL',
			'meta.export' => 'Exporter',
			'meta.send' => 'Envoyer',
			'meta.receive' => 'Recevoir',
			'meta.sendConfirm' => 'Confirmer l\'envoi ?',
			'meta.continueConnectConfirm' => 'Continuer la connexion ?',
			'meta.termOfUse' => 'Conditions d\'utilisation',
			'meta.privacyPolicy' => 'Confidentialité',
			'meta.log' => 'Journal',
			'meta.coreLog' => 'Journaux du noyau',
			'meta.core' => 'Noyau',
			'meta.help' => 'Aide',
			'meta.tutorial' => 'Tutoriel',
			'meta.board' => 'Tableau de bord',
			'meta.boardOnline' => 'Utiliser le tableau de bord en ligne',
			'meta.boardOnlineUrl' => 'URL du tableau de bord en ligne',
			'meta.boardLocalPort' => 'Port local du tableau de bord',
			'meta.connections' => 'Connexions',
			'meta.closeAllConnections' => 'Fermer toutes les connexions',
			'meta.searchConnections' => 'Rechercher des connexions (Domaine/IP/Règle/Processus)',
			'meta.noFilterResults' => 'Aucune connexion correspondante',
			'meta.searchRules' => 'Rechercher des règles (Type/Cible/Proxy)',
			'meta.searchProfiles' => 'Rechercher des profils (Nom/URL/Remarque)',
			'meta.searchProxies' => 'Rechercher des proxys (Nom/Région/Regex)',
			'meta.noMatchingProfiles' => 'Aucun profil correspondant trouvé',
			'meta.rules' => 'Règles de routage',
			'meta.clear' => 'Effacer',
			'meta.copySuccess' => 'Copié dans le presse-papiers',
			'meta.alwayOnVPN' => 'Connexion permanente',
			'meta.disableFontScaler' => 'Désactiver la mise à l\'échelle de la police (redémarrage requis)',
			'meta.autoOrientation' => 'Pivoter avec l\'écran',
			'meta.restartTakesEffect' => 'Prend effet après redémarrage',
			'meta.reconnectTakesEffect' => 'Prend effet après reconnexion',
			'meta.runtimeProfile' => 'Profil d\'exécution',
			'meta.willCompleteAfterRebootInstall' => 'Veuillez redémarrer votre appareil pour terminer l\'installation de l\'extension système',
			'meta.willCompleteAfterRebootUninstall' => 'Veuillez redémarrer votre appareil pour terminer la désinstallation de l\'extension système',
			'meta.requestNeedsUserApproval' => '1. Veuillez [Autoriser] Wmimo à installer des extensions système dans [Réglages Système]-[Confidentialité et sécurité]\n2. [Réglages Système]-[Général]-[Ouverture et extensions]-[Extension réseau] activez [wmimoServiceSE]\nreconnectez-vous ensuite',
			'meta.FullDiskAccessPermissionRequired' => 'Veuillez activer l\'autorisation wmimoServiceSE dans [Réglages Système]-[Confidentialité et sécurité]-[Accès complet au disque] puis reconnectez-vous.',
			'meta.proxy' => 'Proxy',
			'meta.theme' => 'Thème',
			'meta.themeLight' => 'Clair',
			'meta.themeDark' => 'Sombre',
			'meta.themeSystem' => 'Système',
			'meta.tvMode' => 'Mode TV',
			'meta.autoUpdate' => 'Mise à jour automatique',
			'meta.updateChannel' => 'Canal de mise à jour automatique',
			'meta.onlineCustomerService' => 'Service client en ligne',
			'meta.subscriptionChannel' => 'Canal d\'abonnement',
			'meta.hasNewVersion' => ({required Object p}) => 'Mettre à jour vers la version ${p}',
			'meta.autoDownloadPkg' => 'Télécharger automatiquement les mises à jour',
			'meta.devOptions' => 'Options développeur',
			'meta.joinUs' => 'Nous rejoindre',
			'meta.about' => 'À propos',
			'meta.name' => 'Nom',
			'meta.version' => 'Version',
			'meta.notice' => 'Avis',
			'meta.sort' => 'Réorganiser',
			'meta.recommended' => 'Recommandé',
			'meta.innerError' => ({required Object p}) => 'Erreur interne : ${p}',
			'meta.share' => 'Partager',
			'meta.importFromClipboard' => 'Importer depuis le presse-papiers',
			'meta.exportToClipboard' => 'Exporter vers le presse-papiers',
			'meta.server' => 'Serveur',
			'meta.port' => 'Port',
			'meta.donate' => 'Faire un don',
			'meta.setting' => 'Paramètres',
			'meta.settingCore' => 'Paramètres du noyau',
			'meta.settingApp' => 'Paramètres de l\'application',
			'meta.coreOverwrite' => 'Surcharge du noyau',
			'meta.iCloud' => 'iCloud',
			'meta.webdav' => 'WebDAV',
			'meta.lanSync' => 'Synchronisation LAN',
			'meta.lanSyncNotQuitTips' => 'Ne quittez pas cette interface avant la fin de la synchronisation',
			'meta.deviceNoSpace' => 'Espace disque insuffisant',
			'meta.hideSystemApp' => 'Masquer les applications système',
			'meta.hideAppIcon' => 'Masquer les icônes d\'application',
			'meta.openDir' => 'Ouvrir le répertoire des fichiers',
			'meta.type' => 'Type',
			_ => null,
		} ?? switch (path) {
			'meta.fileChoose' => 'Sélectionner un fichier',
			'meta.filePathCannotEmpty' => 'Le chemin du fichier ne peut pas être vide',
			'meta.fileNotExist' => ({required Object p}) => 'Le fichier n\'existe pas : ${p}',
			'meta.fileTypeInvalid' => ({required Object p}) => 'Type de fichier invalide : ${p}',
			'meta.uwpExemption' => 'Exemptions d\'isolation réseau UWP',
			'meta.getProfile' => 'Obtenir un abonnement',
			'meta.buyProfile' => 'Acheter un abonnement',
			'meta.addProfile' => 'Ajouter un abonnement',
			'meta.myProfiles' => 'Abonnements',
			'meta.profileEdit' => 'Modifier le profil',
			'meta.profileNeedActive' => 'Veuillez d\'abord définir ce profil comme profil actif, puis démarrer/reconnecter',
			'meta.profileDownloadBackupChannel' => 'Activer le canal de téléchargement de secours',
			'meta.profileDownloadBackupChannelTips' => 'Canal de téléchargement proxy fourni par Wmimo (aucune donnée n\'est conservée)',
			'meta.profileEditReloadAfterProfileUpdate' => 'Recharger après la mise à jour du profil',
			'meta.profileRulesAppendApplePush' => 'Ajouter les règles de notifications push Apple',
			'meta.profileRulesAppendProxyTips' => 'Les règles seront automatiquement associées au premier proxy dans [proxy-groups] de la config d\'origine de type [url-test] ou [select]',
			'meta.profileImport' => 'Importer un profil',
			'meta.profileAddUrlOrContent' => 'Ajouter une URL d\'abonnement',
			'meta.profileUrlOrContent' => 'URL / Contenu d\'abonnement',
			'meta.profileUrlOrContentHit' => 'URL ou contenu d\'abonnement [Requis]',
			'meta.profileUrlOrContentCannotEmpty' => 'L\'URL ou le contenu d\'abonnement ne peut pas être vide',
			'meta.overview' => 'Aperçu',
			'meta.trafficStats' => 'Statistiques de trafic',
			'meta.realtimeMonitor' => 'Moniteur en temps réel',
			'meta.realtimeUpload' => 'Téléversement en temps réel',
			'meta.realtimeDownload' => 'Téléchargement en temps réel',
			'meta.sessionUpload' => 'Téléversement de la session',
			'meta.sessionDownload' => 'Téléchargement de la session',
			'meta.planUsage' => 'Utilisation du forfait',
			'meta.memoryUsage' => 'Mémoire',
			'meta.remaining' => 'Restant',
			'meta.expireTime' => 'Date d\'expiration',
			'meta.tunMode' => 'Mode TUN',
			'meta.daysAgo' => ({required Object p}) => 'Il y a ${p} jours',
			'meta.hoursAgo' => ({required Object p}) => 'Il y a ${p} heures',
			'meta.lessThanOneHourAgo' => 'Il y a moins d\'1 heure',
			'meta.inUse' => 'Utilisé',
			'meta.remoteSubscription' => 'Abonnement distant',
			'meta.noTrafficData' => 'Aucune statistique d\'utilisation fournie',
			'meta.localProfile' => 'Fichier local',
			'meta.viewYamlConfig' => 'Voir la config YAML',
			'meta.editYamlConfig' => 'Modifier la config YAML',
			'meta.copySubscriptionUrl' => 'Copier l\'URL d\'abonnement',
			'meta.qrCode' => 'Code QR',
			'meta.deleteProfile' => 'Supprimer le profil',
			'meta.noProfilesYet' => 'Aucun abonnement pour le moment',
			'meta.addProfilePrompt' => 'Cliquez sur + en haut à droite pour ajouter une URL ou importer un fichier',
			'meta.subscriptionUrlCopied' => 'URL d\'abonnement copiée dans le presse-papiers',
			'meta.autoGroupTip' => ({required Object group, required Object type}) => '[${group}] est un groupe automatique (${type}), qui sélectionne automatiquement les nœuds selon la latence/disponibilité. Pour choisir un nœud manuellement, utilisez un groupe manuel.',
			'meta.switchNodeFailed' => ({required Object p}) => 'Échec du changement de nœud : ${p}',
			'meta.nodeSelected' => ({required Object p}) => 'Nœud sélectionné : ${p}',
			'meta.startingCoreAndTesting' => 'Démarrage du noyau et test de latence...',
			'meta.chartMinutes' => ({required Object p}) => '${p} min',
			'meta.chartUpload' => 'Téléversement',
			'meta.chartDownload' => 'Téléchargement',
			'meta.author' => 'Auteur',
			'meta.githubRepo' => 'Dépôt open source',
			'meta.openSourceLicense' => 'Licence',
			'meta.submitFeedback' => 'Commentaires et problèmes',
			'meta.copiedToClipboard' => 'Copié dans le presse-papiers',
			'meta.autoScrollEnabled' => 'Défilement automatique activé',
			'meta.autoScrollDisabled' => 'Défilement automatique désactivé',
			'meta.pauseLogs' => 'Mettre les journaux en pause',
			'meta.resumeLogs' => 'Reprendre les journaux',
			'meta.scrollToLatest' => 'Aller aux derniers',
			'meta.scrollToBottom' => 'Défiler en bas',
			'meta.newLogsCount' => ({required Object p}) => '(${p} nouveaux journaux)',
			'meta.copiedLogContent' => 'Contenu du journal copié',
			'meta.copyLog' => 'Copier le journal',
			'meta.noLogsPrompt' => 'Aucun journal pour l\'instant. Les journaux du noyau apparaîtront après le démarrage du proxy.',
			'meta.searchLogsHint' => ' (IP, Domaine, Règle, Erreur...)',
			'meta.offlinePreviewPrompt' => 'Mode aperçu hors ligne. Démarrez le proxy pour activer le routage et les tests de latence.',
			'meta.manualSelect' => 'Manuel',
			'meta.autoSelect' => 'Sélection auto',
			'meta.speedTestGroup' => 'Tester la latence du groupe',
			'meta.pause' => 'Pause',
			'meta.resume' => 'Reprendre',
			'meta.ipInfo' => 'Infos IP',
			'meta.ipFetching' => 'Récupération des infos IP...',
			'meta.ipCopied' => 'Adresse IP copiée dans le presse-papiers',
			'meta.ipLocation' => 'Emplacement',
			'meta.ipIsp' => 'Fournisseur',
			'meta.ipTapToFetch' => 'Appuyez pour récupérer les infos IP',
			'meta.ipProxy' => 'Sortie proxy',
			'meta.ipDirect' => 'Direct local',
			'meta.ipAsn' => 'ASN',
			'meta.ipOrg' => 'Organisation',
			'meta.ipTimezone' => 'Fuseau horaire',
			'meta.ipCoordinates' => 'Coordonnées',
			'meta.ipMoreDetails' => 'Plus de détails',
			'meta.ipLessDetails' => 'Réduire',
			'meta.collapseAll' => 'Tout réduire',
			'meta.expandAll' => 'Tout développer',
			'meta.donateTitle' => 'Soutenir Wmimo',
			'meta.donateThankYou' => 'Wmimo est gratuit et open source. S\'il améliore votre expérience réseau, votre soutien aide à poursuivre son développement et sa maintenance.',
			'meta.tokenCurrency' => 'Jeton',
			'meta.networkChain' => 'Réseau',
			'meta.depositAddress' => 'Adresse de dépôt APTOS',
			'meta.clickToCopy' => 'Cliquer pour copier',
			'meta.copyAddressBtn' => 'Copier l\'adresse',
			'meta.donateAddressCopied' => 'Adresse copiée. Merci pour votre soutien.',
			'meta.donateTip' => 'Assurez-vous que le réseau sélectionné est bien APTOS avant d\'effectuer le transfert. Compatible avec Bybit et tout portefeuille Aptos.',
			'meta.qrcodeParsing' => 'Analyse du code QR...',
			'meta.qrcodeNotFound' => 'Aucun code QR détecté',
			'meta.qrcodeSupportHint' => 'Prend en charge les codes QR d\'abonnement, de nœud et de configuration',
			'meta.qrcodeCameraHint' => 'Alignez le code QR dans le cadre pour le scanner automatiquement',
			'meta.flashlight' => 'Lampe torche',
			'meta.screenshotDesc' => 'Capturer l\'écran',
			'meta.fromImageDesc' => 'Image locale',
			'meta.fromClipboardDesc' => 'Lire le presse-papiers',
			'meta.errorPrompt' => 'Erreur',
			'meta.copied' => 'Copié',
			'meta.sortAndFilterNodes' => 'Trier et filtrer les nœuds',
			'meta.sortOptions' => 'Options de tri',
			'meta.sortDefault' => 'Par défaut',
			'meta.sortLatency' => 'Latence',
			'meta.sortName' => 'Nom A-Z',
			'meta.sortRegion' => 'Région',
			'meta.filterOptions' => 'Options de filtrage',
			'meta.portableUpdateTip' => ({required Object version}) => 'Mode portable détecté :\nLa mise à jour automatique intégrée n\'est pas prise en charge en mode portable. Téléchargez la dernière archive ZIP portable depuis le dépôt et extrayez-la par-dessus.\n\nDernière version : v${version}',
			'meta.portableModeTipTitle' => 'Avis sur le mode portable',
			'meta.noNodesToSpeedTest' => 'Aucun nœud disponible à tester',
			'meta.alreadyLatestVersion' => ({required Object version}) => 'Déjà la dernière version (v${version})',
			'meta.checkUpdateFailed' => 'Échec de la recherche de mises à jour, veuillez vérifier votre connexion réseau',
			'meta.hideTimeoutNodes' => 'Masquer les nœuds expirés et hors ligne',
			'meta.hideTimeoutNodesDesc' => 'Filtrer automatiquement les nœuds inaccessibles',
			'meta.speedtestScenario' => 'Scénario cible de test de latence',
			'meta.speedtestScenarioSwitch' => 'Scénario cible de test de latence',
			'meta.speedtestScenarioDesc' => 'Sélectionnez les cibles pour tester la connectivité et la latence réelles',
			'meta.speedtestAllNodes' => 'Tester tous les nœuds',
			'meta.retestTimeoutNodes' => 'Retester les nœuds expirés',
			'meta.switchedTargetScenario' => ({required Object target}) => 'Scénario cible changé : ${target}',
			'meta.notTested' => 'Non testé',
			'meta.timeoutOrFailed' => 'Expiré / Inaccessible',
			'meta.identifiedRegion' => 'Région',
			'meta.nodeProtocol' => 'Protocole',
			'meta.currentLatency' => 'Latence',
			'meta.testScenario' => 'Scénario de test',
			'meta.belongsToGroup' => 'Groupe',
			'meta.copyNodeName' => 'Copier le nom',
			'meta.nodeNameCopied' => 'Nom du nœud copié',
			'meta.testSingleNode' => 'Tester le nœud',
			'meta.selectThisNode' => 'Sélectionner ce nœud',
			'meta.allNodesNormal' => 'Tous les nœuds sont disponibles, aucun nouveau test nécessaire',
			'meta.customUrlPrompt' => 'URL personnalisée (ex. http://...)',
			'meta.customTarget' => 'Cible personnalisée',
			'meta.downloadFailedTip' => 'Échec du téléchargement du paquet de mise à jour. Vérifiez le réseau ou téléchargez depuis le site web.',
			'meta.discoveredNewVersion' => ({required Object version}) => 'Nouvelle version détectée : v${version}',
			'meta.preparingUpdate' => 'Préparation de la mise à jour...',
			'meta.downloadingPackage' => 'Téléchargement du paquet de mise à jour, veuillez patienter...',
			'meta.downloadUpdateNow' => 'Télécharger la mise à jour',
			'meta.downloadFromWeb' => 'Télécharger depuis le site web',
			'meta.switchSource' => 'Changer',
			'meta.serverSwitch' => 'Serveur de test',
			'meta.autoDetectBest' => 'Détection auto du meilleur',
			'meta.serverSwitchDesc' => 'Sélectionnez un CDN ou une cible personnalisée pour tester la connectivité',
			'meta.autoSelectedBest' => ({required Object server, required Object ping}) => 'Meilleur serveur sélectionné automatiquement : ${server} (${ping} ms)',
			'meta.networkGradeTitle' => 'Score de qualité réseau',
			'meta.copyReport' => 'Copier le rapport',
			'meta.reportCopied' => 'Rapport copié dans le presse-papiers, prêt à partager',
			'meta.gamingExperience' => 'Jeux',
			'meta.streamingExperience' => 'Streaming',
			'meta.meetingExperience' => 'Visioconférence',
			'meta.customSpeedtestUrl' => 'URL de téléchargement personnalisée (https://...)',
			'meta.customSpeedtestSource' => 'Serveur personnalisé',
			'meta.userSpecifiedUrl' => 'URL spécifiée par l\'utilisateur',
			'meta.cannotBeEmpty' => ({required Object item}) => '${item} ne peut pas être vide',
			'meta.alreadyExists' => ({required Object item}) => '${item} existe déjà',
			'meta.installFailedWithCode' => ({required Object installer, required Object code}) => 'Échec de l\'installation de ${installer}, code de sortie : ${code}',
			'meta.resetSystemProxy' => 'Réparer le réseau / Réinitialiser le proxy système',
			'meta.resetSystemProxyDesc' => 'Efface les paramètres résiduels du proxy système et actualise le réseau après une fermeture anormale',
			'meta.resetSystemProxySuccess' => 'Proxy système effacé et réinitialisé, réseau rétabli',
			'meta.networkDiagnostics' => 'Diagnostic réseau et réparation auto',
			'meta.networkDiagnosticsDesc' => 'Diagnostique l\'interface réseau, le DNS, les ports du noyau et le proxy avec réparation en un clic',
			'meta.sortLatencyDesc' => 'Latence décroissante',
			'meta.sortNameDesc' => 'Nom Z-A',
			'meta.sortMultiplier' => 'Multiplicateur le plus bas',
			'meta.uwpLoopback' => 'Utilitaire d\'exemption de bouclage UWP',
			'meta.uwpLoopbackDesc' => 'Exempte Microsoft Store, Xbox, Minecraft et les applications UWP pour utiliser le proxy local',
			'meta.uwpExemptAllCommon' => 'Exempter les recommandées',
			'meta.uwpApplySuccess' => 'Exemptions de bouclage UWP appliquées avec succès',
			'meta.common' => 'Courantes',
			'meta.exempted' => 'Exemptées',
			'meta.notExempted' => 'Non exemptées',
			'meta.deselectAll' => 'Tout désélectionner',
			'meta.userApps' => 'Applications utilisateur',
			'meta.systemApps' => 'Applications système',
			'meta.selectedOnly' => 'Sélectionnées',
			'meta.proxySelectedMode' => 'Proxy pour les applications sélectionnées uniquement',
			'meta.proxySelectedModeDesc' => 'Les applications sélectionnées passent par le proxy, les autres se connectent directement',
			'meta.bypassSelectedMode' => 'Contourner pour les applications sélectionnées',
			'meta.bypassSelectedModeDesc' => 'Les applications sélectionnées se connectent directement, les autres passent par le proxy',
			'meta.invertSelection' => 'Inverser la sélection',
			'meta.all' => 'Toutes',
			'meta.showAppIcon' => 'Afficher l\'icône de l\'application',
			'meta.proxySelection' => 'Sélection du proxy',
			'meta.regionHk' => '🇭🇰 Hong Kong',
			'meta.regionJp' => '🇯🇵 Japon',
			'meta.regionSg' => '🇸🇬 Singapour',
			'meta.regionTw' => '🇹🇼 Taïwan',
			'meta.regionUs' => '🇺🇸 États-Unis',
			'meta.regionKr' => '🇰🇷 Corée du Sud',
			'meta.macMoveToApplications' => 'Veuillez déplacer Wmimo dans le dossier Applications avant de le lancer',
			'meta.notifCurrentNode' => 'Nœud',
			'meta.notifMode' => 'Mode',
			'meta.notifPort' => 'Port',
			'meta.notifProfile' => 'Profil',
			'meta.notifDisconnect' => 'Déconnecter',
			'meta.notifSwitchNode' => 'Changer de nœud',
			'meta.notifVpnConnected' => 'Proxy VPN connecté',
			'meta.connectionDetails' => 'Détails de la connexion',
			'meta.sourceAddress' => 'Adresse source',
			'meta.destinationAddress' => 'Adresse de destination',
			'meta.host' => 'Hôte',
			'meta.process' => 'Processus',
			'meta.processPath' => 'Chemin du processus',
			'meta.proxyChain' => 'Chaîne proxy',
			'meta.networkProtocol' => 'Protocole',
			'meta.trafficUpload' => 'Trafic montant',
			'meta.trafficDownload' => 'Trafic descendant',
			'meta.connectionDuration' => 'Durée',
			'meta.connectionStart' => 'Heure de début',
			'meta.copyHost' => 'Copier l\'hôte',
			'meta.copyAllDetails' => 'Copier tous les détails',
			'meta.closeThisConnection' => 'Fermer la connexion',
			'meta.sortByDownload' => 'Par téléchargement',
			'meta.sortByUpload' => 'Par téléversement',
			'meta.sortBySpeed' => 'Par vitesse',
			'meta.sortByDuration' => 'Par durée',
			'meta.sortByHost' => 'Par hôte',
			'meta.realtimeSpeed' => 'Vitesse en temps réel',
			'meta.totalUpload' => 'Téléversement total',
			'meta.totalDownload' => 'Téléchargement total',
			'meta.activeConnections' => 'Actives',
			'meta.openInFolder' => 'Afficher dans le dossier',
			'meta.openProfilesDir' => 'Ouvrir le dossier des profils',
			'meta.profilePatches' => 'Surcharges du profil',
			'meta.nodeCount' => ({required Object p}) => '${p} nœuds',
			'meta.copyFilePath' => 'Copier le chemin du fichier',
			'meta.duplicateProfile' => 'Dupliquer le profil',
			'meta.useThisProfile' => 'Utiliser ce profil',
			'meta.websiteTest' => 'Test de sites web',
			'meta.testAll' => 'Tout tester',
			'meta.addTestWebsite' => 'Ajouter un site de test',
			'meta.websiteName' => 'Nom du site',
			'meta.websiteUrl' => 'URL de test',
			'meta.websiteNameHint' => 'Nom du site (ex. Cloudflare)',
			'meta.websiteInputEmpty' => 'Veuillez saisir le nom et l\'URL du site',
			'meta.autoRefresh' => 'Actualisation auto',
			'meta.currentProfile' => 'Profil actuel',
			'meta.quickActions' => 'Actions rapides',
			'meta.fastest' => 'Le plus rapide',
			'meta.hideTimeout' => 'Masquer les expirés',
			'meta.filteredTimeout' => 'Expirés filtrés',
			'meta.tunDeviceCreateFailed' => 'Impossible de créer l\'adaptateur réseau virtuel TUN',
			'meta.test' => 'Tester',
			'meta.addWebsite' => 'Ajouter un site',
			'meta.maxWebsitesReached' => 'Vous pouvez ajouter jusqu\'à 6 sites de test',
			'meta.sideBySideLayout' => 'Disposition côte à côte',
			'meta.sideBySideLayoutTips' => 'Afficher les cartes du tableau de bord et la liste des abonnements côte à côte sur grand écran',
			'meta.uiAnimations' => 'Animations de l\'interface',
			'meta.uiAnimationsTips' => 'Activer des transitions fluides lors des changements de page, indicateurs d\'état et pliage de cartes',
			'meta.homeCardsManage' => 'Cartes du tableau de bord',
			'meta.homeCardsManageTips' => 'Personnaliser la visibilité des cartes sur le tableau de bord principal',
			'meta.cardTrafficChart' => 'Statistiques de trafic',
			'meta.cardWebsiteTest' => 'Test de latence de sites web',
			'meta.cardIpInfo' => 'Infos IP et sortie',
			'meta.cardSubscription' => 'Abonnement et quota',
			'meta.cardQuickActions' => 'Outils d\'action rapide',
			'meta.resetDefaultCards' => 'Réinitialiser',
			'meta.collapseAllCards' => 'Tout réduire',
			'meta.expandAllCards' => 'Tout développer',
			'meta.sectionGeneral' => 'Général et noyau',
			'meta.sectionRoutingTools' => 'Routage, chaîne et diagnostic',
			'meta.sectionData' => 'Données et synchronisation',
			'meta.sectionSupport' => 'Aide et à propos',
			'meta.sectionAppearance' => 'Apparence et comportement',
			'meta.sectionNetworkSub' => 'Tests et requêtes',
			'meta.sectionDesktop' => 'Intégration bureau (Démarrage, barre système et proxy)',
			'meta.sectionMobile' => 'Maintien en vie et autorisations mobiles',
			'meta.sectionLaunchConnect' => 'Démarrage et connexion',
			'meta.sectionUpdates' => 'Mises à jour',
			'meta.sectionReset' => 'Réinitialisation',
			'meta.sectionCoreBasic' => 'Écoute et contrôle',
			'meta.sectionCoreRouting' => 'Routage, TUN et accès',
			'meta.sectionCoreRules' => 'Règles et surcharges',
			'meta.sectionCoreProtocol' => 'Transport et protocoles',
			'meta.sectionCoreServices' => 'Services du noyau',
			'meta.batteryOptimization' => 'Optimisation de la batterie (Maintien actif)',
			'meta.batteryOptimizationExempted' => 'Exemptée',
			'meta.batteryOptimizationRestricted' => 'Restreinte (appuyer pour autoriser)',
			'meta.appPermissionsSettings' => 'Autorisations système de l\'application',
			'meta.previewFinalConfig' => 'Aperçu de la configuration finale du noyau',
			'meta.filterCategory' => ({required Object p}) => 'Filtrer ${p}',
			'meta.directModeBannerTip' => 'Le mode direct est actif. Tout le trafic se connecte directement sans utiliser les nœuds proxy.',
			'meta.iconUrlOptional' => 'URL de l\'icône (laisser vide pour récupérer automatiquement le favicon)',
			'meta.schemeConnectConfirm' => 'Une requête externe souhaite connecter le proxy. Autoriser ?',
			'meta.schemeDisconnectConfirm' => 'Une requête externe souhaite déconnecter le proxy. Autoriser ?',
			'meta.schemeReconnectConfirm' => 'Une requête externe souhaite reconnecter le proxy. Autoriser ?',
			'meta.schemeInstallConfirm' => 'Une requête externe souhaite importer un abonnement. Autoriser ?',
			'meta.tvModeTips' => 'Optimisé pour Android TV et télécommandes D-pad : protection du focus, saisie en fenêtre contextuelle et anneau de focus contrasté',
			'meta.tapQrToEnlarge' => 'Appuyez sur le code QR pour l\'agrandir',
			'meta.keepVpnOnTaskRemoved' => 'Rester connecté lors de la fermeture de la tâche',
			'meta.keepVpnOnTaskRemovedTips' => 'Maintient le VPN connecté lorsque vous balayez l\'application depuis les récentes ; appuyez sur Déconnecter dans la notification pour arrêter',
			'meta.tunMtuTips' => 'Recommandé 1280-1500 (1500 par défaut), jusqu\'à 9000 pour les trames jumbo ; reconnectez TUN après modification',
			'meta.mergeProfiles' => 'Fusionner des abonnements',
			'meta.mergeProfilesDesc' => 'Combiner les nœuds de plusieurs abonnements dans un profil unifié avec filtrage par source',
			'meta.mergeProfilesBadge' => 'Fusionné',
			'meta.mergeSelectSources' => 'Sélectionner les profils sources (au moins 2)',
			'meta.mergeMinTwoError' => 'Veuillez sélectionner au moins 2 profils sources',
			'meta.mergeRuleSource' => 'Source des règles de routage',
			'meta.mergeRuleDefault' => 'Règles par défaut intégrées',
			'meta.loadBalanceStrategy' => 'Stratégie d\'équilibrage de charge',
			'meta.loadBalanceRoundRobin' => 'Round-Robin (Alternance)',
			'meta.loadBalanceConsistentHash' => 'Hachage cohérent (Fixé par cible)',
			'meta.loadBalanceRoundRobinTip' => 'Répartit séquentiellement les requêtes entre les nœuds sains ; le hachage cohérent associe une même destination à un seul nœud',
			'meta.allSources' => 'Toutes les sources',
			'meta.sortProfiles' => 'Réorganiser les profils',
			'meta.sortProfilesTips' => 'Faites glisser la poignée à droite pour réorganiser librement les profils',
			'meta.pinToTop' => 'Placer en haut',
			'meta.accentColor' => 'Couleur d\'accentuation',
			'meta.accentColorTips' => 'Personnaliser la couleur d\'accentuation principale de l\'application',
			'meta.accentColorCustomHex' => 'Code hexadécimal personnalisé (ex. #00BCDF)',
			'meta.accentColorInvalidHex' => 'Couleur hexadécimale invalide',
			'meta.layoutMode' => 'Mode de disposition',
			'meta.layoutModeTips' => 'Verrouiller la barre latérale (bureau) ou la barre inférieure (mobile) afin que le redimensionnement de la fenêtre ne change pas la disposition',
			'meta.layoutModeAuto' => 'Automatique (selon la fenêtre)',
			'meta.layoutModeDesktop' => 'Bureau (barre latérale)',
			'meta.layoutModeMobile' => 'Mobile (barre inférieure)',
			'meta.delayTestConcurrency' => 'Concurrence des tests de latence',
			'meta.delayTestConcurrencyTips' => 'Nombre max. de tests de latence en parallèle (1-64). Des valeurs plus faibles réduisent les pics CPU/mémoire et les délais dépassés',
			'meta.hosts' => 'Hôtes (Hosts)',
			'meta.httpPort' => 'Port HTTP',
			'meta.socksPort' => 'Port SOCKS',
			'meta.bindAddress' => 'Adresse d\'écoute',
			'meta.globalUa' => 'UA global',
			'meta.etagSupport' => 'Prise en charge ETag',
			'meta.endpointIndependentNat' => 'NAT indépendant du point de terminaison',
			'meta.udpTimeout' => 'Délai UDP (s)',
			'meta.ntpInterval' => 'Intervalle (min)',
			'meta.ntpWriteToSystem' => 'Écrire dans le système',
			'meta.forceDnsMapping' => 'Forcer le mappage DNS',
			'meta.parsePureIp' => 'Analyser les IP pures',
			'meta.geodataMode' => 'Mode Geodata',
			'meta.geoAutoUpdate' => 'Mise à jour auto Geo',
			'meta.geoUpdateInterval' => 'Intervalle de mise à jour Geo (h)',
			'permission.camera' => 'Appareil photo',
			'permission.screen' => 'Enregistrement d\'écran',
			'permission.appQuery' => 'Obtenir la liste des applications',
			'permission.request' => ({required Object p}) => 'Activer l\'autorisation [${p}]',
			'permission.requestNeed' => ({required Object p}) => 'Veuillez activer l\'autorisation [${p}]',
			'tls.insecure' => 'Ignorer la vérification du certificat',
			'tls.certificate' => 'Certificat',
			'tls.privateKey' => 'Clé privée',
			'tls.customTrustCert' => 'Certificats personnalisés',
			'tun.stack' => 'Pile réseau',
			'tun.stackGvisor' => 'gVisor',
			'tun.stackGvisorDesc' => 'Pile réseau en espace utilisateur, haute stabilité et compatibilité',
			'tun.stackSystem' => 'Système',
			'tun.stackSystemDesc' => 'Pile réseau native du système d\'exploitation, hautes performances mais dépendante du système',
			'tun.stackMixed' => 'Mixte',
			'tun.stackMixedDesc' => 'Mode pile mixte, équilibrant performances et compatibilité',
			'tun.stackMips' => 'MIPS (Mihomo IP Stack)',
			'tun.stackMipsDesc' => 'Pile IP haute performance de Mihomo avec débit élevé et faible latence',
			'tun.inet4Address' => 'Adresse passerelle IPv4',
			'tun.inet6Address' => 'Adresse passerelle IPv6',
			'tun.dnsHijack' => 'Interception DNS',
			'tun.strictRoute' => 'Routage strict',
			'tun.tunDefaultRoute' => 'Route par défaut',
			'tun.icmpForward' => 'Transfert ICMP',
			'tun.allowBypass' => 'Autoriser les applications à contourner le VPN',
			'tun.appendHttpProxy' => 'Ajouter le proxy HTTP au VPN',
			'tun.bypassHttpProxyDomain' => 'Domaines autorisés à contourner le proxy HTTP',
			'dns.listen' => 'Écoute',
			'dns.fakeIp' => 'fake-ip',
			'dns.fallback' => 'Secours',
			'dns.preferH3' => 'Préférer DoH H3',
			'dns.useHosts' => 'Utiliser Hosts',
			'dns.useSystemHosts' => 'Utiliser le fichier Hosts système',
			'dns.enhancedMode' => 'Mode avancé',
			'dns.fakeIPFilterMode' => 'Mode de filtrage ${_root.dns.fakeIp}',
			'dns.fakeIPFilter' => 'Filtre ${_root.dns.fakeIp}',
			'dns.respectRules' => 'Respecter les règles',
			'dns.nameServer' => 'Serveur de noms',
			'dns.defaultNameServer' => '${_root.dns.nameServer} ${_root.meta.byDefault}',
			'dns.proxyNameServer' => '${_root.dns.nameServer} ${_root.meta.proxy}',
			'dns.directNameServer' => '${_root.dns.nameServer} ${_root.meta.direct}',
			'dns.fallbackNameServer' => '${_root.dns.nameServer} de ${_root.dns.fallback}',
			'dns.fallbackGeoIp' => '${_root.dns.fallback} GeoIP',
			'dns.fallbackGeoIpCode' => '${_root.dns.fallback} GeoIpCode',
			'dns.flushCache' => 'Vider le cache DNS',
			'dns.flushCacheSuccess' => 'Caches DNS et Fake-IP vidés avec succès',
			'dns.presets' => 'Préréglages DNS rapides',
			'dns.presetSpeed' => 'Double pile haute vitesse',
			'dns.presetSpeedDesc' => 'AliDNS DoH3 + DNSPod DoH : connexion domestique instantanée, routage sélectif intelligent',
			'dns.presetSecure' => 'Anti-pollution et confidentialité',
			'dns.presetSecureDesc' => 'Cloudflare DoH3 + Google DoH : élimine le détournement et la censure DNS',
			'dns.presetAdGuard' => 'AdGuard Anti-pub et propre',
			'dns.presetAdGuardDesc' => 'AdGuard DoQ + AliDNS DoH : filtrage approfondi des requêtes et protection de la vie privée',
			'dns.overwriteDesc' => 'Remplacer la configuration DNS des profils d\'abonnement',
			'dns.enableDesc' => 'Activer le résolveur DNS personnalisé',
			'dns.resetFakeIpFilter' => 'Restaurer les valeurs par défaut',
			'dns.resetFakeIpFilterConfirm' => 'Voulez-vous vraiment restaurer la liste recommandée de filtres Fake-IP ?',
			'dns.dnsTester' => 'Diagnostic de requête DNS en direct',
			'dns.testQuery' => 'Tester',
			'dns.fakeIpDetected' => 'Correspondance Fake-IP',
			'dns.realIpDetected' => 'IP publique réelle',
			'dns.addServer' => 'Ajouter un serveur DNS',
			'dns.geoAssetsTitle' => 'Bases de données hors ligne GEO',
			'dns.geoAssetsDesc' => 'Gérer les ensembles de règles de domaines GeoSite, les bases GeoIP et ASN',
			'dns.cdnSource' => 'Miroir CDN de téléchargement',
			'dns.updateAll' => 'Tout mettre à jour',
			'dns.updateSuccess' => 'Mise à jour réussie',
			'dns.updateFailed' => 'Échec de la mise à jour',
			'dns.addPresetServer' => 'Ajouter un DNS prédéfini',
			'dns.manageFakeIpFilter' => ({required Object p}) => 'Gérer la liste des filtres (${p})',
			'dns.fakeIpFilterDesc' => ({required Object p}) => '${p} règles de domaine contournent la résolution Fake-IP pour éviter les problèmes d\'isolation réseau.',
			'dns.geoInstalled' => 'Installé',
			'dns.geoNotInstalled' => 'Non installé',
			'dns.geoNeverUpdated' => 'Jamais',
			'dns.geoDownloading' => 'Téléchargement...',
			'dns.geoIntervalHours' => ({required Object p}) => '${p} h',
			'dns.geoIntervalDays' => ({required Object p}) => '${p} j',
			'dns.cdnJsdelivrName' => 'CDN mondial jsDelivr (Recommandé)',
			'dns.cdnJsdelivrDesc' => 'CDN accéléré en périphérie par Cloudflare, idéal pour le téléchargement direct',
			'dns.cdnFastgitName' => 'Miroir GitHub haute vitesse (Direct)',
			'dns.cdnFastgitDesc' => 'Miroir proxy inverse pour GitHub Releases sans proxy',
			'dns.cdnGithubName' => 'GitHub officiel (MetaCubeX)',
			'dns.cdnGithubDesc' => 'Dépôt officiel des versions MetaCubeX',
			'dns.assetGeositeName' => 'Base de règles de domaines GeoSite',
			'dns.assetGeositeDesc' => 'Catégories de domaines pour un routage précis avec les règles GEOSITE',
			'dns.assetGeoipName' => 'Base de routage GeoIP',
			'dns.assetGeoipDesc' => 'Données mondiales de sous-réseaux IP pour la correspondance des règles GEOIP',
			'dns.assetCountryName' => 'Base GeoLite2 Country (MMDB)',
			'dns.assetCountryDesc' => 'Base MaxMind essentielle pour la localisation par pays DNS et le routage du noyau',
			'dns.assetAsnName' => 'Base d\'opérateurs GeoLite2 ASN',
			'dns.assetAsnDesc' => 'Identifie l\'opérateur et le numéro de système autonome de l\'IP cible (règles IP-ASN)',
			'dns.advanced' => 'DNS Avancé',
			'dns.proxyServerNameServer' => 'DNS du serveur proxy',
			'dns.entriesCount' => ({required Object n}) => '${n} entrées',
			'sniffer.overrideDest' => 'Remplacer',
			'profilePatchMode.currentSelected' => 'Sélection actuelle',
			'profilePatchMode.overwrite' => 'Surcharge intégrée',
			'profilePatchMode.noOverwrite' => 'Intégré - sans surcharge',
			'protocolSniff' => 'Analyse de protocole',
			'protocolSniffOverrideDestination' => 'Le nom de domaine détecté remplace l\'adresse cible de la connexion',
			'edgeRuntimeNotInstalled' => 'L\'appareil actuel n\'a pas installé l\'environnement d\'exécution Edge WebView2, la page ne peut donc pas s\'afficher. Veuillez télécharger et installer Edge WebView2 Runtime (x64), redémarrer l\'application et réessayer.',
			'locales.en' => 'English',
			'locales.zh-CN' => '简体中文',
			'locales.zh-TW' => '繁體中文',
			'locales.ja' => '日本語',
			'locales.ko' => '한국어',
			'locales.ar' => 'العربية',
			'locales.ru' => 'Русский',
			'locales.fa' => 'فارسی',
			'locales.es' => 'Español',
			'locales.de' => 'Deutsch',
			'locales.fr' => 'Français',
			'locales.tr' => 'Türkçe',
			'locales.pt' => 'Português',
			'locales.zh-HK' => '繁體中文（香港）',
			'hotkeys.title' => 'Paramètres des raccourcis clavier',
			'hotkeys.enableGlobal' => 'Activer les raccourcis globaux',
			'hotkeys.enableGlobalTip' => 'Réagir aux raccourcis même en arrière-plan ou lorsque l\'application est inactive',
			'hotkeys.shortcutsList' => 'Liste des raccourcis',
			'hotkeys.shortcutsDesc' => 'Configurer les raccourcis globaux et bascules à l\'échelle du système',
			'hotkeys.toggleWindow' => 'Afficher / Masquer la fenêtre principale',
			'hotkeys.toggleWindowTip' => 'Basculer rapidement la visibilité entre le bureau et la barre système',
			'hotkeys.toggleProxy' => 'Connecter / Déconnecter le proxy',
			'hotkeys.toggleProxyTip' => 'Basculer en une touche l\'état de connexion du noyau proxy',
			'hotkeys.toggleSystemProxy' => 'Basculer le proxy système',
			'hotkeys.toggleSystemProxyTip' => 'Activer ou désactiver rapidement le proxy système',
			'hotkeys.cycleMode' => 'Changer le mode de routage',
			'hotkeys.cycleModeTip' => 'Parcourir séquentiellement : Règles ➔ Global ➔ Direct',
			'hotkeys.resetDefault' => 'Réinitialiser par défaut',
			'hotkeys.toggleTun' => 'Basculer le mode TUN',
			'hotkeys.toggleTunTip' => 'Activer ou désactiver rapidement le mode adaptateur virtuel TUN',
			'hotkeys.pressShortcut' => 'Appuyez sur un raccourci...',
			'hotkeys.recordHint' => 'Cliquez sur un raccourci pour le redéfinir. Échap pour annuler, Retour arrière pour effacer.',
			'hotkeys.unbound' => 'Non défini',
			'hotkeys.conflictTip' => ({required Object action}) => 'Le raccourci est en conflit avec « ${action} »',
			'hotkeys.modifierRequired' => 'Incluez au moins une touche de modification (Ctrl / Alt / Shift / ⌘)',
			'hotkeys.registerFailed' => 'Échec de l\'enregistrement (peut-être déjà utilisé)',
			'hotkeys.clearShortcut' => 'Effacer le raccourci',
			'chain_proxy.title' => 'Proxy en chaîne',
			'chain_proxy.desc' => 'Enchaînez 2 nœuds ou plus (Relais d\'entrée ➔ Transit ➔ Sortie) via dialer-proxy pour combiner faible latence et IP résidentielle, avec synchronisation automatique dans les groupes de sélection.',
			'chain_proxy.add' => 'Nouveau proxy en chaîne',
			'chain_proxy.edit' => 'Modifier le proxy en chaîne',
			'chain_proxy.delete' => 'Supprimer',
			'chain_proxy.delete_confirm' => 'Voulez-vous vraiment supprimer ce proxy en chaîne ?',
			'chain_proxy.name' => 'Nom du proxy en chaîne',
			'chain_proxy.name_hint' => 'ex. : Relais HK ➔ Résidentiel US',
			'chain_proxy.hop1' => 'Saut 1 : Relais d\'entrée (Transit)',
			'chain_proxy.hop1_select_title' => 'Sélectionner le nœud du saut 1 (Relais d\'entrée)',
			'chain_proxy.hop1_placeholder' => 'Nœud saut 1',
			'chain_proxy.hop2' => 'Saut 2 : Sortie finale (Cible)',
			'chain_proxy.hop2_select_title' => 'Sélectionner le nœud du saut 2 (Sortie finale)',
			'chain_proxy.hop2_placeholder' => 'Nœud saut 2',
			'chain_proxy.select_node' => 'Appuyez pour choisir un nœud',
			'chain_proxy.preview' => 'Aperçu de la topologie',
			'chain_proxy.local_device' => 'Appareil',
			'chain_proxy.internet' => 'Internet',
			'chain_proxy.save_success' => 'Proxy en chaîne enregistré et synchronisé avec les groupes de sélection',
			'chain_proxy.empty_tip' => 'Aucun proxy en chaîne pour l\'instant. Appuyez ci-dessus pour en créer un.',
			'chain_proxy.test_latency' => 'Ping',
			'chain_proxy.node_missing_warning' => 'Certains sauts n\'existent pas dans le profil actuel et ont été ignorés en toute sécurité.',
			'chain_proxy.name_empty_warning' => 'Veuillez saisir un nom pour le proxy en chaîne',
			'chain_proxy.hop1_empty_warning' => 'Veuillez sélectionner le nœud d\'entrée',
			'chain_proxy.hop2_empty_warning' => 'Veuillez sélectionner le nœud de sortie',
			'chain_proxy.hop_same_warning' => 'Les sauts d\'une même chaîne ne peuvent pas répéter le même nœud',
			'chain_proxy.active_count' => ({required Object active, required Object total}) => '${active} / ${total} actifs',
			'chain_proxy.hop_count_badge' => ({required Object count}) => '${count} sauts',
			_ => null,
		} ?? switch (path) {
			'chain_proxy.hop_entry' => 'Saut 1 : Relais d\'entrée',
			'chain_proxy.hop_transit' => ({required Object index}) => 'Saut ${index} : Transit',
			'chain_proxy.hop_exit' => ({required Object index}) => 'Saut ${index} : Sortie finale',
			'chain_proxy.add_transit_hop' => 'Ajouter un saut de transit',
			'chain_proxy.swap_hops' => 'Inverser les sauts adjacents',
			'chain_proxy.remove_hop' => 'Supprimer le saut',
			'chain_proxy.reset_name' => 'Nommer auto selon les sauts',
			'chain_proxy.use_now' => 'Utiliser maintenant',
			'chain_proxy.switched_to_chain' => ({required Object group, required Object name}) => '« ${group} » basculé vers « ${name} »',
			'chain_proxy.enable_before_use' => 'Veuillez d\'abord activer ce proxy en chaîne',
			'chain_proxy.enable_before_test' => 'Veuillez activer ce proxy en chaîne avant de tester la latence',
			'chain_proxy.hop_duplicate_warning' => 'Impossible de sélectionner des nœuds en double dans la même chaîne',
			'chain_proxy.hop_group_not_exit_warning' => 'Les sauts de transit et de sortie doivent être des nœuds proxy concrets, pas des groupes de politiques',
			'chain_proxy.picker_entry_hint' => 'Le saut d\'entrée accepte à la fois les nœuds proxy et les groupes de politiques',
			'chain_proxy.picker_node_only_hint' => 'Les sauts de transit et de sortie acceptent uniquement des nœuds proxy concrets',
			'chain_proxy.hops_label' => 'Séquence des sauts (Glisser pour réorganiser / Inverser)',
			'chain_proxy.all_nodes' => 'Tous',
			'widget.statusTitle' => 'État du nœud',
			'widget.statusDesc' => 'Consultez l\'état VPN, la latence du nœud et activez/désactivez le proxy en un appui',
			'widget.trafficTitle' => 'Trafic en direct',
			'widget.trafficDesc' => 'Surveillez les vitesses montant/descendant, le trafic de session et le quota du forfait',
			'widget.quickSwitchTitle' => 'Changement rapide',
			'widget.quickSwitchDesc' => 'Changez de nœud proxy, de mode de sortie et de profil depuis l\'écran d\'accueil',
			'widget.upload' => 'Téléversement',
			'widget.download' => 'Téléchargement',
			'widget.sessionTotal' => 'Session',
			'widget.quota' => 'Quota du forfait',
			'widget.remaining' => 'Restant',
			'widget.noProfile' => 'Aucun profil',
			'widget.noNodes' => 'Aucun nœud',
			'widget.tapToConnect' => 'Appuyer pour connecter',
			'widget.tapToDisconnect' => 'Appuyer pour arrêter',
			'widget.modeRule' => 'Règles',
			'widget.modeGlobal' => 'Global',
			'widget.modeDirect' => 'Direct',
			'widget.refresh' => 'Actualiser',
			'widget.switchNode' => 'Changer de nœud',
			'widget.switchProfile' => 'Changer de profil',
			'script.newScript' => 'Nouveau script JS (Modèle)',
			'script.createFailed' => 'Échec de la création du script',
			'script.dryRun' => 'Tester l\'exécution du script',
			'script.dryRunFailed' => 'Échec du test d\'exécution du script',
			'script.dryRunSuccess' => ({required Object profile, required Object ms}) => 'Test d\'exécution réussi (${profile} · ${ms}ms)',
			'script.truncated' => ({required Object total}) => '... (tronqué, ${total} caractères au total)',
			'script.overlay' => 'Superposition',
			'script.overlayOrder' => ({required Object order}) => 'Superposition #${order}',
			'script.overlayOnTip' => 'Superposition globale activée (appuyer pour désactiver)',
			'script.overlayOffTip' => 'Activer la superposition globale (exécuter plusieurs scripts dans l\'ordre)',
			'script.bannerTip' => 'Prend en charge les surcharges YAML et les scripts JS (main(config, profileName)). Activez « Superposition » pour exécuter plusieurs scripts JS globalement dans l\'ordre de la liste.',
			'settingTips.redirPort' => 'redir-port\nPort proxy transparent Linux REDIRECT (vide = désactivé).',
			'settingTips.tproxyPort' => 'tproxy-port\nPort proxy transparent Linux TPROXY TCP/UDP (vide = désactivé).',
			'settingTips.globalUa' => 'global-ua\nUser-Agent HTTP global pour les abonnements et règles.',
			'settingTips.etagSupport' => 'etag-support\nActiver le cache HTTP ETag pour éviter les retéléchargements.',
			'settingTips.inboundTfo' => 'inbound-tfo\nActiver TCP Fast Open entrant (support noyau requis).',
			'settingTips.inboundMptcp' => 'inbound-mptcp\nActiver MultiPath TCP entrant (support noyau requis).',
			'settingTips.interfaceName' => 'interface-name\nInterface physique de sortie (ex. eth0, en0).',
			'settingTips.routingMark' => 'routing-mark\nMarque fwmark pour le routage Linux.',
			'settingTips.geodataLoader' => 'geodata-loader\nChargeur Geo :\n• memconservative : faible mémoire\n• standard : plus rapide',
			'settingTips.geositeMatcher' => 'geosite-matcher\nMoteur GeoSite :\n• succinct : compact\n• mph : plus rapide sur grandes listes',
			'settingTips.skipAuthPrefixes' => 'skip-auth-prefixes\nPlages IP CIDR exemptées d’authentification LAN.',
			'settingTips.lanAllowedIps' => 'lan-allowed-ips\nListe blanche IP CIDR pour le proxy LAN.',
			'settingTips.lanDisallowedIps' => 'lan-disallowed-ips\nListe noire IP CIDR pour le proxy LAN.',
			'settingTips.gso' => 'gso\nActiver Linux GSO pour améliorer le débit TUN.',
			'settingTips.gsoMaxSize' => 'gso-max-size\nTaille maximale GSO en octets (défaut 65536).',
			'settingTips.routeAddress' => 'route-address\nPlages IP CIDR routées vers TUN.',
			'settingTips.routeExcludeAddress' => 'route-exclude-address\nPlages IP CIDR exclues de TUN.',
			'settingTips.includeInterface' => 'include-interface\nCapturer uniquement ces interfaces.',
			'settingTips.excludeInterface' => 'exclude-interface\nExclure ces interfaces de TUN.',
			'settingTips.includeUid' => 'include-uid\nRouter uniquement ces UID (séparés par des virgules).',
			'settingTips.excludeUid' => 'exclude-uid\nExclure ces UID (séparés par des virgules).',
			'settingTips.includeAllNetworks' => 'includeAllNetworks (iOS / macOS)\nForcer tout le trafic dans le tunnel NetworkExtension.',
			'settingTips.excludeLocalNetworks' => 'excludeLocalNetworks (iOS / macOS)\nGarder le trafic LAN (AirPlay, AirDrop) direct.',
			'settingTips.excludeCellularServices' => 'excludeCellularServices (iOS / macOS)\nExclure les services cellulaires du VPN.',
			'settingTips.excludeApns' => 'excludeApns (iOS / macOS)\nExclure Apple Push (APNs) pour les notifications.',
			'settingTips.excludeDeviceCommunication' => 'excludeDeviceCommunication (iOS / macOS)\nExclure la communication P2P entre appareils.',
			'settingTips.enforceRoutes' => 'enforceRoutes (iOS / macOS)\nAppliquer strictement les routes du tunnel.',
			'settingTips.autoRouteUseSubRangesByDefault' => 'autoRouteUseSubRangesByDefault (iOS / macOS)\nUtiliser des sous-réseaux découpés au lieu de 0.0.0.0/0.',
			'settingTips.ntpDialerProxy' => 'dialer-proxy\nProxy/groupe pour NTP (vide = direct).',
			'settingTips.snifferForceDomain' => 'force-domain\nDomaines à analyser systématiquement.',
			'settingTips.snifferSkipDomain' => 'skip-domain\nDomaines exclus du sniffing.',
			'settingTips.snifferSkipSrcAddress' => 'skip-src-address\nPlages IP CIDR source exclues.',
			'settingTips.snifferSkipDstAddress' => 'skip-dst-address\nPlages IP CIDR destination exclues.',
			'settingTips.snifferPortWhitelist' => 'port-whitelist\nPorts/plages à analyser (ex. 80, 443, 8080-8880).',
			'uiCustom.sectionGlobal' => 'Apparence et taille',
			'uiCustom.sectionHome' => 'Style des cartes d\'accueil',
			'uiCustom.density' => 'Densité de l\'interface',
			'uiCustom.densityCompact' => 'Compacte',
			'uiCustom.densityStandard' => 'Standard',
			'uiCustom.densityComfortable' => 'Confortable',
			'uiCustom.densityLarge' => 'Grande',
			'uiCustom.fontScale' => 'Échelle de police',
			'uiCustom.cardRadius' => 'Rayon des cartes',
			'uiCustom.radiusSmall' => 'Petit (6px)',
			'uiCustom.radiusMedium' => 'Moyen (14px)',
			'uiCustom.radiusDefault' => 'Défaut (18px)',
			'uiCustom.radiusLarge' => 'Grand (24px)',
			'uiCustom.cardStyle' => 'Style de carte',
			'uiCustom.cardStyleOutlined' => 'Contour',
			'uiCustom.cardStyleElevated' => 'Ombre',
			'uiCustom.cardStyleFlat' => 'Plat',
			'uiCustom.amoledDark' => 'Noir pur (AMOLED)',
			'uiCustom.amoledDarkTips' => 'Utiliser un fond noir pur en mode sombre',
			'uiCustom.sidebarDefaultCollapsed' => 'Réduire la barre latérale par défaut',
			'uiCustom.sidebarWidth' => 'Largeur de la barre latérale',
			'uiCustom.listRowDensity' => 'Densité des lignes',
			'uiCustom.homeTopDensity' => 'Taille de la carte supérieure',
			'uiCustom.homeConnectStyle' => 'Contrôle de connexion',
			'uiCustom.connectStyleButton' => 'Bouton',
			'uiCustom.connectStyleSwitch' => 'Interrupteur',
			'uiCustom.homeTopLayout' => 'Disposition supérieure',
			'uiCustom.topLayoutAuto' => 'Auto',
			'uiCustom.topLayoutSplit' => 'Double colonne',
			'uiCustom.topLayoutStacked' => 'Empilé',
			'uiCustom.homeCardSpacing' => 'Espacement des cartes',
			'uiCustom.homeSplitRatio' => 'Ratio des colonnes',
			'uiCustom.ratioLeftNarrow' => '42:58',
			'uiCustom.ratioBalanced' => '50:50',
			'uiCustom.ratioLeftWide' => '58:42',
			_ => null,
		};
	}
}
