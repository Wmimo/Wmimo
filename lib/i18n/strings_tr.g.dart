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
class TranslationsTr with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsTr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.tr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <tr>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	late final TranslationsTr _root = this; // ignore: unused_field

	@override 
	TranslationsTr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsTr(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$WelcomeLanguageScreen$tr WelcomeLanguageScreen = _Translations$WelcomeLanguageScreen$tr._(_root);
	@override late final _Translations$BackupAndSyncWebdavScreen$tr BackupAndSyncWebdavScreen = _Translations$BackupAndSyncWebdavScreen$tr._(_root);
	@override late final _Translations$LaunchFailedScreen$tr LaunchFailedScreen = _Translations$LaunchFailedScreen$tr._(_root);
	@override late final _Translations$PerAppAndroidScreen$tr PerAppAndroidScreen = _Translations$PerAppAndroidScreen$tr._(_root);
	@override late final _Translations$UserAgreementScreen$tr UserAgreementScreen = _Translations$UserAgreementScreen$tr._(_root);
	@override late final _Translations$VersionUpdateScreen$tr VersionUpdateScreen = _Translations$VersionUpdateScreen$tr._(_root);
	@override late final _Translations$NetCheckScreen$tr NetCheckScreen = _Translations$NetCheckScreen$tr._(_root);
	@override late final _Translations$SpeedTestScreen$tr SpeedTestScreen = _Translations$SpeedTestScreen$tr._(_root);
	@override late final _Translations$loginScreen$tr loginScreen = _Translations$loginScreen$tr._(_root);
	@override late final _Translations$main$tr main = _Translations$main$tr._(_root);
	@override late final _Translations$meta$tr meta = _Translations$meta$tr._(_root);
	@override late final _Translations$permission$tr permission = _Translations$permission$tr._(_root);
	@override late final _Translations$tls$tr tls = _Translations$tls$tr._(_root);
	@override late final _Translations$tun$tr tun = _Translations$tun$tr._(_root);
	@override late final _Translations$dns$tr dns = _Translations$dns$tr._(_root);
	@override late final _Translations$sniffer$tr sniffer = _Translations$sniffer$tr._(_root);
	@override late final _Translations$profilePatchMode$tr profilePatchMode = _Translations$profilePatchMode$tr._(_root);
	@override String get protocolSniff => 'Protokol Algılama';
	@override String get protocolSniffOverrideDestination => 'Algılanan alan adı bağlantı hedef adresini geçersiz kılar';
	@override String get edgeRuntimeNotInstalled => 'Geçerli cihazda Edge WebView2 çalışma zamanı yüklü değil, bu nedenle sayfa görüntülenemiyor. Lütfen Edge WebView2 çalışma zamanını (x64) indirip yükleyin, uygulamayı yeniden başlatın ve tekrar deneyin.';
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
	@override late final _Translations$hotkeys$tr hotkeys = _Translations$hotkeys$tr._(_root);
	@override late final _Translations$chain_proxy$tr chain_proxy = _Translations$chain_proxy$tr._(_root);
	@override late final _Translations$widget$tr widget = _Translations$widget$tr._(_root);
	@override late final _Translations$script$tr script = _Translations$script$tr._(_root);
	@override late final _Translations$settingTips$tr settingTips = _Translations$settingTips$tr._(_root);
	@override late final _Translations$uiCustom$tr uiCustom = _Translations$uiCustom$tr._(_root);
}

// Path: WelcomeLanguageScreen
class _Translations$WelcomeLanguageScreen$tr implements Translations$WelcomeLanguageScreen$en {
	_Translations$WelcomeLanguageScreen$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get welcomeTitle => 'Wmimo\'ya Hoş Geldiniz';
	@override String get selectLanguage => 'Dil Seçin';
	@override String get subtitle => 'Lütfen tercih ettiğiniz dili seçin. Ayarlardan istediğiniz zaman değiştirebilirsiniz.';
	@override String get start => 'Başlayın';
}

// Path: BackupAndSyncWebdavScreen
class _Translations$BackupAndSyncWebdavScreen$tr implements Translations$BackupAndSyncWebdavScreen$en {
	_Translations$BackupAndSyncWebdavScreen$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get webdavServerUrl => 'Sunucu URL\'si';
	@override String get webdavRequired => 'Boş bırakılamaz';
	@override String get webdavLoginFailed => 'Giriş başarısız:';
	@override String get webdavListFailed => 'Dosya listesi alınamadı:';
	@override String get noBackupsYet => 'Henüz bulut yedeği yok. Oluşturmak için yukarıdaki yükle simgesine dokunun.';
	@override String deleteConfirm({required Object name}) => '[${name}] bulut yedeği kalıcı olarak silinsin mi?';
	@override String get backupSuccess => 'Yedek başarıyla yüklendi';
}

// Path: LaunchFailedScreen
class _Translations$LaunchFailedScreen$tr implements Translations$LaunchFailedScreen$en {
	_Translations$LaunchFailedScreen$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get invalidProcess => 'Uygulama başlatılamadı [Geçersiz işlem adı], lütfen uygulamayı ayrı bir dizine yeniden yükleyin';
	@override String get invalidProfile => 'Uygulama başlatılamadı [Profile erişilemedi], lütfen uygulamayı yeniden yükleyin';
	@override String get invalidVersion => 'Uygulama başlatılamadı [Geçersiz sürüm], lütfen uygulamayı yeniden yükleyin';
	@override String get systemVersionLow => 'Uygulama başlatılamadı [Sistem sürümü çok düşük]';
	@override String get invalidInstallPath => 'Kurulum yolu geçersiz, lütfen geçerli bir yola yeniden yükleyin';
}

// Path: PerAppAndroidScreen
class _Translations$PerAppAndroidScreen$tr implements Translations$PerAppAndroidScreen$en {
	_Translations$PerAppAndroidScreen$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Uygulama Bazlı Proxy';
	@override String get whiteListMode => 'Beyaz Liste Modu';
	@override String get whiteListModeTip => 'Etkinleştirildiğinde: yalnızca işaretlenen uygulamalar proxy kullanır; devre dışı bırakıldığında: işaretlenmeyen uygulamalar proxy kullanır';
	@override String get manualAddPackage => 'Paket Adını Manuel Ekle';
	@override String get manualAddPackageHint => 'Proxy uygulanacak paket adlarını girin (birden fazla desteklenir; boşluk, virgül veya yeni satırla ayırın, örn.: org.telegram.messenger, com.google.android.youtube):';
	@override String get quickAddPresets => 'Yaygın Proxy Uygulamalarını Hızlı Ekle';
	@override String get saveSelected => 'Seçilenleri Kaydet';
	@override String get permissionRestrictedTip => 'Sistem uygulama listesini okumayı kısıtladı. \'Yüklü uygulamaları al\' iznini etkinleştirmek için aşağıdan 【Sistem İzin Ayarlarını Aç】 düğmesine dokunun veya izin gerektirmeden doğrudan hazır uygulamaları kullanın.';
	@override String get openSystemPermission => 'Sistem İzin Ayarlarını Aç';
	@override String get presetApps => 'Yaygın Uygulamaları Hızlı Ekle (Hazır Liste)';
	@override String get requestPermissionPopup => 'İzin İste (Sistem İletişim Kutusu)';
	@override String get rulesAppliedLive => 'Uygulama bazlı proxy kuralları sorunsuzca uygulandı';
	@override String get rulesChangedBanner => 'Yönlendirme kuralları değişti. Hemen geçerli olması için uygulayın';
	@override String get applyNow => 'Şimdi Uygula';
	@override String get partialPermissionBanner => 'Uygulama listesi izni kısıtlı; yalnızca kısmen görülebilen uygulamalar gösteriliyor';
	@override String get grantPermission => 'Yetki Ver';
	@override String get searchHint => 'Uygulama adı / Paket kimliği';
	@override String get emptyWhitelistWarning => 'Boş beyaz liste hiçbir uygulamayı proxy üzerinden geçirmez. Lütfen en az 1 uygulama seçin';
	@override String cleanupInvalidItems({required Object p}) => '${p} geçersiz öğeyi temizle';
	@override String get uninstalledBadge => 'Kaldırıldı';
	@override String get systemGuideTitle => 'Sistem İzin Kılavuzu';
	@override String get systemGuideBody => '• Xiaomi / HyperOS / MIUI: \'Yüklü uygulamaları al\' iznini etkinleştirmek için aşağıdaki [Sistem İzin Ayarlarını Aç] düğmesine dokunun.\n• Huawei / Honor: Ayarlar -> Uygulamalar -> Wmimo -> İzinler -> \'Yüklü uygulama listesini oku\' seçeneğini etkinleştirin.\n• OPPO / vivo: Uygulama İzinleri bölümünde \'Uygulama listesini oku\' seçeneğini etkinleştirin.\n• İzni verdikten sonra otomatik olarak yeniden yüklemek için Wmimo\'ya geri dönün.';
	@override String configuredAppsCount({required Object p}) => '${p} uygulama yapılandırıldı';
}

// Path: UserAgreementScreen
class _Translations$UserAgreementScreen$tr implements Translations$UserAgreementScreen$en {
	_Translations$UserAgreementScreen$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get privacyFirst => 'Hizmet Şartları ve Gizlilik Politikası';
	@override String get subtitle => 'Devam etmek için lütfen aşağıdaki şartları inceleyip kabul edin';
	@override String get agreeAndContinue => 'Kabul Et ve Devam Et';
	@override String get disagreeAndExit => 'Reddet ve Çık';
	@override String get zeroData => 'Sıfır Veri Toplama';
	@override String get localExecution => 'Yalnızca Yerel Çalışma';
	@override String get zeroTelemetry => 'Ticari Telemetri Yok';
	@override String get loading => 'Sözleşme yükleniyor...';
	@override String get privacySubtitle => 'Sıfır veri toplama ve yerel çalışma gizlilik politikası';
	@override String get copied => 'Panoya kopyalandı';
}

// Path: VersionUpdateScreen
class _Translations$VersionUpdateScreen$tr implements Translations$VersionUpdateScreen$en {
	_Translations$VersionUpdateScreen$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String versionReady({required Object p}) => 'Yeni sürüm [${p}] hazır';
	@override String get update => 'Güncellemek İçin Yeniden Başlat';
	@override String get cancel => 'Şimdi Değil';
	@override String get dpkgNotFoundError => 'Bu sistemde dpkg algılanamadı, bu nedenle .deb paketleri yüklenemiyor.\nUyumsuz önbellek dosyaları temizlendi. Uyumlu bir paket (ör. pacman / AppImage) almak için güncellemeleri tekrar kontrol edin.';
}

// Path: NetCheckScreen
class _Translations$NetCheckScreen$tr implements Translations$NetCheckScreen$en {
	_Translations$NetCheckScreen$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ağ Tanılama';
	@override String get fullDiagnosticsTab => 'Tam Tanılama';
	@override String get advancedCheckTab => 'Gelişmiş Alan Adı Sorgusu';
	@override String get startDiagnostics => 'Tanılamayı Başlat';
	@override String get reDiagnostics => 'Tekrar Test Et';
	@override String get diagnosing => 'Ağ hattı tanılanıyor...';
	@override String get healthScore => 'Sağlık Puanı';
	@override String get scorePerfect => 'Mükemmel';
	@override String get scoreGood => 'İyi';
	@override String get scoreWarning => 'Uyarı';
	@override String get scoreCritical => 'Engellendi';
	@override String get oneClickRepair => 'Tek Tıkla Otomatik Onarım';
	@override String get repairSuccess => 'Otomatik onarım başarılı, ağ geri yüklendi';
	@override String get repairFailed => 'Onarım uygulandı, manuel doğrulama gerekebilir';
	@override String get repairing => 'Otomatik onarım yürütülüyor...';
	@override String issueFound({required Object count}) => '${count} sorun bulundu';
	@override String get noIssue => 'Tüm kontroller başarılı';
	@override String get details => 'Teknik Ayrıntılar';
	@override String get copyDetails => 'Ayrıntıları Kopyala';
	@override String get detailsCopied => 'Tanılama günlüğü panoya kopyalandı';
	@override String get stepPhysical => 'Fiziksel Ağ ve Ağ Geçidi';
	@override String get stepDns => 'DNS ve Fake-IP Motoru';
	@override String get stepCore => 'Çekirdek İşlemi ve Bağlantı Noktaları';
	@override String get stepProxy => 'Sistem Proxy Yapılandırması';
	@override String get stepHandshake => 'İnternet Uçtan Uca El Sıkışma';
	@override String get suggestedAction => 'Öneri';
	@override String get autoRepairAction => 'Şimdi Onar';
	@override String get enterDomain => 'Lütfen bir alan adı girin';
	@override String get checking => 'Kontrol ediliyor...';
	@override String aQueryFailed({required Object p}) => 'A sorgusu başarısız: ${p}';
	@override String aaaaQueryFailed({required Object p}) => 'AAAA sorgusu başarısız: ${p}';
	@override String get success => 'Başarılı';
	@override String get failed => 'Başarısız';
	@override String get suspectedPollution => 'Şüpheli DNS zehirlenmesi';
	@override String get domainLabel => 'Alan Adı';
	@override String get checkButton => 'Kontrol Et';
	@override String get dnsSection => '1. DNS Sorgusu';
	@override String get directHttpSection => '2. HTTP (TUN üzerinden, önce TUN\'u etkinleştirin)';
	@override String proxyHttpSection({required Object p}) => '3. HTTP (Proxy üzerinden, port: ${p})';
	@override String get tunNotEnabled => 'TUN etkin değil';
	@override String get routeTableSection => '4. Yönlendirme Tablosu';
	@override String get stepPhysicalDesc => 'Fiziksel ağ bağdaştırıcısını, yerel IP\'yi ve ağ geçidi bağlantısını kontrol eder';
	@override String get stepDnsDesc => 'Yerel DNS çözümleme gecikmesini ve çekirdek DNS motoru durumunu doğrular';
	@override String get stepCoreDesc => 'Mihomo işlem durumunu ve Mixed-Port / API dinleme bağlantı noktalarını kontrol eder';
	@override String get stepProxyDesc => 'Sistem proxy ayarlarını doğrular ve artık proxy kalıntısı olup olmadığını kontrol eder';
	@override String get stepHandshakeDesc => 'Etkin düğüm üzerinden genel CDN\'e uçtan uca gecikme ve erişilebilirliği test eder';
	@override String get shortStepPhysical => 'NIC';
	@override String get shortStepDns => 'DNS';
	@override String get shortStepCore => 'Çekirdek';
	@override String get shortStepProxy => 'Proxy';
	@override String get shortStepHandshake => 'WAN';
	@override String valNicNormal({required Object p}) => 'Ağ bağlı (${p})';
	@override String get valNicNone => 'Kullanılabilir ağ arabirimi bulunamadı';
	@override String get valNicGatewayTimeout => 'Yerel IP alındı, ancak harici ağ geçidi zaman aşımına uğradı';
	@override String get valNicError => 'Ağ arabirimi kontrol hatası';
	@override String valDnsNormal({required Object p}) => 'DNS yanıtı normal (${p})';
	@override String get valDnsEmpty => 'DNS sorgusu boş liste döndürdü';
	@override String get valDnsTimeout => 'DNS sorgusu zaman aşımına uğradı veya başarısız oldu';
	@override String valCoreNormal({required Object port, required Object mode}) => 'Çekirdek sağlıklı (Mixed Port: ${port}, Mod: ${mode})';
	@override String get valCoreNotRunning => 'Çekirdek servisi çalışmıyor';
	@override String valCorePortConflict({required Object p}) => '${p} bağlantı noktası başka bir program tarafından kullanılıyor';
	@override String get valCoreApiFailed => 'Çekirdek yanıt vermiyor (API iletişimi başarısız)';
	@override String get valCoreError => 'Çekirdek kontrol hatası';
	@override String valProxyActive({required Object port}) => 'Sistem proxy etkin (127.0.0.1:${port})';
	@override String get valProxyDisabled => 'Sistem proxy devre dışı (Doğrudan / TUN / Manuel mod)';
	@override String get valProxyZombie => 'Artık sistem proxy algılandı (interneti engelliyor)';
	@override String get valProxyFailed => 'Sistem proxy etkinleştirilemedi';
	@override String get valProxyWarning => 'Sistem proxy durum uyarısı';
	@override String valHandshakeNormal({required Object node, required Object delay}) => 'İnternet el sıkışması normal (${node} • ${delay} ms)';
	@override String valHandshakeFailed({required Object node, required Object err}) => 'Geçerli düğüm [${node}] el sıkışması başarısız (${err})';
	@override String get valHandshakeSkipped => 'Çekirdek başlatılmadığı için internet el sıkışma testi atlandı';
	@override String get valHandshakeError => 'İnternet el sıkışma hatası';
	@override String get issueNicDisconnected => 'Ağ kartı hiçbir ağa bağlı değil (kablo çıkarılmış, Wi-Fi kapalı veya uçak modu açık)';
	@override String get suggestNicCheck => 'Lütfen Ethernet kablonuzu, Wi-Fi bağlantınızı veya ağ bağdaştırıcısı durumunuzu kontrol edin';
	@override String get suggestNicReset => 'Sistem ayarlarında ağ bağdaştırıcısını devre dışı bırakıp yeniden etkinleştirmeyi deneyin';
	@override String get issueNicGatewayUnreachable => 'LAN\'a bağlı, ancak harici ağ geçidine erişilemiyor (giriş sayfası gerekli veya yönlendirici çevrimdışı)';
	@override String get suggestNicGateway => 'Yönlendirici durumunu kontrol edin veya web kimlik doğrulamasını tamamlamak için tarayıcıyı açın';
	@override String get issueDnsPollution => 'Yerel DNS hizmeti yanıt vermiyor; olası DNS zehirlenmesi veya ağ geçidi müdahalesi';
	@override String get suggestDnsReset => 'Sistem DNS\'ini sıfırlayın veya Wmimo\'da Akıllı Şifreli DNS\'i (DoH/DoT) etkinleştirin';
	@override String get actionFlushDns => 'Sistem DNS Önbelleğini Temizle';
	@override String get suggestDnsSlow => 'DNS gecikmesi yüksek; Akıllı Şifreli DNS\'i etkinleştirmeyi düşünün';
	@override String get issueDnsFailed => 'Yerel DNS çözümlemesi başarısız; alan adları IP adreslerine çözümlenemedi';
	@override String get suggestDnsFlush => 'DNS önbelleğini temizlemek için tıklayın veya Wmimo ayarlarında şifreli DNS\'i etkinleştirin';
	@override String get issueCorePortConflict => 'Port çakışması algılandı! Başka bir proxy uygulaması veya servisi portu kullanıyor';
	@override String get suggestCoreChangePort => 'Diğer proxy istemcilerini tamamen kapatın veya Wmimo ayarlarında bağlantı noktasını değiştirin';
	@override String get actionRestartCore => 'Çekirdeği Yeniden Başlat';
	@override String get issueCoreStopped => 'Wmimo çekirdek işlemi şu anda durdurulmuş';
	@override String get suggestCoreStart => 'Ana ekrandaki bağlan anahtarına tıklayın veya aşağıdaki Çekirdeği Başlat\'a tıklayın';
	@override String get actionStartCore => 'Çekirdek İşlemini Başlat';
	@override String get issueCoreFrozen => 'Çekirdek işlemi yanıt vermiyor veya API kimlik doğrulaması uyuşmuyor';
	@override String get suggestCoreRestart => 'Hizmeti kurtarmak için çekirdeği yeniden başlatın';
	@override String get suggestCoreReinstall => 'Çekirdeği yeniden başlatmayı veya servis sürücülerini yeniden yüklemeyi deneyin';
	@override String get issueProxyZombie => 'Artık sistem proxy trafiği etkin olmayan bir porta yönlendiriyor ve internet kesintisine neden oluyor';
	@override String get suggestProxyReset => 'İnternet erişimini hemen geri yüklemek için aşağıdaki Sistem Proxy\'sini Temizle ve Sıfırla düğmesine tıklayın';
	@override String get actionResetProxy => 'Sistem Proxy\'sini Temizle ve Sıfırla';
	@override String get issueProxyBlocked => 'Sistem proxy uygulanamadı, antivirüs veya izin kısıtlamaları nedeniyle engellenmiş olabilir';
	@override String get suggestProxyReapply => 'Sistem proxy\'sini yeniden kaydetmek ve zorla uygulamak için aşağıya tıklayın';
	@override String get actionReapplyProxy => 'Sistem Proxy\'sini Yeniden Uygula';
	@override String get issueProxyRead => 'Sistem proxy ayarları okunurken kritik olmayan istisna oluştu';
	@override String get issueHandshakeBlocked => 'Geçerli proxy düğümü internete bağlanamıyor; el sıkışma başarısız veya engellendi';
	@override String get suggestHandshakeSwitch => 'Düğüm kapalı veya erişilemez olabilir; lütfen başka bir düğüme geçin';
	@override String suggestHandshakeSlow({required Object delay}) => 'Yüksek düğüm gecikmesi (${delay} ms); daha yakın bir düğümü test edip seçmeyi düşünün';
	@override String get suggestHandshakeCheck => 'Düğüm yapılandırmasını kontrol edin veya gecikme testi hedefini değiştirin';
	@override String get conclusionPerfect => 'Ağ hattı mükemmel! Tüm ağ düğümleri ve proxy yapılandırmaları tam olarak çalışıyor.';
	@override String get conclusionGood => 'Ağ hattı genel olarak normal, küçük kritik olmayan gecikme veya uyarılar algılandı.';
	@override String get conclusionWarning => 'Ağ veya proxy hattında sorunlar algılandı; lütfen aşağıdaki Tek Tıkla Onarım\'ı kullanın.';
	@override String get conclusionCritical => 'Ciddi ağ engeli! Yerel ağ bağlantısı kesilmiş veya proxy çekirdeği engellenmiş.';
	@override String valProxyTunActive({required Object mode}) => 'TUN sanal bağdaştırıcısı etkin (${mode})';
	@override String fakeIpActive({required Object ip}) => 'Fake-IP etkin (${ip})';
}

// Path: SpeedTestScreen
class _Translations$SpeedTestScreen$tr implements Translations$SpeedTestScreen$en {
	_Translations$SpeedTestScreen$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Hız Testi';
	@override String get startTest => 'Testi Başlat';
	@override String get stopTest => 'Testi Durdur';
	@override String get reTest => 'Tekrar Test Et';
	@override String get ready => 'Hazır';
	@override String get testingPing => 'Ping ve Jitter Test Ediliyor...';
	@override String get testingDownload => 'İndirme Hızı Test Ediliyor...';
	@override String get testingUpload => 'Yükleme Hızı Test Ediliyor...';
	@override String get completed => 'Test Tamamlandı';
	@override String get stopped => 'Durduruldu';
	@override String get ping => 'Ping';
	@override String get jitter => 'Jitter';
	@override String get download => 'İndirme';
	@override String get upload => 'Yükleme';
	@override String get currentProxy => 'Geçerli Proxy';
	@override String get directConnection => 'Doğrudan Mod';
	@override String get server => 'Hız Testi Sunucusu';
	@override String get serverLocation => 'Sunucu Konumu';
	@override String get realtimeSpeed => 'Anlık Hız Grafiği';
	@override String get peakSpeed => 'Tepe Hızı';
	@override String get avgSpeed => 'Ortalama Hız';
	@override String get testHistory => 'Geçmiş';
	@override String get clearHistory => 'Geçmişi Temizle';
	@override String get proxyNotRunningTip => 'Proxy çekirdeği çalışmıyor. Önce bağlanın veya Doğrudan moda geçin.';
	@override String get switchToDirect => 'Doğrudan Kullan';
	@override String get testFailedNoData => 'Hız testi başarısız: sunucuya erişilemedi. Ağı kontrol edin veya sunucu değiştirin.';
	@override String get activeNode => 'Etkin Çıkış Düğümü';
	@override String get serverRegionCloudflare => 'Küresel Anycast CDN';
	@override String get serverRegionFast => 'Medya Akışı Omurgası';
	@override String get serverRegionApple => 'Apple / Akamai Edge CDN';
	@override String get serverRegionCachefly => 'Global Omurga CDN';
	@override String get gradeS => 'S Sınıfı';
	@override String get gradeSDesc => 'Profesyonel E-Spor / Ultra Akıcı';
	@override String get gradeA => 'A Sınıfı';
	@override String get gradeADesc => 'Kararlı ve Akıcı / Kusursuz';
	@override String get gradeB => 'B Sınıfı';
	@override String get gradeBDesc => 'Hafif Gecikme / Günlük Oyun';
	@override String get gradeC => 'C Sınıfı';
	@override String get gradeCDesc => 'Yüksek Gecikme / Daha İyi Düğüm Gerekli';
	@override String get stream8k => '8K Ultra HD';
	@override String get stream8kDesc => 'Anında Yükleme / Kayıpsız Kalite';
	@override String get stream4k => '4K UHD';
	@override String get stream4kDesc => 'Akıcı Oynatma / Dolby Vision';
	@override String get stream1080pDesc => 'Full HD / Kesintisiz Oynatma';
	@override String get streamSd => 'SD';
	@override String get streamSdDesc => 'Hafif Ara Belleğe Alma / Temel Web';
	@override String get meetingExcellent => 'Mükemmel';
	@override String get meetingExcellentDesc => 'HD Görüntülü Arama / Sıfır Gecikme';
	@override String get meetingGood => 'İyi';
	@override String get meetingGoodDesc => 'Net ve Kararlı Ses/Görüntü';
	@override String get meetingFair => 'Orta';
	@override String get meetingFairDesc => 'Yavaş Yükleme / Ses Önerilir';
	@override String get reportTitle => 'Wmimo Hız Testi Raporu';
	@override String get reportTestNode => 'Test Düğümü';
	@override String get reportModeProxy => 'Proxy';
	@override String get reportModeDirect => 'Doğrudan';
	@override String get reportGaming => 'Oyun';
	@override String get reportStreaming => 'Akış';
	@override String get reportMeeting => 'Video Konferans';
	@override String get reportTestTime => 'Test Zamanı';
}

// Path: loginScreen
class _Translations$loginScreen$tr implements Translations$loginScreen$en {
	_Translations$loginScreen$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get login => 'Giriş Yap';
	@override String get register => 'Hesap Oluştur';
	@override String get forgotPassword => 'Şifremi Unuttum';
	@override String get provider => 'Sağlayıcı';
	@override String get providerName => '${_root.loginScreen.provider} Kodu/Takma Adı/URL';
	@override String get providerNameRequired => 'Lütfen ${_root.loginScreen.provider} kodu/takma adı/URL girin';
	@override String get account => 'Hesap';
	@override String get accountRequired => 'Lütfen hesap girin';
	@override String get email => 'E-posta';
	@override String get emailRequired => 'Lütfen e-posta adresini girin';
	@override String get password => 'Şifre';
	@override String get passwordRequired => 'Lütfen şifreyi girin';
	@override String get validEmailRequired => 'Lütfen geçerli bir e-posta adresi girin';
	@override String passwordMinLength({required Object minLength}) => 'Şifre en az ${minLength} karakter olmalıdır';
	@override String get unsupportedProvider => 'Desteklenmeyen ${_root.loginScreen.provider}';
	@override String get unsupportedProviderType => 'Desteklenmeyen ${_root.loginScreen.provider} türü';
	@override String get unActivedProvider => 'Giriş özelliği etkinleştirilmedi';
	@override String providerLoginSupportRequired({required Object p}) => 'Lütfen sağlayıcı kodunu/takma adını ${_root.loginScreen.provider} kaynağınızdan isteyin.\n${_root.loginScreen.provider} entegrasyonu için lütfen şuraya bakın: ${p}';
	@override String get providerDisclaimer => 'Sorumluluk Reddi: ${_root.loginScreen.provider} üçüncü taraf bir hizmettir ve bu uygulamayla bağlantılı değildir';
	@override String get createSessionFailed => 'Oturum oluşturulamadı, sağlayıcıyı veya hesabı kontrol edin';
}

// Path: main
class _Translations$main$tr implements Translations$main$en {
	_Translations$main$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$main$tray$tr tray = _Translations$main$tray$tr._(_root);
}

// Path: meta
class _Translations$meta$tr implements Translations$meta$en {
	_Translations$meta$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get enable => 'Etkinleştir';
	@override String get disable => 'Devre Dışı Bırak';
	@override String get open => 'Aç';
	@override String get close => 'Kapat';
	@override String get quit => 'Çık';
	@override String get add => 'Ekle';
	@override String get addSuccess => 'Başarıyla eklendi';
	@override String addFailed({required Object p}) => 'Ekleme başarısız: ${p}';
	@override String get remove => 'Kaldır';
	@override String get removeConfirm => 'Silmek istediğinizden emin misiniz?';
	@override String get edit => 'Düzenle';
	@override String get view => 'Görüntüle';
	@override String get remark => 'Açıklama';
	@override String get byDefault => 'Varsayılan';
	@override String get editRemark => 'Açıklamayı Düzenle';
	@override String get more => 'Daha Fazla';
	@override String get tips => 'Bilgi';
	@override String get selectAll => 'Tümünü Seç';
	@override String get copy => 'Kopyala';
	@override String get paste => 'Yapıştır';
	@override String get cut => 'Kes';
	@override String get save => 'Kaydet';
	@override String get ok => 'Tamam';
	@override String get cancel => 'İptal';
	@override String get faq => 'SSS';
	@override String get doc => 'Belge';
	@override String get htmlTools => 'HTML Araç Seti';
	@override String get download => 'İndir';
	@override String get loading => 'Yükleniyor...';
	@override String get days => 'Gün';
	@override String get hours => 'Saat';
	@override String get minutes => 'Dakika';
	@override String get seconds => 'Saniye';
	@override String get milliseconds => 'Milisaniye';
	@override String get protocol => 'Protokol';
	@override String get search => 'Ara';
	@override String get custom => 'Özel';
	@override String get connect => 'Bağlan';
	@override String get disconnect => 'Bağlantıyı Kes';
	@override String get connected => 'Bağlı';
	@override String get disconnected => 'Bağlı Değil';
	@override String get connecting => 'Bağlanıyor';
	@override String get connectTimeout => 'Bağlantı Zaman Aşımı';
	@override String get timeout => 'Zaman Aşımı';
	@override String get timeoutDuration => 'Zaman Aşımı Süresi';
	@override String get latency => 'Gecikme';
	@override String get latencyTest => 'Gecikme Testi';
	@override String get networkCheck => 'Ağ Kontrolü';
	@override String get speedTest => 'Hız Testi';
	@override String get language => 'Dil';
	@override String get next => 'İleri';
	@override String get done => 'Bitti';
	@override String get apply => 'Uygula';
	@override String get refresh => 'Yenile';
	@override String get retry => 'Tekrar denensin mi?';
	@override String get update => 'Güncelle';
	@override String get updateInterval => 'Güncelleme aralığı';
	@override String updateFailed({required Object p}) => 'Güncelleme başarısız: ${p}';
	@override String get updateInterval5mTips => 'En az: 5 dk';
	@override String get updateIntervalPreferByProfile => 'Sağlayıcı ayarlarını tercih et';
	@override String get none => 'Yok';
	@override String get reset => 'Sıfırla';
	@override String get resetConfirm => 'Tüm uygulama ayarlarını sıfırlamak istediğinizden emin misiniz?';
	@override String get resetSuccess => 'Uygulama ayarları varsayılanlara sıfırlandı';
	@override String get resetCoreConfirm => 'Çekirdek ayarlarını ve geçersiz kılma yapılandırmalarını sıfırlamak istediğinizden emin misiniz?';
	@override String get resetCoreSuccess => 'Çekirdek ayarları varsayılanlara sıfırlandı';
	@override String get authentication => 'Kimlik Doğrulama';
	@override String get submit => 'Gönder';
	@override String get user => 'Kullanıcı';
	@override String get account => 'Hesap';
	@override String get password => 'Şifre';
	@override String get decryptPassword => 'Şifre Çözme Parolası';
	@override String get required => 'Gerekli';
	@override String get go => 'Devam Et';
	@override String get sudoPassword => 'sudo şifresi (TUN modu için gerekli)';
	@override String get other => 'Diğer';
	@override String get dns => 'DNS';
	@override String get url => 'URL';
	@override String get urlInvalid => 'Geçersiz URL';
	@override String get urlCannotEmpty => 'Bağlantı boş olamaz';
	@override String get urlTooLong => 'URL çok uzun (>8182)';
	@override String get copyUrl => 'Bağlantıyı Kopyala';
	@override String get openUrl => 'Bağlantıyı Aç';
	@override String get shareUrl => 'Bağlantıyı Paylaş';
	@override String get coreSettingTips => 'Not: Yapılandırmayı değiştirdikten sonra geçerli olması için yeniden bağlanmanız gerekir';
	@override String get overwrite => 'Geçersiz Kıl';
	@override String get overwriteCustom => 'Özel Geçersiz Kılma';
	@override String get overwriteAppend => 'Geçersiz Kılma Ekle';
	@override String get overwriteTips => 'Orijinal Profil <- Özel Geçersiz Kılma <- Uygulama Geçersiz Kılması';
	@override String get noOverwrite => 'Geçersiz kılma';
	@override String get overwriteSettings => 'Geçersiz Kılma Ayarları';
	@override String get diversionTemplates => 'Yönlendirme Şablonları';
	@override String get ruleProviders => 'Kural Setleri (RuleSet)';
	@override String get ruleTemplates => 'Kural Şablonları';
	@override String get proxyGroupsTemplates => 'Grup Şablonları';
	@override String get proxyGroups => 'Proxy Grupları';
	@override String get proxyNodeList => 'Proxy Düğüm Listesi';
	@override String proxyNodeFailure({required Object p}) => 'Aşağıdaki proxy düğümlerinin süresi doldu ve otomatik olarak kaldırıldı: ${p}';
	@override String get externalController => 'Harici Denetleyici';
	@override String get secret => 'Gizli Anahtar';
	@override String get tcpConcurrent => 'TCP Eşzamanlı El Sıkışma';
	@override String get globalClientFingerprint => 'TLS Genel Parmak İzi';
	@override String get allowLanAccess => 'LAN cihaz erişimi';
	@override String get mixedPort => 'Karma Proxy Portu';
	@override String get logLevel => 'Günlük Düzeyi';
	@override String get findProcessMode => 'İşlem Bulma Modu';
	@override String get tcpkeepAliveInterval => 'TCP Canlı Tutma Aralığı';
	@override String get delayTestUrl => 'Gecikme Testi URL\'si';
	@override String get delayTestTimeout => 'Gecikme Testi Zaman Aşımı (ms)';
	@override String get tun => 'TUN';
	@override String get ntp => 'NTP';
	@override String get tls => 'TLS';
	@override String get geo => 'GEO';
	@override String get geoDownloadByProxy => 'Geo Kural Setini proxy üzerinden indir';
	@override String get geoRulesetTips => 'Geosite/Geoip ilgili RuleSet\'e dönüştürülecektir';
	@override String get asnNotSupportInIosTips => 'iOS sistem bellek sınırlamaları nedeniyle, IP-ASN ve SRC-IP-ASN kuralları iOS\'ta yoksayılacaktır.';
	@override String get sniffer => 'Sniffer';
	@override String get userAgent => 'UserAgent';
	@override String get launchAtStartup => 'Başlangıçta Çalıştır';
	@override String get launchAtStartupRunAsAdmin => 'Lütfen Wmimo\'yu yönetici olarak yeniden başlatın';
	@override String get launchAtStartupMacTips => 'Bir kullanıcı LaunchAgent\'ı (~/Library/LaunchAgents) kaydeder. macOS 13+ sürümünde otomatik olarak başlamazsa, Sistem Ayarları → Genel → Oturum Açma Öğeleri bölümünden Wmimo\'ya izin verin.';
	@override String get launchAtStartupLinuxTips => 'Bir XDG otomatik başlatma girişi (~/.config/autostart) yazar. AppImage kullanıyorsanız, AppImage dosyasını kalıcı bir konumda tutun.';
	@override String get launchAtStartupOpenSystemSettings => 'Otomatik Başlatma Girişini Yönet';
	@override String get launchAtStartupMacTranslocationError => 'Wmimo geçici bir macOS App Translocation yolundan çalışıyor. Başlangıçta Çalıştır\'ı etkinleştirmeden önce lütfen Wmimo.app dosyasını Uygulamalar klasörüne taşıyın.';
	@override String get tunModeRunAsAdmin => 'TUN modu sistem yönetici izinleri gerektirir, lütfen uygulamayı yönetici olarak yeniden başlatın';
	@override String get tunSwitchToSystemProxy => 'Bağlanmaya devam etmek için geçici olarak [Sistem Proxy Modu]\'na geçmek ister misiniz?';
	@override String get tunCreateAdapterFailedAdmin => 'TUN sanal bağdaştırıcısı oluşturulamadı: Erişim engellendi.\nTUN modu yönetici ayrıcalıkları gerektirir. Lütfen sağ tıklayıp [Yönetici olarak çalıştır]\'ı seçin veya ana ekrandan/çekirdek ayarlarından TUN modunu kapatıp sistem proxy kullanarak bağlanın.';
	@override String get portableMode => 'Taşınabilir Mod';
	@override String get portableModeDisableTips => 'Taşınabilir moddan çıkmak için lütfen [Wmimo]\'dan çıkın ve [wmimo.exe] ile aynı dizindeki [portable] klasörünü manuel olarak silin';
	@override String get systemProxy => 'Sistem Proxy';
	@override String get autoConnectAfterLaunch => 'Başlatıldıktan Sonra Otomatik Bağlan';
	@override String get autoConnectAtBoot => 'Sistem Başlangıcında Otomatik Bağlan';
	@override String get autoConnectAtBootTips => 'Sistem desteği gereklidir; bazı sistemlerde [otomatik başlatma] da etkinleştirilmelidir.';
	@override String get hideAfterLaunch => 'Başlatıldıktan sonra pencereyi gizle';
	@override String get autoSetSystemProxy => 'Bağlandığında Sistem Proxy\'sini Otomatik Ayarla';
	@override String get bypassSystemProxy => 'Sistem proxy\'sini atlamasına izin verilen alan adları';
	@override String get excludeFromRecent => '[Son Görevler]\'den gizle';
	@override String get wakeLock => 'Uyanık Kalma Kilidi';
	@override String get hideVpn => 'VPN Simgesini Gizle';
	@override String get hideVpnTips => 'IPv6\'yı etkinleştirmek bu işlevin başarısız olmasına neden olur';
	@override String get hideDockIcon => 'Dock Simgesini Gizle';
	@override String get showTrayTraffic => 'Sistem tepsisinde trafik bilgisini göster';
	@override String get website => 'Web Sitesi';
	@override String get homePage => 'Ana Sayfa';
	@override String get rule => 'Kural';
	@override String get global => 'Global';
	@override String get direct => 'Doğrudan';
	@override String get block => 'Engelle';
	@override String get qrcode => 'QR Kodu';
	@override String get qrcodeTooLong => 'Metin görüntülenemeyecek kadar uzun';
	@override String get qrcodeShare => 'QR Kodu Paylaş';
	@override String get textToQrcode => 'Metinden QR Koda';
	@override String get qrcodeScan => 'QR Kod Tara';
	@override String get qrcodeScanResult => 'Tarama Sonucu';
	@override String get qrcodeScanFromImage => 'Görüntüden Tara';
	@override String get qrcodeScanFromClipboard => 'Panodan';
	@override String get qrcodeRecognized => 'QR Kod Tanındı';
	@override String get qrcodeDropHint => 'Ekran yakalamak veya bir görüntü seçmek için yukarıdaki düğmelere tıklayın';
	@override String get confirmImport => 'İçe Aktarmayı Onayla';
	@override String get reScan => 'Tekrar Tara';
	@override String get qrcodeScanResultFailed => 'Görüntü ayrıştırılamadı, lütfen ekran görüntüsünün geçerli bir QR kodu olduğundan emin olun';
	@override String get qrcodeScanResultEmpty => 'Tarama Sonucu boş';
	@override String get screenshot => 'Ekran Görüntüsü';
	@override String get backupAndSync => 'Yedekleme ve Eşitleme';
	@override String get importSuccess => 'İçe Aktarma Başarılı';
	@override String get rewriteConfirm => 'Bu dosya mevcut yerel yapılandırmanın üzerine yazacaktır. Devam etmek istiyor musunuz?';
	@override String get importAndExport => 'İçe ve Dışa Aktar';
	@override String get import => 'İçe Aktar';
	@override String get importFromUrl => 'URL\'den İçe Aktar';
	@override String get export => 'Dışa Aktar';
	@override String get send => 'Gönder';
	@override String get receive => 'Al';
	@override String get sendConfirm => 'Gönderme onaylansın mı?';
	@override String get continueConnectConfirm => 'Bağlanmaya devam edilsin mi?';
	@override String get termOfUse => 'Hizmet Şartları';
	@override String get privacyPolicy => 'Gizlilik Politikası';
	@override String get log => 'Günlük';
	@override String get coreLog => 'Çekirdek Günlükleri';
	@override String get core => 'Çekirdek';
	@override String get help => 'Yardım';
	@override String get tutorial => 'Öğretici';
	@override String get board => 'Pano';
	@override String get boardOnline => 'Çevrimiçi Panoyu Kullan';
	@override String get boardOnlineUrl => 'Çevrimiçi Pano URL\'si';
	@override String get boardLocalPort => 'Yerel Pano Portu';
	@override String get connections => 'Bağlantılar';
	@override String get closeAllConnections => 'Tüm Bağlantıları Kapat';
	@override String get searchConnections => 'Bağlantı ara (Alan Adı/IP/Kural/İşlem)';
	@override String get noFilterResults => 'Eşleşen bağlantı yok';
	@override String get searchRules => 'Kural ara (Tür/İçerik/Proxy)';
	@override String get searchProfiles => 'Profil ara (Ad/URL/Açıklama)';
	@override String get searchProxies => 'Proxy ara (Ad/Bölge/Regex)';
	@override String get noMatchingProfiles => 'Eşleşen profil bulunamadı';
	@override String get rules => 'Yönlendirme Kuralları';
	@override String get clear => 'Temizle';
	@override String get copySuccess => 'Panoya kopyalandı';
	@override String get alwayOnVPN => 'Her Zaman Açık Bağlantı';
	@override String get disableFontScaler => 'Yazı tipi ölçeklendirmeyi devre dışı bırak (Yeniden başlatınca geçerli olur)';
	@override String get autoOrientation => 'Ekranla birlikte döndür';
	@override String get restartTakesEffect => 'Yeniden başlatınca geçerli olur';
	@override String get reconnectTakesEffect => 'Yeniden bağlanınca geçerli olur';
	@override String get runtimeProfile => 'Çalışma Zamanı Profili';
	@override String get willCompleteAfterRebootInstall => 'Sistem uzantısı kurulumunu tamamlamak için lütfen cihazınızı yeniden başlatın';
	@override String get willCompleteAfterRebootUninstall => 'Sistem uzantısı kaldırma işlemini tamamlamak için lütfen cihazınızı yeniden başlatın';
	@override String get requestNeedsUserApproval => '1. Lütfen [Sistem Ayarları]-[Gizlilik ve Güvenlik] bölümünde Wmimo\'nun sistem uzantıları yüklemesine [İzin Ver]\n2. [Sistem Ayarları]-[Genel]-[Oturum Açma Öğeleri ve Uzantılar]-[Ağ Uzantısı] bölümünde [wmimoServiceSE]\'yi etkinleştirin\nTamamlandıktan sonra yeniden bağlanın';
	@override String get FullDiskAccessPermissionRequired => 'Lütfen [Sistem Ayarları]-[Gizlilik ve Güvenlik]-[Tam Disk Erişimi] bölümünde wmimoServiceSE iznini etkinleştirin ve yeniden bağlanın.';
	@override String get proxy => 'Proxy';
	@override String get theme => 'Tema';
	@override String get themeLight => 'Açık';
	@override String get themeDark => 'Koyu';
	@override String get themeSystem => 'Sistem';
	@override String get tvMode => 'TV Modu';
	@override String get autoUpdate => 'Otomatik Güncelleme';
	@override String get updateChannel => 'Otomatik Güncelleme Kanalı';
	@override String get onlineCustomerService => 'Çevrimiçi Müşteri Hizmetleri';
	@override String get subscriptionChannel => 'Abonelik Kanalı';
	@override String hasNewVersion({required Object p}) => '${p} Sürümünü Güncelle';
	@override String get autoDownloadPkg => 'Güncelleme Paketlerini Otomatik İndir';
	@override String get devOptions => 'Geliştirici Seçenekleri';
	@override String get joinUs => 'Bize Katılın';
	@override String get about => 'Hakkında';
	@override String get name => 'Ad';
	@override String get version => 'Sürüm';
	@override String get notice => 'Bildirim';
	@override String get sort => 'Yeniden Sırala';
	@override String get recommended => 'Önerilen';
	@override String innerError({required Object p}) => 'Dahili Hata: ${p}';
	@override String get share => 'Paylaş';
	@override String get importFromClipboard => 'Panodan İçe Aktar';
	@override String get exportToClipboard => 'Panoya Dışa Aktar';
	@override String get server => 'Sunucu';
	@override String get port => 'Port';
	@override String get donate => 'Bağış Yap';
	@override String get setting => 'Ayarlar';
	@override String get settingCore => 'Çekirdek Ayarları';
	@override String get settingApp => 'Uygulama Ayarları';
	@override String get coreOverwrite => 'Çekirdek Geçersiz Kılma';
	@override String get iCloud => 'iCloud';
	@override String get webdav => 'WebDAV';
	@override String get lanSync => 'LAN Eşitleme';
	@override String get lanSyncNotQuitTips => 'Eşitleme tamamlanmadan bu arayüzden çıkmayın';
	@override String get deviceNoSpace => 'Yeterli disk alanı yok';
	@override String get hideSystemApp => 'Sistem Uygulamalarını Gizle';
	@override String get hideAppIcon => 'Uygulama Simgelerini Gizle';
	@override String get openDir => 'Dosya Dizinini Aç';
	@override String get type => 'Tür';
	@override String get fileChoose => 'Dosya Seç';
	@override String get filePathCannotEmpty => 'Dosya yolu boş olamaz';
	@override String fileNotExist({required Object p}) => 'Dosya mevcut değil: ${p}';
	@override String fileTypeInvalid({required Object p}) => 'Geçersiz dosya türü: ${p}';
	@override String get uwpExemption => 'UWP Ağ Yalıtımı İstisnaları';
	@override String get getProfile => 'Abonelik Al';
	@override String get buyProfile => 'Abonelik Satın Al';
	@override String get addProfile => 'Abonelik Ekle';
	@override String get myProfiles => 'Abonelikler';
	@override String get profileEdit => 'Profili Düzenle';
	@override String get profileNeedActive => 'Lütfen önce bu profili geçerli profil olarak ayarlayın, ardından başlatın/yeniden bağlanın';
	@override String get profileDownloadBackupChannel => 'Yedek indirme kanalını etkinleştir';
	@override String get profileDownloadBackupChannelTips => 'Wmimo tarafından sağlanan proxy indirme kanalı (hiçbir bilgi saklanmaz)';
	@override String get profileEditReloadAfterProfileUpdate => 'Profil güncellemesinden sonra yeniden yükle';
	@override String get profileRulesAppendApplePush => 'Apple Anlık Bildirim kurallarını ekle';
	@override String get profileRulesAppendProxyTips => 'Kurallar otomatik olarak orijinal yapılandırmadaki [proxy-groups] içinde [url-test] veya [select] türündeki ilk proxy\'ye ayarlanacaktır';
	@override String get profileImport => 'Profil İçe Aktar';
	@override String get profileAddUrlOrContent => 'Abonelik URL\'si Ekle';
	@override String get profileUrlOrContent => 'Abonelik URL\'si / İçerik';
	@override String get profileUrlOrContentHit => 'Abonelik URL\'si veya İçerik [Gerekli]';
	@override String get profileUrlOrContentCannotEmpty => 'Abonelik URL\'si veya içerik boş olamaz';
	@override String get overview => 'Genel Bakış';
	@override String get trafficStats => 'Trafik İstatistikleri';
	@override String get realtimeMonitor => 'Anlık İzleyici';
	@override String get realtimeUpload => 'Anlık Yükleme';
	@override String get realtimeDownload => 'Anlık İndirme';
	@override String get sessionUpload => 'Oturum Yüklemesi';
	@override String get sessionDownload => 'Oturum İndirmesi';
	@override String get planUsage => 'Plan Kullanımı';
	@override String get memoryUsage => 'Bellek';
	@override String get remaining => 'Kalan';
	@override String get expireTime => 'Bitiş Zamanı';
	@override String get tunMode => 'TUN Modu';
	@override String daysAgo({required Object p}) => '${p} gün önce';
	@override String hoursAgo({required Object p}) => '${p} saat önce';
	@override String get lessThanOneHourAgo => '< 1 saat önce';
	@override String get inUse => 'Kullanımda';
	@override String get remoteSubscription => 'Uzak Abonelik';
	@override String get noTrafficData => 'Kullanım istatistiği sağlanmadı';
	@override String get localProfile => 'Yerel Dosya';
	@override String get viewYamlConfig => 'YAML Yapılandırmasını Görüntüle';
	@override String get editYamlConfig => 'YAML Yapılandırmasını Düzenle';
	@override String get copySubscriptionUrl => 'Abonelik URL\'sini Kopyala';
	@override String get qrCode => 'QR Kodu';
	@override String get deleteProfile => 'Profili Sil';
	@override String get noProfilesYet => 'Henüz Abonelik Yok';
	@override String get addProfilePrompt => 'Bir URL eklemek veya dosya içe aktarmak için sağ üstteki + düğmesine tıklayın';
	@override String get subscriptionUrlCopied => 'Abonelik URL\'si panoya kopyalandı';
	@override String autoGroupTip({required Object group, required Object type}) => '[${group}] otomatik bir politika grubudur (${type}) ve gecikmeye/erişilebilirliğe göre düğümleri otomatik olarak seçer. Manuel düğüm seçmek için lütfen manuel politika gruplarından değiştirin.';
	@override String switchNodeFailed({required Object p}) => 'Düğüm değiştirilemedi: ${p}';
	@override String nodeSelected({required Object p}) => 'Seçilen düğüm: ${p}';
	@override String get startingCoreAndTesting => 'Çekirdek başlatılıyor ve gecikme test ediliyor...';
	@override String chartMinutes({required Object p}) => '${p} dk';
	@override String get chartUpload => 'Yükleme';
	@override String get chartDownload => 'İndirme';
	@override String get author => 'Yazar';
	@override String get githubRepo => 'Açık Kaynak Deposu';
	@override String get openSourceLicense => 'Lisans';
	@override String get submitFeedback => 'Geri Bildirim ve Sorunlar';
	@override String get copiedToClipboard => 'Panoya kopyalandı';
	@override String get autoScrollEnabled => 'Otomatik kaydırma etkin';
	@override String get autoScrollDisabled => 'Otomatik kaydırma devre dışı';
	@override String get pauseLogs => 'Canlı günlükleri duraklat';
	@override String get resumeLogs => 'Canlı günlükleri sürdür';
	@override String get scrollToLatest => 'En son kayda git';
	@override String get scrollToBottom => 'En alta kaydır';
	@override String newLogsCount({required Object p}) => '(${p} yeni günlük)';
	@override String get copiedLogContent => 'Günlük içeriği kopyalandı';
	@override String get copyLog => 'Günlüğü Kopyala';
	@override String get noLogsPrompt => 'Henüz günlük yok. Proxy başlatıldıktan sonra çekirdek günlükleri burada görünecektir.';
	@override String get searchLogsHint => ' (IP, Alan Adı, Kural, Hata...)';
	@override String get offlinePreviewPrompt => 'Çevrimdışı önizleme modu. Yönlendirmeyi ve gecikme testini etkinleştirmek için proxy\'yi başlatın.';
	@override String get manualSelect => 'Manuel';
	@override String get autoSelect => 'Otomatik Seçim';
	@override String get speedTestGroup => 'Grup Gecikmesini Test Et';
	@override String get pause => 'Duraklat';
	@override String get resume => 'Sürdür';
	@override String get ipInfo => 'IP Bilgisi';
	@override String get ipFetching => 'IP bilgisi alınıyor...';
	@override String get ipCopied => 'IP adresi panoya kopyalandı';
	@override String get ipLocation => 'Konum';
	@override String get ipIsp => 'Sağlayıcı';
	@override String get ipTapToFetch => 'IP bilgisini almak için dokunun';
	@override String get ipProxy => 'Proxy Çıkışı';
	@override String get ipDirect => 'Yerel Doğrudan';
	@override String get ipAsn => 'ASN';
	@override String get ipOrg => 'Kuruluş';
	@override String get ipTimezone => 'Saat Dilimi';
	@override String get ipCoordinates => 'Koordinatlar';
	@override String get ipMoreDetails => 'Daha Fazla Ayrıntı';
	@override String get ipLessDetails => 'Daralt';
	@override String get collapseAll => 'Tüm Grupları Daralt';
	@override String get expandAll => 'Tüm Grupları Genişlet';
	@override String get donateTitle => 'Wmimo\'yu Destekle';
	@override String get donateThankYou => 'Wmimo ücretsiz ve açık kaynaklıdır. Ağ deneyiminizi daha akıcı hale getiriyorsa, desteğiniz sürekli geliştirme ve bakımı sürdürmeye yardımcı olur.';
	@override String get tokenCurrency => 'Token';
	@override String get networkChain => 'Ağ';
	@override String get depositAddress => 'APTOS Yatırma Adresi';
	@override String get clickToCopy => 'Kopyalamak için tıklayın';
	@override String get copyAddressBtn => 'Adresi Kopyala';
	@override String get donateAddressCopied => 'Adres kopyalandı. Desteğiniz için teşekkür ederiz.';
	@override String get donateTip => 'Lütfen transfer etmeden önce seçilen ağın APTOS olduğundan emin olun. Bybit ve herhangi bir Aptos cüzdanı ile uyumludur.';
	@override String get qrcodeParsing => 'QR kodu ayrıştırılıyor...';
	@override String get qrcodeNotFound => 'QR kodu algılanmadı';
	@override String get qrcodeSupportHint => 'Abonelik, düğüm ve yapılandırma QR kodlarını destekler';
	@override String get qrcodeCameraHint => 'Otomatik tarama için QR kodunu çerçevenin içine hizalayın';
	@override String get flashlight => 'El Feneri';
	@override String get screenshotDesc => 'Ekran yakala';
	@override String get fromImageDesc => 'Yerel görüntü';
	@override String get fromClipboardDesc => 'Panoyu oku';
	@override String get errorPrompt => 'Hata';
	@override String get copied => 'Kopyalandı';
	@override String get sortAndFilterNodes => 'Düğümleri Sırala ve Filtrele';
	@override String get sortOptions => 'Sıralama Seçenekleri';
	@override String get sortDefault => 'Varsayılan';
	@override String get sortLatency => 'Gecikmeye Göre';
	@override String get sortName => 'Ad A-Z';
	@override String get sortRegion => 'Bölge';
	@override String get filterOptions => 'Filtre Seçenekleri';
	@override String portableUpdateTip({required Object version}) => 'Taşınabilir mod algılandı:\nTaşınabilir modda uygulama içi otomatik güncelleme desteklenmez. Lütfen depodan en son taşınabilir ZIP dosyasını indirin ve üzerine yazarak çıkarın.\n\nSon sürüm: v${version}';
	@override String get portableModeTipTitle => 'Taşınabilir Mod Bildirimi';
	@override String get noNodesToSpeedTest => 'Test edilecek kullanılabilir düğüm yok';
	@override String alreadyLatestVersion({required Object version}) => 'Zaten en son sürüm (v${version})';
	@override String get checkUpdateFailed => 'Güncellemeler kontrol edilemedi, lütfen ağ bağlantınızı kontrol edin';
	@override String get hideTimeoutNodes => 'Zaman Aşımına Uğrayan ve Çevrimdışı Düğümleri Gizle';
	@override String get hideTimeoutNodesDesc => 'Erişilemeyen düğümleri otomatik olarak filtrele';
	@override String get speedtestScenario => 'Hız Testi Hedef Senaryosu';
	@override String get speedtestScenarioSwitch => 'Hız Testi Hedef Senaryosu';
	@override String get speedtestScenarioDesc => 'Gerçek bağlantıyı ve gecikmeyi test etmek için hedefler seçin';
	@override String get speedtestAllNodes => 'Tüm Düğümleri Test Et';
	@override String get retestTimeoutNodes => 'Zaman Aşımına Uğrayan Düğümleri Tekrar Test Et';
	@override String switchedTargetScenario({required Object target}) => 'Hedef senaryo değiştirildi: ${target}';
	@override String get notTested => 'Test edilmedi';
	@override String get timeoutOrFailed => 'Zaman Aşımı / Erişilemiyor';
	@override String get identifiedRegion => 'Bölge';
	@override String get nodeProtocol => 'Protokol';
	@override String get currentLatency => 'Gecikme';
	@override String get testScenario => 'Test Senaryosu';
	@override String get belongsToGroup => 'Grup';
	@override String get copyNodeName => 'Adı Kopyala';
	@override String get nodeNameCopied => 'Düğüm adı kopyalandı';
	@override String get testSingleNode => 'Düğümü Test Et';
	@override String get selectThisNode => 'Düğümü Seç';
	@override String get allNodesNormal => 'Tüm düğümler kullanılabilir, yeniden test gerekmiyor';
	@override String get customUrlPrompt => 'Özel URL (örn. http://...)';
	@override String get customTarget => 'Özel Hedef';
	@override String get downloadFailedTip => 'Güncelleme paketi indirilemedi. Lütfen ağı kontrol edin veya web sitesinden indirin.';
	@override String discoveredNewVersion({required Object version}) => 'Yeni sürüm keşfedildi: v${version}';
	@override String get preparingUpdate => 'Güncelleme başlatılmaya hazırlanıyor...';
	@override String get downloadingPackage => 'Güncelleme paketi indiriliyor, lütfen bekleyin...';
	@override String get downloadUpdateNow => 'Güncellemeyi Şimdi İndir';
	@override String get downloadFromWeb => 'Web Sitesinden İndir';
	@override String get switchSource => 'Değiştir';
	@override String get serverSwitch => 'Hız Testi Sunucusu';
	@override String get autoDetectBest => 'En İyiyi Otomatik Algıla';
	@override String get serverSwitchDesc => 'Bağlantıyı test etmek için CDN veya özel hedef seçin';
	@override String autoSelectedBest({required Object server, required Object ping}) => 'En iyi sunucu otomatik seçildi: ${server} (${ping} ms)';
	@override String get networkGradeTitle => 'Ağ Kalite Puanı';
	@override String get copyReport => 'Raporu Kopyala';
	@override String get reportCopied => 'Rapor panoya kopyalandı, paylaşıma hazır';
	@override String get gamingExperience => 'Oyun';
	@override String get streamingExperience => 'Akış';
	@override String get meetingExperience => 'Konferans';
	@override String get customSpeedtestUrl => 'Özel indirme URL\'si (https://...)';
	@override String get customSpeedtestSource => 'Özel Sunucu';
	@override String get userSpecifiedUrl => 'Kullanıcı Tarafından Belirlenen URL';
	@override String cannotBeEmpty({required Object item}) => '${item} boş olamaz';
	@override String alreadyExists({required Object item}) => '${item} zaten mevcut';
	@override String installFailedWithCode({required Object installer, required Object code}) => '${installer} yüklenemedi, çıkış kodu: ${code}';
	@override String get resetSystemProxy => 'Ağı Onar / Sistem Proxy\'sini Sıfırla';
	@override String get resetSystemProxyDesc => 'Anormal çıkışlardan sonraki çevrimdışı sorunları gidermek için artık sistem proxy ayarlarını temizleyin ve ağı yenileyin';
	@override String get resetSystemProxySuccess => 'Sistem proxy temizlendi ve sıfırlandı, ağ geri yüklendi';
	@override String get networkDiagnostics => 'Ağ Tanılama ve Otomatik Onarım';
	@override String get networkDiagnosticsDesc => 'Tek tıkla onarımla ağ arabirimini, DNS\'i, çekirdek portlarını ve proxy sağlığını tanılayın';
	@override String get sortLatencyDesc => 'En Yüksek Gecikme';
	@override String get sortNameDesc => 'Ad Z-A';
	@override String get sortMultiplier => 'En Düşük Çarpan';
	@override String get uwpLoopback => 'UWP Loopback İstisna Aracı';
	@override String get uwpLoopbackDesc => 'Microsoft Store, Xbox, Minecraft ve UWP uygulamalarının yerel proxy kullanmasına izin ver';
	@override String get uwpExemptAllCommon => 'Önerilenleri Hariç Tut';
	@override String get uwpApplySuccess => 'UWP loopback istisnaları başarıyla uygulandı';
	@override String get common => 'Yaygın';
	@override String get exempted => 'Hariç Tutuldu';
	@override String get notExempted => 'Hariç Tutulmadı';
	@override String get deselectAll => 'Tüm Seçimleri Kaldır';
	@override String get userApps => 'Kullanıcı Uygulamaları';
	@override String get systemApps => 'Sistem Uygulamaları';
	@override String get selectedOnly => 'Seçili';
	@override String get proxySelectedMode => 'Yalnızca Seçili Uygulamaları Proxy\'le';
	@override String get proxySelectedModeDesc => 'Seçili uygulamalar proxy üzerinden yönlendirilir, diğerleri doğrudan bağlanır';
	@override String get bypassSelectedMode => 'Seçili Uygulamaları Atla';
	@override String get bypassSelectedModeDesc => 'Seçili uygulamalar doğrudan bağlanır, diğerleri proxy üzerinden yönlendirilir';
	@override String get invertSelection => 'Seçimi Ters Çevir';
	@override String get all => 'Tümü';
	@override String get showAppIcon => 'Uygulama Simgesini Göster';
	@override String get proxySelection => 'Proxy Seçimi';
	@override String get regionHk => '🇭🇰 Hong Kong';
	@override String get regionJp => '🇯🇵 Japonya';
	@override String get regionSg => '🇸🇬 Singapur';
	@override String get regionTw => '🇹🇼 Tayvan';
	@override String get regionUs => '🇺🇸 Amerika Birleşik Devletleri';
	@override String get regionKr => '🇰🇷 Güney Kore';
	@override String get macMoveToApplications => 'Lütfen başlatmadan önce Wmimo\'yu Uygulamalar klasörüne taşıyın';
	@override String get notifCurrentNode => 'Düğüm';
	@override String get notifMode => 'Mod';
	@override String get notifPort => 'Port';
	@override String get notifProfile => 'Profil';
	@override String get notifDisconnect => 'Bağlantıyı Kes';
	@override String get notifSwitchNode => 'Düğüm Değiştir';
	@override String get notifVpnConnected => 'VPN Proxy Bağlı';
	@override String get connectionDetails => 'Bağlantı Ayrıntıları';
	@override String get sourceAddress => 'Kaynak Adres';
	@override String get destinationAddress => 'Hedef Adres';
	@override String get host => 'Ana Bilgisayar';
	@override String get process => 'İşlem';
	@override String get processPath => 'İşlem Yolu';
	@override String get proxyChain => 'Proxy Zinciri';
	@override String get networkProtocol => 'Protokol';
	@override String get trafficUpload => 'Yükleme Trafiği';
	@override String get trafficDownload => 'İndirme Trafiği';
	@override String get connectionDuration => 'Süre';
	@override String get connectionStart => 'Başlangıç Zamanı';
	@override String get copyHost => 'Ana Bilgisayarı Kopyala';
	@override String get copyAllDetails => 'Tüm Ayrıntıları Kopyala';
	@override String get closeThisConnection => 'Bağlantıyı Kapat';
	@override String get sortByDownload => 'İndirmeye Göre';
	@override String get sortByUpload => 'Yüklemeye Göre';
	@override String get sortBySpeed => 'Hıza Göre';
	@override String get sortByDuration => 'Süreye Göre';
	@override String get sortByHost => 'Ana Bilgisayara Göre';
	@override String get realtimeSpeed => 'Anlık Hız';
	@override String get totalUpload => 'Toplam Yükleme';
	@override String get totalDownload => 'Toplam İndirme';
	@override String get activeConnections => 'Etkin';
	@override String get openInFolder => 'Klasörde Göster';
	@override String get openProfilesDir => 'Profil Dizinini Aç';
	@override String get profilePatches => 'Profil Geçersiz Kılmaları';
	@override String nodeCount({required Object p}) => '${p} Düğüm';
	@override String get copyFilePath => 'Dosya Yolunu Kopyala';
	@override String get duplicateProfile => 'Profili Çoğalt';
	@override String get useThisProfile => 'Bu Profili Kullan';
	@override String get websiteTest => 'Web Sitesi Testi';
	@override String get testAll => 'Tümünü Test Et';
	@override String get addTestWebsite => 'Test Web Sitesi Ekle';
	@override String get websiteName => 'Web Sitesi Adı';
	@override String get websiteUrl => 'Test URL\'si';
	@override String get websiteNameHint => 'Web sitesi adı (örn. Cloudflare)';
	@override String get websiteInputEmpty => 'Lütfen web sitesi adı ve URL girin';
	@override String get autoRefresh => 'Otomatik Yenile';
	@override String get currentProfile => 'Geçerli Profil';
	@override String get quickActions => 'Hızlı İşlemler';
	@override String get fastest => 'En Hızlı';
	@override String get hideTimeout => 'Zaman Aşımını Gizle';
	@override String get filteredTimeout => 'Zaman Aşımı Filtrelendi';
	@override String get tunDeviceCreateFailed => 'TUN sanal ağ bağdaştırıcısı oluşturulamadı';
	@override String get test => 'Test Et';
	@override String get addWebsite => 'Web Sitesi Ekle';
	@override String get maxWebsitesReached => 'En fazla 6 test web sitesi eklenebilir';
	@override String get sideBySideLayout => 'Yan Yana Düzen';
	@override String get sideBySideLayoutTips => 'Geniş ekranlarda pano kartlarını ve abonelik listelerini yan yana göster';
	@override String get uiAnimations => 'Arayüz Animasyonları';
	@override String get uiAnimationsTips => 'Sayfa geçişleri, durum göstergeleri ve kart katlama için akıcı geçişleri etkinleştir';
	@override String get homeCardsManage => 'Pano Kartları';
	@override String get homeCardsManageTips => 'Ana panodaki kartların görünürlüğünü özelleştir';
	@override String get cardTrafficChart => 'Trafik İstatistikleri';
	@override String get cardWebsiteTest => 'Web Sitesi Gecikme Testi';
	@override String get cardIpInfo => 'IP ve Çıkış Bilgisi';
	@override String get cardSubscription => 'Abonelik ve Kota';
	@override String get cardQuickActions => 'Hızlı İşlem Araçları';
	@override String get resetDefaultCards => 'Varsayılanları Sıfırla';
	@override String get collapseAllCards => 'Tümünü Daralt';
	@override String get expandAllCards => 'Tümünü Genişlet';
	@override String get sectionGeneral => 'Genel ve Çekirdek';
	@override String get sectionRoutingTools => 'Yönlendirme, Zincir ve Tanılama';
	@override String get sectionData => 'Veri ve Eşitleme';
	@override String get sectionSupport => 'Yardım ve Hakkında';
	@override String get sectionAppearance => 'Görünüm ve Davranış';
	@override String get sectionNetworkSub => 'Hız Testi ve İstekler';
	@override String get sectionDesktop => 'Masaüstü Entegrasyonu (Başlangıç, Tepsi ve Proxy)';
	@override String get sectionMobile => 'Mobil Canlı Tutma ve İzinler';
	@override String get sectionLaunchConnect => 'Başlangıç ve Bağlantı';
	@override String get sectionUpdates => 'Güncellemeler';
	@override String get sectionReset => 'Sıfırla';
	@override String get sectionCoreBasic => 'Dinleyiciler ve Kontrol';
	@override String get sectionCoreRouting => 'Yönlendirme, TUN ve Erişim';
	@override String get sectionCoreRules => 'Kurallar ve Geçersiz Kılma';
	@override String get sectionCoreProtocol => 'İletim ve Protokoller';
	@override String get sectionCoreServices => 'Çekirdek Hizmetler';
	@override String get batteryOptimization => 'Pil Optimizasyonu (Canlı Tutma)';
	@override String get batteryOptimizationExempted => 'Hariç Tutuldu';
	@override String get batteryOptimizationRestricted => 'Kısıtlı (İzin vermek için dokunun)';
	@override String get appPermissionsSettings => 'Sistem Uygulama İzinleri';
	@override String get previewFinalConfig => 'Son çekirdek yapılandırmasını önizle';
	@override String filterCategory({required Object p}) => '${p} Filtrele';
	@override String get directModeBannerTip => 'Doğrudan mod etkin. Tüm trafik proxy düğümleri kullanılmadan doğrudan bağlanır.';
	@override String get iconUrlOptional => 'Simge URL\'si (Favicon\'u otomatik almak için boş bırakın)';
	@override String get schemeConnectConfirm => 'Harici bir istek proxy\'ye bağlanmak istiyor. İzin verilsin mi?';
	@override String get schemeDisconnectConfirm => 'Harici bir istek proxy bağlantısını kesmek istiyor. İzin verilsin mi?';
	@override String get schemeReconnectConfirm => 'Harici bir istek proxy\'ye yeniden bağlanmak istiyor. İzin verilsin mi?';
	@override String get schemeInstallConfirm => 'Harici bir istek abonelik içe aktarmak istiyor. İzin verilsin mi?';
	@override String get tvModeTips => 'Android TV ve D-pad kumandalar için optimize edilmiştir: odak geçiş koruması, Seç\'te açılır giriş ve yüksek kontrastlı odak halkası';
	@override String get tapQrToEnlarge => 'Büyütmek için QR koduna dokunun';
	@override String get keepVpnOnTaskRemoved => 'Görev Kaldırıldığında Bağlı Kal';
	@override String get keepVpnOnTaskRemovedTips => 'Son Uygulamalar\'dan kaydırarak kapatıldığında VPN bağlantısını sürdürür; durdurmak için bildirim çubuğundan Bağlantıyı Kes\'e dokunun';
	@override String get tunMtuTips => 'Önerilen 1280-1500 (varsayılan 1500), jumbo çerçeveler için 9000\'e kadar; değiştirdikten sonra TUN\'u yeniden bağlayın';
	@override String get mergeProfiles => 'Abonelikleri Birleştir';
	@override String get mergeProfilesDesc => 'Birden çok abonelikteki düğümleri kaynak filtrelemeli tek bir birleşik profilde topla';
	@override String get mergeProfilesBadge => 'Birleştirilmiş';
	@override String get mergeSelectSources => 'Kaynak Profilleri Seçin (en az 2)';
	@override String get mergeMinTwoError => 'Lütfen en az 2 kaynak profil seçin';
	@override String get mergeRuleSource => 'Yönlendirme Kuralları Kaynağı';
	@override String get mergeRuleDefault => 'Yerleşik Varsayılan Kurallar';
	@override String get loadBalanceStrategy => 'Yük Dengeleme Stratejisi';
	@override String get loadBalanceRoundRobin => 'Round-Robin (Sırayla Değiştir)';
	@override String get loadBalanceConsistentHash => 'Tutarlı Karma (Hedefe Göre Sabitle)';
	@override String get loadBalanceRoundRobinTip => 'İstekleri sağlıklı düğümlere sırayla dağıtır; tutarlı karma aynı hedefi tek bir düğüme sabitler';
	@override String get allSources => 'Tüm Kaynaklar';
	@override String get sortProfiles => 'Profilleri Yeniden Sırala';
	@override String get sortProfilesTips => 'Profilleri serbestçe yeniden sıralamak için sağdaki tutamacı sürükleyin';
	@override String get pinToTop => 'En Üste Taşı';
	@override String get accentColor => 'Vurgu Rengi';
	@override String get accentColorTips => 'Uygulamanın ana vurgu rengini özelleştir';
	@override String get accentColorCustomHex => 'Özel Hex (örn. #00BCDF)';
	@override String get accentColorInvalidHex => 'Geçersiz hex rengi';
	@override String get layoutMode => 'Düzen Modu';
	@override String get layoutModeTips => 'Pencere boyutlandırıldığında düzenin değişmemesi için kenar çubuğunu (masaüstü) veya alt çubuğu (mobil) kilitle';
	@override String get layoutModeAuto => 'Otomatik (Pencereyi Takip Et)';
	@override String get layoutModeDesktop => 'Masaüstü (Kenar Çubuğu)';
	@override String get layoutModeMobile => 'Mobil (Alt Çubuk)';
	@override String get delayTestConcurrency => 'Gecikme Testi Eşzamanlılığı';
	@override String get delayTestConcurrencyTips => 'Maksimum paralel gecikme testi sayısı (1-64). Düşük değerler CPU/bellek ani artışlarını ve zaman aşımlarını azaltır';
	@override String get hosts => 'Hosts';
	@override String get httpPort => 'HTTP Portu';
	@override String get socksPort => 'SOCKS Portu';
	@override String get bindAddress => 'Bağlama Adresi';
	@override String get globalUa => 'Genel UA';
	@override String get etagSupport => 'ETag Desteği';
	@override String get endpointIndependentNat => 'Uç Noktadan Bağımsız NAT';
	@override String get udpTimeout => 'UDP Zaman Aşımı (sn)';
	@override String get ntpInterval => 'Aralık (dk)';
	@override String get ntpWriteToSystem => 'Sisteme Yaz';
	@override String get forceDnsMapping => 'DNS Eşlemesini Zorla';
	@override String get parsePureIp => 'Saf IP\'yi Ayrıştır';
	@override String get geodataMode => 'Geodata Modu';
	@override String get geoAutoUpdate => 'Geo Otomatik Güncelleme';
	@override String get geoUpdateInterval => 'Geo Güncelleme Aralığı (sa)';
}

// Path: permission
class _Translations$permission$tr implements Translations$permission$en {
	_Translations$permission$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get camera => 'Kamera';
	@override String get screen => 'Ekran Kaydı';
	@override String get appQuery => 'Uygulama Listesini Al';
	@override String request({required Object p}) => '[${p}] iznini aç';
	@override String requestNeed({required Object p}) => 'Lütfen [${p}] iznini açın';
}

// Path: tls
class _Translations$tls$tr implements Translations$tls$en {
	_Translations$tls$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get insecure => 'Sertifika Doğrulamasını Atla';
	@override String get certificate => 'Sertifika';
	@override String get privateKey => 'Özel Anahtar';
	@override String get customTrustCert => 'Özel Sertifikalar';
}

// Path: tun
class _Translations$tun$tr implements Translations$tun$en {
	_Translations$tun$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get stack => 'Ağ yığını';
	@override String get stackGvisor => 'gVisor';
	@override String get stackGvisorDesc => 'Kullanıcı alanı ağ yığını, yüksek kararlılık ve uyumluluk';
	@override String get stackSystem => 'System';
	@override String get stackSystemDesc => 'İşletim sistemi yerel ağ yığını, yüksek performanslı ancak sisteme bağlı';
	@override String get stackMixed => 'Mixed';
	@override String get stackMixedDesc => 'Performans ve uyumluluğu dengeleyen karma yığın modu';
	@override String get stackMips => 'MIPS (Mihomo IP Yığını)';
	@override String get stackMipsDesc => 'Yüksek verim ve düşük gecikmeli Mihomo yüksek performanslı IP yığını';
	@override String get inet4Address => 'IPv4 Ağ Geçidi Adresi';
	@override String get inet6Address => 'IPv6 Ağ Geçidi Adresi';
	@override String get dnsHijack => 'DNS Ele Geçirme';
	@override String get strictRoute => 'Katı Yönlendirme';
	@override String get tunDefaultRoute => 'Varsayılan Rota';
	@override String get icmpForward => 'ICMP İletimi';
	@override String get allowBypass => 'Uygulamaların VPN\'i Atlamasına İzin Ver';
	@override String get appendHttpProxy => 'VPN\'e HTTP Proxy Ekle';
	@override String get bypassHttpProxyDomain => 'HTTP proxy\'sini atlamasına izin verilen alan adları';
}

// Path: dns
class _Translations$dns$tr implements Translations$dns$en {
	_Translations$dns$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get listen => 'Dinle';
	@override String get fakeIp => 'fake-ip';
	@override String get fallback => 'Yedek';
	@override String get preferH3 => 'DoH H3\'ü Tercih Et';
	@override String get useHosts => 'Hosts Kullan';
	@override String get useSystemHosts => 'Sistem Hosts Kullan';
	@override String get enhancedMode => 'Gelişmiş Mod';
	@override String get fakeIPFilterMode => '${_root.dns.fakeIp} Filtre Modu';
	@override String get fakeIPFilter => '${_root.dns.fakeIp} Filtresi';
	@override String get respectRules => 'Kurallara Uy';
	@override String get nameServer => 'NameServer';
	@override String get defaultNameServer => '${_root.meta.byDefault} ${_root.dns.nameServer}';
	@override String get proxyNameServer => '${_root.meta.proxy} ${_root.dns.nameServer}';
	@override String get directNameServer => '${_root.meta.direct} ${_root.dns.nameServer}';
	@override String get fallbackNameServer => '${_root.dns.fallback} ${_root.dns.nameServer}';
	@override String get fallbackGeoIp => '${_root.dns.fallback} GeoIp';
	@override String get fallbackGeoIpCode => '${_root.dns.fallback} GeoIpCode';
	@override String get flushCache => 'DNS Önbelleğini Temizle';
	@override String get flushCacheSuccess => 'DNS ve Fake-IP önbelleği başarıyla temizlendi';
	@override String get presets => 'Hızlı DNS Ön Ayarları';
	@override String get presetSpeed => 'Yüksek Hızlı Çift Yığın';
	@override String get presetSpeedDesc => 'AliDNS DoH3 + DNSPod DoH: Anında yerel bağlantı, akıllı ayrık yönlendirme';
	@override String get presetSecure => 'Zehirlenme Önleme ve Gizlilik';
	@override String get presetSecureDesc => 'Cloudflare DoH3 + Google DoH: DNS ele geçirme ve sansürü ortadan kaldırır';
	@override String get presetAdGuard => 'AdGuard Reklam Engelleme ve Temiz';
	@override String get presetAdGuardDesc => 'AdGuard DoQ + AliDNS DoH: Derin istek filtreleme ve gizlilik koruması';
	@override String get overwriteDesc => 'Abonelik profillerindeki DNS yapılandırmasını geçersiz kıl';
	@override String get enableDesc => 'Özel DNS çözümleyiciyi etkinleştir';
	@override String get resetFakeIpFilter => 'Varsayılanları Geri Yükle';
	@override String get resetFakeIpFilterConfirm => 'Önerilen Fake-IP filtre listesini geri yüklemek istediğinizden emin misiniz?';
	@override String get dnsTester => 'Canlı DNS Sorgu Tanılama';
	@override String get testQuery => 'Test Et';
	@override String get fakeIpDetected => 'Fake-IP Eşleşti';
	@override String get realIpDetected => 'Gerçek Genel IP';
	@override String get addServer => 'DNS Sunucusu Ekle';
	@override String get geoAssetsTitle => 'GEO Çevrimdışı Veritabanları';
	@override String get geoAssetsDesc => 'GeoSite alan adı kural setini, GeoIP ve ASN veritabanlarını yönet';
	@override String get cdnSource => 'İndirme CDN Aynası';
	@override String get updateAll => 'Tümünü Güncelle';
	@override String get updateSuccess => 'Güncelleme başarılı';
	@override String get updateFailed => 'Güncelleme başarısız';
	@override String get addPresetServer => 'Hazır DNS Ekle';
	@override String manageFakeIpFilter({required Object p}) => 'Filtre Listesini Yönet (${p})';
	@override String fakeIpFilterDesc({required Object p}) => '${p} alan adı kuralı, ağ yalıtımı sorunlarını önlemek için Fake-IP çözümlemesini atlar.';
	@override String get geoInstalled => 'Yüklü';
	@override String get geoNotInstalled => 'Yüklü Değil';
	@override String get geoNeverUpdated => 'Hiçbir Zaman';
	@override String get geoDownloading => 'İndiriliyor...';
	@override String geoIntervalHours({required Object p}) => '${p} sa';
	@override String geoIntervalDays({required Object p}) => '${p} g';
	@override String get cdnJsdelivrName => 'jsDelivr Global CDN (Önerilen)';
	@override String get cdnJsdelivrDesc => 'Cloudflare uç hızlandırmalı CDN, doğrudan indirme için ideal';
	@override String get cdnFastgitName => 'GitHub Yüksek Hızlı Ayna (Doğrudan)';
	@override String get cdnFastgitDesc => 'Proxy olmadan GitHub Releases için ters proxy aynası';
	@override String get cdnGithubName => 'GitHub Resmi (MetaCubeX)';
	@override String get cdnGithubDesc => 'Resmi MetaCubeX sürümler deposu';
	@override String get assetGeositeName => 'GeoSite Alan Adı Kuralları Veritabanı';
	@override String get assetGeositeDesc => 'Doğru GEOSITE kural yönlendirmesi için alan adı kategori eşlemeleri';
	@override String get assetGeoipName => 'GeoIP Yönlendirme Veritabanı';
	@override String get assetGeoipDesc => 'GEOIP kural eşleştirmesi için küresel IP alt ağ atıf verileri';
	@override String get assetCountryName => 'GeoLite2 Ülke Veritabanı (MMDB)';
	@override String get assetCountryDesc => 'Çekirdek DNS ve yönlendirme için temel MaxMind ülke arama veritabanı';
	@override String get assetAsnName => 'GeoLite2 ASN Operatör Veritabanı';
	@override String get assetAsnDesc => 'Hedef IP operatörünü ve Otonom Sistem Numarasını (IP-ASN kuralları) tanımlar';
	@override String get advanced => 'Gelişmiş DNS';
	@override String get proxyServerNameServer => 'Proxy Sunucu DNS';
	@override String entriesCount({required Object n}) => '${n} kayıt';
}

// Path: sniffer
class _Translations$sniffer$tr implements Translations$sniffer$en {
	_Translations$sniffer$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get overrideDest => 'Geçersiz Kıl';
}

// Path: profilePatchMode
class _Translations$profilePatchMode$tr implements Translations$profilePatchMode$en {
	_Translations$profilePatchMode$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get currentSelected => 'Geçerli Seçili';
	@override String get overwrite => 'Yerleşik Geçersiz Kılma';
	@override String get noOverwrite => 'Yerleşik - Geçersiz Kılma Yok';
}

// Path: hotkeys
class _Translations$hotkeys$tr implements Translations$hotkeys$en {
	_Translations$hotkeys$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kısayol Tuşu Ayarları';
	@override String get enableGlobal => 'Genel Kısayol Tuşlarını Etkinleştir';
	@override String get enableGlobalTip => 'Arka planda veya etkin değilken bile kısayol tuşlarına yanıt ver';
	@override String get shortcutsList => 'Kısayol Listesi';
	@override String get shortcutsDesc => 'Sistem genelindeki kısayolları ve anahtarları yapılandır';
	@override String get toggleWindow => 'Ana Pencereyi Göster / Gizle';
	@override String get toggleWindowTip => 'Masaüstü ile sistem tepsisi arasındaki görünürlüğü hızla değiştir';
	@override String get toggleProxy => 'Proxy\'ye Bağlan / Bağlantıyı Kes';
	@override String get toggleProxyTip => 'Tek tuşla çekirdek proxy bağlantı durumunu değiştir';
	@override String get toggleSystemProxy => 'Sistem Proxy\'sini Aç / Kapat';
	@override String get toggleSystemProxyTip => 'Sistem proxy\'sini hızla aç veya kapat';
	@override String get cycleMode => 'Yönlendirme Modunu Değiştir';
	@override String get cycleModeTip => 'Sırayla değiştir: Kural ➔ Global ➔ Doğrudan';
	@override String get resetDefault => 'Varsayılanlara Sıfırla';
	@override String get toggleTun => 'TUN Modunu Aç / Kapat';
	@override String get toggleTunTip => 'Sanal TUN bağdaştırıcı modunu hızla aç veya kapat';
	@override String get pressShortcut => 'Kısayola basın...';
	@override String get recordHint => 'Yeniden atamak için bir kısayola tıklayın. İptal etmek için Esc, temizlemek için Backspace\'e basın.';
	@override String get unbound => 'Ayarlanmadı';
	@override String conflictTip({required Object action}) => 'Kısayol "${action}" ile çakışıyor';
	@override String get modifierRequired => 'En az bir değiştirici tuş ekleyin (Ctrl / Alt / Shift / ⌘)';
	@override String get registerFailed => 'Kayıt başarısız (kullanımda olabilir)';
	@override String get clearShortcut => 'Kısayolu temizle';
}

// Path: chain_proxy
class _Translations$chain_proxy$tr implements Translations$chain_proxy$en {
	_Translations$chain_proxy$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zincir Proxy';
	@override String get desc => 'Düşük gecikmeyi konut IP kilidi açmayla birleştirmek için dialer-proxy üzerinden 2+ düğümü (Giriş Aktarıcı ➔ Geçiş ➔ Çıkış) art arda bağlayın ve seçici gruplarına otomatik eşitleyin.';
	@override String get add => 'Yeni Zincir Proxy';
	@override String get edit => 'Zincir Proxy\'yi Düzenle';
	@override String get delete => 'Sil';
	@override String get delete_confirm => 'Bu zincir proxy\'yi silmek istediğinizden emin misiniz?';
	@override String get name => 'Zincir Proxy Adı';
	@override String get name_hint => 'örn., HK Geçiş ➔ US Konut';
	@override String get hop1 => 'Adım 1: Giriş Aktarıcı (Geçiş)';
	@override String get hop1_select_title => 'Adım 1 Düğümünü Seç (Giriş Aktarıcı)';
	@override String get hop1_placeholder => 'Adım 1 Düğümü';
	@override String get hop2 => 'Adım 2: Çıkış Noktası (Hedef)';
	@override String get hop2_select_title => 'Adım 2 Düğümünü Seç (Çıkış Noktası)';
	@override String get hop2_placeholder => 'Adım 2 Düğümü';
	@override String get select_node => 'Düğüm seçmek için dokunun';
	@override String get preview => 'Topoloji Önizlemesi';
	@override String get local_device => 'Cihaz';
	@override String get internet => 'İnternet';
	@override String get save_success => 'Zincir proxy kaydedildi ve seçici gruplarıyla eşitlendi';
	@override String get empty_tip => 'Henüz zincir proxy yok. Oluşturmak için yukarıya dokunun.';
	@override String get test_latency => 'Ping';
	@override String get node_missing_warning => 'Bazı adımlar geçerli profilde bulunmuyor ve güvenli bir şekilde atlandı.';
	@override String get name_empty_warning => 'Lütfen bir zincir proxy adı girin';
	@override String get hop1_empty_warning => 'Lütfen giriş düğümünü seçin';
	@override String get hop2_empty_warning => 'Lütfen çıkış düğümünü seçin';
	@override String get hop_same_warning => 'Aynı zincirdeki adımlar aynı düğümü tekrarlayamaz';
	@override String active_count({required Object active, required Object total}) => '${active} / ${total} etkin';
	@override String hop_count_badge({required Object count}) => '${count} Adım';
	@override String get hop_entry => 'Adım 1: Giriş Aktarıcı';
	@override String hop_transit({required Object index}) => 'Adım ${index}: Geçiş';
	@override String hop_exit({required Object index}) => 'Adım ${index}: Çıkış Noktası';
	@override String get add_transit_hop => 'Geçiş Adımı Ekle';
	@override String get swap_hops => 'Bitişik adımları değiştir';
	@override String get remove_hop => 'Adımı kaldır';
	@override String get reset_name => 'Adımlardan otomatik adlandır';
	@override String get use_now => 'Şimdi Kullan';
	@override String switched_to_chain({required Object group, required Object name}) => '"${group}" grubu "${name}" olarak değiştirildi';
	@override String get enable_before_use => 'Lütfen önce bu zincir proxy\'yi etkinleştirin';
	@override String get enable_before_test => 'Gecikme testi yapmadan önce lütfen bu zincir proxy\'yi etkinleştirin';
	@override String get hop_duplicate_warning => 'Aynı zincirde yinelenen düğümler seçilemez';
	@override String get hop_group_not_exit_warning => 'Geçiş ve çıkış adımları politika grupları değil, somut proxy düğümleri olmalıdır';
	@override String get picker_entry_hint => 'Giriş adımı hem proxy düğümlerini hem de politika gruplarını destekler';
	@override String get picker_node_only_hint => 'Geçiş ve çıkış adımları yalnızca somut proxy düğümlerini destekler';
	@override String get hops_label => 'Adım Sırası (Sıralamak / Değiştirmek için sürükleyin)';
	@override String get all_nodes => 'Tümü';
}

// Path: widget
class _Translations$widget$tr implements Translations$widget$en {
	_Translations$widget$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get statusTitle => 'Düğüm Durumu';
	@override String get statusDesc => 'VPN bağlantı durumunu, düğüm gecikmesini görüntüleyin ve tek dokunuşla proxy\'yi açıp kapatın';
	@override String get trafficTitle => 'Canlı Trafik';
	@override String get trafficDesc => 'Yükleme/indirme hızlarını, oturum trafiğini ve plan kotasını izleyin';
	@override String get quickSwitchTitle => 'Hızlı Geçiş';
	@override String get quickSwitchDesc => 'Ana ekrandan proxy düğümlerini, çıkış modlarını ve profilleri değiştirin';
	@override String get upload => 'Yükleme';
	@override String get download => 'İndirme';
	@override String get sessionTotal => 'Oturum';
	@override String get quota => 'Plan Kotası';
	@override String get remaining => 'Kalan';
	@override String get noProfile => 'Profil Yok';
	@override String get noNodes => 'Düğüm Yok';
	@override String get tapToConnect => 'Bağlanmak İçin Dokunun';
	@override String get tapToDisconnect => 'Durdurmak İçin Dokunun';
	@override String get modeRule => 'Kural';
	@override String get modeGlobal => 'Global';
	@override String get modeDirect => 'Doğrudan';
	@override String get refresh => 'Yenile';
	@override String get switchNode => 'Düğüm Değiştir';
	@override String get switchProfile => 'Profil Değiştir';
}

// Path: script
class _Translations$script$tr implements Translations$script$en {
	_Translations$script$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get newScript => 'Yeni JS Betiği (Şablon)';
	@override String get createFailed => 'Betik oluşturulamadı';
	@override String get dryRun => 'Betiği Test Çalıştır';
	@override String get dryRunFailed => 'Betik test çalıştırması başarısız';
	@override String dryRunSuccess({required Object profile, required Object ms}) => 'Test çalıştırması başarılı (${profile} · ${ms}ms)';
	@override String truncated({required Object total}) => '... (kısaltıldı, toplam ${total} karakter)';
	@override String get overlay => 'Kaplama';
	@override String overlayOrder({required Object order}) => 'Kaplama #${order}';
	@override String get overlayOnTip => 'Genel kaplama etkin (devre dışı bırakmak için dokunun)';
	@override String get overlayOffTip => 'Genel betik kaplamasını etkinleştir (birden çok betiği sırayla çalıştır)';
	@override String get bannerTip => 'YAML geçersiz kılmalarını ve JS betiklerini (main(config, profileName)) destekler. Birden çok JS betiğini liste sırasına göre genel olarak çalıştırmak için "Kaplama" seçeneğini açın.';
}

// Path: settingTips
class _Translations$settingTips$tr implements Translations$settingTips$en {
	_Translations$settingTips$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get redirPort => 'redir-port\nLinux iptables/nftables REDIRECT şeffaf proxy portu (boş = kapalı).';
	@override String get tproxyPort => 'tproxy-port\nLinux TPROXY TCP/UDP şeffaf proxy portu (boş = kapalı).';
	@override String get globalUa => 'global-ua\nAbonelik ve kural sağlayıcılar için genel HTTP User-Agent.';
	@override String get etagSupport => 'etag-support\nDeğişmeyen uzak kaynakları tekrar indirmemek için ETag önbelleğini aç.';
	@override String get inboundTfo => 'inbound-tfo\nGelen TCP Fast Open özelliğini aç (çekirdek desteği gerekir).';
	@override String get inboundMptcp => 'inbound-mptcp\nGelen MultiPath TCP özelliğini aç (çekirdek desteği gerekir).';
	@override String get interfaceName => 'interface-name\nVarsayılan çıkış arayüzünü bağla (örn. eth0, en0).';
	@override String get routingMark => 'routing-mark\nLinux politika yönlendirmesi fwmark etiketi.';
	@override String get geodataLoader => 'geodata-loader\nGeo yükleyici:\n• memconservative: düşük bellek\n• standard: daha hızlı arama';
	@override String get geositeMatcher => 'geosite-matcher\nGeoSite eşleyici:\n• succinct: kompakt (varsayılan)\n• mph: büyük listelerde daha hızlı';
	@override String get skipAuthPrefixes => 'skip-auth-prefixes\nLAN kimlik doğrulamasını atlayacak IP CIDR aralıkları.';
	@override String get lanAllowedIps => 'lan-allowed-ips\nLAN proxy için izin verilen IP CIDR listesi (boş = tümü).';
	@override String get lanDisallowedIps => 'lan-disallowed-ips\nLAN proxy için engellenen IP CIDR listesi.';
	@override String get gso => 'gso\nYüksek TUN performansı için Linux GSO aç.';
	@override String get gsoMaxSize => 'gso-max-size\nMaksimum GSO paket boyutu (bayt, varsayılan 65536).';
	@override String get routeAddress => 'route-address\nTUN içine yönlendirilecek IP CIDR aralıkları.';
	@override String get routeExcludeAddress => 'route-exclude-address\nTUN dışında bırakılacak IP CIDR aralıkları.';
	@override String get includeInterface => 'include-interface\nYalnızca belirtilen arayüzleri yakala.';
	@override String get excludeInterface => 'exclude-interface\nBelirtilen arayüzleri TUN dışında bırak.';
	@override String get includeUid => 'include-uid\nYalnızca belirtilen UID’leri proxy’le (virgülle ayırın).';
	@override String get excludeUid => 'exclude-uid\nBelirtilen UID’leri proxy dışında bırak.';
	@override String get includeAllNetworks => 'includeAllNetworks (iOS / macOS)\nTüm trafiği NetworkExtension tüneline zorla.';
	@override String get excludeLocalNetworks => 'excludeLocalNetworks (iOS / macOS)\nYerel ağ (AirPlay, AirDrop) trafiğini doğrudan tut.';
	@override String get excludeCellularServices => 'excludeCellularServices (iOS / macOS)\nHücresel servisleri (VoWiFi, SMS) VPN’den hariç tut.';
	@override String get excludeApns => 'excludeApns (iOS / macOS)\nBildirimler için Apple Push (APNs) servisini hariç tut.';
	@override String get excludeDeviceCommunication => 'excludeDeviceCommunication (iOS / macOS)\nCihazlar arası P2P iletişimi hariç tut.';
	@override String get enforceRoutes => 'enforceRoutes (iOS / macOS)\nSızıntıları önlemek için tünel rotalarını zorla.';
	@override String get autoRouteUseSubRangesByDefault => 'autoRouteUseSubRangesByDefault (iOS / macOS)\n0.0.0.0/0 yerine bölünmüş alt ağ rotaları kullan.';
	@override String get ntpDialerProxy => 'dialer-proxy\nNTP senkronizasyonu için proxy/grup (boş = doğrudan).';
	@override String get snifferForceDomain => 'force-domain\nHer zaman analiz edilecek alan adları.';
	@override String get snifferSkipDomain => 'skip-domain\nAnalizden hariç tutulacak alan adları.';
	@override String get snifferSkipSrcAddress => 'skip-src-address\nHariç tutulan kaynak IP CIDR aralıkları.';
	@override String get snifferSkipDstAddress => 'skip-dst-address\nHariç tutulan hedef IP CIDR aralıkları.';
	@override String get snifferPortWhitelist => 'port-whitelist\nAnaliz edilecek port/aralıklar (örn. 80, 443).';
}

// Path: uiCustom
class _Translations$uiCustom$tr implements Translations$uiCustom$en {
	_Translations$uiCustom$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get sectionGlobal => 'Görünüm ve Boyut';
	@override String get sectionHome => 'Ana Kart Stili';
	@override String get density => 'Arayüz Yoğunluğu';
	@override String get densityCompact => 'Sıkı';
	@override String get densityStandard => 'Standart';
	@override String get densityComfortable => 'Rahat';
	@override String get densityLarge => 'Büyük';
	@override String get fontScale => 'Yazı Tipi Ölçeği';
	@override String get cardRadius => 'Kart Köşe Yarıçapı';
	@override String get radiusSmall => 'Küçük (6px)';
	@override String get radiusMedium => 'Orta (14px)';
	@override String get radiusDefault => 'Varsayılan (18px)';
	@override String get radiusLarge => 'Büyük (24px)';
	@override String get cardStyle => 'Kart Stili';
	@override String get cardStyleOutlined => 'Kenarlıklı';
	@override String get cardStyleElevated => 'Gölgeli';
	@override String get cardStyleFlat => 'Düz';
	@override String get amoledDark => 'Saf Siyah (AMOLED)';
	@override String get amoledDarkTips => 'Koyu modda saf siyah arka plan kullan';
	@override String get sidebarDefaultCollapsed => 'Kenar çubuğunu varsayılan daralt';
	@override String get sidebarWidth => 'Kenar Çubuğu Genişliği';
	@override String get listRowDensity => 'Liste Satır Yoğunluğu';
	@override String get homeTopDensity => 'Üst Kart Boyutu';
	@override String get homeConnectStyle => 'Bağlantı Kontrolü';
	@override String get connectStyleButton => 'Düğme';
	@override String get connectStyleSwitch => 'Anahtar';
	@override String get homeTopLayout => 'Üst Kart Düzeni';
	@override String get topLayoutAuto => 'Otomatik';
	@override String get topLayoutSplit => 'İki Sütun';
	@override String get topLayoutStacked => 'Tek Sütun';
	@override String get homeCardSpacing => 'Kart Aralığı';
	@override String get homeSplitRatio => 'Sütun Oranı';
	@override String get ratioLeftNarrow => '42:58';
	@override String get ratioBalanced => '50:50';
	@override String get ratioLeftWide => '58:42';
}

// Path: main.tray
class _Translations$main$tray$tr implements Translations$main$tray$en {
	_Translations$main$tray$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get menuOpen => 'Pencereyi Göster';
	@override String get menuExit => 'Çıkış';
	@override String get coreDisconnected => 'Bağlı Değil';
	@override String get coreRunning => 'Bağlı';
	@override String get startProxy => 'Bağlan';
	@override String get stopProxy => 'Bağlantıyı Kes';
	@override String get restartCore => 'Çekirdeği Yeniden Başlat';
	@override String get systemProxyItem => 'Sistem Proxy';
	@override String get tunModeItem => 'TUN Modu';
	@override String get outboundMode => 'Proxy Modu';
	@override String get modeRule => 'Kural';
	@override String get modeGlobal => 'Global';
	@override String get modeDirect => 'Doğrudan';
	@override String get profilesMenu => 'Profiller';
	@override String get updateAllProfiles => 'Tüm Profilleri Güncelle';
	@override String get proxyNodes => 'Proxy Düğümleri';
	@override String get tools => 'Araçlar';
	@override String get copyProxyCmd => 'Proxy Komutunu Kopyala';
	@override String get delayTestAll => 'Tüm Düğümlerin Hızını Test Et';
	@override String get openDashboard => 'Panoyu Aç';
	@override String get resetSystemProxy => 'Ağı Onar / Sistem Proxy\'sini Sıfırla';
	@override String get copyCmdPowerShell => 'PowerShell Komutu';
	@override String get copyCmdCmd => 'CMD Komutu';
	@override String get copyCmdBash => 'Bash/Zsh Komutu';
}

/// The flat map containing all translations for locale <tr>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsTr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'WelcomeLanguageScreen.welcomeTitle' => 'Wmimo\'ya Hoş Geldiniz',
			'WelcomeLanguageScreen.selectLanguage' => 'Dil Seçin',
			'WelcomeLanguageScreen.subtitle' => 'Lütfen tercih ettiğiniz dili seçin. Ayarlardan istediğiniz zaman değiştirebilirsiniz.',
			'WelcomeLanguageScreen.start' => 'Başlayın',
			'BackupAndSyncWebdavScreen.webdavServerUrl' => 'Sunucu URL\'si',
			'BackupAndSyncWebdavScreen.webdavRequired' => 'Boş bırakılamaz',
			'BackupAndSyncWebdavScreen.webdavLoginFailed' => 'Giriş başarısız:',
			'BackupAndSyncWebdavScreen.webdavListFailed' => 'Dosya listesi alınamadı:',
			'BackupAndSyncWebdavScreen.noBackupsYet' => 'Henüz bulut yedeği yok. Oluşturmak için yukarıdaki yükle simgesine dokunun.',
			'BackupAndSyncWebdavScreen.deleteConfirm' => ({required Object name}) => '[${name}] bulut yedeği kalıcı olarak silinsin mi?',
			'BackupAndSyncWebdavScreen.backupSuccess' => 'Yedek başarıyla yüklendi',
			'LaunchFailedScreen.invalidProcess' => 'Uygulama başlatılamadı [Geçersiz işlem adı], lütfen uygulamayı ayrı bir dizine yeniden yükleyin',
			'LaunchFailedScreen.invalidProfile' => 'Uygulama başlatılamadı [Profile erişilemedi], lütfen uygulamayı yeniden yükleyin',
			'LaunchFailedScreen.invalidVersion' => 'Uygulama başlatılamadı [Geçersiz sürüm], lütfen uygulamayı yeniden yükleyin',
			'LaunchFailedScreen.systemVersionLow' => 'Uygulama başlatılamadı [Sistem sürümü çok düşük]',
			'LaunchFailedScreen.invalidInstallPath' => 'Kurulum yolu geçersiz, lütfen geçerli bir yola yeniden yükleyin',
			'PerAppAndroidScreen.title' => 'Uygulama Bazlı Proxy',
			'PerAppAndroidScreen.whiteListMode' => 'Beyaz Liste Modu',
			'PerAppAndroidScreen.whiteListModeTip' => 'Etkinleştirildiğinde: yalnızca işaretlenen uygulamalar proxy kullanır; devre dışı bırakıldığında: işaretlenmeyen uygulamalar proxy kullanır',
			'PerAppAndroidScreen.manualAddPackage' => 'Paket Adını Manuel Ekle',
			'PerAppAndroidScreen.manualAddPackageHint' => 'Proxy uygulanacak paket adlarını girin (birden fazla desteklenir; boşluk, virgül veya yeni satırla ayırın, örn.: org.telegram.messenger, com.google.android.youtube):',
			'PerAppAndroidScreen.quickAddPresets' => 'Yaygın Proxy Uygulamalarını Hızlı Ekle',
			'PerAppAndroidScreen.saveSelected' => 'Seçilenleri Kaydet',
			'PerAppAndroidScreen.permissionRestrictedTip' => 'Sistem uygulama listesini okumayı kısıtladı. \'Yüklü uygulamaları al\' iznini etkinleştirmek için aşağıdan 【Sistem İzin Ayarlarını Aç】 düğmesine dokunun veya izin gerektirmeden doğrudan hazır uygulamaları kullanın.',
			'PerAppAndroidScreen.openSystemPermission' => 'Sistem İzin Ayarlarını Aç',
			'PerAppAndroidScreen.presetApps' => 'Yaygın Uygulamaları Hızlı Ekle (Hazır Liste)',
			'PerAppAndroidScreen.requestPermissionPopup' => 'İzin İste (Sistem İletişim Kutusu)',
			'PerAppAndroidScreen.rulesAppliedLive' => 'Uygulama bazlı proxy kuralları sorunsuzca uygulandı',
			'PerAppAndroidScreen.rulesChangedBanner' => 'Yönlendirme kuralları değişti. Hemen geçerli olması için uygulayın',
			'PerAppAndroidScreen.applyNow' => 'Şimdi Uygula',
			'PerAppAndroidScreen.partialPermissionBanner' => 'Uygulama listesi izni kısıtlı; yalnızca kısmen görülebilen uygulamalar gösteriliyor',
			'PerAppAndroidScreen.grantPermission' => 'Yetki Ver',
			'PerAppAndroidScreen.searchHint' => 'Uygulama adı / Paket kimliği',
			'PerAppAndroidScreen.emptyWhitelistWarning' => 'Boş beyaz liste hiçbir uygulamayı proxy üzerinden geçirmez. Lütfen en az 1 uygulama seçin',
			'PerAppAndroidScreen.cleanupInvalidItems' => ({required Object p}) => '${p} geçersiz öğeyi temizle',
			'PerAppAndroidScreen.uninstalledBadge' => 'Kaldırıldı',
			'PerAppAndroidScreen.systemGuideTitle' => 'Sistem İzin Kılavuzu',
			'PerAppAndroidScreen.systemGuideBody' => '• Xiaomi / HyperOS / MIUI: \'Yüklü uygulamaları al\' iznini etkinleştirmek için aşağıdaki [Sistem İzin Ayarlarını Aç] düğmesine dokunun.\n• Huawei / Honor: Ayarlar -> Uygulamalar -> Wmimo -> İzinler -> \'Yüklü uygulama listesini oku\' seçeneğini etkinleştirin.\n• OPPO / vivo: Uygulama İzinleri bölümünde \'Uygulama listesini oku\' seçeneğini etkinleştirin.\n• İzni verdikten sonra otomatik olarak yeniden yüklemek için Wmimo\'ya geri dönün.',
			'PerAppAndroidScreen.configuredAppsCount' => ({required Object p}) => '${p} uygulama yapılandırıldı',
			'UserAgreementScreen.privacyFirst' => 'Hizmet Şartları ve Gizlilik Politikası',
			'UserAgreementScreen.subtitle' => 'Devam etmek için lütfen aşağıdaki şartları inceleyip kabul edin',
			'UserAgreementScreen.agreeAndContinue' => 'Kabul Et ve Devam Et',
			'UserAgreementScreen.disagreeAndExit' => 'Reddet ve Çık',
			'UserAgreementScreen.zeroData' => 'Sıfır Veri Toplama',
			'UserAgreementScreen.localExecution' => 'Yalnızca Yerel Çalışma',
			'UserAgreementScreen.zeroTelemetry' => 'Ticari Telemetri Yok',
			'UserAgreementScreen.loading' => 'Sözleşme yükleniyor...',
			'UserAgreementScreen.privacySubtitle' => 'Sıfır veri toplama ve yerel çalışma gizlilik politikası',
			'UserAgreementScreen.copied' => 'Panoya kopyalandı',
			'VersionUpdateScreen.versionReady' => ({required Object p}) => 'Yeni sürüm [${p}] hazır',
			'VersionUpdateScreen.update' => 'Güncellemek İçin Yeniden Başlat',
			'VersionUpdateScreen.cancel' => 'Şimdi Değil',
			'VersionUpdateScreen.dpkgNotFoundError' => 'Bu sistemde dpkg algılanamadı, bu nedenle .deb paketleri yüklenemiyor.\nUyumsuz önbellek dosyaları temizlendi. Uyumlu bir paket (ör. pacman / AppImage) almak için güncellemeleri tekrar kontrol edin.',
			'NetCheckScreen.title' => 'Ağ Tanılama',
			'NetCheckScreen.fullDiagnosticsTab' => 'Tam Tanılama',
			'NetCheckScreen.advancedCheckTab' => 'Gelişmiş Alan Adı Sorgusu',
			'NetCheckScreen.startDiagnostics' => 'Tanılamayı Başlat',
			'NetCheckScreen.reDiagnostics' => 'Tekrar Test Et',
			'NetCheckScreen.diagnosing' => 'Ağ hattı tanılanıyor...',
			'NetCheckScreen.healthScore' => 'Sağlık Puanı',
			'NetCheckScreen.scorePerfect' => 'Mükemmel',
			'NetCheckScreen.scoreGood' => 'İyi',
			'NetCheckScreen.scoreWarning' => 'Uyarı',
			'NetCheckScreen.scoreCritical' => 'Engellendi',
			'NetCheckScreen.oneClickRepair' => 'Tek Tıkla Otomatik Onarım',
			'NetCheckScreen.repairSuccess' => 'Otomatik onarım başarılı, ağ geri yüklendi',
			'NetCheckScreen.repairFailed' => 'Onarım uygulandı, manuel doğrulama gerekebilir',
			'NetCheckScreen.repairing' => 'Otomatik onarım yürütülüyor...',
			'NetCheckScreen.issueFound' => ({required Object count}) => '${count} sorun bulundu',
			'NetCheckScreen.noIssue' => 'Tüm kontroller başarılı',
			'NetCheckScreen.details' => 'Teknik Ayrıntılar',
			'NetCheckScreen.copyDetails' => 'Ayrıntıları Kopyala',
			'NetCheckScreen.detailsCopied' => 'Tanılama günlüğü panoya kopyalandı',
			'NetCheckScreen.stepPhysical' => 'Fiziksel Ağ ve Ağ Geçidi',
			'NetCheckScreen.stepDns' => 'DNS ve Fake-IP Motoru',
			'NetCheckScreen.stepCore' => 'Çekirdek İşlemi ve Bağlantı Noktaları',
			'NetCheckScreen.stepProxy' => 'Sistem Proxy Yapılandırması',
			'NetCheckScreen.stepHandshake' => 'İnternet Uçtan Uca El Sıkışma',
			'NetCheckScreen.suggestedAction' => 'Öneri',
			'NetCheckScreen.autoRepairAction' => 'Şimdi Onar',
			'NetCheckScreen.enterDomain' => 'Lütfen bir alan adı girin',
			'NetCheckScreen.checking' => 'Kontrol ediliyor...',
			'NetCheckScreen.aQueryFailed' => ({required Object p}) => 'A sorgusu başarısız: ${p}',
			'NetCheckScreen.aaaaQueryFailed' => ({required Object p}) => 'AAAA sorgusu başarısız: ${p}',
			'NetCheckScreen.success' => 'Başarılı',
			'NetCheckScreen.failed' => 'Başarısız',
			'NetCheckScreen.suspectedPollution' => 'Şüpheli DNS zehirlenmesi',
			'NetCheckScreen.domainLabel' => 'Alan Adı',
			'NetCheckScreen.checkButton' => 'Kontrol Et',
			'NetCheckScreen.dnsSection' => '1. DNS Sorgusu',
			'NetCheckScreen.directHttpSection' => '2. HTTP (TUN üzerinden, önce TUN\'u etkinleştirin)',
			'NetCheckScreen.proxyHttpSection' => ({required Object p}) => '3. HTTP (Proxy üzerinden, port: ${p})',
			'NetCheckScreen.tunNotEnabled' => 'TUN etkin değil',
			'NetCheckScreen.routeTableSection' => '4. Yönlendirme Tablosu',
			'NetCheckScreen.stepPhysicalDesc' => 'Fiziksel ağ bağdaştırıcısını, yerel IP\'yi ve ağ geçidi bağlantısını kontrol eder',
			'NetCheckScreen.stepDnsDesc' => 'Yerel DNS çözümleme gecikmesini ve çekirdek DNS motoru durumunu doğrular',
			'NetCheckScreen.stepCoreDesc' => 'Mihomo işlem durumunu ve Mixed-Port / API dinleme bağlantı noktalarını kontrol eder',
			'NetCheckScreen.stepProxyDesc' => 'Sistem proxy ayarlarını doğrular ve artık proxy kalıntısı olup olmadığını kontrol eder',
			'NetCheckScreen.stepHandshakeDesc' => 'Etkin düğüm üzerinden genel CDN\'e uçtan uca gecikme ve erişilebilirliği test eder',
			'NetCheckScreen.shortStepPhysical' => 'NIC',
			'NetCheckScreen.shortStepDns' => 'DNS',
			'NetCheckScreen.shortStepCore' => 'Çekirdek',
			'NetCheckScreen.shortStepProxy' => 'Proxy',
			'NetCheckScreen.shortStepHandshake' => 'WAN',
			'NetCheckScreen.valNicNormal' => ({required Object p}) => 'Ağ bağlı (${p})',
			'NetCheckScreen.valNicNone' => 'Kullanılabilir ağ arabirimi bulunamadı',
			'NetCheckScreen.valNicGatewayTimeout' => 'Yerel IP alındı, ancak harici ağ geçidi zaman aşımına uğradı',
			'NetCheckScreen.valNicError' => 'Ağ arabirimi kontrol hatası',
			'NetCheckScreen.valDnsNormal' => ({required Object p}) => 'DNS yanıtı normal (${p})',
			'NetCheckScreen.valDnsEmpty' => 'DNS sorgusu boş liste döndürdü',
			'NetCheckScreen.valDnsTimeout' => 'DNS sorgusu zaman aşımına uğradı veya başarısız oldu',
			'NetCheckScreen.valCoreNormal' => ({required Object port, required Object mode}) => 'Çekirdek sağlıklı (Mixed Port: ${port}, Mod: ${mode})',
			'NetCheckScreen.valCoreNotRunning' => 'Çekirdek servisi çalışmıyor',
			'NetCheckScreen.valCorePortConflict' => ({required Object p}) => '${p} bağlantı noktası başka bir program tarafından kullanılıyor',
			'NetCheckScreen.valCoreApiFailed' => 'Çekirdek yanıt vermiyor (API iletişimi başarısız)',
			'NetCheckScreen.valCoreError' => 'Çekirdek kontrol hatası',
			'NetCheckScreen.valProxyActive' => ({required Object port}) => 'Sistem proxy etkin (127.0.0.1:${port})',
			'NetCheckScreen.valProxyDisabled' => 'Sistem proxy devre dışı (Doğrudan / TUN / Manuel mod)',
			'NetCheckScreen.valProxyZombie' => 'Artık sistem proxy algılandı (interneti engelliyor)',
			'NetCheckScreen.valProxyFailed' => 'Sistem proxy etkinleştirilemedi',
			'NetCheckScreen.valProxyWarning' => 'Sistem proxy durum uyarısı',
			'NetCheckScreen.valHandshakeNormal' => ({required Object node, required Object delay}) => 'İnternet el sıkışması normal (${node} • ${delay} ms)',
			'NetCheckScreen.valHandshakeFailed' => ({required Object node, required Object err}) => 'Geçerli düğüm [${node}] el sıkışması başarısız (${err})',
			'NetCheckScreen.valHandshakeSkipped' => 'Çekirdek başlatılmadığı için internet el sıkışma testi atlandı',
			'NetCheckScreen.valHandshakeError' => 'İnternet el sıkışma hatası',
			'NetCheckScreen.issueNicDisconnected' => 'Ağ kartı hiçbir ağa bağlı değil (kablo çıkarılmış, Wi-Fi kapalı veya uçak modu açık)',
			'NetCheckScreen.suggestNicCheck' => 'Lütfen Ethernet kablonuzu, Wi-Fi bağlantınızı veya ağ bağdaştırıcısı durumunuzu kontrol edin',
			'NetCheckScreen.suggestNicReset' => 'Sistem ayarlarında ağ bağdaştırıcısını devre dışı bırakıp yeniden etkinleştirmeyi deneyin',
			'NetCheckScreen.issueNicGatewayUnreachable' => 'LAN\'a bağlı, ancak harici ağ geçidine erişilemiyor (giriş sayfası gerekli veya yönlendirici çevrimdışı)',
			'NetCheckScreen.suggestNicGateway' => 'Yönlendirici durumunu kontrol edin veya web kimlik doğrulamasını tamamlamak için tarayıcıyı açın',
			'NetCheckScreen.issueDnsPollution' => 'Yerel DNS hizmeti yanıt vermiyor; olası DNS zehirlenmesi veya ağ geçidi müdahalesi',
			'NetCheckScreen.suggestDnsReset' => 'Sistem DNS\'ini sıfırlayın veya Wmimo\'da Akıllı Şifreli DNS\'i (DoH/DoT) etkinleştirin',
			'NetCheckScreen.actionFlushDns' => 'Sistem DNS Önbelleğini Temizle',
			'NetCheckScreen.suggestDnsSlow' => 'DNS gecikmesi yüksek; Akıllı Şifreli DNS\'i etkinleştirmeyi düşünün',
			'NetCheckScreen.issueDnsFailed' => 'Yerel DNS çözümlemesi başarısız; alan adları IP adreslerine çözümlenemedi',
			'NetCheckScreen.suggestDnsFlush' => 'DNS önbelleğini temizlemek için tıklayın veya Wmimo ayarlarında şifreli DNS\'i etkinleştirin',
			'NetCheckScreen.issueCorePortConflict' => 'Port çakışması algılandı! Başka bir proxy uygulaması veya servisi portu kullanıyor',
			'NetCheckScreen.suggestCoreChangePort' => 'Diğer proxy istemcilerini tamamen kapatın veya Wmimo ayarlarında bağlantı noktasını değiştirin',
			'NetCheckScreen.actionRestartCore' => 'Çekirdeği Yeniden Başlat',
			'NetCheckScreen.issueCoreStopped' => 'Wmimo çekirdek işlemi şu anda durdurulmuş',
			'NetCheckScreen.suggestCoreStart' => 'Ana ekrandaki bağlan anahtarına tıklayın veya aşağıdaki Çekirdeği Başlat\'a tıklayın',
			'NetCheckScreen.actionStartCore' => 'Çekirdek İşlemini Başlat',
			'NetCheckScreen.issueCoreFrozen' => 'Çekirdek işlemi yanıt vermiyor veya API kimlik doğrulaması uyuşmuyor',
			'NetCheckScreen.suggestCoreRestart' => 'Hizmeti kurtarmak için çekirdeği yeniden başlatın',
			'NetCheckScreen.suggestCoreReinstall' => 'Çekirdeği yeniden başlatmayı veya servis sürücülerini yeniden yüklemeyi deneyin',
			'NetCheckScreen.issueProxyZombie' => 'Artık sistem proxy trafiği etkin olmayan bir porta yönlendiriyor ve internet kesintisine neden oluyor',
			'NetCheckScreen.suggestProxyReset' => 'İnternet erişimini hemen geri yüklemek için aşağıdaki Sistem Proxy\'sini Temizle ve Sıfırla düğmesine tıklayın',
			'NetCheckScreen.actionResetProxy' => 'Sistem Proxy\'sini Temizle ve Sıfırla',
			'NetCheckScreen.issueProxyBlocked' => 'Sistem proxy uygulanamadı, antivirüs veya izin kısıtlamaları nedeniyle engellenmiş olabilir',
			'NetCheckScreen.suggestProxyReapply' => 'Sistem proxy\'sini yeniden kaydetmek ve zorla uygulamak için aşağıya tıklayın',
			'NetCheckScreen.actionReapplyProxy' => 'Sistem Proxy\'sini Yeniden Uygula',
			'NetCheckScreen.issueProxyRead' => 'Sistem proxy ayarları okunurken kritik olmayan istisna oluştu',
			'NetCheckScreen.issueHandshakeBlocked' => 'Geçerli proxy düğümü internete bağlanamıyor; el sıkışma başarısız veya engellendi',
			'NetCheckScreen.suggestHandshakeSwitch' => 'Düğüm kapalı veya erişilemez olabilir; lütfen başka bir düğüme geçin',
			'NetCheckScreen.suggestHandshakeSlow' => ({required Object delay}) => 'Yüksek düğüm gecikmesi (${delay} ms); daha yakın bir düğümü test edip seçmeyi düşünün',
			'NetCheckScreen.suggestHandshakeCheck' => 'Düğüm yapılandırmasını kontrol edin veya gecikme testi hedefini değiştirin',
			'NetCheckScreen.conclusionPerfect' => 'Ağ hattı mükemmel! Tüm ağ düğümleri ve proxy yapılandırmaları tam olarak çalışıyor.',
			'NetCheckScreen.conclusionGood' => 'Ağ hattı genel olarak normal, küçük kritik olmayan gecikme veya uyarılar algılandı.',
			'NetCheckScreen.conclusionWarning' => 'Ağ veya proxy hattında sorunlar algılandı; lütfen aşağıdaki Tek Tıkla Onarım\'ı kullanın.',
			'NetCheckScreen.conclusionCritical' => 'Ciddi ağ engeli! Yerel ağ bağlantısı kesilmiş veya proxy çekirdeği engellenmiş.',
			'NetCheckScreen.valProxyTunActive' => ({required Object mode}) => 'TUN sanal bağdaştırıcısı etkin (${mode})',
			'NetCheckScreen.fakeIpActive' => ({required Object ip}) => 'Fake-IP etkin (${ip})',
			'SpeedTestScreen.title' => 'Hız Testi',
			'SpeedTestScreen.startTest' => 'Testi Başlat',
			'SpeedTestScreen.stopTest' => 'Testi Durdur',
			'SpeedTestScreen.reTest' => 'Tekrar Test Et',
			'SpeedTestScreen.ready' => 'Hazır',
			'SpeedTestScreen.testingPing' => 'Ping ve Jitter Test Ediliyor...',
			'SpeedTestScreen.testingDownload' => 'İndirme Hızı Test Ediliyor...',
			'SpeedTestScreen.testingUpload' => 'Yükleme Hızı Test Ediliyor...',
			'SpeedTestScreen.completed' => 'Test Tamamlandı',
			'SpeedTestScreen.stopped' => 'Durduruldu',
			'SpeedTestScreen.ping' => 'Ping',
			'SpeedTestScreen.jitter' => 'Jitter',
			'SpeedTestScreen.download' => 'İndirme',
			'SpeedTestScreen.upload' => 'Yükleme',
			'SpeedTestScreen.currentProxy' => 'Geçerli Proxy',
			'SpeedTestScreen.directConnection' => 'Doğrudan Mod',
			'SpeedTestScreen.server' => 'Hız Testi Sunucusu',
			'SpeedTestScreen.serverLocation' => 'Sunucu Konumu',
			'SpeedTestScreen.realtimeSpeed' => 'Anlık Hız Grafiği',
			'SpeedTestScreen.peakSpeed' => 'Tepe Hızı',
			'SpeedTestScreen.avgSpeed' => 'Ortalama Hız',
			'SpeedTestScreen.testHistory' => 'Geçmiş',
			'SpeedTestScreen.clearHistory' => 'Geçmişi Temizle',
			'SpeedTestScreen.proxyNotRunningTip' => 'Proxy çekirdeği çalışmıyor. Önce bağlanın veya Doğrudan moda geçin.',
			'SpeedTestScreen.switchToDirect' => 'Doğrudan Kullan',
			'SpeedTestScreen.testFailedNoData' => 'Hız testi başarısız: sunucuya erişilemedi. Ağı kontrol edin veya sunucu değiştirin.',
			'SpeedTestScreen.activeNode' => 'Etkin Çıkış Düğümü',
			'SpeedTestScreen.serverRegionCloudflare' => 'Küresel Anycast CDN',
			'SpeedTestScreen.serverRegionFast' => 'Medya Akışı Omurgası',
			'SpeedTestScreen.serverRegionApple' => 'Apple / Akamai Edge CDN',
			'SpeedTestScreen.serverRegionCachefly' => 'Global Omurga CDN',
			'SpeedTestScreen.gradeS' => 'S Sınıfı',
			'SpeedTestScreen.gradeSDesc' => 'Profesyonel E-Spor / Ultra Akıcı',
			'SpeedTestScreen.gradeA' => 'A Sınıfı',
			'SpeedTestScreen.gradeADesc' => 'Kararlı ve Akıcı / Kusursuz',
			'SpeedTestScreen.gradeB' => 'B Sınıfı',
			'SpeedTestScreen.gradeBDesc' => 'Hafif Gecikme / Günlük Oyun',
			'SpeedTestScreen.gradeC' => 'C Sınıfı',
			'SpeedTestScreen.gradeCDesc' => 'Yüksek Gecikme / Daha İyi Düğüm Gerekli',
			'SpeedTestScreen.stream8k' => '8K Ultra HD',
			'SpeedTestScreen.stream8kDesc' => 'Anında Yükleme / Kayıpsız Kalite',
			'SpeedTestScreen.stream4k' => '4K UHD',
			'SpeedTestScreen.stream4kDesc' => 'Akıcı Oynatma / Dolby Vision',
			'SpeedTestScreen.stream1080pDesc' => 'Full HD / Kesintisiz Oynatma',
			'SpeedTestScreen.streamSd' => 'SD',
			'SpeedTestScreen.streamSdDesc' => 'Hafif Ara Belleğe Alma / Temel Web',
			'SpeedTestScreen.meetingExcellent' => 'Mükemmel',
			'SpeedTestScreen.meetingExcellentDesc' => 'HD Görüntülü Arama / Sıfır Gecikme',
			'SpeedTestScreen.meetingGood' => 'İyi',
			'SpeedTestScreen.meetingGoodDesc' => 'Net ve Kararlı Ses/Görüntü',
			'SpeedTestScreen.meetingFair' => 'Orta',
			'SpeedTestScreen.meetingFairDesc' => 'Yavaş Yükleme / Ses Önerilir',
			'SpeedTestScreen.reportTitle' => 'Wmimo Hız Testi Raporu',
			'SpeedTestScreen.reportTestNode' => 'Test Düğümü',
			'SpeedTestScreen.reportModeProxy' => 'Proxy',
			'SpeedTestScreen.reportModeDirect' => 'Doğrudan',
			'SpeedTestScreen.reportGaming' => 'Oyun',
			'SpeedTestScreen.reportStreaming' => 'Akış',
			'SpeedTestScreen.reportMeeting' => 'Video Konferans',
			'SpeedTestScreen.reportTestTime' => 'Test Zamanı',
			'loginScreen.login' => 'Giriş Yap',
			'loginScreen.register' => 'Hesap Oluştur',
			'loginScreen.forgotPassword' => 'Şifremi Unuttum',
			'loginScreen.provider' => 'Sağlayıcı',
			'loginScreen.providerName' => '${_root.loginScreen.provider} Kodu/Takma Adı/URL',
			'loginScreen.providerNameRequired' => 'Lütfen ${_root.loginScreen.provider} kodu/takma adı/URL girin',
			'loginScreen.account' => 'Hesap',
			'loginScreen.accountRequired' => 'Lütfen hesap girin',
			'loginScreen.email' => 'E-posta',
			'loginScreen.emailRequired' => 'Lütfen e-posta adresini girin',
			'loginScreen.password' => 'Şifre',
			'loginScreen.passwordRequired' => 'Lütfen şifreyi girin',
			'loginScreen.validEmailRequired' => 'Lütfen geçerli bir e-posta adresi girin',
			'loginScreen.passwordMinLength' => ({required Object minLength}) => 'Şifre en az ${minLength} karakter olmalıdır',
			'loginScreen.unsupportedProvider' => 'Desteklenmeyen ${_root.loginScreen.provider}',
			'loginScreen.unsupportedProviderType' => 'Desteklenmeyen ${_root.loginScreen.provider} türü',
			'loginScreen.unActivedProvider' => 'Giriş özelliği etkinleştirilmedi',
			'loginScreen.providerLoginSupportRequired' => ({required Object p}) => 'Lütfen sağlayıcı kodunu/takma adını ${_root.loginScreen.provider} kaynağınızdan isteyin.\n${_root.loginScreen.provider} entegrasyonu için lütfen şuraya bakın: ${p}',
			'loginScreen.providerDisclaimer' => 'Sorumluluk Reddi: ${_root.loginScreen.provider} üçüncü taraf bir hizmettir ve bu uygulamayla bağlantılı değildir',
			'loginScreen.createSessionFailed' => 'Oturum oluşturulamadı, sağlayıcıyı veya hesabı kontrol edin',
			'main.tray.menuOpen' => 'Pencereyi Göster',
			'main.tray.menuExit' => 'Çıkış',
			'main.tray.coreDisconnected' => 'Bağlı Değil',
			'main.tray.coreRunning' => 'Bağlı',
			'main.tray.startProxy' => 'Bağlan',
			'main.tray.stopProxy' => 'Bağlantıyı Kes',
			'main.tray.restartCore' => 'Çekirdeği Yeniden Başlat',
			'main.tray.systemProxyItem' => 'Sistem Proxy',
			'main.tray.tunModeItem' => 'TUN Modu',
			'main.tray.outboundMode' => 'Proxy Modu',
			'main.tray.modeRule' => 'Kural',
			'main.tray.modeGlobal' => 'Global',
			'main.tray.modeDirect' => 'Doğrudan',
			'main.tray.profilesMenu' => 'Profiller',
			'main.tray.updateAllProfiles' => 'Tüm Profilleri Güncelle',
			'main.tray.proxyNodes' => 'Proxy Düğümleri',
			'main.tray.tools' => 'Araçlar',
			'main.tray.copyProxyCmd' => 'Proxy Komutunu Kopyala',
			'main.tray.delayTestAll' => 'Tüm Düğümlerin Hızını Test Et',
			'main.tray.openDashboard' => 'Panoyu Aç',
			'main.tray.resetSystemProxy' => 'Ağı Onar / Sistem Proxy\'sini Sıfırla',
			'main.tray.copyCmdPowerShell' => 'PowerShell Komutu',
			'main.tray.copyCmdCmd' => 'CMD Komutu',
			'main.tray.copyCmdBash' => 'Bash/Zsh Komutu',
			'meta.enable' => 'Etkinleştir',
			'meta.disable' => 'Devre Dışı Bırak',
			'meta.open' => 'Aç',
			'meta.close' => 'Kapat',
			'meta.quit' => 'Çık',
			'meta.add' => 'Ekle',
			'meta.addSuccess' => 'Başarıyla eklendi',
			'meta.addFailed' => ({required Object p}) => 'Ekleme başarısız: ${p}',
			'meta.remove' => 'Kaldır',
			'meta.removeConfirm' => 'Silmek istediğinizden emin misiniz?',
			'meta.edit' => 'Düzenle',
			'meta.view' => 'Görüntüle',
			'meta.remark' => 'Açıklama',
			'meta.byDefault' => 'Varsayılan',
			'meta.editRemark' => 'Açıklamayı Düzenle',
			'meta.more' => 'Daha Fazla',
			'meta.tips' => 'Bilgi',
			'meta.selectAll' => 'Tümünü Seç',
			'meta.copy' => 'Kopyala',
			'meta.paste' => 'Yapıştır',
			'meta.cut' => 'Kes',
			'meta.save' => 'Kaydet',
			'meta.ok' => 'Tamam',
			'meta.cancel' => 'İptal',
			'meta.faq' => 'SSS',
			'meta.doc' => 'Belge',
			'meta.htmlTools' => 'HTML Araç Seti',
			'meta.download' => 'İndir',
			'meta.loading' => 'Yükleniyor...',
			'meta.days' => 'Gün',
			'meta.hours' => 'Saat',
			'meta.minutes' => 'Dakika',
			'meta.seconds' => 'Saniye',
			'meta.milliseconds' => 'Milisaniye',
			'meta.protocol' => 'Protokol',
			'meta.search' => 'Ara',
			'meta.custom' => 'Özel',
			'meta.connect' => 'Bağlan',
			'meta.disconnect' => 'Bağlantıyı Kes',
			'meta.connected' => 'Bağlı',
			'meta.disconnected' => 'Bağlı Değil',
			'meta.connecting' => 'Bağlanıyor',
			'meta.connectTimeout' => 'Bağlantı Zaman Aşımı',
			'meta.timeout' => 'Zaman Aşımı',
			'meta.timeoutDuration' => 'Zaman Aşımı Süresi',
			'meta.latency' => 'Gecikme',
			'meta.latencyTest' => 'Gecikme Testi',
			'meta.networkCheck' => 'Ağ Kontrolü',
			'meta.speedTest' => 'Hız Testi',
			'meta.language' => 'Dil',
			'meta.next' => 'İleri',
			'meta.done' => 'Bitti',
			'meta.apply' => 'Uygula',
			'meta.refresh' => 'Yenile',
			'meta.retry' => 'Tekrar denensin mi?',
			'meta.update' => 'Güncelle',
			'meta.updateInterval' => 'Güncelleme aralığı',
			'meta.updateFailed' => ({required Object p}) => 'Güncelleme başarısız: ${p}',
			'meta.updateInterval5mTips' => 'En az: 5 dk',
			'meta.updateIntervalPreferByProfile' => 'Sağlayıcı ayarlarını tercih et',
			'meta.none' => 'Yok',
			'meta.reset' => 'Sıfırla',
			'meta.resetConfirm' => 'Tüm uygulama ayarlarını sıfırlamak istediğinizden emin misiniz?',
			'meta.resetSuccess' => 'Uygulama ayarları varsayılanlara sıfırlandı',
			'meta.resetCoreConfirm' => 'Çekirdek ayarlarını ve geçersiz kılma yapılandırmalarını sıfırlamak istediğinizden emin misiniz?',
			'meta.resetCoreSuccess' => 'Çekirdek ayarları varsayılanlara sıfırlandı',
			'meta.authentication' => 'Kimlik Doğrulama',
			'meta.submit' => 'Gönder',
			'meta.user' => 'Kullanıcı',
			'meta.account' => 'Hesap',
			'meta.password' => 'Şifre',
			'meta.decryptPassword' => 'Şifre Çözme Parolası',
			'meta.required' => 'Gerekli',
			'meta.go' => 'Devam Et',
			'meta.sudoPassword' => 'sudo şifresi (TUN modu için gerekli)',
			'meta.other' => 'Diğer',
			'meta.dns' => 'DNS',
			'meta.url' => 'URL',
			'meta.urlInvalid' => 'Geçersiz URL',
			'meta.urlCannotEmpty' => 'Bağlantı boş olamaz',
			'meta.urlTooLong' => 'URL çok uzun (>8182)',
			'meta.copyUrl' => 'Bağlantıyı Kopyala',
			'meta.openUrl' => 'Bağlantıyı Aç',
			'meta.shareUrl' => 'Bağlantıyı Paylaş',
			'meta.coreSettingTips' => 'Not: Yapılandırmayı değiştirdikten sonra geçerli olması için yeniden bağlanmanız gerekir',
			'meta.overwrite' => 'Geçersiz Kıl',
			'meta.overwriteCustom' => 'Özel Geçersiz Kılma',
			'meta.overwriteAppend' => 'Geçersiz Kılma Ekle',
			'meta.overwriteTips' => 'Orijinal Profil <- Özel Geçersiz Kılma <- Uygulama Geçersiz Kılması',
			'meta.noOverwrite' => 'Geçersiz kılma',
			'meta.overwriteSettings' => 'Geçersiz Kılma Ayarları',
			'meta.diversionTemplates' => 'Yönlendirme Şablonları',
			'meta.ruleProviders' => 'Kural Setleri (RuleSet)',
			'meta.ruleTemplates' => 'Kural Şablonları',
			'meta.proxyGroupsTemplates' => 'Grup Şablonları',
			'meta.proxyGroups' => 'Proxy Grupları',
			'meta.proxyNodeList' => 'Proxy Düğüm Listesi',
			'meta.proxyNodeFailure' => ({required Object p}) => 'Aşağıdaki proxy düğümlerinin süresi doldu ve otomatik olarak kaldırıldı: ${p}',
			'meta.externalController' => 'Harici Denetleyici',
			'meta.secret' => 'Gizli Anahtar',
			'meta.tcpConcurrent' => 'TCP Eşzamanlı El Sıkışma',
			'meta.globalClientFingerprint' => 'TLS Genel Parmak İzi',
			'meta.allowLanAccess' => 'LAN cihaz erişimi',
			'meta.mixedPort' => 'Karma Proxy Portu',
			'meta.logLevel' => 'Günlük Düzeyi',
			'meta.findProcessMode' => 'İşlem Bulma Modu',
			'meta.tcpkeepAliveInterval' => 'TCP Canlı Tutma Aralığı',
			'meta.delayTestUrl' => 'Gecikme Testi URL\'si',
			'meta.delayTestTimeout' => 'Gecikme Testi Zaman Aşımı (ms)',
			'meta.tun' => 'TUN',
			'meta.ntp' => 'NTP',
			'meta.tls' => 'TLS',
			'meta.geo' => 'GEO',
			'meta.geoDownloadByProxy' => 'Geo Kural Setini proxy üzerinden indir',
			'meta.geoRulesetTips' => 'Geosite/Geoip ilgili RuleSet\'e dönüştürülecektir',
			'meta.asnNotSupportInIosTips' => 'iOS sistem bellek sınırlamaları nedeniyle, IP-ASN ve SRC-IP-ASN kuralları iOS\'ta yoksayılacaktır.',
			'meta.sniffer' => 'Sniffer',
			'meta.userAgent' => 'UserAgent',
			'meta.launchAtStartup' => 'Başlangıçta Çalıştır',
			'meta.launchAtStartupRunAsAdmin' => 'Lütfen Wmimo\'yu yönetici olarak yeniden başlatın',
			'meta.launchAtStartupMacTips' => 'Bir kullanıcı LaunchAgent\'ı (~/Library/LaunchAgents) kaydeder. macOS 13+ sürümünde otomatik olarak başlamazsa, Sistem Ayarları → Genel → Oturum Açma Öğeleri bölümünden Wmimo\'ya izin verin.',
			'meta.launchAtStartupLinuxTips' => 'Bir XDG otomatik başlatma girişi (~/.config/autostart) yazar. AppImage kullanıyorsanız, AppImage dosyasını kalıcı bir konumda tutun.',
			'meta.launchAtStartupOpenSystemSettings' => 'Otomatik Başlatma Girişini Yönet',
			'meta.launchAtStartupMacTranslocationError' => 'Wmimo geçici bir macOS App Translocation yolundan çalışıyor. Başlangıçta Çalıştır\'ı etkinleştirmeden önce lütfen Wmimo.app dosyasını Uygulamalar klasörüne taşıyın.',
			'meta.tunModeRunAsAdmin' => 'TUN modu sistem yönetici izinleri gerektirir, lütfen uygulamayı yönetici olarak yeniden başlatın',
			'meta.tunSwitchToSystemProxy' => 'Bağlanmaya devam etmek için geçici olarak [Sistem Proxy Modu]\'na geçmek ister misiniz?',
			'meta.tunCreateAdapterFailedAdmin' => 'TUN sanal bağdaştırıcısı oluşturulamadı: Erişim engellendi.\nTUN modu yönetici ayrıcalıkları gerektirir. Lütfen sağ tıklayıp [Yönetici olarak çalıştır]\'ı seçin veya ana ekrandan/çekirdek ayarlarından TUN modunu kapatıp sistem proxy kullanarak bağlanın.',
			'meta.portableMode' => 'Taşınabilir Mod',
			'meta.portableModeDisableTips' => 'Taşınabilir moddan çıkmak için lütfen [Wmimo]\'dan çıkın ve [wmimo.exe] ile aynı dizindeki [portable] klasörünü manuel olarak silin',
			'meta.systemProxy' => 'Sistem Proxy',
			'meta.autoConnectAfterLaunch' => 'Başlatıldıktan Sonra Otomatik Bağlan',
			'meta.autoConnectAtBoot' => 'Sistem Başlangıcında Otomatik Bağlan',
			'meta.autoConnectAtBootTips' => 'Sistem desteği gereklidir; bazı sistemlerde [otomatik başlatma] da etkinleştirilmelidir.',
			'meta.hideAfterLaunch' => 'Başlatıldıktan sonra pencereyi gizle',
			'meta.autoSetSystemProxy' => 'Bağlandığında Sistem Proxy\'sini Otomatik Ayarla',
			'meta.bypassSystemProxy' => 'Sistem proxy\'sini atlamasına izin verilen alan adları',
			'meta.excludeFromRecent' => '[Son Görevler]\'den gizle',
			'meta.wakeLock' => 'Uyanık Kalma Kilidi',
			'meta.hideVpn' => 'VPN Simgesini Gizle',
			'meta.hideVpnTips' => 'IPv6\'yı etkinleştirmek bu işlevin başarısız olmasına neden olur',
			'meta.hideDockIcon' => 'Dock Simgesini Gizle',
			'meta.showTrayTraffic' => 'Sistem tepsisinde trafik bilgisini göster',
			'meta.website' => 'Web Sitesi',
			'meta.homePage' => 'Ana Sayfa',
			'meta.rule' => 'Kural',
			'meta.global' => 'Global',
			'meta.direct' => 'Doğrudan',
			'meta.block' => 'Engelle',
			'meta.qrcode' => 'QR Kodu',
			'meta.qrcodeTooLong' => 'Metin görüntülenemeyecek kadar uzun',
			'meta.qrcodeShare' => 'QR Kodu Paylaş',
			'meta.textToQrcode' => 'Metinden QR Koda',
			'meta.qrcodeScan' => 'QR Kod Tara',
			'meta.qrcodeScanResult' => 'Tarama Sonucu',
			'meta.qrcodeScanFromImage' => 'Görüntüden Tara',
			'meta.qrcodeScanFromClipboard' => 'Panodan',
			'meta.qrcodeRecognized' => 'QR Kod Tanındı',
			'meta.qrcodeDropHint' => 'Ekran yakalamak veya bir görüntü seçmek için yukarıdaki düğmelere tıklayın',
			'meta.confirmImport' => 'İçe Aktarmayı Onayla',
			'meta.reScan' => 'Tekrar Tara',
			'meta.qrcodeScanResultFailed' => 'Görüntü ayrıştırılamadı, lütfen ekran görüntüsünün geçerli bir QR kodu olduğundan emin olun',
			'meta.qrcodeScanResultEmpty' => 'Tarama Sonucu boş',
			'meta.screenshot' => 'Ekran Görüntüsü',
			'meta.backupAndSync' => 'Yedekleme ve Eşitleme',
			'meta.importSuccess' => 'İçe Aktarma Başarılı',
			'meta.rewriteConfirm' => 'Bu dosya mevcut yerel yapılandırmanın üzerine yazacaktır. Devam etmek istiyor musunuz?',
			'meta.importAndExport' => 'İçe ve Dışa Aktar',
			'meta.import' => 'İçe Aktar',
			'meta.importFromUrl' => 'URL\'den İçe Aktar',
			'meta.export' => 'Dışa Aktar',
			'meta.send' => 'Gönder',
			'meta.receive' => 'Al',
			'meta.sendConfirm' => 'Gönderme onaylansın mı?',
			'meta.continueConnectConfirm' => 'Bağlanmaya devam edilsin mi?',
			'meta.termOfUse' => 'Hizmet Şartları',
			'meta.privacyPolicy' => 'Gizlilik Politikası',
			'meta.log' => 'Günlük',
			'meta.coreLog' => 'Çekirdek Günlükleri',
			'meta.core' => 'Çekirdek',
			'meta.help' => 'Yardım',
			'meta.tutorial' => 'Öğretici',
			'meta.board' => 'Pano',
			'meta.boardOnline' => 'Çevrimiçi Panoyu Kullan',
			'meta.boardOnlineUrl' => 'Çevrimiçi Pano URL\'si',
			'meta.boardLocalPort' => 'Yerel Pano Portu',
			'meta.connections' => 'Bağlantılar',
			'meta.closeAllConnections' => 'Tüm Bağlantıları Kapat',
			'meta.searchConnections' => 'Bağlantı ara (Alan Adı/IP/Kural/İşlem)',
			'meta.noFilterResults' => 'Eşleşen bağlantı yok',
			'meta.searchRules' => 'Kural ara (Tür/İçerik/Proxy)',
			'meta.searchProfiles' => 'Profil ara (Ad/URL/Açıklama)',
			'meta.searchProxies' => 'Proxy ara (Ad/Bölge/Regex)',
			'meta.noMatchingProfiles' => 'Eşleşen profil bulunamadı',
			'meta.rules' => 'Yönlendirme Kuralları',
			'meta.clear' => 'Temizle',
			'meta.copySuccess' => 'Panoya kopyalandı',
			'meta.alwayOnVPN' => 'Her Zaman Açık Bağlantı',
			'meta.disableFontScaler' => 'Yazı tipi ölçeklendirmeyi devre dışı bırak (Yeniden başlatınca geçerli olur)',
			'meta.autoOrientation' => 'Ekranla birlikte döndür',
			'meta.restartTakesEffect' => 'Yeniden başlatınca geçerli olur',
			'meta.reconnectTakesEffect' => 'Yeniden bağlanınca geçerli olur',
			'meta.runtimeProfile' => 'Çalışma Zamanı Profili',
			'meta.willCompleteAfterRebootInstall' => 'Sistem uzantısı kurulumunu tamamlamak için lütfen cihazınızı yeniden başlatın',
			'meta.willCompleteAfterRebootUninstall' => 'Sistem uzantısı kaldırma işlemini tamamlamak için lütfen cihazınızı yeniden başlatın',
			'meta.requestNeedsUserApproval' => '1. Lütfen [Sistem Ayarları]-[Gizlilik ve Güvenlik] bölümünde Wmimo\'nun sistem uzantıları yüklemesine [İzin Ver]\n2. [Sistem Ayarları]-[Genel]-[Oturum Açma Öğeleri ve Uzantılar]-[Ağ Uzantısı] bölümünde [wmimoServiceSE]\'yi etkinleştirin\nTamamlandıktan sonra yeniden bağlanın',
			'meta.FullDiskAccessPermissionRequired' => 'Lütfen [Sistem Ayarları]-[Gizlilik ve Güvenlik]-[Tam Disk Erişimi] bölümünde wmimoServiceSE iznini etkinleştirin ve yeniden bağlanın.',
			'meta.proxy' => 'Proxy',
			'meta.theme' => 'Tema',
			'meta.themeLight' => 'Açık',
			'meta.themeDark' => 'Koyu',
			'meta.themeSystem' => 'Sistem',
			'meta.tvMode' => 'TV Modu',
			'meta.autoUpdate' => 'Otomatik Güncelleme',
			'meta.updateChannel' => 'Otomatik Güncelleme Kanalı',
			'meta.onlineCustomerService' => 'Çevrimiçi Müşteri Hizmetleri',
			'meta.subscriptionChannel' => 'Abonelik Kanalı',
			'meta.hasNewVersion' => ({required Object p}) => '${p} Sürümünü Güncelle',
			'meta.autoDownloadPkg' => 'Güncelleme Paketlerini Otomatik İndir',
			'meta.devOptions' => 'Geliştirici Seçenekleri',
			'meta.joinUs' => 'Bize Katılın',
			'meta.about' => 'Hakkında',
			'meta.name' => 'Ad',
			'meta.version' => 'Sürüm',
			'meta.notice' => 'Bildirim',
			'meta.sort' => 'Yeniden Sırala',
			'meta.recommended' => 'Önerilen',
			'meta.innerError' => ({required Object p}) => 'Dahili Hata: ${p}',
			'meta.share' => 'Paylaş',
			'meta.importFromClipboard' => 'Panodan İçe Aktar',
			'meta.exportToClipboard' => 'Panoya Dışa Aktar',
			'meta.server' => 'Sunucu',
			'meta.port' => 'Port',
			'meta.donate' => 'Bağış Yap',
			'meta.setting' => 'Ayarlar',
			'meta.settingCore' => 'Çekirdek Ayarları',
			'meta.settingApp' => 'Uygulama Ayarları',
			'meta.coreOverwrite' => 'Çekirdek Geçersiz Kılma',
			'meta.iCloud' => 'iCloud',
			'meta.webdav' => 'WebDAV',
			'meta.lanSync' => 'LAN Eşitleme',
			'meta.lanSyncNotQuitTips' => 'Eşitleme tamamlanmadan bu arayüzden çıkmayın',
			'meta.deviceNoSpace' => 'Yeterli disk alanı yok',
			'meta.hideSystemApp' => 'Sistem Uygulamalarını Gizle',
			'meta.hideAppIcon' => 'Uygulama Simgelerini Gizle',
			'meta.openDir' => 'Dosya Dizinini Aç',
			'meta.type' => 'Tür',
			_ => null,
		} ?? switch (path) {
			'meta.fileChoose' => 'Dosya Seç',
			'meta.filePathCannotEmpty' => 'Dosya yolu boş olamaz',
			'meta.fileNotExist' => ({required Object p}) => 'Dosya mevcut değil: ${p}',
			'meta.fileTypeInvalid' => ({required Object p}) => 'Geçersiz dosya türü: ${p}',
			'meta.uwpExemption' => 'UWP Ağ Yalıtımı İstisnaları',
			'meta.getProfile' => 'Abonelik Al',
			'meta.buyProfile' => 'Abonelik Satın Al',
			'meta.addProfile' => 'Abonelik Ekle',
			'meta.myProfiles' => 'Abonelikler',
			'meta.profileEdit' => 'Profili Düzenle',
			'meta.profileNeedActive' => 'Lütfen önce bu profili geçerli profil olarak ayarlayın, ardından başlatın/yeniden bağlanın',
			'meta.profileDownloadBackupChannel' => 'Yedek indirme kanalını etkinleştir',
			'meta.profileDownloadBackupChannelTips' => 'Wmimo tarafından sağlanan proxy indirme kanalı (hiçbir bilgi saklanmaz)',
			'meta.profileEditReloadAfterProfileUpdate' => 'Profil güncellemesinden sonra yeniden yükle',
			'meta.profileRulesAppendApplePush' => 'Apple Anlık Bildirim kurallarını ekle',
			'meta.profileRulesAppendProxyTips' => 'Kurallar otomatik olarak orijinal yapılandırmadaki [proxy-groups] içinde [url-test] veya [select] türündeki ilk proxy\'ye ayarlanacaktır',
			'meta.profileImport' => 'Profil İçe Aktar',
			'meta.profileAddUrlOrContent' => 'Abonelik URL\'si Ekle',
			'meta.profileUrlOrContent' => 'Abonelik URL\'si / İçerik',
			'meta.profileUrlOrContentHit' => 'Abonelik URL\'si veya İçerik [Gerekli]',
			'meta.profileUrlOrContentCannotEmpty' => 'Abonelik URL\'si veya içerik boş olamaz',
			'meta.overview' => 'Genel Bakış',
			'meta.trafficStats' => 'Trafik İstatistikleri',
			'meta.realtimeMonitor' => 'Anlık İzleyici',
			'meta.realtimeUpload' => 'Anlık Yükleme',
			'meta.realtimeDownload' => 'Anlık İndirme',
			'meta.sessionUpload' => 'Oturum Yüklemesi',
			'meta.sessionDownload' => 'Oturum İndirmesi',
			'meta.planUsage' => 'Plan Kullanımı',
			'meta.memoryUsage' => 'Bellek',
			'meta.remaining' => 'Kalan',
			'meta.expireTime' => 'Bitiş Zamanı',
			'meta.tunMode' => 'TUN Modu',
			'meta.daysAgo' => ({required Object p}) => '${p} gün önce',
			'meta.hoursAgo' => ({required Object p}) => '${p} saat önce',
			'meta.lessThanOneHourAgo' => '< 1 saat önce',
			'meta.inUse' => 'Kullanımda',
			'meta.remoteSubscription' => 'Uzak Abonelik',
			'meta.noTrafficData' => 'Kullanım istatistiği sağlanmadı',
			'meta.localProfile' => 'Yerel Dosya',
			'meta.viewYamlConfig' => 'YAML Yapılandırmasını Görüntüle',
			'meta.editYamlConfig' => 'YAML Yapılandırmasını Düzenle',
			'meta.copySubscriptionUrl' => 'Abonelik URL\'sini Kopyala',
			'meta.qrCode' => 'QR Kodu',
			'meta.deleteProfile' => 'Profili Sil',
			'meta.noProfilesYet' => 'Henüz Abonelik Yok',
			'meta.addProfilePrompt' => 'Bir URL eklemek veya dosya içe aktarmak için sağ üstteki + düğmesine tıklayın',
			'meta.subscriptionUrlCopied' => 'Abonelik URL\'si panoya kopyalandı',
			'meta.autoGroupTip' => ({required Object group, required Object type}) => '[${group}] otomatik bir politika grubudur (${type}) ve gecikmeye/erişilebilirliğe göre düğümleri otomatik olarak seçer. Manuel düğüm seçmek için lütfen manuel politika gruplarından değiştirin.',
			'meta.switchNodeFailed' => ({required Object p}) => 'Düğüm değiştirilemedi: ${p}',
			'meta.nodeSelected' => ({required Object p}) => 'Seçilen düğüm: ${p}',
			'meta.startingCoreAndTesting' => 'Çekirdek başlatılıyor ve gecikme test ediliyor...',
			'meta.chartMinutes' => ({required Object p}) => '${p} dk',
			'meta.chartUpload' => 'Yükleme',
			'meta.chartDownload' => 'İndirme',
			'meta.author' => 'Yazar',
			'meta.githubRepo' => 'Açık Kaynak Deposu',
			'meta.openSourceLicense' => 'Lisans',
			'meta.submitFeedback' => 'Geri Bildirim ve Sorunlar',
			'meta.copiedToClipboard' => 'Panoya kopyalandı',
			'meta.autoScrollEnabled' => 'Otomatik kaydırma etkin',
			'meta.autoScrollDisabled' => 'Otomatik kaydırma devre dışı',
			'meta.pauseLogs' => 'Canlı günlükleri duraklat',
			'meta.resumeLogs' => 'Canlı günlükleri sürdür',
			'meta.scrollToLatest' => 'En son kayda git',
			'meta.scrollToBottom' => 'En alta kaydır',
			'meta.newLogsCount' => ({required Object p}) => '(${p} yeni günlük)',
			'meta.copiedLogContent' => 'Günlük içeriği kopyalandı',
			'meta.copyLog' => 'Günlüğü Kopyala',
			'meta.noLogsPrompt' => 'Henüz günlük yok. Proxy başlatıldıktan sonra çekirdek günlükleri burada görünecektir.',
			'meta.searchLogsHint' => ' (IP, Alan Adı, Kural, Hata...)',
			'meta.offlinePreviewPrompt' => 'Çevrimdışı önizleme modu. Yönlendirmeyi ve gecikme testini etkinleştirmek için proxy\'yi başlatın.',
			'meta.manualSelect' => 'Manuel',
			'meta.autoSelect' => 'Otomatik Seçim',
			'meta.speedTestGroup' => 'Grup Gecikmesini Test Et',
			'meta.pause' => 'Duraklat',
			'meta.resume' => 'Sürdür',
			'meta.ipInfo' => 'IP Bilgisi',
			'meta.ipFetching' => 'IP bilgisi alınıyor...',
			'meta.ipCopied' => 'IP adresi panoya kopyalandı',
			'meta.ipLocation' => 'Konum',
			'meta.ipIsp' => 'Sağlayıcı',
			'meta.ipTapToFetch' => 'IP bilgisini almak için dokunun',
			'meta.ipProxy' => 'Proxy Çıkışı',
			'meta.ipDirect' => 'Yerel Doğrudan',
			'meta.ipAsn' => 'ASN',
			'meta.ipOrg' => 'Kuruluş',
			'meta.ipTimezone' => 'Saat Dilimi',
			'meta.ipCoordinates' => 'Koordinatlar',
			'meta.ipMoreDetails' => 'Daha Fazla Ayrıntı',
			'meta.ipLessDetails' => 'Daralt',
			'meta.collapseAll' => 'Tüm Grupları Daralt',
			'meta.expandAll' => 'Tüm Grupları Genişlet',
			'meta.donateTitle' => 'Wmimo\'yu Destekle',
			'meta.donateThankYou' => 'Wmimo ücretsiz ve açık kaynaklıdır. Ağ deneyiminizi daha akıcı hale getiriyorsa, desteğiniz sürekli geliştirme ve bakımı sürdürmeye yardımcı olur.',
			'meta.tokenCurrency' => 'Token',
			'meta.networkChain' => 'Ağ',
			'meta.depositAddress' => 'APTOS Yatırma Adresi',
			'meta.clickToCopy' => 'Kopyalamak için tıklayın',
			'meta.copyAddressBtn' => 'Adresi Kopyala',
			'meta.donateAddressCopied' => 'Adres kopyalandı. Desteğiniz için teşekkür ederiz.',
			'meta.donateTip' => 'Lütfen transfer etmeden önce seçilen ağın APTOS olduğundan emin olun. Bybit ve herhangi bir Aptos cüzdanı ile uyumludur.',
			'meta.qrcodeParsing' => 'QR kodu ayrıştırılıyor...',
			'meta.qrcodeNotFound' => 'QR kodu algılanmadı',
			'meta.qrcodeSupportHint' => 'Abonelik, düğüm ve yapılandırma QR kodlarını destekler',
			'meta.qrcodeCameraHint' => 'Otomatik tarama için QR kodunu çerçevenin içine hizalayın',
			'meta.flashlight' => 'El Feneri',
			'meta.screenshotDesc' => 'Ekran yakala',
			'meta.fromImageDesc' => 'Yerel görüntü',
			'meta.fromClipboardDesc' => 'Panoyu oku',
			'meta.errorPrompt' => 'Hata',
			'meta.copied' => 'Kopyalandı',
			'meta.sortAndFilterNodes' => 'Düğümleri Sırala ve Filtrele',
			'meta.sortOptions' => 'Sıralama Seçenekleri',
			'meta.sortDefault' => 'Varsayılan',
			'meta.sortLatency' => 'Gecikmeye Göre',
			'meta.sortName' => 'Ad A-Z',
			'meta.sortRegion' => 'Bölge',
			'meta.filterOptions' => 'Filtre Seçenekleri',
			'meta.portableUpdateTip' => ({required Object version}) => 'Taşınabilir mod algılandı:\nTaşınabilir modda uygulama içi otomatik güncelleme desteklenmez. Lütfen depodan en son taşınabilir ZIP dosyasını indirin ve üzerine yazarak çıkarın.\n\nSon sürüm: v${version}',
			'meta.portableModeTipTitle' => 'Taşınabilir Mod Bildirimi',
			'meta.noNodesToSpeedTest' => 'Test edilecek kullanılabilir düğüm yok',
			'meta.alreadyLatestVersion' => ({required Object version}) => 'Zaten en son sürüm (v${version})',
			'meta.checkUpdateFailed' => 'Güncellemeler kontrol edilemedi, lütfen ağ bağlantınızı kontrol edin',
			'meta.hideTimeoutNodes' => 'Zaman Aşımına Uğrayan ve Çevrimdışı Düğümleri Gizle',
			'meta.hideTimeoutNodesDesc' => 'Erişilemeyen düğümleri otomatik olarak filtrele',
			'meta.speedtestScenario' => 'Hız Testi Hedef Senaryosu',
			'meta.speedtestScenarioSwitch' => 'Hız Testi Hedef Senaryosu',
			'meta.speedtestScenarioDesc' => 'Gerçek bağlantıyı ve gecikmeyi test etmek için hedefler seçin',
			'meta.speedtestAllNodes' => 'Tüm Düğümleri Test Et',
			'meta.retestTimeoutNodes' => 'Zaman Aşımına Uğrayan Düğümleri Tekrar Test Et',
			'meta.switchedTargetScenario' => ({required Object target}) => 'Hedef senaryo değiştirildi: ${target}',
			'meta.notTested' => 'Test edilmedi',
			'meta.timeoutOrFailed' => 'Zaman Aşımı / Erişilemiyor',
			'meta.identifiedRegion' => 'Bölge',
			'meta.nodeProtocol' => 'Protokol',
			'meta.currentLatency' => 'Gecikme',
			'meta.testScenario' => 'Test Senaryosu',
			'meta.belongsToGroup' => 'Grup',
			'meta.copyNodeName' => 'Adı Kopyala',
			'meta.nodeNameCopied' => 'Düğüm adı kopyalandı',
			'meta.testSingleNode' => 'Düğümü Test Et',
			'meta.selectThisNode' => 'Düğümü Seç',
			'meta.allNodesNormal' => 'Tüm düğümler kullanılabilir, yeniden test gerekmiyor',
			'meta.customUrlPrompt' => 'Özel URL (örn. http://...)',
			'meta.customTarget' => 'Özel Hedef',
			'meta.downloadFailedTip' => 'Güncelleme paketi indirilemedi. Lütfen ağı kontrol edin veya web sitesinden indirin.',
			'meta.discoveredNewVersion' => ({required Object version}) => 'Yeni sürüm keşfedildi: v${version}',
			'meta.preparingUpdate' => 'Güncelleme başlatılmaya hazırlanıyor...',
			'meta.downloadingPackage' => 'Güncelleme paketi indiriliyor, lütfen bekleyin...',
			'meta.downloadUpdateNow' => 'Güncellemeyi Şimdi İndir',
			'meta.downloadFromWeb' => 'Web Sitesinden İndir',
			'meta.switchSource' => 'Değiştir',
			'meta.serverSwitch' => 'Hız Testi Sunucusu',
			'meta.autoDetectBest' => 'En İyiyi Otomatik Algıla',
			'meta.serverSwitchDesc' => 'Bağlantıyı test etmek için CDN veya özel hedef seçin',
			'meta.autoSelectedBest' => ({required Object server, required Object ping}) => 'En iyi sunucu otomatik seçildi: ${server} (${ping} ms)',
			'meta.networkGradeTitle' => 'Ağ Kalite Puanı',
			'meta.copyReport' => 'Raporu Kopyala',
			'meta.reportCopied' => 'Rapor panoya kopyalandı, paylaşıma hazır',
			'meta.gamingExperience' => 'Oyun',
			'meta.streamingExperience' => 'Akış',
			'meta.meetingExperience' => 'Konferans',
			'meta.customSpeedtestUrl' => 'Özel indirme URL\'si (https://...)',
			'meta.customSpeedtestSource' => 'Özel Sunucu',
			'meta.userSpecifiedUrl' => 'Kullanıcı Tarafından Belirlenen URL',
			'meta.cannotBeEmpty' => ({required Object item}) => '${item} boş olamaz',
			'meta.alreadyExists' => ({required Object item}) => '${item} zaten mevcut',
			'meta.installFailedWithCode' => ({required Object installer, required Object code}) => '${installer} yüklenemedi, çıkış kodu: ${code}',
			'meta.resetSystemProxy' => 'Ağı Onar / Sistem Proxy\'sini Sıfırla',
			'meta.resetSystemProxyDesc' => 'Anormal çıkışlardan sonraki çevrimdışı sorunları gidermek için artık sistem proxy ayarlarını temizleyin ve ağı yenileyin',
			'meta.resetSystemProxySuccess' => 'Sistem proxy temizlendi ve sıfırlandı, ağ geri yüklendi',
			'meta.networkDiagnostics' => 'Ağ Tanılama ve Otomatik Onarım',
			'meta.networkDiagnosticsDesc' => 'Tek tıkla onarımla ağ arabirimini, DNS\'i, çekirdek portlarını ve proxy sağlığını tanılayın',
			'meta.sortLatencyDesc' => 'En Yüksek Gecikme',
			'meta.sortNameDesc' => 'Ad Z-A',
			'meta.sortMultiplier' => 'En Düşük Çarpan',
			'meta.uwpLoopback' => 'UWP Loopback İstisna Aracı',
			'meta.uwpLoopbackDesc' => 'Microsoft Store, Xbox, Minecraft ve UWP uygulamalarının yerel proxy kullanmasına izin ver',
			'meta.uwpExemptAllCommon' => 'Önerilenleri Hariç Tut',
			'meta.uwpApplySuccess' => 'UWP loopback istisnaları başarıyla uygulandı',
			'meta.common' => 'Yaygın',
			'meta.exempted' => 'Hariç Tutuldu',
			'meta.notExempted' => 'Hariç Tutulmadı',
			'meta.deselectAll' => 'Tüm Seçimleri Kaldır',
			'meta.userApps' => 'Kullanıcı Uygulamaları',
			'meta.systemApps' => 'Sistem Uygulamaları',
			'meta.selectedOnly' => 'Seçili',
			'meta.proxySelectedMode' => 'Yalnızca Seçili Uygulamaları Proxy\'le',
			'meta.proxySelectedModeDesc' => 'Seçili uygulamalar proxy üzerinden yönlendirilir, diğerleri doğrudan bağlanır',
			'meta.bypassSelectedMode' => 'Seçili Uygulamaları Atla',
			'meta.bypassSelectedModeDesc' => 'Seçili uygulamalar doğrudan bağlanır, diğerleri proxy üzerinden yönlendirilir',
			'meta.invertSelection' => 'Seçimi Ters Çevir',
			'meta.all' => 'Tümü',
			'meta.showAppIcon' => 'Uygulama Simgesini Göster',
			'meta.proxySelection' => 'Proxy Seçimi',
			'meta.regionHk' => '🇭🇰 Hong Kong',
			'meta.regionJp' => '🇯🇵 Japonya',
			'meta.regionSg' => '🇸🇬 Singapur',
			'meta.regionTw' => '🇹🇼 Tayvan',
			'meta.regionUs' => '🇺🇸 Amerika Birleşik Devletleri',
			'meta.regionKr' => '🇰🇷 Güney Kore',
			'meta.macMoveToApplications' => 'Lütfen başlatmadan önce Wmimo\'yu Uygulamalar klasörüne taşıyın',
			'meta.notifCurrentNode' => 'Düğüm',
			'meta.notifMode' => 'Mod',
			'meta.notifPort' => 'Port',
			'meta.notifProfile' => 'Profil',
			'meta.notifDisconnect' => 'Bağlantıyı Kes',
			'meta.notifSwitchNode' => 'Düğüm Değiştir',
			'meta.notifVpnConnected' => 'VPN Proxy Bağlı',
			'meta.connectionDetails' => 'Bağlantı Ayrıntıları',
			'meta.sourceAddress' => 'Kaynak Adres',
			'meta.destinationAddress' => 'Hedef Adres',
			'meta.host' => 'Ana Bilgisayar',
			'meta.process' => 'İşlem',
			'meta.processPath' => 'İşlem Yolu',
			'meta.proxyChain' => 'Proxy Zinciri',
			'meta.networkProtocol' => 'Protokol',
			'meta.trafficUpload' => 'Yükleme Trafiği',
			'meta.trafficDownload' => 'İndirme Trafiği',
			'meta.connectionDuration' => 'Süre',
			'meta.connectionStart' => 'Başlangıç Zamanı',
			'meta.copyHost' => 'Ana Bilgisayarı Kopyala',
			'meta.copyAllDetails' => 'Tüm Ayrıntıları Kopyala',
			'meta.closeThisConnection' => 'Bağlantıyı Kapat',
			'meta.sortByDownload' => 'İndirmeye Göre',
			'meta.sortByUpload' => 'Yüklemeye Göre',
			'meta.sortBySpeed' => 'Hıza Göre',
			'meta.sortByDuration' => 'Süreye Göre',
			'meta.sortByHost' => 'Ana Bilgisayara Göre',
			'meta.realtimeSpeed' => 'Anlık Hız',
			'meta.totalUpload' => 'Toplam Yükleme',
			'meta.totalDownload' => 'Toplam İndirme',
			'meta.activeConnections' => 'Etkin',
			'meta.openInFolder' => 'Klasörde Göster',
			'meta.openProfilesDir' => 'Profil Dizinini Aç',
			'meta.profilePatches' => 'Profil Geçersiz Kılmaları',
			'meta.nodeCount' => ({required Object p}) => '${p} Düğüm',
			'meta.copyFilePath' => 'Dosya Yolunu Kopyala',
			'meta.duplicateProfile' => 'Profili Çoğalt',
			'meta.useThisProfile' => 'Bu Profili Kullan',
			'meta.websiteTest' => 'Web Sitesi Testi',
			'meta.testAll' => 'Tümünü Test Et',
			'meta.addTestWebsite' => 'Test Web Sitesi Ekle',
			'meta.websiteName' => 'Web Sitesi Adı',
			'meta.websiteUrl' => 'Test URL\'si',
			'meta.websiteNameHint' => 'Web sitesi adı (örn. Cloudflare)',
			'meta.websiteInputEmpty' => 'Lütfen web sitesi adı ve URL girin',
			'meta.autoRefresh' => 'Otomatik Yenile',
			'meta.currentProfile' => 'Geçerli Profil',
			'meta.quickActions' => 'Hızlı İşlemler',
			'meta.fastest' => 'En Hızlı',
			'meta.hideTimeout' => 'Zaman Aşımını Gizle',
			'meta.filteredTimeout' => 'Zaman Aşımı Filtrelendi',
			'meta.tunDeviceCreateFailed' => 'TUN sanal ağ bağdaştırıcısı oluşturulamadı',
			'meta.test' => 'Test Et',
			'meta.addWebsite' => 'Web Sitesi Ekle',
			'meta.maxWebsitesReached' => 'En fazla 6 test web sitesi eklenebilir',
			'meta.sideBySideLayout' => 'Yan Yana Düzen',
			'meta.sideBySideLayoutTips' => 'Geniş ekranlarda pano kartlarını ve abonelik listelerini yan yana göster',
			'meta.uiAnimations' => 'Arayüz Animasyonları',
			'meta.uiAnimationsTips' => 'Sayfa geçişleri, durum göstergeleri ve kart katlama için akıcı geçişleri etkinleştir',
			'meta.homeCardsManage' => 'Pano Kartları',
			'meta.homeCardsManageTips' => 'Ana panodaki kartların görünürlüğünü özelleştir',
			'meta.cardTrafficChart' => 'Trafik İstatistikleri',
			'meta.cardWebsiteTest' => 'Web Sitesi Gecikme Testi',
			'meta.cardIpInfo' => 'IP ve Çıkış Bilgisi',
			'meta.cardSubscription' => 'Abonelik ve Kota',
			'meta.cardQuickActions' => 'Hızlı İşlem Araçları',
			'meta.resetDefaultCards' => 'Varsayılanları Sıfırla',
			'meta.collapseAllCards' => 'Tümünü Daralt',
			'meta.expandAllCards' => 'Tümünü Genişlet',
			'meta.sectionGeneral' => 'Genel ve Çekirdek',
			'meta.sectionRoutingTools' => 'Yönlendirme, Zincir ve Tanılama',
			'meta.sectionData' => 'Veri ve Eşitleme',
			'meta.sectionSupport' => 'Yardım ve Hakkında',
			'meta.sectionAppearance' => 'Görünüm ve Davranış',
			'meta.sectionNetworkSub' => 'Hız Testi ve İstekler',
			'meta.sectionDesktop' => 'Masaüstü Entegrasyonu (Başlangıç, Tepsi ve Proxy)',
			'meta.sectionMobile' => 'Mobil Canlı Tutma ve İzinler',
			'meta.sectionLaunchConnect' => 'Başlangıç ve Bağlantı',
			'meta.sectionUpdates' => 'Güncellemeler',
			'meta.sectionReset' => 'Sıfırla',
			'meta.sectionCoreBasic' => 'Dinleyiciler ve Kontrol',
			'meta.sectionCoreRouting' => 'Yönlendirme, TUN ve Erişim',
			'meta.sectionCoreRules' => 'Kurallar ve Geçersiz Kılma',
			'meta.sectionCoreProtocol' => 'İletim ve Protokoller',
			'meta.sectionCoreServices' => 'Çekirdek Hizmetler',
			'meta.batteryOptimization' => 'Pil Optimizasyonu (Canlı Tutma)',
			'meta.batteryOptimizationExempted' => 'Hariç Tutuldu',
			'meta.batteryOptimizationRestricted' => 'Kısıtlı (İzin vermek için dokunun)',
			'meta.appPermissionsSettings' => 'Sistem Uygulama İzinleri',
			'meta.previewFinalConfig' => 'Son çekirdek yapılandırmasını önizle',
			'meta.filterCategory' => ({required Object p}) => '${p} Filtrele',
			'meta.directModeBannerTip' => 'Doğrudan mod etkin. Tüm trafik proxy düğümleri kullanılmadan doğrudan bağlanır.',
			'meta.iconUrlOptional' => 'Simge URL\'si (Favicon\'u otomatik almak için boş bırakın)',
			'meta.schemeConnectConfirm' => 'Harici bir istek proxy\'ye bağlanmak istiyor. İzin verilsin mi?',
			'meta.schemeDisconnectConfirm' => 'Harici bir istek proxy bağlantısını kesmek istiyor. İzin verilsin mi?',
			'meta.schemeReconnectConfirm' => 'Harici bir istek proxy\'ye yeniden bağlanmak istiyor. İzin verilsin mi?',
			'meta.schemeInstallConfirm' => 'Harici bir istek abonelik içe aktarmak istiyor. İzin verilsin mi?',
			'meta.tvModeTips' => 'Android TV ve D-pad kumandalar için optimize edilmiştir: odak geçiş koruması, Seç\'te açılır giriş ve yüksek kontrastlı odak halkası',
			'meta.tapQrToEnlarge' => 'Büyütmek için QR koduna dokunun',
			'meta.keepVpnOnTaskRemoved' => 'Görev Kaldırıldığında Bağlı Kal',
			'meta.keepVpnOnTaskRemovedTips' => 'Son Uygulamalar\'dan kaydırarak kapatıldığında VPN bağlantısını sürdürür; durdurmak için bildirim çubuğundan Bağlantıyı Kes\'e dokunun',
			'meta.tunMtuTips' => 'Önerilen 1280-1500 (varsayılan 1500), jumbo çerçeveler için 9000\'e kadar; değiştirdikten sonra TUN\'u yeniden bağlayın',
			'meta.mergeProfiles' => 'Abonelikleri Birleştir',
			'meta.mergeProfilesDesc' => 'Birden çok abonelikteki düğümleri kaynak filtrelemeli tek bir birleşik profilde topla',
			'meta.mergeProfilesBadge' => 'Birleştirilmiş',
			'meta.mergeSelectSources' => 'Kaynak Profilleri Seçin (en az 2)',
			'meta.mergeMinTwoError' => 'Lütfen en az 2 kaynak profil seçin',
			'meta.mergeRuleSource' => 'Yönlendirme Kuralları Kaynağı',
			'meta.mergeRuleDefault' => 'Yerleşik Varsayılan Kurallar',
			'meta.loadBalanceStrategy' => 'Yük Dengeleme Stratejisi',
			'meta.loadBalanceRoundRobin' => 'Round-Robin (Sırayla Değiştir)',
			'meta.loadBalanceConsistentHash' => 'Tutarlı Karma (Hedefe Göre Sabitle)',
			'meta.loadBalanceRoundRobinTip' => 'İstekleri sağlıklı düğümlere sırayla dağıtır; tutarlı karma aynı hedefi tek bir düğüme sabitler',
			'meta.allSources' => 'Tüm Kaynaklar',
			'meta.sortProfiles' => 'Profilleri Yeniden Sırala',
			'meta.sortProfilesTips' => 'Profilleri serbestçe yeniden sıralamak için sağdaki tutamacı sürükleyin',
			'meta.pinToTop' => 'En Üste Taşı',
			'meta.accentColor' => 'Vurgu Rengi',
			'meta.accentColorTips' => 'Uygulamanın ana vurgu rengini özelleştir',
			'meta.accentColorCustomHex' => 'Özel Hex (örn. #00BCDF)',
			'meta.accentColorInvalidHex' => 'Geçersiz hex rengi',
			'meta.layoutMode' => 'Düzen Modu',
			'meta.layoutModeTips' => 'Pencere boyutlandırıldığında düzenin değişmemesi için kenar çubuğunu (masaüstü) veya alt çubuğu (mobil) kilitle',
			'meta.layoutModeAuto' => 'Otomatik (Pencereyi Takip Et)',
			'meta.layoutModeDesktop' => 'Masaüstü (Kenar Çubuğu)',
			'meta.layoutModeMobile' => 'Mobil (Alt Çubuk)',
			'meta.delayTestConcurrency' => 'Gecikme Testi Eşzamanlılığı',
			'meta.delayTestConcurrencyTips' => 'Maksimum paralel gecikme testi sayısı (1-64). Düşük değerler CPU/bellek ani artışlarını ve zaman aşımlarını azaltır',
			'meta.hosts' => 'Hosts',
			'meta.httpPort' => 'HTTP Portu',
			'meta.socksPort' => 'SOCKS Portu',
			'meta.bindAddress' => 'Bağlama Adresi',
			'meta.globalUa' => 'Genel UA',
			'meta.etagSupport' => 'ETag Desteği',
			'meta.endpointIndependentNat' => 'Uç Noktadan Bağımsız NAT',
			'meta.udpTimeout' => 'UDP Zaman Aşımı (sn)',
			'meta.ntpInterval' => 'Aralık (dk)',
			'meta.ntpWriteToSystem' => 'Sisteme Yaz',
			'meta.forceDnsMapping' => 'DNS Eşlemesini Zorla',
			'meta.parsePureIp' => 'Saf IP\'yi Ayrıştır',
			'meta.geodataMode' => 'Geodata Modu',
			'meta.geoAutoUpdate' => 'Geo Otomatik Güncelleme',
			'meta.geoUpdateInterval' => 'Geo Güncelleme Aralığı (sa)',
			'permission.camera' => 'Kamera',
			'permission.screen' => 'Ekran Kaydı',
			'permission.appQuery' => 'Uygulama Listesini Al',
			'permission.request' => ({required Object p}) => '[${p}] iznini aç',
			'permission.requestNeed' => ({required Object p}) => 'Lütfen [${p}] iznini açın',
			'tls.insecure' => 'Sertifika Doğrulamasını Atla',
			'tls.certificate' => 'Sertifika',
			'tls.privateKey' => 'Özel Anahtar',
			'tls.customTrustCert' => 'Özel Sertifikalar',
			'tun.stack' => 'Ağ yığını',
			'tun.stackGvisor' => 'gVisor',
			'tun.stackGvisorDesc' => 'Kullanıcı alanı ağ yığını, yüksek kararlılık ve uyumluluk',
			'tun.stackSystem' => 'System',
			'tun.stackSystemDesc' => 'İşletim sistemi yerel ağ yığını, yüksek performanslı ancak sisteme bağlı',
			'tun.stackMixed' => 'Mixed',
			'tun.stackMixedDesc' => 'Performans ve uyumluluğu dengeleyen karma yığın modu',
			'tun.stackMips' => 'MIPS (Mihomo IP Yığını)',
			'tun.stackMipsDesc' => 'Yüksek verim ve düşük gecikmeli Mihomo yüksek performanslı IP yığını',
			'tun.inet4Address' => 'IPv4 Ağ Geçidi Adresi',
			'tun.inet6Address' => 'IPv6 Ağ Geçidi Adresi',
			'tun.dnsHijack' => 'DNS Ele Geçirme',
			'tun.strictRoute' => 'Katı Yönlendirme',
			'tun.tunDefaultRoute' => 'Varsayılan Rota',
			'tun.icmpForward' => 'ICMP İletimi',
			'tun.allowBypass' => 'Uygulamaların VPN\'i Atlamasına İzin Ver',
			'tun.appendHttpProxy' => 'VPN\'e HTTP Proxy Ekle',
			'tun.bypassHttpProxyDomain' => 'HTTP proxy\'sini atlamasına izin verilen alan adları',
			'dns.listen' => 'Dinle',
			'dns.fakeIp' => 'fake-ip',
			'dns.fallback' => 'Yedek',
			'dns.preferH3' => 'DoH H3\'ü Tercih Et',
			'dns.useHosts' => 'Hosts Kullan',
			'dns.useSystemHosts' => 'Sistem Hosts Kullan',
			'dns.enhancedMode' => 'Gelişmiş Mod',
			'dns.fakeIPFilterMode' => '${_root.dns.fakeIp} Filtre Modu',
			'dns.fakeIPFilter' => '${_root.dns.fakeIp} Filtresi',
			'dns.respectRules' => 'Kurallara Uy',
			'dns.nameServer' => 'NameServer',
			'dns.defaultNameServer' => '${_root.meta.byDefault} ${_root.dns.nameServer}',
			'dns.proxyNameServer' => '${_root.meta.proxy} ${_root.dns.nameServer}',
			'dns.directNameServer' => '${_root.meta.direct} ${_root.dns.nameServer}',
			'dns.fallbackNameServer' => '${_root.dns.fallback} ${_root.dns.nameServer}',
			'dns.fallbackGeoIp' => '${_root.dns.fallback} GeoIp',
			'dns.fallbackGeoIpCode' => '${_root.dns.fallback} GeoIpCode',
			'dns.flushCache' => 'DNS Önbelleğini Temizle',
			'dns.flushCacheSuccess' => 'DNS ve Fake-IP önbelleği başarıyla temizlendi',
			'dns.presets' => 'Hızlı DNS Ön Ayarları',
			'dns.presetSpeed' => 'Yüksek Hızlı Çift Yığın',
			'dns.presetSpeedDesc' => 'AliDNS DoH3 + DNSPod DoH: Anında yerel bağlantı, akıllı ayrık yönlendirme',
			'dns.presetSecure' => 'Zehirlenme Önleme ve Gizlilik',
			'dns.presetSecureDesc' => 'Cloudflare DoH3 + Google DoH: DNS ele geçirme ve sansürü ortadan kaldırır',
			'dns.presetAdGuard' => 'AdGuard Reklam Engelleme ve Temiz',
			'dns.presetAdGuardDesc' => 'AdGuard DoQ + AliDNS DoH: Derin istek filtreleme ve gizlilik koruması',
			'dns.overwriteDesc' => 'Abonelik profillerindeki DNS yapılandırmasını geçersiz kıl',
			'dns.enableDesc' => 'Özel DNS çözümleyiciyi etkinleştir',
			'dns.resetFakeIpFilter' => 'Varsayılanları Geri Yükle',
			'dns.resetFakeIpFilterConfirm' => 'Önerilen Fake-IP filtre listesini geri yüklemek istediğinizden emin misiniz?',
			'dns.dnsTester' => 'Canlı DNS Sorgu Tanılama',
			'dns.testQuery' => 'Test Et',
			'dns.fakeIpDetected' => 'Fake-IP Eşleşti',
			'dns.realIpDetected' => 'Gerçek Genel IP',
			'dns.addServer' => 'DNS Sunucusu Ekle',
			'dns.geoAssetsTitle' => 'GEO Çevrimdışı Veritabanları',
			'dns.geoAssetsDesc' => 'GeoSite alan adı kural setini, GeoIP ve ASN veritabanlarını yönet',
			'dns.cdnSource' => 'İndirme CDN Aynası',
			'dns.updateAll' => 'Tümünü Güncelle',
			'dns.updateSuccess' => 'Güncelleme başarılı',
			'dns.updateFailed' => 'Güncelleme başarısız',
			'dns.addPresetServer' => 'Hazır DNS Ekle',
			'dns.manageFakeIpFilter' => ({required Object p}) => 'Filtre Listesini Yönet (${p})',
			'dns.fakeIpFilterDesc' => ({required Object p}) => '${p} alan adı kuralı, ağ yalıtımı sorunlarını önlemek için Fake-IP çözümlemesini atlar.',
			'dns.geoInstalled' => 'Yüklü',
			'dns.geoNotInstalled' => 'Yüklü Değil',
			'dns.geoNeverUpdated' => 'Hiçbir Zaman',
			'dns.geoDownloading' => 'İndiriliyor...',
			'dns.geoIntervalHours' => ({required Object p}) => '${p} sa',
			'dns.geoIntervalDays' => ({required Object p}) => '${p} g',
			'dns.cdnJsdelivrName' => 'jsDelivr Global CDN (Önerilen)',
			'dns.cdnJsdelivrDesc' => 'Cloudflare uç hızlandırmalı CDN, doğrudan indirme için ideal',
			'dns.cdnFastgitName' => 'GitHub Yüksek Hızlı Ayna (Doğrudan)',
			'dns.cdnFastgitDesc' => 'Proxy olmadan GitHub Releases için ters proxy aynası',
			'dns.cdnGithubName' => 'GitHub Resmi (MetaCubeX)',
			'dns.cdnGithubDesc' => 'Resmi MetaCubeX sürümler deposu',
			'dns.assetGeositeName' => 'GeoSite Alan Adı Kuralları Veritabanı',
			'dns.assetGeositeDesc' => 'Doğru GEOSITE kural yönlendirmesi için alan adı kategori eşlemeleri',
			'dns.assetGeoipName' => 'GeoIP Yönlendirme Veritabanı',
			'dns.assetGeoipDesc' => 'GEOIP kural eşleştirmesi için küresel IP alt ağ atıf verileri',
			'dns.assetCountryName' => 'GeoLite2 Ülke Veritabanı (MMDB)',
			'dns.assetCountryDesc' => 'Çekirdek DNS ve yönlendirme için temel MaxMind ülke arama veritabanı',
			'dns.assetAsnName' => 'GeoLite2 ASN Operatör Veritabanı',
			'dns.assetAsnDesc' => 'Hedef IP operatörünü ve Otonom Sistem Numarasını (IP-ASN kuralları) tanımlar',
			'dns.advanced' => 'Gelişmiş DNS',
			'dns.proxyServerNameServer' => 'Proxy Sunucu DNS',
			'dns.entriesCount' => ({required Object n}) => '${n} kayıt',
			'sniffer.overrideDest' => 'Geçersiz Kıl',
			'profilePatchMode.currentSelected' => 'Geçerli Seçili',
			'profilePatchMode.overwrite' => 'Yerleşik Geçersiz Kılma',
			'profilePatchMode.noOverwrite' => 'Yerleşik - Geçersiz Kılma Yok',
			'protocolSniff' => 'Protokol Algılama',
			'protocolSniffOverrideDestination' => 'Algılanan alan adı bağlantı hedef adresini geçersiz kılar',
			'edgeRuntimeNotInstalled' => 'Geçerli cihazda Edge WebView2 çalışma zamanı yüklü değil, bu nedenle sayfa görüntülenemiyor. Lütfen Edge WebView2 çalışma zamanını (x64) indirip yükleyin, uygulamayı yeniden başlatın ve tekrar deneyin.',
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
			'hotkeys.title' => 'Kısayol Tuşu Ayarları',
			'hotkeys.enableGlobal' => 'Genel Kısayol Tuşlarını Etkinleştir',
			'hotkeys.enableGlobalTip' => 'Arka planda veya etkin değilken bile kısayol tuşlarına yanıt ver',
			'hotkeys.shortcutsList' => 'Kısayol Listesi',
			'hotkeys.shortcutsDesc' => 'Sistem genelindeki kısayolları ve anahtarları yapılandır',
			'hotkeys.toggleWindow' => 'Ana Pencereyi Göster / Gizle',
			'hotkeys.toggleWindowTip' => 'Masaüstü ile sistem tepsisi arasındaki görünürlüğü hızla değiştir',
			'hotkeys.toggleProxy' => 'Proxy\'ye Bağlan / Bağlantıyı Kes',
			'hotkeys.toggleProxyTip' => 'Tek tuşla çekirdek proxy bağlantı durumunu değiştir',
			'hotkeys.toggleSystemProxy' => 'Sistem Proxy\'sini Aç / Kapat',
			'hotkeys.toggleSystemProxyTip' => 'Sistem proxy\'sini hızla aç veya kapat',
			'hotkeys.cycleMode' => 'Yönlendirme Modunu Değiştir',
			'hotkeys.cycleModeTip' => 'Sırayla değiştir: Kural ➔ Global ➔ Doğrudan',
			'hotkeys.resetDefault' => 'Varsayılanlara Sıfırla',
			'hotkeys.toggleTun' => 'TUN Modunu Aç / Kapat',
			'hotkeys.toggleTunTip' => 'Sanal TUN bağdaştırıcı modunu hızla aç veya kapat',
			'hotkeys.pressShortcut' => 'Kısayola basın...',
			'hotkeys.recordHint' => 'Yeniden atamak için bir kısayola tıklayın. İptal etmek için Esc, temizlemek için Backspace\'e basın.',
			'hotkeys.unbound' => 'Ayarlanmadı',
			'hotkeys.conflictTip' => ({required Object action}) => 'Kısayol "${action}" ile çakışıyor',
			'hotkeys.modifierRequired' => 'En az bir değiştirici tuş ekleyin (Ctrl / Alt / Shift / ⌘)',
			'hotkeys.registerFailed' => 'Kayıt başarısız (kullanımda olabilir)',
			'hotkeys.clearShortcut' => 'Kısayolu temizle',
			'chain_proxy.title' => 'Zincir Proxy',
			'chain_proxy.desc' => 'Düşük gecikmeyi konut IP kilidi açmayla birleştirmek için dialer-proxy üzerinden 2+ düğümü (Giriş Aktarıcı ➔ Geçiş ➔ Çıkış) art arda bağlayın ve seçici gruplarına otomatik eşitleyin.',
			'chain_proxy.add' => 'Yeni Zincir Proxy',
			'chain_proxy.edit' => 'Zincir Proxy\'yi Düzenle',
			'chain_proxy.delete' => 'Sil',
			'chain_proxy.delete_confirm' => 'Bu zincir proxy\'yi silmek istediğinizden emin misiniz?',
			'chain_proxy.name' => 'Zincir Proxy Adı',
			'chain_proxy.name_hint' => 'örn., HK Geçiş ➔ US Konut',
			'chain_proxy.hop1' => 'Adım 1: Giriş Aktarıcı (Geçiş)',
			'chain_proxy.hop1_select_title' => 'Adım 1 Düğümünü Seç (Giriş Aktarıcı)',
			'chain_proxy.hop1_placeholder' => 'Adım 1 Düğümü',
			'chain_proxy.hop2' => 'Adım 2: Çıkış Noktası (Hedef)',
			'chain_proxy.hop2_select_title' => 'Adım 2 Düğümünü Seç (Çıkış Noktası)',
			'chain_proxy.hop2_placeholder' => 'Adım 2 Düğümü',
			'chain_proxy.select_node' => 'Düğüm seçmek için dokunun',
			'chain_proxy.preview' => 'Topoloji Önizlemesi',
			'chain_proxy.local_device' => 'Cihaz',
			'chain_proxy.internet' => 'İnternet',
			'chain_proxy.save_success' => 'Zincir proxy kaydedildi ve seçici gruplarıyla eşitlendi',
			'chain_proxy.empty_tip' => 'Henüz zincir proxy yok. Oluşturmak için yukarıya dokunun.',
			'chain_proxy.test_latency' => 'Ping',
			'chain_proxy.node_missing_warning' => 'Bazı adımlar geçerli profilde bulunmuyor ve güvenli bir şekilde atlandı.',
			'chain_proxy.name_empty_warning' => 'Lütfen bir zincir proxy adı girin',
			'chain_proxy.hop1_empty_warning' => 'Lütfen giriş düğümünü seçin',
			'chain_proxy.hop2_empty_warning' => 'Lütfen çıkış düğümünü seçin',
			'chain_proxy.hop_same_warning' => 'Aynı zincirdeki adımlar aynı düğümü tekrarlayamaz',
			'chain_proxy.active_count' => ({required Object active, required Object total}) => '${active} / ${total} etkin',
			'chain_proxy.hop_count_badge' => ({required Object count}) => '${count} Adım',
			_ => null,
		} ?? switch (path) {
			'chain_proxy.hop_entry' => 'Adım 1: Giriş Aktarıcı',
			'chain_proxy.hop_transit' => ({required Object index}) => 'Adım ${index}: Geçiş',
			'chain_proxy.hop_exit' => ({required Object index}) => 'Adım ${index}: Çıkış Noktası',
			'chain_proxy.add_transit_hop' => 'Geçiş Adımı Ekle',
			'chain_proxy.swap_hops' => 'Bitişik adımları değiştir',
			'chain_proxy.remove_hop' => 'Adımı kaldır',
			'chain_proxy.reset_name' => 'Adımlardan otomatik adlandır',
			'chain_proxy.use_now' => 'Şimdi Kullan',
			'chain_proxy.switched_to_chain' => ({required Object group, required Object name}) => '"${group}" grubu "${name}" olarak değiştirildi',
			'chain_proxy.enable_before_use' => 'Lütfen önce bu zincir proxy\'yi etkinleştirin',
			'chain_proxy.enable_before_test' => 'Gecikme testi yapmadan önce lütfen bu zincir proxy\'yi etkinleştirin',
			'chain_proxy.hop_duplicate_warning' => 'Aynı zincirde yinelenen düğümler seçilemez',
			'chain_proxy.hop_group_not_exit_warning' => 'Geçiş ve çıkış adımları politika grupları değil, somut proxy düğümleri olmalıdır',
			'chain_proxy.picker_entry_hint' => 'Giriş adımı hem proxy düğümlerini hem de politika gruplarını destekler',
			'chain_proxy.picker_node_only_hint' => 'Geçiş ve çıkış adımları yalnızca somut proxy düğümlerini destekler',
			'chain_proxy.hops_label' => 'Adım Sırası (Sıralamak / Değiştirmek için sürükleyin)',
			'chain_proxy.all_nodes' => 'Tümü',
			'widget.statusTitle' => 'Düğüm Durumu',
			'widget.statusDesc' => 'VPN bağlantı durumunu, düğüm gecikmesini görüntüleyin ve tek dokunuşla proxy\'yi açıp kapatın',
			'widget.trafficTitle' => 'Canlı Trafik',
			'widget.trafficDesc' => 'Yükleme/indirme hızlarını, oturum trafiğini ve plan kotasını izleyin',
			'widget.quickSwitchTitle' => 'Hızlı Geçiş',
			'widget.quickSwitchDesc' => 'Ana ekrandan proxy düğümlerini, çıkış modlarını ve profilleri değiştirin',
			'widget.upload' => 'Yükleme',
			'widget.download' => 'İndirme',
			'widget.sessionTotal' => 'Oturum',
			'widget.quota' => 'Plan Kotası',
			'widget.remaining' => 'Kalan',
			'widget.noProfile' => 'Profil Yok',
			'widget.noNodes' => 'Düğüm Yok',
			'widget.tapToConnect' => 'Bağlanmak İçin Dokunun',
			'widget.tapToDisconnect' => 'Durdurmak İçin Dokunun',
			'widget.modeRule' => 'Kural',
			'widget.modeGlobal' => 'Global',
			'widget.modeDirect' => 'Doğrudan',
			'widget.refresh' => 'Yenile',
			'widget.switchNode' => 'Düğüm Değiştir',
			'widget.switchProfile' => 'Profil Değiştir',
			'script.newScript' => 'Yeni JS Betiği (Şablon)',
			'script.createFailed' => 'Betik oluşturulamadı',
			'script.dryRun' => 'Betiği Test Çalıştır',
			'script.dryRunFailed' => 'Betik test çalıştırması başarısız',
			'script.dryRunSuccess' => ({required Object profile, required Object ms}) => 'Test çalıştırması başarılı (${profile} · ${ms}ms)',
			'script.truncated' => ({required Object total}) => '... (kısaltıldı, toplam ${total} karakter)',
			'script.overlay' => 'Kaplama',
			'script.overlayOrder' => ({required Object order}) => 'Kaplama #${order}',
			'script.overlayOnTip' => 'Genel kaplama etkin (devre dışı bırakmak için dokunun)',
			'script.overlayOffTip' => 'Genel betik kaplamasını etkinleştir (birden çok betiği sırayla çalıştır)',
			'script.bannerTip' => 'YAML geçersiz kılmalarını ve JS betiklerini (main(config, profileName)) destekler. Birden çok JS betiğini liste sırasına göre genel olarak çalıştırmak için "Kaplama" seçeneğini açın.',
			'settingTips.redirPort' => 'redir-port\nLinux iptables/nftables REDIRECT şeffaf proxy portu (boş = kapalı).',
			'settingTips.tproxyPort' => 'tproxy-port\nLinux TPROXY TCP/UDP şeffaf proxy portu (boş = kapalı).',
			'settingTips.globalUa' => 'global-ua\nAbonelik ve kural sağlayıcılar için genel HTTP User-Agent.',
			'settingTips.etagSupport' => 'etag-support\nDeğişmeyen uzak kaynakları tekrar indirmemek için ETag önbelleğini aç.',
			'settingTips.inboundTfo' => 'inbound-tfo\nGelen TCP Fast Open özelliğini aç (çekirdek desteği gerekir).',
			'settingTips.inboundMptcp' => 'inbound-mptcp\nGelen MultiPath TCP özelliğini aç (çekirdek desteği gerekir).',
			'settingTips.interfaceName' => 'interface-name\nVarsayılan çıkış arayüzünü bağla (örn. eth0, en0).',
			'settingTips.routingMark' => 'routing-mark\nLinux politika yönlendirmesi fwmark etiketi.',
			'settingTips.geodataLoader' => 'geodata-loader\nGeo yükleyici:\n• memconservative: düşük bellek\n• standard: daha hızlı arama',
			'settingTips.geositeMatcher' => 'geosite-matcher\nGeoSite eşleyici:\n• succinct: kompakt (varsayılan)\n• mph: büyük listelerde daha hızlı',
			'settingTips.skipAuthPrefixes' => 'skip-auth-prefixes\nLAN kimlik doğrulamasını atlayacak IP CIDR aralıkları.',
			'settingTips.lanAllowedIps' => 'lan-allowed-ips\nLAN proxy için izin verilen IP CIDR listesi (boş = tümü).',
			'settingTips.lanDisallowedIps' => 'lan-disallowed-ips\nLAN proxy için engellenen IP CIDR listesi.',
			'settingTips.gso' => 'gso\nYüksek TUN performansı için Linux GSO aç.',
			'settingTips.gsoMaxSize' => 'gso-max-size\nMaksimum GSO paket boyutu (bayt, varsayılan 65536).',
			'settingTips.routeAddress' => 'route-address\nTUN içine yönlendirilecek IP CIDR aralıkları.',
			'settingTips.routeExcludeAddress' => 'route-exclude-address\nTUN dışında bırakılacak IP CIDR aralıkları.',
			'settingTips.includeInterface' => 'include-interface\nYalnızca belirtilen arayüzleri yakala.',
			'settingTips.excludeInterface' => 'exclude-interface\nBelirtilen arayüzleri TUN dışında bırak.',
			'settingTips.includeUid' => 'include-uid\nYalnızca belirtilen UID’leri proxy’le (virgülle ayırın).',
			'settingTips.excludeUid' => 'exclude-uid\nBelirtilen UID’leri proxy dışında bırak.',
			'settingTips.includeAllNetworks' => 'includeAllNetworks (iOS / macOS)\nTüm trafiği NetworkExtension tüneline zorla.',
			'settingTips.excludeLocalNetworks' => 'excludeLocalNetworks (iOS / macOS)\nYerel ağ (AirPlay, AirDrop) trafiğini doğrudan tut.',
			'settingTips.excludeCellularServices' => 'excludeCellularServices (iOS / macOS)\nHücresel servisleri (VoWiFi, SMS) VPN’den hariç tut.',
			'settingTips.excludeApns' => 'excludeApns (iOS / macOS)\nBildirimler için Apple Push (APNs) servisini hariç tut.',
			'settingTips.excludeDeviceCommunication' => 'excludeDeviceCommunication (iOS / macOS)\nCihazlar arası P2P iletişimi hariç tut.',
			'settingTips.enforceRoutes' => 'enforceRoutes (iOS / macOS)\nSızıntıları önlemek için tünel rotalarını zorla.',
			'settingTips.autoRouteUseSubRangesByDefault' => 'autoRouteUseSubRangesByDefault (iOS / macOS)\n0.0.0.0/0 yerine bölünmüş alt ağ rotaları kullan.',
			'settingTips.ntpDialerProxy' => 'dialer-proxy\nNTP senkronizasyonu için proxy/grup (boş = doğrudan).',
			'settingTips.snifferForceDomain' => 'force-domain\nHer zaman analiz edilecek alan adları.',
			'settingTips.snifferSkipDomain' => 'skip-domain\nAnalizden hariç tutulacak alan adları.',
			'settingTips.snifferSkipSrcAddress' => 'skip-src-address\nHariç tutulan kaynak IP CIDR aralıkları.',
			'settingTips.snifferSkipDstAddress' => 'skip-dst-address\nHariç tutulan hedef IP CIDR aralıkları.',
			'settingTips.snifferPortWhitelist' => 'port-whitelist\nAnaliz edilecek port/aralıklar (örn. 80, 443).',
			'uiCustom.sectionGlobal' => 'Görünüm ve Boyut',
			'uiCustom.sectionHome' => 'Ana Kart Stili',
			'uiCustom.density' => 'Arayüz Yoğunluğu',
			'uiCustom.densityCompact' => 'Sıkı',
			'uiCustom.densityStandard' => 'Standart',
			'uiCustom.densityComfortable' => 'Rahat',
			'uiCustom.densityLarge' => 'Büyük',
			'uiCustom.fontScale' => 'Yazı Tipi Ölçeği',
			'uiCustom.cardRadius' => 'Kart Köşe Yarıçapı',
			'uiCustom.radiusSmall' => 'Küçük (6px)',
			'uiCustom.radiusMedium' => 'Orta (14px)',
			'uiCustom.radiusDefault' => 'Varsayılan (18px)',
			'uiCustom.radiusLarge' => 'Büyük (24px)',
			'uiCustom.cardStyle' => 'Kart Stili',
			'uiCustom.cardStyleOutlined' => 'Kenarlıklı',
			'uiCustom.cardStyleElevated' => 'Gölgeli',
			'uiCustom.cardStyleFlat' => 'Düz',
			'uiCustom.amoledDark' => 'Saf Siyah (AMOLED)',
			'uiCustom.amoledDarkTips' => 'Koyu modda saf siyah arka plan kullan',
			'uiCustom.sidebarDefaultCollapsed' => 'Kenar çubuğunu varsayılan daralt',
			'uiCustom.sidebarWidth' => 'Kenar Çubuğu Genişliği',
			'uiCustom.listRowDensity' => 'Liste Satır Yoğunluğu',
			'uiCustom.homeTopDensity' => 'Üst Kart Boyutu',
			'uiCustom.homeConnectStyle' => 'Bağlantı Kontrolü',
			'uiCustom.connectStyleButton' => 'Düğme',
			'uiCustom.connectStyleSwitch' => 'Anahtar',
			'uiCustom.homeTopLayout' => 'Üst Kart Düzeni',
			'uiCustom.topLayoutAuto' => 'Otomatik',
			'uiCustom.topLayoutSplit' => 'İki Sütun',
			'uiCustom.topLayoutStacked' => 'Tek Sütun',
			'uiCustom.homeCardSpacing' => 'Kart Aralığı',
			'uiCustom.homeSplitRatio' => 'Sütun Oranı',
			'uiCustom.ratioLeftNarrow' => '42:58',
			'uiCustom.ratioBalanced' => '50:50',
			'uiCustom.ratioLeftWide' => '58:42',
			_ => null,
		};
	}
}
