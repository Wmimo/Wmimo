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
class TranslationsPt with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsPt({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.pt,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <pt>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	late final TranslationsPt _root = this; // ignore: unused_field

	@override 
	TranslationsPt $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsPt(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$WelcomeLanguageScreen$pt WelcomeLanguageScreen = _Translations$WelcomeLanguageScreen$pt._(_root);
	@override late final _Translations$BackupAndSyncWebdavScreen$pt BackupAndSyncWebdavScreen = _Translations$BackupAndSyncWebdavScreen$pt._(_root);
	@override late final _Translations$LaunchFailedScreen$pt LaunchFailedScreen = _Translations$LaunchFailedScreen$pt._(_root);
	@override late final _Translations$PerAppAndroidScreen$pt PerAppAndroidScreen = _Translations$PerAppAndroidScreen$pt._(_root);
	@override late final _Translations$UserAgreementScreen$pt UserAgreementScreen = _Translations$UserAgreementScreen$pt._(_root);
	@override late final _Translations$VersionUpdateScreen$pt VersionUpdateScreen = _Translations$VersionUpdateScreen$pt._(_root);
	@override late final _Translations$NetCheckScreen$pt NetCheckScreen = _Translations$NetCheckScreen$pt._(_root);
	@override late final _Translations$SpeedTestScreen$pt SpeedTestScreen = _Translations$SpeedTestScreen$pt._(_root);
	@override late final _Translations$loginScreen$pt loginScreen = _Translations$loginScreen$pt._(_root);
	@override late final _Translations$main$pt main = _Translations$main$pt._(_root);
	@override late final _Translations$meta$pt meta = _Translations$meta$pt._(_root);
	@override late final _Translations$permission$pt permission = _Translations$permission$pt._(_root);
	@override late final _Translations$tls$pt tls = _Translations$tls$pt._(_root);
	@override late final _Translations$tun$pt tun = _Translations$tun$pt._(_root);
	@override late final _Translations$dns$pt dns = _Translations$dns$pt._(_root);
	@override late final _Translations$sniffer$pt sniffer = _Translations$sniffer$pt._(_root);
	@override late final _Translations$profilePatchMode$pt profilePatchMode = _Translations$profilePatchMode$pt._(_root);
	@override String get protocolSniff => 'Sniff de protocolo';
	@override String get protocolSniffOverrideDestination => 'O nome de domínio detectado pelo Sniff substitui o endereço de destino da conexão';
	@override String get edgeRuntimeNotInstalled => 'O dispositivo atual não possui o Edge WebView2 runtime instalado, portanto a página não pode ser exibida. Baixe e instale o Edge WebView2 runtime (x64), reinicie o aplicativo e tente novamente.';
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
	@override late final _Translations$hotkeys$pt hotkeys = _Translations$hotkeys$pt._(_root);
	@override late final _Translations$chain_proxy$pt chain_proxy = _Translations$chain_proxy$pt._(_root);
	@override late final _Translations$widget$pt widget = _Translations$widget$pt._(_root);
	@override late final _Translations$script$pt script = _Translations$script$pt._(_root);
	@override late final _Translations$settingTips$pt settingTips = _Translations$settingTips$pt._(_root);
	@override late final _Translations$uiCustom$pt uiCustom = _Translations$uiCustom$pt._(_root);
}

// Path: WelcomeLanguageScreen
class _Translations$WelcomeLanguageScreen$pt implements Translations$WelcomeLanguageScreen$en {
	_Translations$WelcomeLanguageScreen$pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get welcomeTitle => 'Bem-vindo ao Wmimo';
	@override String get selectLanguage => 'Selecionar idioma';
	@override String get subtitle => 'Selecione seu idioma preferido. Você pode alterá-lo a qualquer momento nas configurações.';
	@override String get start => 'Começar';
}

// Path: BackupAndSyncWebdavScreen
class _Translations$BackupAndSyncWebdavScreen$pt implements Translations$BackupAndSyncWebdavScreen$en {
	_Translations$BackupAndSyncWebdavScreen$pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get webdavServerUrl => 'URL do servidor';
	@override String get webdavRequired => 'Não pode ficar vazio';
	@override String get webdavLoginFailed => 'Falha no login:';
	@override String get webdavListFailed => 'Falha ao obter a lista de arquivos:';
	@override String get noBackupsYet => 'Ainda não há backups na nuvem. Toque em enviar acima para criar um.';
	@override String deleteConfirm({required Object name}) => 'Excluir permanentemente o backup na nuvem [${name}]?';
	@override String get backupSuccess => 'Backup enviado com sucesso';
}

// Path: LaunchFailedScreen
class _Translations$LaunchFailedScreen$pt implements Translations$LaunchFailedScreen$en {
	_Translations$LaunchFailedScreen$pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get invalidProcess => 'Falha ao iniciar o aplicativo [Nome de processo inválido], reinstale o aplicativo em um diretório separado';
	@override String get invalidProfile => 'Falha ao iniciar o aplicativo [Falha ao acessar o perfil], reinstale o aplicativo';
	@override String get invalidVersion => 'Falha ao iniciar o aplicativo [Versão inválida], reinstale o aplicativo';
	@override String get systemVersionLow => 'Falha ao iniciar o aplicativo [versão do sistema muito antiga]';
	@override String get invalidInstallPath => 'O caminho de instalação é inválido, reinstale-o em um caminho válido';
}

// Path: PerAppAndroidScreen
class _Translations$PerAppAndroidScreen$pt implements Translations$PerAppAndroidScreen$en {
	_Translations$PerAppAndroidScreen$pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Proxy por aplicativo';
	@override String get whiteListMode => 'Modo lista branca';
	@override String get whiteListModeTip => 'Quando ativado: apenas os aplicativos marcados usam o proxy; quando desativado: apenas os aplicativos não marcados usam o proxy';
	@override String get manualAddPackage => 'Adicionar nome do pacote manualmente';
	@override String get manualAddPackageHint => 'Digite os nomes dos pacotes para usar proxy (suporta vários, separados por espaços, vírgulas ou quebras de linha, ex.: org.telegram.messenger, com.google.android.youtube):';
	@override String get quickAddPresets => 'Adicionar rapidamente apps comuns';
	@override String get saveSelected => 'Salvar selecionados';
	@override String get permissionRestrictedTip => 'O sistema restringiu a leitura da lista de aplicativos. Toque em 【Abrir configurações de permissão do sistema】 abaixo para ativar \'Obter aplicativos instalados\' ou use os apps predefinidos diretamente sem permissão.';
	@override String get openSystemPermission => 'Abrir configurações de permissão do sistema';
	@override String get presetApps => 'Adicionar rapidamente apps comuns (predefinidos)';
	@override String get requestPermissionPopup => 'Solicitar permissão (diálogo do sistema)';
	@override String get rulesAppliedLive => 'Regras de proxy por aplicativo aplicadas perfeitamente';
	@override String get rulesChangedBanner => 'As regras de roteamento foram alteradas. Aplique para entrar em vigor imediatamente';
	@override String get applyNow => 'Aplicar agora';
	@override String get partialPermissionBanner => 'A permissão da lista de aplicativos está restrita; apenas apps parcialmente visíveis são exibidos';
	@override String get grantPermission => 'Autorizar';
	@override String get searchHint => 'Nome do app / ID do pacote';
	@override String get emptyWhitelistWarning => 'Uma lista branca vazia não aplica proxy a nenhum app. Selecione pelo menos 1 aplicativo';
	@override String cleanupInvalidItems({required Object p}) => 'Limpar ${p} inválidos';
	@override String get uninstalledBadge => 'Desinstalado';
	@override String get systemGuideTitle => 'Guia de permissões do sistema';
	@override String get systemGuideBody => '• Xiaomi / HyperOS / MIUI: Toque em [Abrir configurações de permissão do sistema] abaixo para ativar \'Obter aplicativos instalados\'.\n• Huawei / Honor: Configurações -> Apps -> Wmimo -> Permissões -> ative \'Ler lista de aplicativos instalados\'.\n• OPPO / vivo: Ative \'Ler lista de apps\' em Permissões de aplicativo.\n• Volte ao Wmimo após conceder a permissão para recarregar automaticamente.';
	@override String configuredAppsCount({required Object p}) => '${p} apps configurados';
}

// Path: UserAgreementScreen
class _Translations$UserAgreementScreen$pt implements Translations$UserAgreementScreen$en {
	_Translations$UserAgreementScreen$pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get privacyFirst => 'Termos de Serviço e Política de Privacidade';
	@override String get subtitle => 'Revise e concorde com os termos abaixo para continuar';
	@override String get agreeAndContinue => 'Concordar e continuar';
	@override String get disagreeAndExit => 'Discordar e sair';
	@override String get zeroData => 'Coleta zero de dados';
	@override String get localExecution => 'Apenas execução local';
	@override String get zeroTelemetry => 'Sem telemetria comercial';
	@override String get loading => 'Carregando contrato...';
	@override String get privacySubtitle => 'Política de privacidade com coleta zero de dados e execução local';
	@override String get copied => 'Copiado para a área de transferência';
}

// Path: VersionUpdateScreen
class _Translations$VersionUpdateScreen$pt implements Translations$VersionUpdateScreen$en {
	_Translations$VersionUpdateScreen$pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String versionReady({required Object p}) => 'A nova versão [${p}] está pronta';
	@override String get update => 'Reiniciar para atualizar';
	@override String get cancel => 'Agora não';
	@override String get dpkgNotFoundError => 'dpkg não foi detectado neste sistema, portanto pacotes .deb não podem ser instalados.\nArquivos em cache incompatíveis foram limpos. Verifique novamente se há atualizações para baixar um pacote compatível (ex.: pacman / AppImage).';
}

// Path: NetCheckScreen
class _Translations$NetCheckScreen$pt implements Translations$NetCheckScreen$en {
	_Translations$NetCheckScreen$pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Diagnóstico de rede';
	@override String get fullDiagnosticsTab => 'Diagnóstico completo';
	@override String get advancedCheckTab => 'Consulta avançada de domínio';
	@override String get startDiagnostics => 'Iniciar diagnóstico';
	@override String get reDiagnostics => 'Testar novamente';
	@override String get diagnosing => 'Diagnosticando pipeline de rede...';
	@override String get healthScore => 'Pontuação de saúde';
	@override String get scorePerfect => 'Excelente';
	@override String get scoreGood => 'Bom';
	@override String get scoreWarning => 'Aviso';
	@override String get scoreCritical => 'Bloqueado';
	@override String get oneClickRepair => 'Reparo automático em um clique';
	@override String get repairSuccess => 'Reparo automático concluído, rede restaurada';
	@override String get repairFailed => 'Reparo aplicado, pode ser necessária verificação manual';
	@override String get repairing => 'Executando reparo automático...';
	@override String issueFound({required Object count}) => '${count} problema(s) encontrado(s)';
	@override String get noIssue => 'Todas as verificações passaram';
	@override String get details => 'Detalhes técnicos';
	@override String get copyDetails => 'Copiar detalhes';
	@override String get detailsCopied => 'Log de diagnóstico copiado para a área de transferência';
	@override String get stepPhysical => 'Rede física e gateway';
	@override String get stepDns => 'Motor DNS e Fake-IP';
	@override String get stepCore => 'Processo do núcleo e portas';
	@override String get stepProxy => 'Configuração do proxy do sistema';
	@override String get stepHandshake => 'Handshake ponta a ponta com a internet';
	@override String get suggestedAction => 'Sugestão';
	@override String get autoRepairAction => 'Reparar agora';
	@override String get enterDomain => 'Digite um domínio';
	@override String get checking => 'Verificando...';
	@override String aQueryFailed({required Object p}) => 'Falha na consulta A: ${p}';
	@override String aaaaQueryFailed({required Object p}) => 'Falha na consulta AAAA: ${p}';
	@override String get success => 'Sucesso';
	@override String get failed => 'Falhou';
	@override String get suspectedPollution => 'Suspeita de envenenamento de DNS';
	@override String get domainLabel => 'Domínio';
	@override String get checkButton => 'Verificar';
	@override String get dnsSection => '1. Consulta DNS';
	@override String get directHttpSection => '2. HTTP (via TUN, ative o TUN primeiro)';
	@override String proxyHttpSection({required Object p}) => '3. HTTP (via Proxy, porta: ${p})';
	@override String get tunNotEnabled => 'TUN não está ativado';
	@override String get routeTableSection => '4. Tabela de rotas';
	@override String get stepPhysicalDesc => 'Verifica o adaptador de rede físico, IP local e conectividade com o gateway';
	@override String get stepDnsDesc => 'Verifica a latência de resolução DNS local e o status do motor DNS do núcleo';
	@override String get stepCoreDesc => 'Verifica o status do processo Mihomo e as portas de escuta Mixed-Port / API';
	@override String get stepProxyDesc => 'Verifica as configurações de proxy do sistema e procura por proxies residuais (zumbi)';
	@override String get stepHandshakeDesc => 'Testa a latência ponta a ponta e o alcance até CDNs globais pelo nó ativo';
	@override String get shortStepPhysical => 'NIC';
	@override String get shortStepDns => 'DNS';
	@override String get shortStepCore => 'Núcleo';
	@override String get shortStepProxy => 'Proxy';
	@override String get shortStepHandshake => 'WAN';
	@override String valNicNormal({required Object p}) => 'Rede conectada (${p})';
	@override String get valNicNone => 'Nenhuma interface de rede disponível encontrada';
	@override String get valNicGatewayTimeout => 'IP local obtido, mas o gateway externo expirou';
	@override String get valNicError => 'Erro ao verificar a interface de rede';
	@override String valDnsNormal({required Object p}) => 'Resposta DNS normal (${p})';
	@override String get valDnsEmpty => 'A consulta DNS retornou uma lista vazia';
	@override String get valDnsTimeout => 'A consulta DNS expirou ou falhou';
	@override String valCoreNormal({required Object port, required Object mode}) => 'Núcleo saudável (Porta mista: ${port}, Modo: ${mode})';
	@override String get valCoreNotRunning => 'O serviço do núcleo não está em execução';
	@override String valCorePortConflict({required Object p}) => 'A porta ${p} está ocupada por outro programa';
	@override String get valCoreApiFailed => 'Núcleo sem resposta (falha na comunicação da API)';
	@override String get valCoreError => 'Erro ao verificar o núcleo';
	@override String valProxyActive({required Object port}) => 'Proxy do sistema ativo (127.0.0.1:${port})';
	@override String get valProxyDisabled => 'Proxy do sistema desativado (Modo Direto / TUN / Manual)';
	@override String get valProxyZombie => 'Proxy do sistema residual detectado (bloqueando a internet)';
	@override String get valProxyFailed => 'Falha ao ativar o proxy do sistema';
	@override String get valProxyWarning => 'Aviso de status do proxy do sistema';
	@override String valHandshakeNormal({required Object node, required Object delay}) => 'Handshake com a internet normal (${node} • ${delay} ms)';
	@override String valHandshakeFailed({required Object node, required Object err}) => 'Falha no handshake do nó atual [${node}] (${err})';
	@override String get valHandshakeSkipped => 'Núcleo não iniciado, teste de handshake ignorado';
	@override String get valHandshakeError => 'Erro no handshake com a internet';
	@override String get issueNicDisconnected => 'Placa de rede não conectada a nenhuma rede (cabo desconectado, Wi-Fi desligado ou modo avião)';
	@override String get suggestNicCheck => 'Verifique o cabo Ethernet, a conexão Wi-Fi ou o status do adaptador de rede';
	@override String get suggestNicReset => 'Tente desativar e reativar o adaptador de rede nas configurações do sistema';
	@override String get issueNicGatewayUnreachable => 'Conectado à LAN, mas o gateway externo está inacessível (portal cativo, login necessário ou roteador offline)';
	@override String get suggestNicGateway => 'Verifique o status do roteador ou abra o navegador para concluir o portal cativo / autenticação web';
	@override String get issueDnsPollution => 'O serviço DNS local não está respondendo; possível poluição de DNS ou sequestro de gateway';
	@override String get suggestDnsReset => 'Redefina o DNS do sistema ou ative o DNS criptografado inteligente (DoH/DoT) no Wmimo';
	@override String get actionFlushDns => 'Limpar cache DNS do sistema';
	@override String get suggestDnsSlow => 'A latência de DNS está alta; considere ativar o DNS criptografado inteligente';
	@override String get issueDnsFailed => 'Falha na resolução DNS local; não foi possível resolver nomes de domínio para endereços IP';
	@override String get suggestDnsFlush => 'Clique para limpar o cache DNS ou ative o DNS criptografado nas configurações do Wmimo';
	@override String get issueCorePortConflict => 'Conflito de porta detectado! Outro app ou serviço de proxy está ocupando a porta';
	@override String get suggestCoreChangePort => 'Feche outros clientes de proxy completamente ou altere a porta nas configurações do Wmimo';
	@override String get actionRestartCore => 'Reiniciar núcleo';
	@override String get issueCoreStopped => 'O processo do núcleo Wmimo está parado no momento';
	@override String get suggestCoreStart => 'Clique no botão de conexão na tela inicial ou clique em Iniciar núcleo abaixo';
	@override String get actionStartCore => 'Iniciar processo do núcleo';
	@override String get issueCoreFrozen => 'O processo do núcleo não está respondendo ou a autenticação da API não corresponde';
	@override String get suggestCoreRestart => 'Reinicie o núcleo para recuperar o serviço';
	@override String get suggestCoreReinstall => 'Tente reiniciar o núcleo ou reinstalar os drivers do serviço';
	@override String get issueProxyZombie => 'O proxy residual do sistema encaminha o tráfego para uma porta inativa, causando perda de internet';
	@override String get suggestProxyReset => 'Clique em Limpar e redefinir proxy do sistema abaixo para restaurar a internet imediatamente';
	@override String get actionResetProxy => 'Limpar e redefinir proxy do sistema';
	@override String get issueProxyBlocked => 'Proxy do sistema não aplicado, possivelmente bloqueado por antivírus ou limites de permissão';
	@override String get suggestProxyReapply => 'Clique abaixo para registrar novamente e forçar a aplicação do proxy do sistema';
	@override String get actionReapplyProxy => 'Reaplicar proxy do sistema';
	@override String get issueProxyRead => 'Exceção não fatal ao ler as configurações de proxy do sistema';
	@override String get issueHandshakeBlocked => 'O nó proxy atual não consegue conectar à internet; handshake falhou ou foi bloqueado';
	@override String get suggestHandshakeSwitch => 'O nó pode estar fora do ar ou inacessível; mude para outro nó';
	@override String suggestHandshakeSlow({required Object delay}) => 'Alta latência do nó (${delay} ms); considere testar e selecionar um nó mais próximo';
	@override String get suggestHandshakeCheck => 'Verifique a configuração do nó ou altere o destino do teste de latência';
	@override String get conclusionPerfect => 'Pipeline excelente! Todos os nós de rede e configurações de proxy estão funcionando perfeitamente.';
	@override String get conclusionGood => 'Pipeline geralmente normal, pequena latência ou avisos não críticos detectados.';
	@override String get conclusionWarning => 'Problemas detectados no pipeline de rede ou proxy; use o Reparo em um clique abaixo.';
	@override String get conclusionCritical => 'Bloqueio grave de rede! Rede local desconectada ou núcleo de proxy bloqueado.';
	@override String valProxyTunActive({required Object mode}) => 'Adaptador virtual TUN ativo (${mode})';
	@override String fakeIpActive({required Object ip}) => 'Fake-IP ativo (${ip})';
}

// Path: SpeedTestScreen
class _Translations$SpeedTestScreen$pt implements Translations$SpeedTestScreen$en {
	_Translations$SpeedTestScreen$pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Teste de velocidade';
	@override String get startTest => 'Iniciar teste';
	@override String get stopTest => 'Parar teste';
	@override String get reTest => 'Testar novamente';
	@override String get ready => 'Pronto';
	@override String get testingPing => 'Testando ping e jitter...';
	@override String get testingDownload => 'Testando velocidade de download...';
	@override String get testingUpload => 'Testando velocidade de upload...';
	@override String get completed => 'Teste concluído';
	@override String get stopped => 'Parado';
	@override String get ping => 'Ping';
	@override String get jitter => 'Jitter';
	@override String get download => 'Download';
	@override String get upload => 'Upload';
	@override String get currentProxy => 'Proxy atual';
	@override String get directConnection => 'Modo direto';
	@override String get server => 'Servidor de teste de velocidade';
	@override String get serverLocation => 'Localização do servidor';
	@override String get realtimeSpeed => 'Curva de velocidade em tempo real';
	@override String get peakSpeed => 'Velocidade máxima';
	@override String get avgSpeed => 'Velocidade média';
	@override String get testHistory => 'Histórico';
	@override String get clearHistory => 'Limpar histórico';
	@override String get proxyNotRunningTip => 'O núcleo do proxy não está em execução. Conecte primeiro ou mude para o modo direto.';
	@override String get switchToDirect => 'Usar direto';
	@override String get testFailedNoData => 'Falha no teste de velocidade: não foi possível acessar o servidor. Verifique a rede ou troque de servidor.';
	@override String get activeNode => 'Nó de saída ativo';
	@override String get serverRegionCloudflare => 'CDN Anycast global';
	@override String get serverRegionFast => 'Backbone de streaming de mídia';
	@override String get serverRegionApple => 'Apple / Akamai Edge CDN';
	@override String get serverRegionCachefly => 'CDN Backbone global';
	@override String get gradeS => 'Nível S';
	@override String get gradeSDesc => 'Esports pro / Ultra fluido';
	@override String get gradeA => 'Nível A';
	@override String get gradeADesc => 'Estável e fluido / Impecável';
	@override String get gradeB => 'Nível B';
	@override String get gradeBDesc => 'Pequena latência / Jogos casuais';
	@override String get gradeC => 'Nível C';
	@override String get gradeCDesc => 'Alta latência / Precisa de um nó melhor';
	@override String get stream8k => '8K Ultra HD';
	@override String get stream8kDesc => 'Carregamento instantâneo / Qualidade sem perdas';
	@override String get stream4k => '4K UHD';
	@override String get stream4kDesc => 'Reprodução fluida / Dolby Vision';
	@override String get stream1080pDesc => 'Full HD / Reprodução contínua';
	@override String get streamSd => 'SD';
	@override String get streamSdDesc => 'Pequeno buffering / Web básica';
	@override String get meetingExcellent => 'Excelente';
	@override String get meetingExcellentDesc => 'Videochamadas em HD / Zero travamentos';
	@override String get meetingGood => 'Bom';
	@override String get meetingGoodDesc => 'Voz e vídeo claros e consistentes';
	@override String get meetingFair => 'Razoável';
	@override String get meetingFairDesc => 'Upload lento / Áudio recomendado';
	@override String get reportTitle => 'Relatório de teste de velocidade Wmimo';
	@override String get reportTestNode => 'Nó de teste';
	@override String get reportModeProxy => 'Proxy';
	@override String get reportModeDirect => 'Direto';
	@override String get reportGaming => 'Jogos';
	@override String get reportStreaming => 'Streaming';
	@override String get reportMeeting => 'Videoconferência';
	@override String get reportTestTime => 'Hora do teste';
}

// Path: loginScreen
class _Translations$loginScreen$pt implements Translations$loginScreen$en {
	_Translations$loginScreen$pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get login => 'Entrar';
	@override String get register => 'Criar conta';
	@override String get forgotPassword => 'Esqueceu a senha';
	@override String get provider => 'Provedor';
	@override String get providerName => 'Código/Alias/URL do ${_root.loginScreen.provider}';
	@override String get providerNameRequired => 'Digite o código/alias/URL do ${_root.loginScreen.provider}';
	@override String get account => 'Conta';
	@override String get accountRequired => 'Digite a conta';
	@override String get email => 'E-mail';
	@override String get emailRequired => 'Digite o endereço de e-mail';
	@override String get password => 'Senha';
	@override String get passwordRequired => 'Digite a senha';
	@override String get validEmailRequired => 'Digite um endereço de e-mail válido';
	@override String passwordMinLength({required Object minLength}) => 'A senha deve ter pelo menos ${minLength} caracteres';
	@override String get unsupportedProvider => '${_root.loginScreen.provider} não suportado';
	@override String get unsupportedProviderType => 'Tipo de ${_root.loginScreen.provider} não suportado';
	@override String get unActivedProvider => 'O recurso de login não está ativado';
	@override String providerLoginSupportRequired({required Object p}) => 'Solicite o código/alias do provedor ao seu ${_root.loginScreen.provider}.\nPara integração de ${_root.loginScreen.provider}, consulte: ${p}';
	@override String get providerDisclaimer => 'Aviso: ${_root.loginScreen.provider} é um serviço de terceiros e não é afiliado a este aplicativo';
	@override String get createSessionFailed => 'Falha ao criar sessão, verifique o provedor ou a conta';
}

// Path: main
class _Translations$main$pt implements Translations$main$en {
	_Translations$main$pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override late final _Translations$main$tray$pt tray = _Translations$main$tray$pt._(_root);
}

// Path: meta
class _Translations$meta$pt implements Translations$meta$en {
	_Translations$meta$pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get enable => 'Ativar';
	@override String get disable => 'Desativar';
	@override String get open => 'Abrir';
	@override String get close => 'Fechar';
	@override String get quit => 'Sair';
	@override String get add => 'Adicionar';
	@override String get addSuccess => 'Adicionado com sucesso';
	@override String addFailed({required Object p}) => 'Falha ao adicionar: ${p}';
	@override String get remove => 'Remover';
	@override String get removeConfirm => 'Tem certeza de que deseja excluir?';
	@override String get edit => 'Editar';
	@override String get view => 'Visualizar';
	@override String get remark => 'Observação';
	@override String get byDefault => 'Padrão';
	@override String get editRemark => 'Editar observação';
	@override String get more => 'Mais';
	@override String get tips => 'Informações';
	@override String get selectAll => 'Selecionar tudo';
	@override String get copy => 'Copiar';
	@override String get paste => 'Colar';
	@override String get cut => 'Recortar';
	@override String get save => 'Salvar';
	@override String get ok => 'OK';
	@override String get cancel => 'Cancelar';
	@override String get faq => 'FAQ';
	@override String get doc => 'Documentação';
	@override String get htmlTools => 'Conjunto de ferramentas HTML';
	@override String get download => 'Baixar';
	@override String get loading => 'Carregando...';
	@override String get days => 'Dias';
	@override String get hours => 'Horas';
	@override String get minutes => 'Minutos';
	@override String get seconds => 'Segundos';
	@override String get milliseconds => 'Milissegundos';
	@override String get protocol => 'Protocolo';
	@override String get search => 'Pesquisar';
	@override String get custom => 'Personalizado';
	@override String get connect => 'Conectar';
	@override String get disconnect => 'Desconectar';
	@override String get connected => 'Conectado';
	@override String get disconnected => 'Desconectado';
	@override String get connecting => 'Conectando';
	@override String get connectTimeout => 'Tempo limite de conexão';
	@override String get timeout => 'Tempo limite';
	@override String get timeoutDuration => 'Duração do tempo limite';
	@override String get latency => 'Latência';
	@override String get latencyTest => 'Teste de latência';
	@override String get networkCheck => 'Verificação de rede';
	@override String get speedTest => 'Teste de velocidade';
	@override String get language => 'Idioma';
	@override String get next => 'Próximo';
	@override String get done => 'Concluído';
	@override String get apply => 'Aplicar';
	@override String get refresh => 'Atualizar';
	@override String get retry => 'Tentar novamente?';
	@override String get update => 'Atualizar';
	@override String get updateInterval => 'Intervalo de atualização';
	@override String updateFailed({required Object p}) => 'Falha ao atualizar: ${p}';
	@override String get updateInterval5mTips => 'Mínimo: 5m';
	@override String get updateIntervalPreferByProfile => 'Preferir configurações do provedor';
	@override String get none => 'Nenhum';
	@override String get reset => 'Redefinir';
	@override String get resetConfirm => 'Tem certeza de que deseja redefinir todas as configurações do aplicativo?';
	@override String get resetSuccess => 'As configurações do aplicativo foram redefinidas para o padrão';
	@override String get resetCoreConfirm => 'Tem certeza de que deseja redefinir as configurações do núcleo e sobrescritas?';
	@override String get resetCoreSuccess => 'As configurações do núcleo foram redefinidas para o padrão';
	@override String get authentication => 'Autenticação';
	@override String get submit => 'Enviar';
	@override String get user => 'Usuário';
	@override String get account => 'Conta';
	@override String get password => 'Senha';
	@override String get decryptPassword => 'Senha de descriptografia';
	@override String get required => 'Obrigatório';
	@override String get go => 'Continuar';
	@override String get sudoPassword => 'senha sudo (necessária para o modo TUN)';
	@override String get other => 'Outro';
	@override String get dns => 'DNS';
	@override String get url => 'URL';
	@override String get urlInvalid => 'URL inválida';
	@override String get urlCannotEmpty => 'O link não pode ficar vazio';
	@override String get urlTooLong => 'A URL é muito longa (>8182)';
	@override String get copyUrl => 'Copiar link';
	@override String get openUrl => 'Abrir link';
	@override String get shareUrl => 'Compartilhar link';
	@override String get coreSettingTips => 'Nota: após modificar a configuração, reconecte para entrar em vigor';
	@override String get overwrite => 'Sobrescrever';
	@override String get overwriteCustom => 'Sobrescrita personalizada';
	@override String get overwriteAppend => 'Anexar sobrescrita';
	@override String get overwriteTips => 'Perfil original <- Sobrescrita personalizada <- Sobrescrita do app';
	@override String get noOverwrite => 'Não sobrescrever';
	@override String get overwriteSettings => 'Configurações de sobrescrita';
	@override String get diversionTemplates => 'Modelos de roteamento';
	@override String get ruleProviders => 'Conjuntos de regras (RuleSet)';
	@override String get ruleTemplates => 'Modelos de regras';
	@override String get proxyGroupsTemplates => 'Modelos de grupos';
	@override String get proxyGroups => 'Grupos de proxy';
	@override String get proxyNodeList => 'Lista de nós proxy';
	@override String proxyNodeFailure({required Object p}) => 'Os seguintes nós proxy expiraram e foram removidos automaticamente: ${p}';
	@override String get externalController => 'Controlador externo';
	@override String get secret => 'Segredo';
	@override String get tcpConcurrent => 'Handshake TCP simultâneo';
	@override String get globalClientFingerprint => 'Impressão digital global TLS';
	@override String get allowLanAccess => 'Acesso de dispositivos na LAN';
	@override String get mixedPort => 'Porta de proxy mista';
	@override String get logLevel => 'Nível de log';
	@override String get findProcessMode => 'Modo de localização de processo';
	@override String get tcpkeepAliveInterval => 'Intervalo Keep-alive TCP';
	@override String get delayTestUrl => 'URL do teste de latência';
	@override String get delayTestTimeout => 'Tempo limite do teste de latência (ms)';
	@override String get tun => 'TUN';
	@override String get ntp => 'NTP';
	@override String get tls => 'TLS';
	@override String get geo => 'GEO';
	@override String get geoDownloadByProxy => 'Baixar RuleSet Geo via proxy';
	@override String get geoRulesetTips => 'GeoSite/GeoIP será convertido no RuleSet correspondente';
	@override String get asnNotSupportInIosTips => 'Devido às limitações de memória do sistema iOS, as regras IP-ASN e SRC-IP-ASN serão ignoradas no iOS.';
	@override String get sniffer => 'Sniffer';
	@override String get userAgent => 'UserAgent';
	@override String get launchAtStartup => 'Iniciar com o sistema';
	@override String get launchAtStartupRunAsAdmin => 'Reinicie o Wmimo como administrador';
	@override String get launchAtStartupMacTips => 'Registra um LaunchAgent de usuário (~/Library/LaunchAgents). No macOS 13+, se não iniciar automaticamente, permita o Wmimo em Ajustes do Sistema → Geral → Itens de Início.';
	@override String get launchAtStartupLinuxTips => 'Grava uma entrada de inicialização automática XDG (~/.config/autostart). Se estiver usando um AppImage, mantenha o arquivo AppImage em um local permanente.';
	@override String get launchAtStartupOpenSystemSettings => 'Gerenciar entrada de inicialização';
	@override String get launchAtStartupMacTranslocationError => 'O Wmimo está sendo executado a partir de um caminho temporário do App Translocation do macOS. Mova o Wmimo.app para a pasta Aplicativos antes de ativar Iniciar com o sistema.';
	@override String get tunModeRunAsAdmin => 'O modo TUN requer permissões de administrador do sistema, reinicie o aplicativo como administrador';
	@override String get tunSwitchToSystemProxy => 'Deseja alternar temporariamente para o [Modo proxy do sistema] para continuar conectando?';
	@override String get tunCreateAdapterFailedAdmin => 'Falha ao criar o adaptador virtual TUN: Acesso negado.\nO modo TUN requer privilégios de administrador. Clique com o botão direito e escolha [Executar como administrador], ou desative o modo TUN na tela principal/configurações do núcleo e conecte usando o proxy do sistema.';
	@override String get portableMode => 'Modo portátil';
	@override String get portableModeDisableTips => 'Se precisar sair do modo portátil, encerre o [Wmimo] e exclua manualmente a pasta [portable] no mesmo diretório de [wmimo.exe]';
	@override String get systemProxy => 'Proxy do sistema';
	@override String get autoConnectAfterLaunch => 'Conexão automática após iniciar';
	@override String get autoConnectAtBoot => 'Conexão automática após iniciar o sistema';
	@override String get autoConnectAtBootTips => 'É necessário suporte do sistema; alguns sistemas também podem exigir que [iniciar automaticamente] esteja ativado.';
	@override String get hideAfterLaunch => 'Ocultar janela após iniciar';
	@override String get autoSetSystemProxy => 'Definir proxy do sistema automaticamente ao conectar';
	@override String get bypassSystemProxy => 'Domínios permitidos para ignorar o proxy do sistema';
	@override String get excludeFromRecent => 'Ocultar de [Tarefas recentes]';
	@override String get wakeLock => 'Bloqueio de suspensão (Wake Lock)';
	@override String get hideVpn => 'Ocultar ícone VPN';
	@override String get hideVpnTips => 'Ativar o IPv6 fará com que esta função falhe';
	@override String get hideDockIcon => 'Ocultar ícone do Dock';
	@override String get showTrayTraffic => 'Mostrar tráfego na bandeja';
	@override String get website => 'Site';
	@override String get homePage => 'Página inicial';
	@override String get rule => 'Regra';
	@override String get global => 'Global';
	@override String get direct => 'Direto';
	@override String get block => 'Bloquear';
	@override String get qrcode => 'Código QR';
	@override String get qrcodeTooLong => 'O texto é longo demais para ser exibido';
	@override String get qrcodeShare => 'Compartilhar código QR';
	@override String get textToQrcode => 'Texto para código QR';
	@override String get qrcodeScan => 'Escanear código QR';
	@override String get qrcodeScanResult => 'Resultado do escaneamento';
	@override String get qrcodeScanFromImage => 'Escanear de imagem';
	@override String get qrcodeScanFromClipboard => 'Da área de transferência';
	@override String get qrcodeRecognized => 'Código QR reconhecido';
	@override String get qrcodeDropHint => 'Clique nos botões acima para capturar a tela ou selecionar uma imagem';
	@override String get confirmImport => 'Confirmar importação';
	@override String get reScan => 'Escanear novamente';
	@override String get qrcodeScanResultFailed => 'Falha ao analisar a imagem, verifique se a captura é um código QR válido';
	@override String get qrcodeScanResultEmpty => 'O resultado do escaneamento está vazio';
	@override String get screenshot => 'Captura de tela';
	@override String get backupAndSync => 'Backup e sincronização';
	@override String get importSuccess => 'Importação concluída';
	@override String get rewriteConfirm => 'Este arquivo substituirá a configuração local existente. Deseja continuar?';
	@override String get importAndExport => 'Importar e exportar';
	@override String get import => 'Importar';
	@override String get importFromUrl => 'Importar de URL';
	@override String get export => 'Exportar';
	@override String get send => 'Enviar';
	@override String get receive => 'Receber';
	@override String get sendConfirm => 'Confirmar envio?';
	@override String get continueConnectConfirm => 'Continuar conectando?';
	@override String get termOfUse => 'Termos de Serviço';
	@override String get privacyPolicy => 'Privacidade e Política';
	@override String get log => 'Log';
	@override String get coreLog => 'Logs do núcleo';
	@override String get core => 'Núcleo';
	@override String get help => 'Ajuda';
	@override String get tutorial => 'Tutorial';
	@override String get board => 'Painel';
	@override String get boardOnline => 'Usar painel online';
	@override String get boardOnlineUrl => 'URL do painel online';
	@override String get boardLocalPort => 'Porta do painel local';
	@override String get connections => 'Conexões';
	@override String get closeAllConnections => 'Fechar todas as conexões';
	@override String get searchConnections => 'Pesquisar conexões (Domínio/IP/Regra/Processo)';
	@override String get noFilterResults => 'Nenhuma conexão correspondente';
	@override String get searchRules => 'Pesquisar regras (Tipo/Payload/Proxy)';
	@override String get searchProfiles => 'Pesquisar perfis (Nome/URL/Observação)';
	@override String get searchProxies => 'Pesquisar proxies (Nome/Região/Regex)';
	@override String get noMatchingProfiles => 'Nenhum perfil correspondente encontrado';
	@override String get rules => 'Regras de roteamento';
	@override String get clear => 'Limpar';
	@override String get copySuccess => 'Copiado para a área de transferência';
	@override String get alwayOnVPN => 'Conexão sempre ativa';
	@override String get disableFontScaler => 'Desativar escala da fonte (reinicie para aplicar)';
	@override String get autoOrientation => 'Girar com a tela';
	@override String get restartTakesEffect => 'Reinicie para entrar em vigor';
	@override String get reconnectTakesEffect => 'Reconecte para entrar em vigor';
	@override String get runtimeProfile => 'Perfil em execução';
	@override String get willCompleteAfterRebootInstall => 'Reinicie o dispositivo para concluir a instalação da extensão do sistema';
	@override String get willCompleteAfterRebootUninstall => 'Reinicie o dispositivo para concluir a desinstalação da extensão do sistema';
	@override String get requestNeedsUserApproval => '1. Permita que o Wmimo instale extensões do sistema em [Ajustes do Sistema]-[Privacidade e Segurança]\n2. Em [Ajustes do Sistema]-[Geral]-[Itens de Início e Extensões]-[Extensão de Rede], ative [wmimoServiceSE]\nreconecte após concluir';
	@override String get FullDiskAccessPermissionRequired => 'Ative a permissão wmimoServiceSE em [Ajustes do Sistema]-[Privacidade e Segurança]-[Acesso Total ao Disco] e reconecte.';
	@override String get proxy => 'Proxy';
	@override String get theme => 'Tema';
	@override String get themeLight => 'Claro';
	@override String get themeDark => 'Escuro';
	@override String get themeSystem => 'Sistema';
	@override String get tvMode => 'Modo TV';
	@override String get autoUpdate => 'Atualização automática';
	@override String get updateChannel => 'Canal de atualização automática';
	@override String get onlineCustomerService => 'Atendimento online';
	@override String get subscriptionChannel => 'Canal de assinatura';
	@override String hasNewVersion({required Object p}) => 'Atualizar versão ${p}';
	@override String get autoDownloadPkg => 'Baixar pacotes de atualização automaticamente';
	@override String get devOptions => 'Opções do desenvolvedor';
	@override String get joinUs => 'Junte-se a nós';
	@override String get about => 'Sobre';
	@override String get name => 'Nome';
	@override String get version => 'Versão';
	@override String get notice => 'Aviso';
	@override String get sort => 'Reordenar';
	@override String get recommended => 'Recomendado';
	@override String innerError({required Object p}) => 'Erro interno: ${p}';
	@override String get share => 'Compartilhar';
	@override String get importFromClipboard => 'Importar da área de transferência';
	@override String get exportToClipboard => 'Exportar para a área de transferência';
	@override String get server => 'Servidor';
	@override String get port => 'Porta';
	@override String get donate => 'Doar';
	@override String get setting => 'Configurações';
	@override String get settingCore => 'Configurações do núcleo';
	@override String get settingApp => 'Configurações do app';
	@override String get coreOverwrite => 'Sobrescrita do núcleo';
	@override String get iCloud => 'iCloud';
	@override String get webdav => 'WebDAV';
	@override String get lanSync => 'Sincronização LAN';
	@override String get lanSyncNotQuitTips => 'Não saia desta interface antes que a sincronização seja concluída';
	@override String get deviceNoSpace => 'Espaço em disco insuficiente';
	@override String get hideSystemApp => 'Ocultar apps do sistema';
	@override String get hideAppIcon => 'Ocultar ícones de apps';
	@override String get openDir => 'Abrir diretório de arquivos';
	@override String get type => 'Tipo';
	@override String get fileChoose => 'Selecionar arquivo';
	@override String get filePathCannotEmpty => 'O caminho do arquivo não pode ficar vazio';
	@override String fileNotExist({required Object p}) => 'O arquivo não existe: ${p}';
	@override String fileTypeInvalid({required Object p}) => 'Tipo de arquivo inválido: ${p}';
	@override String get uwpExemption => 'Isenções de isolamento de rede UWP';
	@override String get getProfile => 'Obter assinatura';
	@override String get buyProfile => 'Comprar assinatura';
	@override String get addProfile => 'Adicionar assinatura';
	@override String get myProfiles => 'Assinaturas';
	@override String get profileEdit => 'Editar perfil';
	@override String get profileNeedActive => 'Defina este perfil como o perfil atual primeiro e depois inicie/reconecte';
	@override String get profileDownloadBackupChannel => 'Ativar canal de download de backup';
	@override String get profileDownloadBackupChannelTips => 'Canal de download por proxy fornecido pelo Wmimo (nenhuma informação é armazenada)';
	@override String get profileEditReloadAfterProfileUpdate => 'Recarregar após atualizar o perfil';
	@override String get profileRulesAppendApplePush => 'Anexar regras de Notificação Push da Apple';
	@override String get profileRulesAppendProxyTips => 'As regras serão definidas automaticamente para o primeiro proxy em [proxy-groups] da configuração original do tipo [url-test] ou [select]';
	@override String get profileImport => 'Importar perfil';
	@override String get profileAddUrlOrContent => 'Adicionar URL de assinatura';
	@override String get profileUrlOrContent => 'URL / Conteúdo da assinatura';
	@override String get profileUrlOrContentHit => 'URL ou conteúdo da assinatura [Obrigatório]';
	@override String get profileUrlOrContentCannotEmpty => 'A URL ou conteúdo da assinatura não pode ficar vazio';
	@override String get overview => 'Visão geral';
	@override String get trafficStats => 'Estatísticas de tráfego';
	@override String get realtimeMonitor => 'Monitoramento em tempo real';
	@override String get realtimeUpload => 'Upload em tempo real';
	@override String get realtimeDownload => 'Download em tempo real';
	@override String get sessionUpload => 'Upload da sessão';
	@override String get sessionDownload => 'Download da sessão';
	@override String get planUsage => 'Uso do plano';
	@override String get memoryUsage => 'Memória';
	@override String get remaining => 'Restante';
	@override String get expireTime => 'Data de expiração';
	@override String get tunMode => 'Modo TUN';
	@override String daysAgo({required Object p}) => '${p} dias atrás';
	@override String hoursAgo({required Object p}) => '${p} horas atrás';
	@override String get lessThanOneHourAgo => '< 1 hora atrás';
	@override String get inUse => 'Em uso';
	@override String get remoteSubscription => 'Assinatura remota';
	@override String get noTrafficData => 'Nenhuma estatística de uso fornecida';
	@override String get localProfile => 'Arquivo local';
	@override String get viewYamlConfig => 'Ver configuração YAML';
	@override String get editYamlConfig => 'Editar configuração YAML';
	@override String get copySubscriptionUrl => 'Copiar URL da assinatura';
	@override String get qrCode => 'Código QR';
	@override String get deleteProfile => 'Excluir perfil';
	@override String get noProfilesYet => 'Nenhuma assinatura ainda';
	@override String get addProfilePrompt => 'Clique em + no canto superior direito para adicionar uma URL ou importar um arquivo';
	@override String get subscriptionUrlCopied => 'URL da assinatura copiada para a área de transferência';
	@override String autoGroupTip({required Object group, required Object type}) => '[${group}] é um grupo de política automático (${type}), que seleciona nós automaticamente com base na latência/disponibilidade. Para selecionar um nó manualmente, mude em grupos de política manuais.';
	@override String switchNodeFailed({required Object p}) => 'Falha ao trocar de nó: ${p}';
	@override String nodeSelected({required Object p}) => 'Nó selecionado: ${p}';
	@override String get startingCoreAndTesting => 'Iniciando núcleo e testando latência...';
	@override String chartMinutes({required Object p}) => '${p} min';
	@override String get chartUpload => 'Upload';
	@override String get chartDownload => 'Download';
	@override String get author => 'Autor';
	@override String get githubRepo => 'Repositório de código aberto';
	@override String get openSourceLicense => 'Licença';
	@override String get submitFeedback => 'Feedback e problemas';
	@override String get copiedToClipboard => 'Copiado para a área de transferência';
	@override String get autoScrollEnabled => 'Rolagem automática ativada';
	@override String get autoScrollDisabled => 'Rolagem automática desativada';
	@override String get pauseLogs => 'Pausar logs em tempo real';
	@override String get resumeLogs => 'Retomar logs em tempo real';
	@override String get scrollToLatest => 'Rolar para o mais recente';
	@override String get scrollToBottom => 'Rolar para o final';
	@override String newLogsCount({required Object p}) => '(${p} novos logs)';
	@override String get copiedLogContent => 'Conteúdo do log copiado';
	@override String get copyLog => 'Copiar log';
	@override String get noLogsPrompt => 'Sem logs ainda. Os logs do núcleo aparecerão após iniciar o proxy.';
	@override String get searchLogsHint => ' (IP, Domínio, Regra, Erro...)';
	@override String get offlinePreviewPrompt => 'Modo de pré-visualização offline. Inicie o proxy para ativar o roteamento e o teste de latência.';
	@override String get manualSelect => 'Manual';
	@override String get autoSelect => 'Seleção automática';
	@override String get speedTestGroup => 'Testar latência do grupo';
	@override String get pause => 'Pausar';
	@override String get resume => 'Retomar';
	@override String get ipInfo => 'Informações de IP';
	@override String get ipFetching => 'Obtendo informações de IP...';
	@override String get ipCopied => 'Endereço IP copiado para a área de transferência';
	@override String get ipLocation => 'Localização';
	@override String get ipIsp => 'Provedor';
	@override String get ipTapToFetch => 'Toque para obter informações de IP';
	@override String get ipProxy => 'Saída do proxy';
	@override String get ipDirect => 'Direto local';
	@override String get ipAsn => 'ASN';
	@override String get ipOrg => 'Organização';
	@override String get ipTimezone => 'Fuso horário';
	@override String get ipCoordinates => 'Coordenadas';
	@override String get ipMoreDetails => 'Mais detalhes';
	@override String get ipLessDetails => 'Recolher';
	@override String get collapseAll => 'Recolher todos os grupos';
	@override String get expandAll => 'Expandir todos os grupos';
	@override String get donateTitle => 'Apoie o Wmimo';
	@override String get donateThankYou => 'O Wmimo é gratuito e de código aberto. Se ele deixa sua experiência de rede mais fluida, seu apoio ajuda a manter o desenvolvimento e a manutenção contínuos.';
	@override String get tokenCurrency => 'Token';
	@override String get networkChain => 'Rede';
	@override String get depositAddress => 'Endereço de depósito APTOS';
	@override String get clickToCopy => 'Clique para copiar';
	@override String get copyAddressBtn => 'Copiar endereço';
	@override String get donateAddressCopied => 'Endereço copiado. Obrigado pelo seu apoio.';
	@override String get donateTip => 'Certifique-se de que a rede selecionada seja APTOS antes de transferir. Compatível com Bybit e qualquer carteira Aptos.';
	@override String get qrcodeParsing => 'Analisando código QR...';
	@override String get qrcodeNotFound => 'Nenhum código QR detectado';
	@override String get qrcodeSupportHint => 'Suporta códigos QR de assinatura, nó e configuração';
	@override String get qrcodeCameraHint => 'Alinhe o código QR dentro da moldura para escanear automaticamente';
	@override String get flashlight => 'Lanterna';
	@override String get screenshotDesc => 'Capturar tela';
	@override String get fromImageDesc => 'Imagem local';
	@override String get fromClipboardDesc => 'Ler área de transferência';
	@override String get errorPrompt => 'Erro';
	@override String get copied => 'Copiado';
	@override String get sortAndFilterNodes => 'Ordenar e filtrar nós';
	@override String get sortOptions => 'Opções de ordenação';
	@override String get sortDefault => 'Padrão';
	@override String get sortLatency => 'Ordenar latência';
	@override String get sortName => 'Nome A-Z';
	@override String get sortRegion => 'Região';
	@override String get filterOptions => 'Opções de filtro';
	@override String portableUpdateTip({required Object version}) => 'Modo portátil detectado:\nA atualização automática no app não é suportada no modo portátil. Baixe o ZIP portátil mais recente do repositório e extraia para substituir.\n\nVersão mais recente: v${version}';
	@override String get portableModeTipTitle => 'Aviso de modo portátil';
	@override String get noNodesToSpeedTest => 'Nenhum nó disponível para testar';
	@override String alreadyLatestVersion({required Object version}) => 'Já está na versão mais recente (v${version})';
	@override String get checkUpdateFailed => 'Falha ao verificar atualizações, verifique sua conexão de rede';
	@override String get hideTimeoutNodes => 'Ocultar nós expirados e offline';
	@override String get hideTimeoutNodesDesc => 'Filtrar automaticamente nós inacessíveis';
	@override String get speedtestScenario => 'Cenário alvo de teste de velocidade';
	@override String get speedtestScenarioSwitch => 'Cenário alvo de teste de velocidade';
	@override String get speedtestScenarioDesc => 'Selecione alvos para testar conectividade e latência reais';
	@override String get speedtestAllNodes => 'Testar todos os nós';
	@override String get retestTimeoutNodes => 'Testar novamente nós expirados';
	@override String switchedTargetScenario({required Object target}) => 'Cenário alvo alterado: ${target}';
	@override String get notTested => 'Não testado';
	@override String get timeoutOrFailed => 'Tempo limite / Inacessível';
	@override String get identifiedRegion => 'Região';
	@override String get nodeProtocol => 'Protocolo';
	@override String get currentLatency => 'Latência';
	@override String get testScenario => 'Cenário de teste';
	@override String get belongsToGroup => 'Grupo';
	@override String get copyNodeName => 'Copiar nome';
	@override String get nodeNameCopied => 'Nome do nó copiado';
	@override String get testSingleNode => 'Testar nó';
	@override String get selectThisNode => 'Selecionar nó';
	@override String get allNodesNormal => 'Todos os nós estão disponíveis, não é necessário testar novamente';
	@override String get customUrlPrompt => 'URL personalizada (ex.: http://...)';
	@override String get customTarget => 'Alvo personalizado';
	@override String get downloadFailedTip => 'Falha ao baixar o pacote de atualização. Verifique a rede ou baixe pelo site.';
	@override String discoveredNewVersion({required Object version}) => 'Nova versão encontrada: v${version}';
	@override String get preparingUpdate => 'Preparando para iniciar a atualização...';
	@override String get downloadingPackage => 'Baixando pacote de atualização, aguarde...';
	@override String get downloadUpdateNow => 'Baixar atualização agora';
	@override String get downloadFromWeb => 'Baixar pelo site';
	@override String get switchSource => 'Trocar';
	@override String get serverSwitch => 'Servidor de teste de velocidade';
	@override String get autoDetectBest => 'Detectar melhor automaticamente';
	@override String get serverSwitchDesc => 'Selecione CDN ou alvo personalizado para testar a conectividade';
	@override String autoSelectedBest({required Object server, required Object ping}) => 'Melhor servidor selecionado automaticamente: ${server} (${ping} ms)';
	@override String get networkGradeTitle => 'Pontuação de qualidade da rede';
	@override String get copyReport => 'Copiar relatório';
	@override String get reportCopied => 'Relatório copiado para a área de transferência, pronto para compartilhar';
	@override String get gamingExperience => 'Jogos';
	@override String get streamingExperience => 'Streaming';
	@override String get meetingExperience => 'Conferência';
	@override String get customSpeedtestUrl => 'URL de download personalizada (https://...)';
	@override String get customSpeedtestSource => 'Servidor personalizado';
	@override String get userSpecifiedUrl => 'URL especificada pelo usuário';
	@override String cannotBeEmpty({required Object item}) => '${item} não pode ficar vazio';
	@override String alreadyExists({required Object item}) => '${item} já existe';
	@override String installFailedWithCode({required Object installer, required Object code}) => 'Falha ao instalar ${installer}, código de saída: ${code}';
	@override String get resetSystemProxy => 'Reparar rede / Redefinir proxy do sistema';
	@override String get resetSystemProxyDesc => 'Limpa configurações residuais de proxy do sistema e atualiza a rede para corrigir falhas de internet após encerramentos anormais';
	@override String get resetSystemProxySuccess => 'Proxy do sistema limpo e redefinido, rede restaurada';
	@override String get networkDiagnostics => 'Diagnóstico de rede e reparo automático';
	@override String get networkDiagnosticsDesc => 'Diagnostica interface de rede, DNS, portas do núcleo e integridade do proxy com reparo em um clique';
	@override String get sortLatencyDesc => 'Maior latência';
	@override String get sortNameDesc => 'Nome Z-A';
	@override String get sortMultiplier => 'Menor multiplicador';
	@override String get uwpLoopback => 'Utilitário de isenção de loopback UWP';
	@override String get uwpLoopbackDesc => 'Isenta Microsoft Store, Xbox, Minecraft e apps UWP para usar o proxy local';
	@override String get uwpExemptAllCommon => 'Isentar recomendados';
	@override String get uwpApplySuccess => 'Isenções de loopback UWP aplicadas com sucesso';
	@override String get common => 'Comum';
	@override String get exempted => 'Isento';
	@override String get notExempted => 'Não isento';
	@override String get deselectAll => 'Desmarcar tudo';
	@override String get userApps => 'Apps do usuário';
	@override String get systemApps => 'Apps do sistema';
	@override String get selectedOnly => 'Selecionados';
	@override String get proxySelectedMode => 'Proxy apenas nos apps selecionados';
	@override String get proxySelectedModeDesc => 'Os apps selecionados passam pelo proxy, os outros conectam diretamente';
	@override String get bypassSelectedMode => 'Ignorar apps selecionados';
	@override String get bypassSelectedModeDesc => 'Os apps selecionados conectam diretamente, os outros passam pelo proxy';
	@override String get invertSelection => 'Inverter seleção';
	@override String get all => 'Todos';
	@override String get showAppIcon => 'Mostrar ícone do app';
	@override String get proxySelection => 'Seleção de proxy';
	@override String get regionHk => '🇭🇰 Hong Kong';
	@override String get regionJp => '🇯🇵 Japão';
	@override String get regionSg => '🇸🇬 Singapura';
	@override String get regionTw => '🇹🇼 Taiwan';
	@override String get regionUs => '🇺🇸 Estados Unidos';
	@override String get regionKr => '🇰🇷 Coreia do Sul';
	@override String get macMoveToApplications => 'Mova o Wmimo para a pasta Aplicativos antes de iniciar';
	@override String get notifCurrentNode => 'Nó';
	@override String get notifMode => 'Modo';
	@override String get notifPort => 'Porta';
	@override String get notifProfile => 'Perfil';
	@override String get notifDisconnect => 'Desconectar';
	@override String get notifSwitchNode => 'Trocar nó';
	@override String get notifVpnConnected => 'Proxy VPN conectado';
	@override String get connectionDetails => 'Detalhes da conexão';
	@override String get sourceAddress => 'Endereço de origem';
	@override String get destinationAddress => 'Endereço de destino';
	@override String get host => 'Host';
	@override String get process => 'Processo';
	@override String get processPath => 'Caminho do processo';
	@override String get proxyChain => 'Cadeia de proxy';
	@override String get networkProtocol => 'Protocolo';
	@override String get trafficUpload => 'Tráfego de upload';
	@override String get trafficDownload => 'Tráfego de download';
	@override String get connectionDuration => 'Duração';
	@override String get connectionStart => 'Hora de início';
	@override String get copyHost => 'Copiar host';
	@override String get copyAllDetails => 'Copiar todos os detalhes';
	@override String get closeThisConnection => 'Fechar conexão';
	@override String get sortByDownload => 'Por download';
	@override String get sortByUpload => 'Por upload';
	@override String get sortBySpeed => 'Por velocidade';
	@override String get sortByDuration => 'Por duração';
	@override String get sortByHost => 'Por host';
	@override String get realtimeSpeed => 'Velocidade em tempo real';
	@override String get totalUpload => 'Upload total';
	@override String get totalDownload => 'Download total';
	@override String get activeConnections => 'Ativas';
	@override String get openInFolder => 'Mostrar na pasta';
	@override String get openProfilesDir => 'Abrir diretório de perfis';
	@override String get profilePatches => 'Sobrescritas de perfil';
	@override String nodeCount({required Object p}) => '${p} nós';
	@override String get copyFilePath => 'Copiar caminho do arquivo';
	@override String get duplicateProfile => 'Duplicar perfil';
	@override String get useThisProfile => 'Usar este perfil';
	@override String get websiteTest => 'Teste de site';
	@override String get testAll => 'Testar tudo';
	@override String get addTestWebsite => 'Adicionar site de teste';
	@override String get websiteName => 'Nome do site';
	@override String get websiteUrl => 'URL de teste';
	@override String get websiteNameHint => 'Nome do site (ex.: Cloudflare)';
	@override String get websiteInputEmpty => 'Digite o nome do site e a URL';
	@override String get autoRefresh => 'Atualização automática';
	@override String get currentProfile => 'Perfil atual';
	@override String get quickActions => 'Ações rápidas';
	@override String get fastest => 'Mais rápido';
	@override String get hideTimeout => 'Ocultar expirados';
	@override String get filteredTimeout => 'Expirados filtrados';
	@override String get tunDeviceCreateFailed => 'Falha ao criar o adaptador de rede virtual TUN';
	@override String get test => 'Testar';
	@override String get addWebsite => 'Adicionar site';
	@override String get maxWebsitesReached => 'Podem ser adicionados até 6 sites de teste';
	@override String get sideBySideLayout => 'Layout lado a lado';
	@override String get sideBySideLayoutTips => 'Exibir cartões do painel e listas de assinatura lado a lado em telas largas';
	@override String get uiAnimations => 'Animações da interface';
	@override String get uiAnimationsTips => 'Ativar transições suaves ao trocar de página, indicadores de status e recolhimento de cartões';
	@override String get homeCardsManage => 'Cartões do painel';
	@override String get homeCardsManageTips => 'Personalizar a visibilidade dos cartões no painel inicial';
	@override String get cardTrafficChart => 'Estatísticas de tráfego';
	@override String get cardWebsiteTest => 'Teste de latência de site';
	@override String get cardIpInfo => 'Informações de IP e saída';
	@override String get cardSubscription => 'Assinatura e cota';
	@override String get cardQuickActions => 'Ferramentas de ação rápida';
	@override String get resetDefaultCards => 'Restaurar padrões';
	@override String get collapseAllCards => 'Recolher tudo';
	@override String get expandAllCards => 'Expandir tudo';
	@override String get sectionGeneral => 'Geral e núcleo';
	@override String get sectionRoutingTools => 'Roteamento, cadeia e diagnóstico';
	@override String get sectionData => 'Dados e sincronização';
	@override String get sectionSupport => 'Ajuda e sobre';
	@override String get sectionAppearance => 'Aparência e comportamento';
	@override String get sectionNetworkSub => 'Teste de velocidade e requisições';
	@override String get sectionDesktop => 'Integração com desktop (início, bandeja e proxy)';
	@override String get sectionMobile => 'Manutenção em segundo plano e permissões';
	@override String get sectionLaunchConnect => 'Inicialização e conexão';
	@override String get sectionUpdates => 'Atualizações';
	@override String get sectionReset => 'Redefinir';
	@override String get sectionCoreBasic => 'Ouvintes e controle';
	@override String get sectionCoreRouting => 'Roteamento, TUN e acesso';
	@override String get sectionCoreRules => 'Regras e sobrescrita';
	@override String get sectionCoreProtocol => 'Transporte e protocolos';
	@override String get sectionCoreServices => 'Serviços do núcleo';
	@override String get batteryOptimization => 'Otimização de bateria (manter ativo)';
	@override String get batteryOptimizationExempted => 'Isento';
	@override String get batteryOptimizationRestricted => 'Restrito (toque para permitir)';
	@override String get appPermissionsSettings => 'Permissões de apps do sistema';
	@override String get previewFinalConfig => 'Pré-visualizar configuração final do núcleo';
	@override String filterCategory({required Object p}) => 'Filtrar ${p}';
	@override String get directModeBannerTip => 'O modo direto está ativo. Todo o tráfego conecta diretamente sem usar nós proxy.';
	@override String get iconUrlOptional => 'URL do ícone (deixe em branco para buscar o Favicon automaticamente)';
	@override String get schemeConnectConfirm => 'Uma solicitação externa deseja conectar o proxy. Permitir?';
	@override String get schemeDisconnectConfirm => 'Uma solicitação externa deseja desconectar o proxy. Permitir?';
	@override String get schemeReconnectConfirm => 'Uma solicitação externa deseja reconectar o proxy. Permitir?';
	@override String get schemeInstallConfirm => 'Uma solicitação externa deseja importar uma assinatura. Permitir?';
	@override String get tvModeTips => 'Otimizado para Android TV e controles direcionais: proteção de navegação de foco, entrada pop-up ao selecionar e anel de foco de alto contraste';
	@override String get tapQrToEnlarge => 'Toque no código QR para ampliar';
	@override String get keepVpnOnTaskRemoved => 'Manter conectado ao remover tarefa';
	@override String get keepVpnOnTaskRemovedTips => 'Mantém a VPN conectada ao deslizar o app nos Recentes; toque em Desconectar na barra de notificações para parar';
	@override String get tunMtuTips => 'Recomendado 1280-1500 (padrão 1500), até 9000 para quadros jumbo; reconecte o TUN após alterar';
	@override String get mergeProfiles => 'Mesclar assinaturas';
	@override String get mergeProfilesDesc => 'Combine nós de várias assinaturas em um perfil unificado com filtro por origem';
	@override String get mergeProfilesBadge => 'Mesclado';
	@override String get mergeSelectSources => 'Selecionar perfis de origem (pelo menos 2)';
	@override String get mergeMinTwoError => 'Selecione pelo menos 2 perfis de origem';
	@override String get mergeRuleSource => 'Origem das regras de roteamento';
	@override String get mergeRuleDefault => 'Regras padrão integradas';
	@override String get loadBalanceStrategy => 'Estratégia de balanceamento de carga';
	@override String get loadBalanceRoundRobin => 'Round-Robin (alternar por vez)';
	@override String get loadBalanceConsistentHash => 'Hash consistente (fixar por destino)';
	@override String get loadBalanceRoundRobinTip => 'Distribui requisições entre nós saudáveis sequencialmente; o hash consistente fixa o mesmo destino em um único nó';
	@override String get allSources => 'Todas as origens';
	@override String get sortProfiles => 'Reordenar perfis';
	@override String get sortProfilesTips => 'Arraste a alça à direita para reordenar os perfis livremente';
	@override String get pinToTop => 'Mover para o topo';
	@override String get accentColor => 'Cor de destaque';
	@override String get accentColorTips => 'Personalize a cor de destaque principal do aplicativo';
	@override String get accentColorCustomHex => 'Hex personalizado (ex.: #00BCDF)';
	@override String get accentColorInvalidHex => 'Cor hex inválida';
	@override String get layoutMode => 'Modo de layout';
	@override String get layoutModeTips => 'Fixa a barra lateral (desktop) ou a barra inferior (mobile) para que redimensionar a janela não alterne o layout';
	@override String get layoutModeAuto => 'Automático (seguir janela)';
	@override String get layoutModeDesktop => 'Desktop (barra lateral)';
	@override String get layoutModeMobile => 'Mobile (barra inferior)';
	@override String get delayTestConcurrency => 'Concorrência do teste de latência';
	@override String get delayTestConcurrencyTips => 'Máximo de testes de latência paralelos (1-64). Valores menores reduzem picos de CPU/memória e tempos limite';
	@override String get hosts => 'Hosts';
	@override String get httpPort => 'Porta HTTP';
	@override String get socksPort => 'Porta SOCKS';
	@override String get bindAddress => 'Endereço de vinculação (Bind)';
	@override String get globalUa => 'UA global';
	@override String get etagSupport => 'Suporte a ETag';
	@override String get endpointIndependentNat => 'NAT independente de endpoint';
	@override String get udpTimeout => 'Tempo limite UDP (s)';
	@override String get ntpInterval => 'Intervalo (min)';
	@override String get ntpWriteToSystem => 'Gravar no sistema';
	@override String get forceDnsMapping => 'Forçar mapeamento DNS';
	@override String get parsePureIp => 'Analisar IP puro';
	@override String get geodataMode => 'Modo Geodata';
	@override String get geoAutoUpdate => 'Atualização automática Geo';
	@override String get geoUpdateInterval => 'Intervalo de atualização Geo (h)';
}

// Path: permission
class _Translations$permission$pt implements Translations$permission$en {
	_Translations$permission$pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get camera => 'Câmera';
	@override String get screen => 'Gravação de tela';
	@override String get appQuery => 'Obter lista de aplicativos';
	@override String request({required Object p}) => 'Ative a permissão [${p}]';
	@override String requestNeed({required Object p}) => 'Ative a permissão [${p}]';
}

// Path: tls
class _Translations$tls$pt implements Translations$tls$en {
	_Translations$tls$pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get insecure => 'Ignorar verificação de certificado';
	@override String get certificate => 'Certificado';
	@override String get privateKey => 'Chave privada';
	@override String get customTrustCert => 'Certificados personalizados';
}

// Path: tun
class _Translations$tun$pt implements Translations$tun$en {
	_Translations$tun$pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get stack => 'Pilha de rede';
	@override String get stackGvisor => 'gVisor';
	@override String get stackGvisorDesc => 'Pilha de rede em espaço de usuário, alta estabilidade e compatibilidade';
	@override String get stackSystem => 'System';
	@override String get stackSystemDesc => 'Pilha de rede nativa do sistema operacional, alto desempenho, mas depende do sistema';
	@override String get stackMixed => 'Mixed';
	@override String get stackMixedDesc => 'Modo de pilha mista, equilibrando desempenho e compatibilidade';
	@override String get stackMips => 'MIPS (Mihomo IP Stack)';
	@override String get stackMipsDesc => 'Pilha IP de alto desempenho do Mihomo com alta taxa de transferência e baixa latência';
	@override String get inet4Address => 'Endereço de gateway IPv4';
	@override String get inet6Address => 'Endereço de gateway IPv6';
	@override String get dnsHijack => 'Sequestro de DNS';
	@override String get strictRoute => 'Rota estrita';
	@override String get tunDefaultRoute => 'Rota padrão';
	@override String get icmpForward => 'Encaminhamento ICMP';
	@override String get allowBypass => 'Permitir que apps ignorem a VPN';
	@override String get appendHttpProxy => 'Anexar proxy HTTP à VPN';
	@override String get bypassHttpProxyDomain => 'Domínios permitidos para ignorar o proxy HTTP';
}

// Path: dns
class _Translations$dns$pt implements Translations$dns$en {
	_Translations$dns$pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get listen => 'Escutar';
	@override String get fakeIp => 'fake-ip';
	@override String get fallback => 'Fallback';
	@override String get preferH3 => 'Preferir DoH H3';
	@override String get useHosts => 'Usar Hosts';
	@override String get useSystemHosts => 'Usar Hosts do sistema';
	@override String get enhancedMode => 'Modo aprimorado';
	@override String get fakeIPFilterMode => 'Modo de filtro ${_root.dns.fakeIp}';
	@override String get fakeIPFilter => 'Filtro ${_root.dns.fakeIp}';
	@override String get respectRules => 'Respeitar regras';
	@override String get nameServer => 'NameServer';
	@override String get defaultNameServer => '${_root.dns.nameServer} ${_root.meta.byDefault}';
	@override String get proxyNameServer => '${_root.dns.nameServer} ${_root.meta.proxy}';
	@override String get directNameServer => '${_root.dns.nameServer} ${_root.meta.direct}';
	@override String get fallbackNameServer => '${_root.dns.nameServer} ${_root.dns.fallback}';
	@override String get fallbackGeoIp => '${_root.dns.fallback} GeoIP';
	@override String get fallbackGeoIpCode => '${_root.dns.fallback} GeoIpCode';
	@override String get flushCache => 'Limpar cache DNS';
	@override String get flushCacheSuccess => 'Cache DNS e Fake-IP limpo com sucesso';
	@override String get presets => 'Predefinições rápidas de DNS';
	@override String get presetSpeed => 'Pilha dupla de alta velocidade';
	@override String get presetSpeedDesc => 'AliDNS DoH3 + DNSPod DoH: conexão doméstica instantânea, roteamento dividido inteligente';
	@override String get presetSecure => 'Antipoluição e privacidade';
	@override String get presetSecureDesc => 'Cloudflare DoH3 + Google DoH: elimina sequestro de DNS e censura';
	@override String get presetAdGuard => 'AdGuard bloqueio de anúncios e limpo';
	@override String get presetAdGuardDesc => 'AdGuard DoQ + AliDNS DoH: filtragem profunda de requisições e proteção de privacidade';
	@override String get overwriteDesc => 'Sobrescreve a configuração de DNS dos perfis de assinatura';
	@override String get enableDesc => 'Ativa o resolvedor DNS personalizado';
	@override String get resetFakeIpFilter => 'Restaurar padrões';
	@override String get resetFakeIpFilterConfirm => 'Tem certeza de que deseja restaurar a lista recomendada de filtros Fake-IP?';
	@override String get dnsTester => 'Diagnóstico de consulta DNS ao vivo';
	@override String get testQuery => 'Testar';
	@override String get fakeIpDetected => 'Fake-IP correspondido';
	@override String get realIpDetected => 'IP público real';
	@override String get addServer => 'Adicionar servidor DNS';
	@override String get geoAssetsTitle => 'Bancos de dados offline GEO';
	@override String get geoAssetsDesc => 'Gerencie conjuntos de regras de domínio GeoSite e bancos de dados GeoIP e ASN';
	@override String get cdnSource => 'Espelho CDN de download';
	@override String get updateAll => 'Atualizar tudo';
	@override String get updateSuccess => 'Atualização concluída';
	@override String get updateFailed => 'Falha na atualização';
	@override String get addPresetServer => 'Adicionar DNS predefinido';
	@override String manageFakeIpFilter({required Object p}) => 'Gerenciar lista de filtros (${p})';
	@override String fakeIpFilterDesc({required Object p}) => '${p} regras de domínio ignoram a resolução Fake-IP para evitar problemas de isolamento de rede.';
	@override String get geoInstalled => 'Instalado';
	@override String get geoNotInstalled => 'Não instalado';
	@override String get geoNeverUpdated => 'Nunca';
	@override String get geoDownloading => 'Baixando...';
	@override String geoIntervalHours({required Object p}) => '${p} h';
	@override String geoIntervalDays({required Object p}) => '${p} d';
	@override String get cdnJsdelivrName => 'jsDelivr Global CDN (Recomendado)';
	@override String get cdnJsdelivrDesc => 'CDN acelerada na borda pela Cloudflare, ideal para download direto';
	@override String get cdnFastgitName => 'Espelho de alta velocidade do GitHub (Direto)';
	@override String get cdnFastgitDesc => 'Espelho de proxy reverso para GitHub Releases sem proxy';
	@override String get cdnGithubName => 'GitHub oficial (MetaCubeX)';
	@override String get cdnGithubDesc => 'Repositório oficial de lançamentos do MetaCubeX';
	@override String get assetGeositeName => 'Banco de dados de regras de domínio GeoSite';
	@override String get assetGeositeDesc => 'Mapeamento de categorias de domínio para roteamento preciso de regras GEOSITE';
	@override String get assetGeoipName => 'Banco de dados de roteamento GeoIP';
	@override String get assetGeoipDesc => 'Dados globais de atribuição de sub-redes IP para correspondência de regras GEOIP';
	@override String get assetCountryName => 'Banco de dados GeoLite2 Country (MMDB)';
	@override String get assetCountryDesc => 'Banco de dados MaxMind essencial de países para DNS e roteamento do núcleo';
	@override String get assetAsnName => 'Banco de dados de operadoras GeoLite2 ASN';
	@override String get assetAsnDesc => 'Identifica a operadora do IP de destino e o número de sistema autônomo (regras IP-ASN)';
	@override String get advanced => 'DNS Avançado';
	@override String get proxyServerNameServer => 'DNS do servidor proxy';
	@override String entriesCount({required Object n}) => '${n} entradas';
}

// Path: sniffer
class _Translations$sniffer$pt implements Translations$sniffer$en {
	_Translations$sniffer$pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get overrideDest => 'Sobrescrever';
}

// Path: profilePatchMode
class _Translations$profilePatchMode$pt implements Translations$profilePatchMode$en {
	_Translations$profilePatchMode$pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get currentSelected => 'Selecionado atualmente';
	@override String get overwrite => 'Sobrescrita integrada';
	@override String get noOverwrite => 'Integrado - sem sobrescrita';
}

// Path: hotkeys
class _Translations$hotkeys$pt implements Translations$hotkeys$en {
	_Translations$hotkeys$pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Configurações de atalhos';
	@override String get enableGlobal => 'Ativar atalhos globais';
	@override String get enableGlobalTip => 'Responder a atalhos mesmo em segundo plano ou inativo';
	@override String get shortcutsList => 'Lista de atalhos';
	@override String get shortcutsDesc => 'Configure atalhos globais e alternâncias em todo o sistema';
	@override String get toggleWindow => 'Mostrar / Ocultar janela principal';
	@override String get toggleWindowTip => 'Alterna rapidamente a visibilidade entre a área de trabalho e a bandeja';
	@override String get toggleProxy => 'Conectar / Desconectar proxy';
	@override String get toggleProxyTip => 'Alterna o estado da conexão do proxy do núcleo com uma tecla';
	@override String get toggleSystemProxy => 'Alternar proxy do sistema';
	@override String get toggleSystemProxyTip => 'Ativa ou desativa rapidamente o proxy do sistema';
	@override String get cycleMode => 'Alternar modo de roteamento';
	@override String get cycleModeTip => 'Alterna sequencialmente: Regra ➔ Global ➔ Direto';
	@override String get resetDefault => 'Restaurar padrões';
	@override String get toggleTun => 'Alternar modo TUN';
	@override String get toggleTunTip => 'Ativa ou desativa rapidamente o adaptador virtual TUN';
	@override String get pressShortcut => 'Pressione o atalho...';
	@override String get recordHint => 'Clique em um atalho para redefinir. Pressione Esc para cancelar, Backspace para limpar.';
	@override String get unbound => 'Não definido';
	@override String conflictTip({required Object action}) => 'O atalho conflita com "${action}"';
	@override String get modifierRequired => 'Inclua pelo menos uma tecla modificadora (Ctrl / Alt / Shift / ⌘)';
	@override String get registerFailed => 'Falha no registro (pode estar em uso)';
	@override String get clearShortcut => 'Limpar atalho';
}

// Path: chain_proxy
class _Translations$chain_proxy$pt implements Translations$chain_proxy$en {
	_Translations$chain_proxy$pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Proxy em cadeia';
	@override String get desc => 'Encadeie 2 ou mais nós (Relé de entrada ➔ Trânsito ➔ Saída) via dialer-proxy para combinar baixa latência com desbloqueio de IP residencial e sincronize automaticamente nos grupos seletores.';
	@override String get add => 'Novo proxy em cadeia';
	@override String get edit => 'Editar proxy em cadeia';
	@override String get delete => 'Excluir';
	@override String get delete_confirm => 'Tem certeza de que deseja excluir este proxy em cadeia?';
	@override String get name => 'Nome do proxy em cadeia';
	@override String get name_hint => 'ex.: Trânsito HK ➔ Residencial EUA';
	@override String get hop1 => 'Salto 1: Relé de entrada (Trânsito)';
	@override String get hop1_select_title => 'Selecionar nó do Salto 1 (Relé de entrada)';
	@override String get hop1_placeholder => 'Nó do Salto 1';
	@override String get hop2 => 'Salto 2: Destino de saída (Alvo)';
	@override String get hop2_select_title => 'Selecionar nó do Salto 2 (Destino de saída)';
	@override String get hop2_placeholder => 'Nó do Salto 2';
	@override String get select_node => 'Toque para selecionar um nó';
	@override String get preview => 'Pré-visualização da topologia';
	@override String get local_device => 'Dispositivo';
	@override String get internet => 'Internet';
	@override String get save_success => 'Proxy em cadeia salvo e sincronizado nos grupos seletores';
	@override String get empty_tip => 'Ainda não há proxies em cadeia. Toque acima para criar um.';
	@override String get test_latency => 'Ping';
	@override String get node_missing_warning => 'Alguns saltos não existem no perfil atual e foram ignorados com segurança.';
	@override String get name_empty_warning => 'Digite um nome para o proxy em cadeia';
	@override String get hop1_empty_warning => 'Selecione o nó de entrada';
	@override String get hop2_empty_warning => 'Selecione o nó de saída';
	@override String get hop_same_warning => 'Saltos na mesma cadeia não podem repetir o mesmo nó';
	@override String active_count({required Object active, required Object total}) => '${active} / ${total} ativos';
	@override String hop_count_badge({required Object count}) => '${count} saltos';
	@override String get hop_entry => 'Salto 1: Relé de entrada';
	@override String hop_transit({required Object index}) => 'Salto ${index}: Trânsito';
	@override String hop_exit({required Object index}) => 'Salto ${index}: Destino de saída';
	@override String get add_transit_hop => 'Adicionar salto de trânsito';
	@override String get swap_hops => 'Trocar saltos adjacentes';
	@override String get remove_hop => 'Remover salto';
	@override String get reset_name => 'Nomear automaticamente pelos saltos';
	@override String get use_now => 'Usar agora';
	@override String switched_to_chain({required Object group, required Object name}) => 'Alternado "${group}" para "${name}"';
	@override String get enable_before_use => 'Ative este proxy em cadeia primeiro';
	@override String get enable_before_test => 'Ative este proxy em cadeia antes de testar a latência';
	@override String get hop_duplicate_warning => 'Não é possível selecionar nós duplicados na mesma cadeia';
	@override String get hop_group_not_exit_warning => 'Saltos de trânsito e saída devem ser nós proxy concretos, não grupos de política';
	@override String get picker_entry_hint => 'O salto de entrada suporta tanto nós proxy quanto grupos de política';
	@override String get picker_node_only_hint => 'Saltos de trânsito e saída suportam apenas nós proxy concretos';
	@override String get hops_label => 'Sequência de saltos (Arraste para reordenar / Trocar)';
	@override String get all_nodes => 'Todos';
}

// Path: widget
class _Translations$widget$pt implements Translations$widget$en {
	_Translations$widget$pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get statusTitle => 'Status do nó';
	@override String get statusDesc => 'Veja o estado da conexão VPN, latência do nó e alterne o proxy com um toque';
	@override String get trafficTitle => 'Tráfego ao vivo';
	@override String get trafficDesc => 'Monitore velocidades de upload/download, tráfego da sessão e cota do plano';
	@override String get quickSwitchTitle => 'Troca rápida';
	@override String get quickSwitchDesc => 'Alterne nós proxy, modos de saída e perfis na tela inicial';
	@override String get upload => 'Upload';
	@override String get download => 'Download';
	@override String get sessionTotal => 'Sessão';
	@override String get quota => 'Cota do plano';
	@override String get remaining => 'Restante';
	@override String get noProfile => 'Sem perfil';
	@override String get noNodes => 'Sem nós';
	@override String get tapToConnect => 'Toque para conectar';
	@override String get tapToDisconnect => 'Toque para parar';
	@override String get modeRule => 'Regra';
	@override String get modeGlobal => 'Global';
	@override String get modeDirect => 'Direto';
	@override String get refresh => 'Atualizar';
	@override String get switchNode => 'Trocar nó';
	@override String get switchProfile => 'Trocar perfil';
}

// Path: script
class _Translations$script$pt implements Translations$script$en {
	_Translations$script$pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get newScript => 'Novo script JS (modelo)';
	@override String get createFailed => 'Falha ao criar script';
	@override String get dryRun => 'Executar teste do script';
	@override String get dryRunFailed => 'Falha no teste de execução do script';
	@override String dryRunSuccess({required Object profile, required Object ms}) => 'Teste concluído com sucesso (${profile} · ${ms}ms)';
	@override String truncated({required Object total}) => '... (truncado, ${total} caracteres no total)';
	@override String get overlay => 'Sobreposição';
	@override String overlayOrder({required Object order}) => 'Sobreposição #${order}';
	@override String get overlayOnTip => 'Sobreposição global ativada (toque para desativar)';
	@override String get overlayOffTip => 'Ativar sobreposição global de scripts (executa vários scripts em ordem)';
	@override String get bannerTip => 'Suporta sobrescritas YAML e scripts JS (main(config, profileName)). Ative "Sobreposição" para executar vários scripts JS globalmente na ordem da lista.';
}

// Path: settingTips
class _Translations$settingTips$pt implements Translations$settingTips$en {
	_Translations$settingTips$pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get redirPort => 'redir-port\nPorta de proxy transparente Linux REDIRECT (vazio = desativado).';
	@override String get tproxyPort => 'tproxy-port\nPorta de proxy transparente Linux TPROXY TCP/UDP (vazio = desativado).';
	@override String get globalUa => 'global-ua\nUser-Agent HTTP global para assinaturas e regras.';
	@override String get etagSupport => 'etag-support\nAtivar cache HTTP ETag para evitar downloads repetidos.';
	@override String get inboundTfo => 'inbound-tfo\nAtivar TCP Fast Open de entrada (requer suporte do kernel).';
	@override String get inboundMptcp => 'inbound-mptcp\nAtivar MultiPath TCP de entrada (requer suporte do kernel).';
	@override String get interfaceName => 'interface-name\nVincular interface física de saída (ex. eth0, en0).';
	@override String get routingMark => 'routing-mark\nMarca fwmark para roteamento Linux.';
	@override String get geodataLoader => 'geodata-loader\nCarregador Geo:\n• memconservative: pouca memória\n• standard: busca mais rápida';
	@override String get geositeMatcher => 'geosite-matcher\nMotor GeoSite:\n• succinct: compacto\n• mph: mais rápido em listas grandes';
	@override String get skipAuthPrefixes => 'skip-auth-prefixes\nFaixas IP CIDR sem autenticação LAN.';
	@override String get lanAllowedIps => 'lan-allowed-ips\nLista branca IP CIDR para LAN (vazio = todos).';
	@override String get lanDisallowedIps => 'lan-disallowed-ips\nLista negra IP CIDR para LAN.';
	@override String get gso => 'gso\nAtivar Linux GSO para maior desempenho TUN.';
	@override String get gsoMaxSize => 'gso-max-size\nTamanho máximo GSO em bytes (padrão 65536).';
	@override String get routeAddress => 'route-address\nFaixas IP CIDR enviadas ao TUN.';
	@override String get routeExcludeAddress => 'route-exclude-address\nFaixas IP CIDR excluídas do TUN.';
	@override String get includeInterface => 'include-interface\nCapturar apenas as interfaces informadas.';
	@override String get excludeInterface => 'exclude-interface\nExcluir as interfaces informadas do TUN.';
	@override String get includeUid => 'include-uid\nUsar proxy apenas para os UIDs informados (separados por vírgula).';
	@override String get excludeUid => 'exclude-uid\nExcluir os UIDs informados do proxy.';
	@override String get includeAllNetworks => 'includeAllNetworks (iOS / macOS)\nForçar todo o tráfego pelo túnel NetworkExtension.';
	@override String get excludeLocalNetworks => 'excludeLocalNetworks (iOS / macOS)\nManter tráfego LAN (AirPlay, AirDrop) direto.';
	@override String get excludeCellularServices => 'excludeCellularServices (iOS / macOS)\nExcluir serviços celulares (VoWiFi, SMS) da VPN.';
	@override String get excludeApns => 'excludeApns (iOS / macOS)\nExcluir Apple Push (APNs) para notificações confiáveis.';
	@override String get excludeDeviceCommunication => 'excludeDeviceCommunication (iOS / macOS)\nExcluir comunicação P2P entre dispositivos.';
	@override String get enforceRoutes => 'enforceRoutes (iOS / macOS)\nPriorizar estritamente as rotas do túnel.';
	@override String get autoRouteUseSubRangesByDefault => 'autoRouteUseSubRangesByDefault (iOS / macOS)\nUsar sub-redes divididas em vez de 0.0.0.0/0.';
	@override String get ntpDialerProxy => 'dialer-proxy\nProxy/grupo para NTP (vazio = direto).';
	@override String get snifferForceDomain => 'force-domain\nDomínios com sniffing forçado.';
	@override String get snifferSkipDomain => 'skip-domain\nDomínios excluídos do sniffing.';
	@override String get snifferSkipSrcAddress => 'skip-src-address\nFaixas IP CIDR de origem excluídas.';
	@override String get snifferSkipDstAddress => 'skip-dst-address\nFaixas IP CIDR de destino excluídas.';
	@override String get snifferPortWhitelist => 'port-whitelist\nPortas/faixas para sniffing (ex. 80, 443).';
}

// Path: uiCustom
class _Translations$uiCustom$pt implements Translations$uiCustom$en {
	_Translations$uiCustom$pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get sectionGlobal => 'Aparência e tamanho';
	@override String get sectionHome => 'Estilo dos cartões';
	@override String get density => 'Densidade da interface';
	@override String get densityCompact => 'Compacta';
	@override String get densityStandard => 'Padrão';
	@override String get densityComfortable => 'Confortável';
	@override String get densityLarge => 'Grande';
	@override String get fontScale => 'Escala da fonte';
	@override String get cardRadius => 'Raio dos cantos';
	@override String get radiusSmall => 'Pequeno (6px)';
	@override String get radiusMedium => 'Médio (14px)';
	@override String get radiusDefault => 'Padrão (18px)';
	@override String get radiusLarge => 'Grande (24px)';
	@override String get cardStyle => 'Estilo do cartão';
	@override String get cardStyleOutlined => 'Contorno';
	@override String get cardStyleElevated => 'Sombra';
	@override String get cardStyleFlat => 'Plano';
	@override String get amoledDark => 'Preto puro (AMOLED)';
	@override String get amoledDarkTips => 'Usar fundo preto puro no modo escuro';
	@override String get sidebarDefaultCollapsed => 'Recolher barra lateral por padrão';
	@override String get sidebarWidth => 'Largura da barra lateral';
	@override String get listRowDensity => 'Densidade das linhas';
	@override String get homeTopDensity => 'Tamanho do cartão superior';
	@override String get homeConnectStyle => 'Controle de conexão';
	@override String get connectStyleButton => 'Botão';
	@override String get connectStyleSwitch => 'Interruptor';
	@override String get homeTopLayout => 'Layout superior';
	@override String get topLayoutAuto => 'Auto';
	@override String get topLayoutSplit => 'Dividido';
	@override String get topLayoutStacked => 'Empilhado';
	@override String get homeCardSpacing => 'Espaçamento dos cartões';
	@override String get homeSplitRatio => 'Proporção das colunas';
	@override String get ratioLeftNarrow => '42:58';
	@override String get ratioBalanced => '50:50';
	@override String get ratioLeftWide => '58:42';
}

// Path: main.tray
class _Translations$main$tray$pt implements Translations$main$tray$en {
	_Translations$main$tray$pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get menuOpen => 'Mostrar janela';
	@override String get menuExit => 'Sair';
	@override String get coreDisconnected => 'Desconectado';
	@override String get coreRunning => 'Conectado';
	@override String get startProxy => 'Conectar';
	@override String get stopProxy => 'Desconectar';
	@override String get restartCore => 'Reiniciar núcleo';
	@override String get systemProxyItem => 'Proxy do sistema';
	@override String get tunModeItem => 'Modo TUN';
	@override String get outboundMode => 'Modo de proxy';
	@override String get modeRule => 'Regra';
	@override String get modeGlobal => 'Global';
	@override String get modeDirect => 'Direto';
	@override String get profilesMenu => 'Perfis';
	@override String get updateAllProfiles => 'Atualizar todos os perfis';
	@override String get proxyNodes => 'Nós proxy';
	@override String get tools => 'Ferramentas';
	@override String get copyProxyCmd => 'Copiar comando de proxy';
	@override String get delayTestAll => 'Testar latência de todos os nós';
	@override String get openDashboard => 'Abrir painel';
	@override String get resetSystemProxy => 'Reparar rede / Redefinir proxy do sistema';
	@override String get copyCmdPowerShell => 'Comando PowerShell';
	@override String get copyCmdCmd => 'Comando CMD';
	@override String get copyCmdBash => 'Comando Bash/Zsh';
}

/// The flat map containing all translations for locale <pt>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsPt {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'WelcomeLanguageScreen.welcomeTitle' => 'Bem-vindo ao Wmimo',
			'WelcomeLanguageScreen.selectLanguage' => 'Selecionar idioma',
			'WelcomeLanguageScreen.subtitle' => 'Selecione seu idioma preferido. Você pode alterá-lo a qualquer momento nas configurações.',
			'WelcomeLanguageScreen.start' => 'Começar',
			'BackupAndSyncWebdavScreen.webdavServerUrl' => 'URL do servidor',
			'BackupAndSyncWebdavScreen.webdavRequired' => 'Não pode ficar vazio',
			'BackupAndSyncWebdavScreen.webdavLoginFailed' => 'Falha no login:',
			'BackupAndSyncWebdavScreen.webdavListFailed' => 'Falha ao obter a lista de arquivos:',
			'BackupAndSyncWebdavScreen.noBackupsYet' => 'Ainda não há backups na nuvem. Toque em enviar acima para criar um.',
			'BackupAndSyncWebdavScreen.deleteConfirm' => ({required Object name}) => 'Excluir permanentemente o backup na nuvem [${name}]?',
			'BackupAndSyncWebdavScreen.backupSuccess' => 'Backup enviado com sucesso',
			'LaunchFailedScreen.invalidProcess' => 'Falha ao iniciar o aplicativo [Nome de processo inválido], reinstale o aplicativo em um diretório separado',
			'LaunchFailedScreen.invalidProfile' => 'Falha ao iniciar o aplicativo [Falha ao acessar o perfil], reinstale o aplicativo',
			'LaunchFailedScreen.invalidVersion' => 'Falha ao iniciar o aplicativo [Versão inválida], reinstale o aplicativo',
			'LaunchFailedScreen.systemVersionLow' => 'Falha ao iniciar o aplicativo [versão do sistema muito antiga]',
			'LaunchFailedScreen.invalidInstallPath' => 'O caminho de instalação é inválido, reinstale-o em um caminho válido',
			'PerAppAndroidScreen.title' => 'Proxy por aplicativo',
			'PerAppAndroidScreen.whiteListMode' => 'Modo lista branca',
			'PerAppAndroidScreen.whiteListModeTip' => 'Quando ativado: apenas os aplicativos marcados usam o proxy; quando desativado: apenas os aplicativos não marcados usam o proxy',
			'PerAppAndroidScreen.manualAddPackage' => 'Adicionar nome do pacote manualmente',
			'PerAppAndroidScreen.manualAddPackageHint' => 'Digite os nomes dos pacotes para usar proxy (suporta vários, separados por espaços, vírgulas ou quebras de linha, ex.: org.telegram.messenger, com.google.android.youtube):',
			'PerAppAndroidScreen.quickAddPresets' => 'Adicionar rapidamente apps comuns',
			'PerAppAndroidScreen.saveSelected' => 'Salvar selecionados',
			'PerAppAndroidScreen.permissionRestrictedTip' => 'O sistema restringiu a leitura da lista de aplicativos. Toque em 【Abrir configurações de permissão do sistema】 abaixo para ativar \'Obter aplicativos instalados\' ou use os apps predefinidos diretamente sem permissão.',
			'PerAppAndroidScreen.openSystemPermission' => 'Abrir configurações de permissão do sistema',
			'PerAppAndroidScreen.presetApps' => 'Adicionar rapidamente apps comuns (predefinidos)',
			'PerAppAndroidScreen.requestPermissionPopup' => 'Solicitar permissão (diálogo do sistema)',
			'PerAppAndroidScreen.rulesAppliedLive' => 'Regras de proxy por aplicativo aplicadas perfeitamente',
			'PerAppAndroidScreen.rulesChangedBanner' => 'As regras de roteamento foram alteradas. Aplique para entrar em vigor imediatamente',
			'PerAppAndroidScreen.applyNow' => 'Aplicar agora',
			'PerAppAndroidScreen.partialPermissionBanner' => 'A permissão da lista de aplicativos está restrita; apenas apps parcialmente visíveis são exibidos',
			'PerAppAndroidScreen.grantPermission' => 'Autorizar',
			'PerAppAndroidScreen.searchHint' => 'Nome do app / ID do pacote',
			'PerAppAndroidScreen.emptyWhitelistWarning' => 'Uma lista branca vazia não aplica proxy a nenhum app. Selecione pelo menos 1 aplicativo',
			'PerAppAndroidScreen.cleanupInvalidItems' => ({required Object p}) => 'Limpar ${p} inválidos',
			'PerAppAndroidScreen.uninstalledBadge' => 'Desinstalado',
			'PerAppAndroidScreen.systemGuideTitle' => 'Guia de permissões do sistema',
			'PerAppAndroidScreen.systemGuideBody' => '• Xiaomi / HyperOS / MIUI: Toque em [Abrir configurações de permissão do sistema] abaixo para ativar \'Obter aplicativos instalados\'.\n• Huawei / Honor: Configurações -> Apps -> Wmimo -> Permissões -> ative \'Ler lista de aplicativos instalados\'.\n• OPPO / vivo: Ative \'Ler lista de apps\' em Permissões de aplicativo.\n• Volte ao Wmimo após conceder a permissão para recarregar automaticamente.',
			'PerAppAndroidScreen.configuredAppsCount' => ({required Object p}) => '${p} apps configurados',
			'UserAgreementScreen.privacyFirst' => 'Termos de Serviço e Política de Privacidade',
			'UserAgreementScreen.subtitle' => 'Revise e concorde com os termos abaixo para continuar',
			'UserAgreementScreen.agreeAndContinue' => 'Concordar e continuar',
			'UserAgreementScreen.disagreeAndExit' => 'Discordar e sair',
			'UserAgreementScreen.zeroData' => 'Coleta zero de dados',
			'UserAgreementScreen.localExecution' => 'Apenas execução local',
			'UserAgreementScreen.zeroTelemetry' => 'Sem telemetria comercial',
			'UserAgreementScreen.loading' => 'Carregando contrato...',
			'UserAgreementScreen.privacySubtitle' => 'Política de privacidade com coleta zero de dados e execução local',
			'UserAgreementScreen.copied' => 'Copiado para a área de transferência',
			'VersionUpdateScreen.versionReady' => ({required Object p}) => 'A nova versão [${p}] está pronta',
			'VersionUpdateScreen.update' => 'Reiniciar para atualizar',
			'VersionUpdateScreen.cancel' => 'Agora não',
			'VersionUpdateScreen.dpkgNotFoundError' => 'dpkg não foi detectado neste sistema, portanto pacotes .deb não podem ser instalados.\nArquivos em cache incompatíveis foram limpos. Verifique novamente se há atualizações para baixar um pacote compatível (ex.: pacman / AppImage).',
			'NetCheckScreen.title' => 'Diagnóstico de rede',
			'NetCheckScreen.fullDiagnosticsTab' => 'Diagnóstico completo',
			'NetCheckScreen.advancedCheckTab' => 'Consulta avançada de domínio',
			'NetCheckScreen.startDiagnostics' => 'Iniciar diagnóstico',
			'NetCheckScreen.reDiagnostics' => 'Testar novamente',
			'NetCheckScreen.diagnosing' => 'Diagnosticando pipeline de rede...',
			'NetCheckScreen.healthScore' => 'Pontuação de saúde',
			'NetCheckScreen.scorePerfect' => 'Excelente',
			'NetCheckScreen.scoreGood' => 'Bom',
			'NetCheckScreen.scoreWarning' => 'Aviso',
			'NetCheckScreen.scoreCritical' => 'Bloqueado',
			'NetCheckScreen.oneClickRepair' => 'Reparo automático em um clique',
			'NetCheckScreen.repairSuccess' => 'Reparo automático concluído, rede restaurada',
			'NetCheckScreen.repairFailed' => 'Reparo aplicado, pode ser necessária verificação manual',
			'NetCheckScreen.repairing' => 'Executando reparo automático...',
			'NetCheckScreen.issueFound' => ({required Object count}) => '${count} problema(s) encontrado(s)',
			'NetCheckScreen.noIssue' => 'Todas as verificações passaram',
			'NetCheckScreen.details' => 'Detalhes técnicos',
			'NetCheckScreen.copyDetails' => 'Copiar detalhes',
			'NetCheckScreen.detailsCopied' => 'Log de diagnóstico copiado para a área de transferência',
			'NetCheckScreen.stepPhysical' => 'Rede física e gateway',
			'NetCheckScreen.stepDns' => 'Motor DNS e Fake-IP',
			'NetCheckScreen.stepCore' => 'Processo do núcleo e portas',
			'NetCheckScreen.stepProxy' => 'Configuração do proxy do sistema',
			'NetCheckScreen.stepHandshake' => 'Handshake ponta a ponta com a internet',
			'NetCheckScreen.suggestedAction' => 'Sugestão',
			'NetCheckScreen.autoRepairAction' => 'Reparar agora',
			'NetCheckScreen.enterDomain' => 'Digite um domínio',
			'NetCheckScreen.checking' => 'Verificando...',
			'NetCheckScreen.aQueryFailed' => ({required Object p}) => 'Falha na consulta A: ${p}',
			'NetCheckScreen.aaaaQueryFailed' => ({required Object p}) => 'Falha na consulta AAAA: ${p}',
			'NetCheckScreen.success' => 'Sucesso',
			'NetCheckScreen.failed' => 'Falhou',
			'NetCheckScreen.suspectedPollution' => 'Suspeita de envenenamento de DNS',
			'NetCheckScreen.domainLabel' => 'Domínio',
			'NetCheckScreen.checkButton' => 'Verificar',
			'NetCheckScreen.dnsSection' => '1. Consulta DNS',
			'NetCheckScreen.directHttpSection' => '2. HTTP (via TUN, ative o TUN primeiro)',
			'NetCheckScreen.proxyHttpSection' => ({required Object p}) => '3. HTTP (via Proxy, porta: ${p})',
			'NetCheckScreen.tunNotEnabled' => 'TUN não está ativado',
			'NetCheckScreen.routeTableSection' => '4. Tabela de rotas',
			'NetCheckScreen.stepPhysicalDesc' => 'Verifica o adaptador de rede físico, IP local e conectividade com o gateway',
			'NetCheckScreen.stepDnsDesc' => 'Verifica a latência de resolução DNS local e o status do motor DNS do núcleo',
			'NetCheckScreen.stepCoreDesc' => 'Verifica o status do processo Mihomo e as portas de escuta Mixed-Port / API',
			'NetCheckScreen.stepProxyDesc' => 'Verifica as configurações de proxy do sistema e procura por proxies residuais (zumbi)',
			'NetCheckScreen.stepHandshakeDesc' => 'Testa a latência ponta a ponta e o alcance até CDNs globais pelo nó ativo',
			'NetCheckScreen.shortStepPhysical' => 'NIC',
			'NetCheckScreen.shortStepDns' => 'DNS',
			'NetCheckScreen.shortStepCore' => 'Núcleo',
			'NetCheckScreen.shortStepProxy' => 'Proxy',
			'NetCheckScreen.shortStepHandshake' => 'WAN',
			'NetCheckScreen.valNicNormal' => ({required Object p}) => 'Rede conectada (${p})',
			'NetCheckScreen.valNicNone' => 'Nenhuma interface de rede disponível encontrada',
			'NetCheckScreen.valNicGatewayTimeout' => 'IP local obtido, mas o gateway externo expirou',
			'NetCheckScreen.valNicError' => 'Erro ao verificar a interface de rede',
			'NetCheckScreen.valDnsNormal' => ({required Object p}) => 'Resposta DNS normal (${p})',
			'NetCheckScreen.valDnsEmpty' => 'A consulta DNS retornou uma lista vazia',
			'NetCheckScreen.valDnsTimeout' => 'A consulta DNS expirou ou falhou',
			'NetCheckScreen.valCoreNormal' => ({required Object port, required Object mode}) => 'Núcleo saudável (Porta mista: ${port}, Modo: ${mode})',
			'NetCheckScreen.valCoreNotRunning' => 'O serviço do núcleo não está em execução',
			'NetCheckScreen.valCorePortConflict' => ({required Object p}) => 'A porta ${p} está ocupada por outro programa',
			'NetCheckScreen.valCoreApiFailed' => 'Núcleo sem resposta (falha na comunicação da API)',
			'NetCheckScreen.valCoreError' => 'Erro ao verificar o núcleo',
			'NetCheckScreen.valProxyActive' => ({required Object port}) => 'Proxy do sistema ativo (127.0.0.1:${port})',
			'NetCheckScreen.valProxyDisabled' => 'Proxy do sistema desativado (Modo Direto / TUN / Manual)',
			'NetCheckScreen.valProxyZombie' => 'Proxy do sistema residual detectado (bloqueando a internet)',
			'NetCheckScreen.valProxyFailed' => 'Falha ao ativar o proxy do sistema',
			'NetCheckScreen.valProxyWarning' => 'Aviso de status do proxy do sistema',
			'NetCheckScreen.valHandshakeNormal' => ({required Object node, required Object delay}) => 'Handshake com a internet normal (${node} • ${delay} ms)',
			'NetCheckScreen.valHandshakeFailed' => ({required Object node, required Object err}) => 'Falha no handshake do nó atual [${node}] (${err})',
			'NetCheckScreen.valHandshakeSkipped' => 'Núcleo não iniciado, teste de handshake ignorado',
			'NetCheckScreen.valHandshakeError' => 'Erro no handshake com a internet',
			'NetCheckScreen.issueNicDisconnected' => 'Placa de rede não conectada a nenhuma rede (cabo desconectado, Wi-Fi desligado ou modo avião)',
			'NetCheckScreen.suggestNicCheck' => 'Verifique o cabo Ethernet, a conexão Wi-Fi ou o status do adaptador de rede',
			'NetCheckScreen.suggestNicReset' => 'Tente desativar e reativar o adaptador de rede nas configurações do sistema',
			'NetCheckScreen.issueNicGatewayUnreachable' => 'Conectado à LAN, mas o gateway externo está inacessível (portal cativo, login necessário ou roteador offline)',
			'NetCheckScreen.suggestNicGateway' => 'Verifique o status do roteador ou abra o navegador para concluir o portal cativo / autenticação web',
			'NetCheckScreen.issueDnsPollution' => 'O serviço DNS local não está respondendo; possível poluição de DNS ou sequestro de gateway',
			'NetCheckScreen.suggestDnsReset' => 'Redefina o DNS do sistema ou ative o DNS criptografado inteligente (DoH/DoT) no Wmimo',
			'NetCheckScreen.actionFlushDns' => 'Limpar cache DNS do sistema',
			'NetCheckScreen.suggestDnsSlow' => 'A latência de DNS está alta; considere ativar o DNS criptografado inteligente',
			'NetCheckScreen.issueDnsFailed' => 'Falha na resolução DNS local; não foi possível resolver nomes de domínio para endereços IP',
			'NetCheckScreen.suggestDnsFlush' => 'Clique para limpar o cache DNS ou ative o DNS criptografado nas configurações do Wmimo',
			'NetCheckScreen.issueCorePortConflict' => 'Conflito de porta detectado! Outro app ou serviço de proxy está ocupando a porta',
			'NetCheckScreen.suggestCoreChangePort' => 'Feche outros clientes de proxy completamente ou altere a porta nas configurações do Wmimo',
			'NetCheckScreen.actionRestartCore' => 'Reiniciar núcleo',
			'NetCheckScreen.issueCoreStopped' => 'O processo do núcleo Wmimo está parado no momento',
			'NetCheckScreen.suggestCoreStart' => 'Clique no botão de conexão na tela inicial ou clique em Iniciar núcleo abaixo',
			'NetCheckScreen.actionStartCore' => 'Iniciar processo do núcleo',
			'NetCheckScreen.issueCoreFrozen' => 'O processo do núcleo não está respondendo ou a autenticação da API não corresponde',
			'NetCheckScreen.suggestCoreRestart' => 'Reinicie o núcleo para recuperar o serviço',
			'NetCheckScreen.suggestCoreReinstall' => 'Tente reiniciar o núcleo ou reinstalar os drivers do serviço',
			'NetCheckScreen.issueProxyZombie' => 'O proxy residual do sistema encaminha o tráfego para uma porta inativa, causando perda de internet',
			'NetCheckScreen.suggestProxyReset' => 'Clique em Limpar e redefinir proxy do sistema abaixo para restaurar a internet imediatamente',
			'NetCheckScreen.actionResetProxy' => 'Limpar e redefinir proxy do sistema',
			'NetCheckScreen.issueProxyBlocked' => 'Proxy do sistema não aplicado, possivelmente bloqueado por antivírus ou limites de permissão',
			'NetCheckScreen.suggestProxyReapply' => 'Clique abaixo para registrar novamente e forçar a aplicação do proxy do sistema',
			'NetCheckScreen.actionReapplyProxy' => 'Reaplicar proxy do sistema',
			'NetCheckScreen.issueProxyRead' => 'Exceção não fatal ao ler as configurações de proxy do sistema',
			'NetCheckScreen.issueHandshakeBlocked' => 'O nó proxy atual não consegue conectar à internet; handshake falhou ou foi bloqueado',
			'NetCheckScreen.suggestHandshakeSwitch' => 'O nó pode estar fora do ar ou inacessível; mude para outro nó',
			'NetCheckScreen.suggestHandshakeSlow' => ({required Object delay}) => 'Alta latência do nó (${delay} ms); considere testar e selecionar um nó mais próximo',
			'NetCheckScreen.suggestHandshakeCheck' => 'Verifique a configuração do nó ou altere o destino do teste de latência',
			'NetCheckScreen.conclusionPerfect' => 'Pipeline excelente! Todos os nós de rede e configurações de proxy estão funcionando perfeitamente.',
			'NetCheckScreen.conclusionGood' => 'Pipeline geralmente normal, pequena latência ou avisos não críticos detectados.',
			'NetCheckScreen.conclusionWarning' => 'Problemas detectados no pipeline de rede ou proxy; use o Reparo em um clique abaixo.',
			'NetCheckScreen.conclusionCritical' => 'Bloqueio grave de rede! Rede local desconectada ou núcleo de proxy bloqueado.',
			'NetCheckScreen.valProxyTunActive' => ({required Object mode}) => 'Adaptador virtual TUN ativo (${mode})',
			'NetCheckScreen.fakeIpActive' => ({required Object ip}) => 'Fake-IP ativo (${ip})',
			'SpeedTestScreen.title' => 'Teste de velocidade',
			'SpeedTestScreen.startTest' => 'Iniciar teste',
			'SpeedTestScreen.stopTest' => 'Parar teste',
			'SpeedTestScreen.reTest' => 'Testar novamente',
			'SpeedTestScreen.ready' => 'Pronto',
			'SpeedTestScreen.testingPing' => 'Testando ping e jitter...',
			'SpeedTestScreen.testingDownload' => 'Testando velocidade de download...',
			'SpeedTestScreen.testingUpload' => 'Testando velocidade de upload...',
			'SpeedTestScreen.completed' => 'Teste concluído',
			'SpeedTestScreen.stopped' => 'Parado',
			'SpeedTestScreen.ping' => 'Ping',
			'SpeedTestScreen.jitter' => 'Jitter',
			'SpeedTestScreen.download' => 'Download',
			'SpeedTestScreen.upload' => 'Upload',
			'SpeedTestScreen.currentProxy' => 'Proxy atual',
			'SpeedTestScreen.directConnection' => 'Modo direto',
			'SpeedTestScreen.server' => 'Servidor de teste de velocidade',
			'SpeedTestScreen.serverLocation' => 'Localização do servidor',
			'SpeedTestScreen.realtimeSpeed' => 'Curva de velocidade em tempo real',
			'SpeedTestScreen.peakSpeed' => 'Velocidade máxima',
			'SpeedTestScreen.avgSpeed' => 'Velocidade média',
			'SpeedTestScreen.testHistory' => 'Histórico',
			'SpeedTestScreen.clearHistory' => 'Limpar histórico',
			'SpeedTestScreen.proxyNotRunningTip' => 'O núcleo do proxy não está em execução. Conecte primeiro ou mude para o modo direto.',
			'SpeedTestScreen.switchToDirect' => 'Usar direto',
			'SpeedTestScreen.testFailedNoData' => 'Falha no teste de velocidade: não foi possível acessar o servidor. Verifique a rede ou troque de servidor.',
			'SpeedTestScreen.activeNode' => 'Nó de saída ativo',
			'SpeedTestScreen.serverRegionCloudflare' => 'CDN Anycast global',
			'SpeedTestScreen.serverRegionFast' => 'Backbone de streaming de mídia',
			'SpeedTestScreen.serverRegionApple' => 'Apple / Akamai Edge CDN',
			'SpeedTestScreen.serverRegionCachefly' => 'CDN Backbone global',
			'SpeedTestScreen.gradeS' => 'Nível S',
			'SpeedTestScreen.gradeSDesc' => 'Esports pro / Ultra fluido',
			'SpeedTestScreen.gradeA' => 'Nível A',
			'SpeedTestScreen.gradeADesc' => 'Estável e fluido / Impecável',
			'SpeedTestScreen.gradeB' => 'Nível B',
			'SpeedTestScreen.gradeBDesc' => 'Pequena latência / Jogos casuais',
			'SpeedTestScreen.gradeC' => 'Nível C',
			'SpeedTestScreen.gradeCDesc' => 'Alta latência / Precisa de um nó melhor',
			'SpeedTestScreen.stream8k' => '8K Ultra HD',
			'SpeedTestScreen.stream8kDesc' => 'Carregamento instantâneo / Qualidade sem perdas',
			'SpeedTestScreen.stream4k' => '4K UHD',
			'SpeedTestScreen.stream4kDesc' => 'Reprodução fluida / Dolby Vision',
			'SpeedTestScreen.stream1080pDesc' => 'Full HD / Reprodução contínua',
			'SpeedTestScreen.streamSd' => 'SD',
			'SpeedTestScreen.streamSdDesc' => 'Pequeno buffering / Web básica',
			'SpeedTestScreen.meetingExcellent' => 'Excelente',
			'SpeedTestScreen.meetingExcellentDesc' => 'Videochamadas em HD / Zero travamentos',
			'SpeedTestScreen.meetingGood' => 'Bom',
			'SpeedTestScreen.meetingGoodDesc' => 'Voz e vídeo claros e consistentes',
			'SpeedTestScreen.meetingFair' => 'Razoável',
			'SpeedTestScreen.meetingFairDesc' => 'Upload lento / Áudio recomendado',
			'SpeedTestScreen.reportTitle' => 'Relatório de teste de velocidade Wmimo',
			'SpeedTestScreen.reportTestNode' => 'Nó de teste',
			'SpeedTestScreen.reportModeProxy' => 'Proxy',
			'SpeedTestScreen.reportModeDirect' => 'Direto',
			'SpeedTestScreen.reportGaming' => 'Jogos',
			'SpeedTestScreen.reportStreaming' => 'Streaming',
			'SpeedTestScreen.reportMeeting' => 'Videoconferência',
			'SpeedTestScreen.reportTestTime' => 'Hora do teste',
			'loginScreen.login' => 'Entrar',
			'loginScreen.register' => 'Criar conta',
			'loginScreen.forgotPassword' => 'Esqueceu a senha',
			'loginScreen.provider' => 'Provedor',
			'loginScreen.providerName' => 'Código/Alias/URL do ${_root.loginScreen.provider}',
			'loginScreen.providerNameRequired' => 'Digite o código/alias/URL do ${_root.loginScreen.provider}',
			'loginScreen.account' => 'Conta',
			'loginScreen.accountRequired' => 'Digite a conta',
			'loginScreen.email' => 'E-mail',
			'loginScreen.emailRequired' => 'Digite o endereço de e-mail',
			'loginScreen.password' => 'Senha',
			'loginScreen.passwordRequired' => 'Digite a senha',
			'loginScreen.validEmailRequired' => 'Digite um endereço de e-mail válido',
			'loginScreen.passwordMinLength' => ({required Object minLength}) => 'A senha deve ter pelo menos ${minLength} caracteres',
			'loginScreen.unsupportedProvider' => '${_root.loginScreen.provider} não suportado',
			'loginScreen.unsupportedProviderType' => 'Tipo de ${_root.loginScreen.provider} não suportado',
			'loginScreen.unActivedProvider' => 'O recurso de login não está ativado',
			'loginScreen.providerLoginSupportRequired' => ({required Object p}) => 'Solicite o código/alias do provedor ao seu ${_root.loginScreen.provider}.\nPara integração de ${_root.loginScreen.provider}, consulte: ${p}',
			'loginScreen.providerDisclaimer' => 'Aviso: ${_root.loginScreen.provider} é um serviço de terceiros e não é afiliado a este aplicativo',
			'loginScreen.createSessionFailed' => 'Falha ao criar sessão, verifique o provedor ou a conta',
			'main.tray.menuOpen' => 'Mostrar janela',
			'main.tray.menuExit' => 'Sair',
			'main.tray.coreDisconnected' => 'Desconectado',
			'main.tray.coreRunning' => 'Conectado',
			'main.tray.startProxy' => 'Conectar',
			'main.tray.stopProxy' => 'Desconectar',
			'main.tray.restartCore' => 'Reiniciar núcleo',
			'main.tray.systemProxyItem' => 'Proxy do sistema',
			'main.tray.tunModeItem' => 'Modo TUN',
			'main.tray.outboundMode' => 'Modo de proxy',
			'main.tray.modeRule' => 'Regra',
			'main.tray.modeGlobal' => 'Global',
			'main.tray.modeDirect' => 'Direto',
			'main.tray.profilesMenu' => 'Perfis',
			'main.tray.updateAllProfiles' => 'Atualizar todos os perfis',
			'main.tray.proxyNodes' => 'Nós proxy',
			'main.tray.tools' => 'Ferramentas',
			'main.tray.copyProxyCmd' => 'Copiar comando de proxy',
			'main.tray.delayTestAll' => 'Testar latência de todos os nós',
			'main.tray.openDashboard' => 'Abrir painel',
			'main.tray.resetSystemProxy' => 'Reparar rede / Redefinir proxy do sistema',
			'main.tray.copyCmdPowerShell' => 'Comando PowerShell',
			'main.tray.copyCmdCmd' => 'Comando CMD',
			'main.tray.copyCmdBash' => 'Comando Bash/Zsh',
			'meta.enable' => 'Ativar',
			'meta.disable' => 'Desativar',
			'meta.open' => 'Abrir',
			'meta.close' => 'Fechar',
			'meta.quit' => 'Sair',
			'meta.add' => 'Adicionar',
			'meta.addSuccess' => 'Adicionado com sucesso',
			'meta.addFailed' => ({required Object p}) => 'Falha ao adicionar: ${p}',
			'meta.remove' => 'Remover',
			'meta.removeConfirm' => 'Tem certeza de que deseja excluir?',
			'meta.edit' => 'Editar',
			'meta.view' => 'Visualizar',
			'meta.remark' => 'Observação',
			'meta.byDefault' => 'Padrão',
			'meta.editRemark' => 'Editar observação',
			'meta.more' => 'Mais',
			'meta.tips' => 'Informações',
			'meta.selectAll' => 'Selecionar tudo',
			'meta.copy' => 'Copiar',
			'meta.paste' => 'Colar',
			'meta.cut' => 'Recortar',
			'meta.save' => 'Salvar',
			'meta.ok' => 'OK',
			'meta.cancel' => 'Cancelar',
			'meta.faq' => 'FAQ',
			'meta.doc' => 'Documentação',
			'meta.htmlTools' => 'Conjunto de ferramentas HTML',
			'meta.download' => 'Baixar',
			'meta.loading' => 'Carregando...',
			'meta.days' => 'Dias',
			'meta.hours' => 'Horas',
			'meta.minutes' => 'Minutos',
			'meta.seconds' => 'Segundos',
			'meta.milliseconds' => 'Milissegundos',
			'meta.protocol' => 'Protocolo',
			'meta.search' => 'Pesquisar',
			'meta.custom' => 'Personalizado',
			'meta.connect' => 'Conectar',
			'meta.disconnect' => 'Desconectar',
			'meta.connected' => 'Conectado',
			'meta.disconnected' => 'Desconectado',
			'meta.connecting' => 'Conectando',
			'meta.connectTimeout' => 'Tempo limite de conexão',
			'meta.timeout' => 'Tempo limite',
			'meta.timeoutDuration' => 'Duração do tempo limite',
			'meta.latency' => 'Latência',
			'meta.latencyTest' => 'Teste de latência',
			'meta.networkCheck' => 'Verificação de rede',
			'meta.speedTest' => 'Teste de velocidade',
			'meta.language' => 'Idioma',
			'meta.next' => 'Próximo',
			'meta.done' => 'Concluído',
			'meta.apply' => 'Aplicar',
			'meta.refresh' => 'Atualizar',
			'meta.retry' => 'Tentar novamente?',
			'meta.update' => 'Atualizar',
			'meta.updateInterval' => 'Intervalo de atualização',
			'meta.updateFailed' => ({required Object p}) => 'Falha ao atualizar: ${p}',
			'meta.updateInterval5mTips' => 'Mínimo: 5m',
			'meta.updateIntervalPreferByProfile' => 'Preferir configurações do provedor',
			'meta.none' => 'Nenhum',
			'meta.reset' => 'Redefinir',
			'meta.resetConfirm' => 'Tem certeza de que deseja redefinir todas as configurações do aplicativo?',
			'meta.resetSuccess' => 'As configurações do aplicativo foram redefinidas para o padrão',
			'meta.resetCoreConfirm' => 'Tem certeza de que deseja redefinir as configurações do núcleo e sobrescritas?',
			'meta.resetCoreSuccess' => 'As configurações do núcleo foram redefinidas para o padrão',
			'meta.authentication' => 'Autenticação',
			'meta.submit' => 'Enviar',
			'meta.user' => 'Usuário',
			'meta.account' => 'Conta',
			'meta.password' => 'Senha',
			'meta.decryptPassword' => 'Senha de descriptografia',
			'meta.required' => 'Obrigatório',
			'meta.go' => 'Continuar',
			'meta.sudoPassword' => 'senha sudo (necessária para o modo TUN)',
			'meta.other' => 'Outro',
			'meta.dns' => 'DNS',
			'meta.url' => 'URL',
			'meta.urlInvalid' => 'URL inválida',
			'meta.urlCannotEmpty' => 'O link não pode ficar vazio',
			'meta.urlTooLong' => 'A URL é muito longa (>8182)',
			'meta.copyUrl' => 'Copiar link',
			'meta.openUrl' => 'Abrir link',
			'meta.shareUrl' => 'Compartilhar link',
			'meta.coreSettingTips' => 'Nota: após modificar a configuração, reconecte para entrar em vigor',
			'meta.overwrite' => 'Sobrescrever',
			'meta.overwriteCustom' => 'Sobrescrita personalizada',
			'meta.overwriteAppend' => 'Anexar sobrescrita',
			'meta.overwriteTips' => 'Perfil original <- Sobrescrita personalizada <- Sobrescrita do app',
			'meta.noOverwrite' => 'Não sobrescrever',
			'meta.overwriteSettings' => 'Configurações de sobrescrita',
			'meta.diversionTemplates' => 'Modelos de roteamento',
			'meta.ruleProviders' => 'Conjuntos de regras (RuleSet)',
			'meta.ruleTemplates' => 'Modelos de regras',
			'meta.proxyGroupsTemplates' => 'Modelos de grupos',
			'meta.proxyGroups' => 'Grupos de proxy',
			'meta.proxyNodeList' => 'Lista de nós proxy',
			'meta.proxyNodeFailure' => ({required Object p}) => 'Os seguintes nós proxy expiraram e foram removidos automaticamente: ${p}',
			'meta.externalController' => 'Controlador externo',
			'meta.secret' => 'Segredo',
			'meta.tcpConcurrent' => 'Handshake TCP simultâneo',
			'meta.globalClientFingerprint' => 'Impressão digital global TLS',
			'meta.allowLanAccess' => 'Acesso de dispositivos na LAN',
			'meta.mixedPort' => 'Porta de proxy mista',
			'meta.logLevel' => 'Nível de log',
			'meta.findProcessMode' => 'Modo de localização de processo',
			'meta.tcpkeepAliveInterval' => 'Intervalo Keep-alive TCP',
			'meta.delayTestUrl' => 'URL do teste de latência',
			'meta.delayTestTimeout' => 'Tempo limite do teste de latência (ms)',
			'meta.tun' => 'TUN',
			'meta.ntp' => 'NTP',
			'meta.tls' => 'TLS',
			'meta.geo' => 'GEO',
			'meta.geoDownloadByProxy' => 'Baixar RuleSet Geo via proxy',
			'meta.geoRulesetTips' => 'GeoSite/GeoIP será convertido no RuleSet correspondente',
			'meta.asnNotSupportInIosTips' => 'Devido às limitações de memória do sistema iOS, as regras IP-ASN e SRC-IP-ASN serão ignoradas no iOS.',
			'meta.sniffer' => 'Sniffer',
			'meta.userAgent' => 'UserAgent',
			'meta.launchAtStartup' => 'Iniciar com o sistema',
			'meta.launchAtStartupRunAsAdmin' => 'Reinicie o Wmimo como administrador',
			'meta.launchAtStartupMacTips' => 'Registra um LaunchAgent de usuário (~/Library/LaunchAgents). No macOS 13+, se não iniciar automaticamente, permita o Wmimo em Ajustes do Sistema → Geral → Itens de Início.',
			'meta.launchAtStartupLinuxTips' => 'Grava uma entrada de inicialização automática XDG (~/.config/autostart). Se estiver usando um AppImage, mantenha o arquivo AppImage em um local permanente.',
			'meta.launchAtStartupOpenSystemSettings' => 'Gerenciar entrada de inicialização',
			'meta.launchAtStartupMacTranslocationError' => 'O Wmimo está sendo executado a partir de um caminho temporário do App Translocation do macOS. Mova o Wmimo.app para a pasta Aplicativos antes de ativar Iniciar com o sistema.',
			'meta.tunModeRunAsAdmin' => 'O modo TUN requer permissões de administrador do sistema, reinicie o aplicativo como administrador',
			'meta.tunSwitchToSystemProxy' => 'Deseja alternar temporariamente para o [Modo proxy do sistema] para continuar conectando?',
			'meta.tunCreateAdapterFailedAdmin' => 'Falha ao criar o adaptador virtual TUN: Acesso negado.\nO modo TUN requer privilégios de administrador. Clique com o botão direito e escolha [Executar como administrador], ou desative o modo TUN na tela principal/configurações do núcleo e conecte usando o proxy do sistema.',
			'meta.portableMode' => 'Modo portátil',
			'meta.portableModeDisableTips' => 'Se precisar sair do modo portátil, encerre o [Wmimo] e exclua manualmente a pasta [portable] no mesmo diretório de [wmimo.exe]',
			'meta.systemProxy' => 'Proxy do sistema',
			'meta.autoConnectAfterLaunch' => 'Conexão automática após iniciar',
			'meta.autoConnectAtBoot' => 'Conexão automática após iniciar o sistema',
			'meta.autoConnectAtBootTips' => 'É necessário suporte do sistema; alguns sistemas também podem exigir que [iniciar automaticamente] esteja ativado.',
			'meta.hideAfterLaunch' => 'Ocultar janela após iniciar',
			'meta.autoSetSystemProxy' => 'Definir proxy do sistema automaticamente ao conectar',
			'meta.bypassSystemProxy' => 'Domínios permitidos para ignorar o proxy do sistema',
			'meta.excludeFromRecent' => 'Ocultar de [Tarefas recentes]',
			'meta.wakeLock' => 'Bloqueio de suspensão (Wake Lock)',
			'meta.hideVpn' => 'Ocultar ícone VPN',
			'meta.hideVpnTips' => 'Ativar o IPv6 fará com que esta função falhe',
			'meta.hideDockIcon' => 'Ocultar ícone do Dock',
			'meta.showTrayTraffic' => 'Mostrar tráfego na bandeja',
			'meta.website' => 'Site',
			'meta.homePage' => 'Página inicial',
			'meta.rule' => 'Regra',
			'meta.global' => 'Global',
			'meta.direct' => 'Direto',
			'meta.block' => 'Bloquear',
			'meta.qrcode' => 'Código QR',
			'meta.qrcodeTooLong' => 'O texto é longo demais para ser exibido',
			'meta.qrcodeShare' => 'Compartilhar código QR',
			'meta.textToQrcode' => 'Texto para código QR',
			'meta.qrcodeScan' => 'Escanear código QR',
			'meta.qrcodeScanResult' => 'Resultado do escaneamento',
			'meta.qrcodeScanFromImage' => 'Escanear de imagem',
			'meta.qrcodeScanFromClipboard' => 'Da área de transferência',
			'meta.qrcodeRecognized' => 'Código QR reconhecido',
			'meta.qrcodeDropHint' => 'Clique nos botões acima para capturar a tela ou selecionar uma imagem',
			'meta.confirmImport' => 'Confirmar importação',
			'meta.reScan' => 'Escanear novamente',
			'meta.qrcodeScanResultFailed' => 'Falha ao analisar a imagem, verifique se a captura é um código QR válido',
			'meta.qrcodeScanResultEmpty' => 'O resultado do escaneamento está vazio',
			'meta.screenshot' => 'Captura de tela',
			'meta.backupAndSync' => 'Backup e sincronização',
			'meta.importSuccess' => 'Importação concluída',
			'meta.rewriteConfirm' => 'Este arquivo substituirá a configuração local existente. Deseja continuar?',
			'meta.importAndExport' => 'Importar e exportar',
			'meta.import' => 'Importar',
			'meta.importFromUrl' => 'Importar de URL',
			'meta.export' => 'Exportar',
			'meta.send' => 'Enviar',
			'meta.receive' => 'Receber',
			'meta.sendConfirm' => 'Confirmar envio?',
			'meta.continueConnectConfirm' => 'Continuar conectando?',
			'meta.termOfUse' => 'Termos de Serviço',
			'meta.privacyPolicy' => 'Privacidade e Política',
			'meta.log' => 'Log',
			'meta.coreLog' => 'Logs do núcleo',
			'meta.core' => 'Núcleo',
			'meta.help' => 'Ajuda',
			'meta.tutorial' => 'Tutorial',
			'meta.board' => 'Painel',
			'meta.boardOnline' => 'Usar painel online',
			'meta.boardOnlineUrl' => 'URL do painel online',
			'meta.boardLocalPort' => 'Porta do painel local',
			'meta.connections' => 'Conexões',
			'meta.closeAllConnections' => 'Fechar todas as conexões',
			'meta.searchConnections' => 'Pesquisar conexões (Domínio/IP/Regra/Processo)',
			'meta.noFilterResults' => 'Nenhuma conexão correspondente',
			'meta.searchRules' => 'Pesquisar regras (Tipo/Payload/Proxy)',
			'meta.searchProfiles' => 'Pesquisar perfis (Nome/URL/Observação)',
			'meta.searchProxies' => 'Pesquisar proxies (Nome/Região/Regex)',
			'meta.noMatchingProfiles' => 'Nenhum perfil correspondente encontrado',
			'meta.rules' => 'Regras de roteamento',
			'meta.clear' => 'Limpar',
			'meta.copySuccess' => 'Copiado para a área de transferência',
			'meta.alwayOnVPN' => 'Conexão sempre ativa',
			'meta.disableFontScaler' => 'Desativar escala da fonte (reinicie para aplicar)',
			'meta.autoOrientation' => 'Girar com a tela',
			'meta.restartTakesEffect' => 'Reinicie para entrar em vigor',
			'meta.reconnectTakesEffect' => 'Reconecte para entrar em vigor',
			'meta.runtimeProfile' => 'Perfil em execução',
			'meta.willCompleteAfterRebootInstall' => 'Reinicie o dispositivo para concluir a instalação da extensão do sistema',
			'meta.willCompleteAfterRebootUninstall' => 'Reinicie o dispositivo para concluir a desinstalação da extensão do sistema',
			'meta.requestNeedsUserApproval' => '1. Permita que o Wmimo instale extensões do sistema em [Ajustes do Sistema]-[Privacidade e Segurança]\n2. Em [Ajustes do Sistema]-[Geral]-[Itens de Início e Extensões]-[Extensão de Rede], ative [wmimoServiceSE]\nreconecte após concluir',
			'meta.FullDiskAccessPermissionRequired' => 'Ative a permissão wmimoServiceSE em [Ajustes do Sistema]-[Privacidade e Segurança]-[Acesso Total ao Disco] e reconecte.',
			'meta.proxy' => 'Proxy',
			'meta.theme' => 'Tema',
			'meta.themeLight' => 'Claro',
			'meta.themeDark' => 'Escuro',
			'meta.themeSystem' => 'Sistema',
			'meta.tvMode' => 'Modo TV',
			'meta.autoUpdate' => 'Atualização automática',
			'meta.updateChannel' => 'Canal de atualização automática',
			'meta.onlineCustomerService' => 'Atendimento online',
			'meta.subscriptionChannel' => 'Canal de assinatura',
			'meta.hasNewVersion' => ({required Object p}) => 'Atualizar versão ${p}',
			'meta.autoDownloadPkg' => 'Baixar pacotes de atualização automaticamente',
			'meta.devOptions' => 'Opções do desenvolvedor',
			'meta.joinUs' => 'Junte-se a nós',
			'meta.about' => 'Sobre',
			'meta.name' => 'Nome',
			'meta.version' => 'Versão',
			'meta.notice' => 'Aviso',
			'meta.sort' => 'Reordenar',
			'meta.recommended' => 'Recomendado',
			'meta.innerError' => ({required Object p}) => 'Erro interno: ${p}',
			'meta.share' => 'Compartilhar',
			'meta.importFromClipboard' => 'Importar da área de transferência',
			'meta.exportToClipboard' => 'Exportar para a área de transferência',
			'meta.server' => 'Servidor',
			'meta.port' => 'Porta',
			'meta.donate' => 'Doar',
			'meta.setting' => 'Configurações',
			'meta.settingCore' => 'Configurações do núcleo',
			'meta.settingApp' => 'Configurações do app',
			'meta.coreOverwrite' => 'Sobrescrita do núcleo',
			'meta.iCloud' => 'iCloud',
			'meta.webdav' => 'WebDAV',
			'meta.lanSync' => 'Sincronização LAN',
			'meta.lanSyncNotQuitTips' => 'Não saia desta interface antes que a sincronização seja concluída',
			'meta.deviceNoSpace' => 'Espaço em disco insuficiente',
			'meta.hideSystemApp' => 'Ocultar apps do sistema',
			'meta.hideAppIcon' => 'Ocultar ícones de apps',
			'meta.openDir' => 'Abrir diretório de arquivos',
			'meta.type' => 'Tipo',
			_ => null,
		} ?? switch (path) {
			'meta.fileChoose' => 'Selecionar arquivo',
			'meta.filePathCannotEmpty' => 'O caminho do arquivo não pode ficar vazio',
			'meta.fileNotExist' => ({required Object p}) => 'O arquivo não existe: ${p}',
			'meta.fileTypeInvalid' => ({required Object p}) => 'Tipo de arquivo inválido: ${p}',
			'meta.uwpExemption' => 'Isenções de isolamento de rede UWP',
			'meta.getProfile' => 'Obter assinatura',
			'meta.buyProfile' => 'Comprar assinatura',
			'meta.addProfile' => 'Adicionar assinatura',
			'meta.myProfiles' => 'Assinaturas',
			'meta.profileEdit' => 'Editar perfil',
			'meta.profileNeedActive' => 'Defina este perfil como o perfil atual primeiro e depois inicie/reconecte',
			'meta.profileDownloadBackupChannel' => 'Ativar canal de download de backup',
			'meta.profileDownloadBackupChannelTips' => 'Canal de download por proxy fornecido pelo Wmimo (nenhuma informação é armazenada)',
			'meta.profileEditReloadAfterProfileUpdate' => 'Recarregar após atualizar o perfil',
			'meta.profileRulesAppendApplePush' => 'Anexar regras de Notificação Push da Apple',
			'meta.profileRulesAppendProxyTips' => 'As regras serão definidas automaticamente para o primeiro proxy em [proxy-groups] da configuração original do tipo [url-test] ou [select]',
			'meta.profileImport' => 'Importar perfil',
			'meta.profileAddUrlOrContent' => 'Adicionar URL de assinatura',
			'meta.profileUrlOrContent' => 'URL / Conteúdo da assinatura',
			'meta.profileUrlOrContentHit' => 'URL ou conteúdo da assinatura [Obrigatório]',
			'meta.profileUrlOrContentCannotEmpty' => 'A URL ou conteúdo da assinatura não pode ficar vazio',
			'meta.overview' => 'Visão geral',
			'meta.trafficStats' => 'Estatísticas de tráfego',
			'meta.realtimeMonitor' => 'Monitoramento em tempo real',
			'meta.realtimeUpload' => 'Upload em tempo real',
			'meta.realtimeDownload' => 'Download em tempo real',
			'meta.sessionUpload' => 'Upload da sessão',
			'meta.sessionDownload' => 'Download da sessão',
			'meta.planUsage' => 'Uso do plano',
			'meta.memoryUsage' => 'Memória',
			'meta.remaining' => 'Restante',
			'meta.expireTime' => 'Data de expiração',
			'meta.tunMode' => 'Modo TUN',
			'meta.daysAgo' => ({required Object p}) => '${p} dias atrás',
			'meta.hoursAgo' => ({required Object p}) => '${p} horas atrás',
			'meta.lessThanOneHourAgo' => '< 1 hora atrás',
			'meta.inUse' => 'Em uso',
			'meta.remoteSubscription' => 'Assinatura remota',
			'meta.noTrafficData' => 'Nenhuma estatística de uso fornecida',
			'meta.localProfile' => 'Arquivo local',
			'meta.viewYamlConfig' => 'Ver configuração YAML',
			'meta.editYamlConfig' => 'Editar configuração YAML',
			'meta.copySubscriptionUrl' => 'Copiar URL da assinatura',
			'meta.qrCode' => 'Código QR',
			'meta.deleteProfile' => 'Excluir perfil',
			'meta.noProfilesYet' => 'Nenhuma assinatura ainda',
			'meta.addProfilePrompt' => 'Clique em + no canto superior direito para adicionar uma URL ou importar um arquivo',
			'meta.subscriptionUrlCopied' => 'URL da assinatura copiada para a área de transferência',
			'meta.autoGroupTip' => ({required Object group, required Object type}) => '[${group}] é um grupo de política automático (${type}), que seleciona nós automaticamente com base na latência/disponibilidade. Para selecionar um nó manualmente, mude em grupos de política manuais.',
			'meta.switchNodeFailed' => ({required Object p}) => 'Falha ao trocar de nó: ${p}',
			'meta.nodeSelected' => ({required Object p}) => 'Nó selecionado: ${p}',
			'meta.startingCoreAndTesting' => 'Iniciando núcleo e testando latência...',
			'meta.chartMinutes' => ({required Object p}) => '${p} min',
			'meta.chartUpload' => 'Upload',
			'meta.chartDownload' => 'Download',
			'meta.author' => 'Autor',
			'meta.githubRepo' => 'Repositório de código aberto',
			'meta.openSourceLicense' => 'Licença',
			'meta.submitFeedback' => 'Feedback e problemas',
			'meta.copiedToClipboard' => 'Copiado para a área de transferência',
			'meta.autoScrollEnabled' => 'Rolagem automática ativada',
			'meta.autoScrollDisabled' => 'Rolagem automática desativada',
			'meta.pauseLogs' => 'Pausar logs em tempo real',
			'meta.resumeLogs' => 'Retomar logs em tempo real',
			'meta.scrollToLatest' => 'Rolar para o mais recente',
			'meta.scrollToBottom' => 'Rolar para o final',
			'meta.newLogsCount' => ({required Object p}) => '(${p} novos logs)',
			'meta.copiedLogContent' => 'Conteúdo do log copiado',
			'meta.copyLog' => 'Copiar log',
			'meta.noLogsPrompt' => 'Sem logs ainda. Os logs do núcleo aparecerão após iniciar o proxy.',
			'meta.searchLogsHint' => ' (IP, Domínio, Regra, Erro...)',
			'meta.offlinePreviewPrompt' => 'Modo de pré-visualização offline. Inicie o proxy para ativar o roteamento e o teste de latência.',
			'meta.manualSelect' => 'Manual',
			'meta.autoSelect' => 'Seleção automática',
			'meta.speedTestGroup' => 'Testar latência do grupo',
			'meta.pause' => 'Pausar',
			'meta.resume' => 'Retomar',
			'meta.ipInfo' => 'Informações de IP',
			'meta.ipFetching' => 'Obtendo informações de IP...',
			'meta.ipCopied' => 'Endereço IP copiado para a área de transferência',
			'meta.ipLocation' => 'Localização',
			'meta.ipIsp' => 'Provedor',
			'meta.ipTapToFetch' => 'Toque para obter informações de IP',
			'meta.ipProxy' => 'Saída do proxy',
			'meta.ipDirect' => 'Direto local',
			'meta.ipAsn' => 'ASN',
			'meta.ipOrg' => 'Organização',
			'meta.ipTimezone' => 'Fuso horário',
			'meta.ipCoordinates' => 'Coordenadas',
			'meta.ipMoreDetails' => 'Mais detalhes',
			'meta.ipLessDetails' => 'Recolher',
			'meta.collapseAll' => 'Recolher todos os grupos',
			'meta.expandAll' => 'Expandir todos os grupos',
			'meta.donateTitle' => 'Apoie o Wmimo',
			'meta.donateThankYou' => 'O Wmimo é gratuito e de código aberto. Se ele deixa sua experiência de rede mais fluida, seu apoio ajuda a manter o desenvolvimento e a manutenção contínuos.',
			'meta.tokenCurrency' => 'Token',
			'meta.networkChain' => 'Rede',
			'meta.depositAddress' => 'Endereço de depósito APTOS',
			'meta.clickToCopy' => 'Clique para copiar',
			'meta.copyAddressBtn' => 'Copiar endereço',
			'meta.donateAddressCopied' => 'Endereço copiado. Obrigado pelo seu apoio.',
			'meta.donateTip' => 'Certifique-se de que a rede selecionada seja APTOS antes de transferir. Compatível com Bybit e qualquer carteira Aptos.',
			'meta.qrcodeParsing' => 'Analisando código QR...',
			'meta.qrcodeNotFound' => 'Nenhum código QR detectado',
			'meta.qrcodeSupportHint' => 'Suporta códigos QR de assinatura, nó e configuração',
			'meta.qrcodeCameraHint' => 'Alinhe o código QR dentro da moldura para escanear automaticamente',
			'meta.flashlight' => 'Lanterna',
			'meta.screenshotDesc' => 'Capturar tela',
			'meta.fromImageDesc' => 'Imagem local',
			'meta.fromClipboardDesc' => 'Ler área de transferência',
			'meta.errorPrompt' => 'Erro',
			'meta.copied' => 'Copiado',
			'meta.sortAndFilterNodes' => 'Ordenar e filtrar nós',
			'meta.sortOptions' => 'Opções de ordenação',
			'meta.sortDefault' => 'Padrão',
			'meta.sortLatency' => 'Ordenar latência',
			'meta.sortName' => 'Nome A-Z',
			'meta.sortRegion' => 'Região',
			'meta.filterOptions' => 'Opções de filtro',
			'meta.portableUpdateTip' => ({required Object version}) => 'Modo portátil detectado:\nA atualização automática no app não é suportada no modo portátil. Baixe o ZIP portátil mais recente do repositório e extraia para substituir.\n\nVersão mais recente: v${version}',
			'meta.portableModeTipTitle' => 'Aviso de modo portátil',
			'meta.noNodesToSpeedTest' => 'Nenhum nó disponível para testar',
			'meta.alreadyLatestVersion' => ({required Object version}) => 'Já está na versão mais recente (v${version})',
			'meta.checkUpdateFailed' => 'Falha ao verificar atualizações, verifique sua conexão de rede',
			'meta.hideTimeoutNodes' => 'Ocultar nós expirados e offline',
			'meta.hideTimeoutNodesDesc' => 'Filtrar automaticamente nós inacessíveis',
			'meta.speedtestScenario' => 'Cenário alvo de teste de velocidade',
			'meta.speedtestScenarioSwitch' => 'Cenário alvo de teste de velocidade',
			'meta.speedtestScenarioDesc' => 'Selecione alvos para testar conectividade e latência reais',
			'meta.speedtestAllNodes' => 'Testar todos os nós',
			'meta.retestTimeoutNodes' => 'Testar novamente nós expirados',
			'meta.switchedTargetScenario' => ({required Object target}) => 'Cenário alvo alterado: ${target}',
			'meta.notTested' => 'Não testado',
			'meta.timeoutOrFailed' => 'Tempo limite / Inacessível',
			'meta.identifiedRegion' => 'Região',
			'meta.nodeProtocol' => 'Protocolo',
			'meta.currentLatency' => 'Latência',
			'meta.testScenario' => 'Cenário de teste',
			'meta.belongsToGroup' => 'Grupo',
			'meta.copyNodeName' => 'Copiar nome',
			'meta.nodeNameCopied' => 'Nome do nó copiado',
			'meta.testSingleNode' => 'Testar nó',
			'meta.selectThisNode' => 'Selecionar nó',
			'meta.allNodesNormal' => 'Todos os nós estão disponíveis, não é necessário testar novamente',
			'meta.customUrlPrompt' => 'URL personalizada (ex.: http://...)',
			'meta.customTarget' => 'Alvo personalizado',
			'meta.downloadFailedTip' => 'Falha ao baixar o pacote de atualização. Verifique a rede ou baixe pelo site.',
			'meta.discoveredNewVersion' => ({required Object version}) => 'Nova versão encontrada: v${version}',
			'meta.preparingUpdate' => 'Preparando para iniciar a atualização...',
			'meta.downloadingPackage' => 'Baixando pacote de atualização, aguarde...',
			'meta.downloadUpdateNow' => 'Baixar atualização agora',
			'meta.downloadFromWeb' => 'Baixar pelo site',
			'meta.switchSource' => 'Trocar',
			'meta.serverSwitch' => 'Servidor de teste de velocidade',
			'meta.autoDetectBest' => 'Detectar melhor automaticamente',
			'meta.serverSwitchDesc' => 'Selecione CDN ou alvo personalizado para testar a conectividade',
			'meta.autoSelectedBest' => ({required Object server, required Object ping}) => 'Melhor servidor selecionado automaticamente: ${server} (${ping} ms)',
			'meta.networkGradeTitle' => 'Pontuação de qualidade da rede',
			'meta.copyReport' => 'Copiar relatório',
			'meta.reportCopied' => 'Relatório copiado para a área de transferência, pronto para compartilhar',
			'meta.gamingExperience' => 'Jogos',
			'meta.streamingExperience' => 'Streaming',
			'meta.meetingExperience' => 'Conferência',
			'meta.customSpeedtestUrl' => 'URL de download personalizada (https://...)',
			'meta.customSpeedtestSource' => 'Servidor personalizado',
			'meta.userSpecifiedUrl' => 'URL especificada pelo usuário',
			'meta.cannotBeEmpty' => ({required Object item}) => '${item} não pode ficar vazio',
			'meta.alreadyExists' => ({required Object item}) => '${item} já existe',
			'meta.installFailedWithCode' => ({required Object installer, required Object code}) => 'Falha ao instalar ${installer}, código de saída: ${code}',
			'meta.resetSystemProxy' => 'Reparar rede / Redefinir proxy do sistema',
			'meta.resetSystemProxyDesc' => 'Limpa configurações residuais de proxy do sistema e atualiza a rede para corrigir falhas de internet após encerramentos anormais',
			'meta.resetSystemProxySuccess' => 'Proxy do sistema limpo e redefinido, rede restaurada',
			'meta.networkDiagnostics' => 'Diagnóstico de rede e reparo automático',
			'meta.networkDiagnosticsDesc' => 'Diagnostica interface de rede, DNS, portas do núcleo e integridade do proxy com reparo em um clique',
			'meta.sortLatencyDesc' => 'Maior latência',
			'meta.sortNameDesc' => 'Nome Z-A',
			'meta.sortMultiplier' => 'Menor multiplicador',
			'meta.uwpLoopback' => 'Utilitário de isenção de loopback UWP',
			'meta.uwpLoopbackDesc' => 'Isenta Microsoft Store, Xbox, Minecraft e apps UWP para usar o proxy local',
			'meta.uwpExemptAllCommon' => 'Isentar recomendados',
			'meta.uwpApplySuccess' => 'Isenções de loopback UWP aplicadas com sucesso',
			'meta.common' => 'Comum',
			'meta.exempted' => 'Isento',
			'meta.notExempted' => 'Não isento',
			'meta.deselectAll' => 'Desmarcar tudo',
			'meta.userApps' => 'Apps do usuário',
			'meta.systemApps' => 'Apps do sistema',
			'meta.selectedOnly' => 'Selecionados',
			'meta.proxySelectedMode' => 'Proxy apenas nos apps selecionados',
			'meta.proxySelectedModeDesc' => 'Os apps selecionados passam pelo proxy, os outros conectam diretamente',
			'meta.bypassSelectedMode' => 'Ignorar apps selecionados',
			'meta.bypassSelectedModeDesc' => 'Os apps selecionados conectam diretamente, os outros passam pelo proxy',
			'meta.invertSelection' => 'Inverter seleção',
			'meta.all' => 'Todos',
			'meta.showAppIcon' => 'Mostrar ícone do app',
			'meta.proxySelection' => 'Seleção de proxy',
			'meta.regionHk' => '🇭🇰 Hong Kong',
			'meta.regionJp' => '🇯🇵 Japão',
			'meta.regionSg' => '🇸🇬 Singapura',
			'meta.regionTw' => '🇹🇼 Taiwan',
			'meta.regionUs' => '🇺🇸 Estados Unidos',
			'meta.regionKr' => '🇰🇷 Coreia do Sul',
			'meta.macMoveToApplications' => 'Mova o Wmimo para a pasta Aplicativos antes de iniciar',
			'meta.notifCurrentNode' => 'Nó',
			'meta.notifMode' => 'Modo',
			'meta.notifPort' => 'Porta',
			'meta.notifProfile' => 'Perfil',
			'meta.notifDisconnect' => 'Desconectar',
			'meta.notifSwitchNode' => 'Trocar nó',
			'meta.notifVpnConnected' => 'Proxy VPN conectado',
			'meta.connectionDetails' => 'Detalhes da conexão',
			'meta.sourceAddress' => 'Endereço de origem',
			'meta.destinationAddress' => 'Endereço de destino',
			'meta.host' => 'Host',
			'meta.process' => 'Processo',
			'meta.processPath' => 'Caminho do processo',
			'meta.proxyChain' => 'Cadeia de proxy',
			'meta.networkProtocol' => 'Protocolo',
			'meta.trafficUpload' => 'Tráfego de upload',
			'meta.trafficDownload' => 'Tráfego de download',
			'meta.connectionDuration' => 'Duração',
			'meta.connectionStart' => 'Hora de início',
			'meta.copyHost' => 'Copiar host',
			'meta.copyAllDetails' => 'Copiar todos os detalhes',
			'meta.closeThisConnection' => 'Fechar conexão',
			'meta.sortByDownload' => 'Por download',
			'meta.sortByUpload' => 'Por upload',
			'meta.sortBySpeed' => 'Por velocidade',
			'meta.sortByDuration' => 'Por duração',
			'meta.sortByHost' => 'Por host',
			'meta.realtimeSpeed' => 'Velocidade em tempo real',
			'meta.totalUpload' => 'Upload total',
			'meta.totalDownload' => 'Download total',
			'meta.activeConnections' => 'Ativas',
			'meta.openInFolder' => 'Mostrar na pasta',
			'meta.openProfilesDir' => 'Abrir diretório de perfis',
			'meta.profilePatches' => 'Sobrescritas de perfil',
			'meta.nodeCount' => ({required Object p}) => '${p} nós',
			'meta.copyFilePath' => 'Copiar caminho do arquivo',
			'meta.duplicateProfile' => 'Duplicar perfil',
			'meta.useThisProfile' => 'Usar este perfil',
			'meta.websiteTest' => 'Teste de site',
			'meta.testAll' => 'Testar tudo',
			'meta.addTestWebsite' => 'Adicionar site de teste',
			'meta.websiteName' => 'Nome do site',
			'meta.websiteUrl' => 'URL de teste',
			'meta.websiteNameHint' => 'Nome do site (ex.: Cloudflare)',
			'meta.websiteInputEmpty' => 'Digite o nome do site e a URL',
			'meta.autoRefresh' => 'Atualização automática',
			'meta.currentProfile' => 'Perfil atual',
			'meta.quickActions' => 'Ações rápidas',
			'meta.fastest' => 'Mais rápido',
			'meta.hideTimeout' => 'Ocultar expirados',
			'meta.filteredTimeout' => 'Expirados filtrados',
			'meta.tunDeviceCreateFailed' => 'Falha ao criar o adaptador de rede virtual TUN',
			'meta.test' => 'Testar',
			'meta.addWebsite' => 'Adicionar site',
			'meta.maxWebsitesReached' => 'Podem ser adicionados até 6 sites de teste',
			'meta.sideBySideLayout' => 'Layout lado a lado',
			'meta.sideBySideLayoutTips' => 'Exibir cartões do painel e listas de assinatura lado a lado em telas largas',
			'meta.uiAnimations' => 'Animações da interface',
			'meta.uiAnimationsTips' => 'Ativar transições suaves ao trocar de página, indicadores de status e recolhimento de cartões',
			'meta.homeCardsManage' => 'Cartões do painel',
			'meta.homeCardsManageTips' => 'Personalizar a visibilidade dos cartões no painel inicial',
			'meta.cardTrafficChart' => 'Estatísticas de tráfego',
			'meta.cardWebsiteTest' => 'Teste de latência de site',
			'meta.cardIpInfo' => 'Informações de IP e saída',
			'meta.cardSubscription' => 'Assinatura e cota',
			'meta.cardQuickActions' => 'Ferramentas de ação rápida',
			'meta.resetDefaultCards' => 'Restaurar padrões',
			'meta.collapseAllCards' => 'Recolher tudo',
			'meta.expandAllCards' => 'Expandir tudo',
			'meta.sectionGeneral' => 'Geral e núcleo',
			'meta.sectionRoutingTools' => 'Roteamento, cadeia e diagnóstico',
			'meta.sectionData' => 'Dados e sincronização',
			'meta.sectionSupport' => 'Ajuda e sobre',
			'meta.sectionAppearance' => 'Aparência e comportamento',
			'meta.sectionNetworkSub' => 'Teste de velocidade e requisições',
			'meta.sectionDesktop' => 'Integração com desktop (início, bandeja e proxy)',
			'meta.sectionMobile' => 'Manutenção em segundo plano e permissões',
			'meta.sectionLaunchConnect' => 'Inicialização e conexão',
			'meta.sectionUpdates' => 'Atualizações',
			'meta.sectionReset' => 'Redefinir',
			'meta.sectionCoreBasic' => 'Ouvintes e controle',
			'meta.sectionCoreRouting' => 'Roteamento, TUN e acesso',
			'meta.sectionCoreRules' => 'Regras e sobrescrita',
			'meta.sectionCoreProtocol' => 'Transporte e protocolos',
			'meta.sectionCoreServices' => 'Serviços do núcleo',
			'meta.batteryOptimization' => 'Otimização de bateria (manter ativo)',
			'meta.batteryOptimizationExempted' => 'Isento',
			'meta.batteryOptimizationRestricted' => 'Restrito (toque para permitir)',
			'meta.appPermissionsSettings' => 'Permissões de apps do sistema',
			'meta.previewFinalConfig' => 'Pré-visualizar configuração final do núcleo',
			'meta.filterCategory' => ({required Object p}) => 'Filtrar ${p}',
			'meta.directModeBannerTip' => 'O modo direto está ativo. Todo o tráfego conecta diretamente sem usar nós proxy.',
			'meta.iconUrlOptional' => 'URL do ícone (deixe em branco para buscar o Favicon automaticamente)',
			'meta.schemeConnectConfirm' => 'Uma solicitação externa deseja conectar o proxy. Permitir?',
			'meta.schemeDisconnectConfirm' => 'Uma solicitação externa deseja desconectar o proxy. Permitir?',
			'meta.schemeReconnectConfirm' => 'Uma solicitação externa deseja reconectar o proxy. Permitir?',
			'meta.schemeInstallConfirm' => 'Uma solicitação externa deseja importar uma assinatura. Permitir?',
			'meta.tvModeTips' => 'Otimizado para Android TV e controles direcionais: proteção de navegação de foco, entrada pop-up ao selecionar e anel de foco de alto contraste',
			'meta.tapQrToEnlarge' => 'Toque no código QR para ampliar',
			'meta.keepVpnOnTaskRemoved' => 'Manter conectado ao remover tarefa',
			'meta.keepVpnOnTaskRemovedTips' => 'Mantém a VPN conectada ao deslizar o app nos Recentes; toque em Desconectar na barra de notificações para parar',
			'meta.tunMtuTips' => 'Recomendado 1280-1500 (padrão 1500), até 9000 para quadros jumbo; reconecte o TUN após alterar',
			'meta.mergeProfiles' => 'Mesclar assinaturas',
			'meta.mergeProfilesDesc' => 'Combine nós de várias assinaturas em um perfil unificado com filtro por origem',
			'meta.mergeProfilesBadge' => 'Mesclado',
			'meta.mergeSelectSources' => 'Selecionar perfis de origem (pelo menos 2)',
			'meta.mergeMinTwoError' => 'Selecione pelo menos 2 perfis de origem',
			'meta.mergeRuleSource' => 'Origem das regras de roteamento',
			'meta.mergeRuleDefault' => 'Regras padrão integradas',
			'meta.loadBalanceStrategy' => 'Estratégia de balanceamento de carga',
			'meta.loadBalanceRoundRobin' => 'Round-Robin (alternar por vez)',
			'meta.loadBalanceConsistentHash' => 'Hash consistente (fixar por destino)',
			'meta.loadBalanceRoundRobinTip' => 'Distribui requisições entre nós saudáveis sequencialmente; o hash consistente fixa o mesmo destino em um único nó',
			'meta.allSources' => 'Todas as origens',
			'meta.sortProfiles' => 'Reordenar perfis',
			'meta.sortProfilesTips' => 'Arraste a alça à direita para reordenar os perfis livremente',
			'meta.pinToTop' => 'Mover para o topo',
			'meta.accentColor' => 'Cor de destaque',
			'meta.accentColorTips' => 'Personalize a cor de destaque principal do aplicativo',
			'meta.accentColorCustomHex' => 'Hex personalizado (ex.: #00BCDF)',
			'meta.accentColorInvalidHex' => 'Cor hex inválida',
			'meta.layoutMode' => 'Modo de layout',
			'meta.layoutModeTips' => 'Fixa a barra lateral (desktop) ou a barra inferior (mobile) para que redimensionar a janela não alterne o layout',
			'meta.layoutModeAuto' => 'Automático (seguir janela)',
			'meta.layoutModeDesktop' => 'Desktop (barra lateral)',
			'meta.layoutModeMobile' => 'Mobile (barra inferior)',
			'meta.delayTestConcurrency' => 'Concorrência do teste de latência',
			'meta.delayTestConcurrencyTips' => 'Máximo de testes de latência paralelos (1-64). Valores menores reduzem picos de CPU/memória e tempos limite',
			'meta.hosts' => 'Hosts',
			'meta.httpPort' => 'Porta HTTP',
			'meta.socksPort' => 'Porta SOCKS',
			'meta.bindAddress' => 'Endereço de vinculação (Bind)',
			'meta.globalUa' => 'UA global',
			'meta.etagSupport' => 'Suporte a ETag',
			'meta.endpointIndependentNat' => 'NAT independente de endpoint',
			'meta.udpTimeout' => 'Tempo limite UDP (s)',
			'meta.ntpInterval' => 'Intervalo (min)',
			'meta.ntpWriteToSystem' => 'Gravar no sistema',
			'meta.forceDnsMapping' => 'Forçar mapeamento DNS',
			'meta.parsePureIp' => 'Analisar IP puro',
			'meta.geodataMode' => 'Modo Geodata',
			'meta.geoAutoUpdate' => 'Atualização automática Geo',
			'meta.geoUpdateInterval' => 'Intervalo de atualização Geo (h)',
			'permission.camera' => 'Câmera',
			'permission.screen' => 'Gravação de tela',
			'permission.appQuery' => 'Obter lista de aplicativos',
			'permission.request' => ({required Object p}) => 'Ative a permissão [${p}]',
			'permission.requestNeed' => ({required Object p}) => 'Ative a permissão [${p}]',
			'tls.insecure' => 'Ignorar verificação de certificado',
			'tls.certificate' => 'Certificado',
			'tls.privateKey' => 'Chave privada',
			'tls.customTrustCert' => 'Certificados personalizados',
			'tun.stack' => 'Pilha de rede',
			'tun.stackGvisor' => 'gVisor',
			'tun.stackGvisorDesc' => 'Pilha de rede em espaço de usuário, alta estabilidade e compatibilidade',
			'tun.stackSystem' => 'System',
			'tun.stackSystemDesc' => 'Pilha de rede nativa do sistema operacional, alto desempenho, mas depende do sistema',
			'tun.stackMixed' => 'Mixed',
			'tun.stackMixedDesc' => 'Modo de pilha mista, equilibrando desempenho e compatibilidade',
			'tun.stackMips' => 'MIPS (Mihomo IP Stack)',
			'tun.stackMipsDesc' => 'Pilha IP de alto desempenho do Mihomo com alta taxa de transferência e baixa latência',
			'tun.inet4Address' => 'Endereço de gateway IPv4',
			'tun.inet6Address' => 'Endereço de gateway IPv6',
			'tun.dnsHijack' => 'Sequestro de DNS',
			'tun.strictRoute' => 'Rota estrita',
			'tun.tunDefaultRoute' => 'Rota padrão',
			'tun.icmpForward' => 'Encaminhamento ICMP',
			'tun.allowBypass' => 'Permitir que apps ignorem a VPN',
			'tun.appendHttpProxy' => 'Anexar proxy HTTP à VPN',
			'tun.bypassHttpProxyDomain' => 'Domínios permitidos para ignorar o proxy HTTP',
			'dns.listen' => 'Escutar',
			'dns.fakeIp' => 'fake-ip',
			'dns.fallback' => 'Fallback',
			'dns.preferH3' => 'Preferir DoH H3',
			'dns.useHosts' => 'Usar Hosts',
			'dns.useSystemHosts' => 'Usar Hosts do sistema',
			'dns.enhancedMode' => 'Modo aprimorado',
			'dns.fakeIPFilterMode' => 'Modo de filtro ${_root.dns.fakeIp}',
			'dns.fakeIPFilter' => 'Filtro ${_root.dns.fakeIp}',
			'dns.respectRules' => 'Respeitar regras',
			'dns.nameServer' => 'NameServer',
			'dns.defaultNameServer' => '${_root.dns.nameServer} ${_root.meta.byDefault}',
			'dns.proxyNameServer' => '${_root.dns.nameServer} ${_root.meta.proxy}',
			'dns.directNameServer' => '${_root.dns.nameServer} ${_root.meta.direct}',
			'dns.fallbackNameServer' => '${_root.dns.nameServer} ${_root.dns.fallback}',
			'dns.fallbackGeoIp' => '${_root.dns.fallback} GeoIP',
			'dns.fallbackGeoIpCode' => '${_root.dns.fallback} GeoIpCode',
			'dns.flushCache' => 'Limpar cache DNS',
			'dns.flushCacheSuccess' => 'Cache DNS e Fake-IP limpo com sucesso',
			'dns.presets' => 'Predefinições rápidas de DNS',
			'dns.presetSpeed' => 'Pilha dupla de alta velocidade',
			'dns.presetSpeedDesc' => 'AliDNS DoH3 + DNSPod DoH: conexão doméstica instantânea, roteamento dividido inteligente',
			'dns.presetSecure' => 'Antipoluição e privacidade',
			'dns.presetSecureDesc' => 'Cloudflare DoH3 + Google DoH: elimina sequestro de DNS e censura',
			'dns.presetAdGuard' => 'AdGuard bloqueio de anúncios e limpo',
			'dns.presetAdGuardDesc' => 'AdGuard DoQ + AliDNS DoH: filtragem profunda de requisições e proteção de privacidade',
			'dns.overwriteDesc' => 'Sobrescreve a configuração de DNS dos perfis de assinatura',
			'dns.enableDesc' => 'Ativa o resolvedor DNS personalizado',
			'dns.resetFakeIpFilter' => 'Restaurar padrões',
			'dns.resetFakeIpFilterConfirm' => 'Tem certeza de que deseja restaurar a lista recomendada de filtros Fake-IP?',
			'dns.dnsTester' => 'Diagnóstico de consulta DNS ao vivo',
			'dns.testQuery' => 'Testar',
			'dns.fakeIpDetected' => 'Fake-IP correspondido',
			'dns.realIpDetected' => 'IP público real',
			'dns.addServer' => 'Adicionar servidor DNS',
			'dns.geoAssetsTitle' => 'Bancos de dados offline GEO',
			'dns.geoAssetsDesc' => 'Gerencie conjuntos de regras de domínio GeoSite e bancos de dados GeoIP e ASN',
			'dns.cdnSource' => 'Espelho CDN de download',
			'dns.updateAll' => 'Atualizar tudo',
			'dns.updateSuccess' => 'Atualização concluída',
			'dns.updateFailed' => 'Falha na atualização',
			'dns.addPresetServer' => 'Adicionar DNS predefinido',
			'dns.manageFakeIpFilter' => ({required Object p}) => 'Gerenciar lista de filtros (${p})',
			'dns.fakeIpFilterDesc' => ({required Object p}) => '${p} regras de domínio ignoram a resolução Fake-IP para evitar problemas de isolamento de rede.',
			'dns.geoInstalled' => 'Instalado',
			'dns.geoNotInstalled' => 'Não instalado',
			'dns.geoNeverUpdated' => 'Nunca',
			'dns.geoDownloading' => 'Baixando...',
			'dns.geoIntervalHours' => ({required Object p}) => '${p} h',
			'dns.geoIntervalDays' => ({required Object p}) => '${p} d',
			'dns.cdnJsdelivrName' => 'jsDelivr Global CDN (Recomendado)',
			'dns.cdnJsdelivrDesc' => 'CDN acelerada na borda pela Cloudflare, ideal para download direto',
			'dns.cdnFastgitName' => 'Espelho de alta velocidade do GitHub (Direto)',
			'dns.cdnFastgitDesc' => 'Espelho de proxy reverso para GitHub Releases sem proxy',
			'dns.cdnGithubName' => 'GitHub oficial (MetaCubeX)',
			'dns.cdnGithubDesc' => 'Repositório oficial de lançamentos do MetaCubeX',
			'dns.assetGeositeName' => 'Banco de dados de regras de domínio GeoSite',
			'dns.assetGeositeDesc' => 'Mapeamento de categorias de domínio para roteamento preciso de regras GEOSITE',
			'dns.assetGeoipName' => 'Banco de dados de roteamento GeoIP',
			'dns.assetGeoipDesc' => 'Dados globais de atribuição de sub-redes IP para correspondência de regras GEOIP',
			'dns.assetCountryName' => 'Banco de dados GeoLite2 Country (MMDB)',
			'dns.assetCountryDesc' => 'Banco de dados MaxMind essencial de países para DNS e roteamento do núcleo',
			'dns.assetAsnName' => 'Banco de dados de operadoras GeoLite2 ASN',
			'dns.assetAsnDesc' => 'Identifica a operadora do IP de destino e o número de sistema autônomo (regras IP-ASN)',
			'dns.advanced' => 'DNS Avançado',
			'dns.proxyServerNameServer' => 'DNS do servidor proxy',
			'dns.entriesCount' => ({required Object n}) => '${n} entradas',
			'sniffer.overrideDest' => 'Sobrescrever',
			'profilePatchMode.currentSelected' => 'Selecionado atualmente',
			'profilePatchMode.overwrite' => 'Sobrescrita integrada',
			'profilePatchMode.noOverwrite' => 'Integrado - sem sobrescrita',
			'protocolSniff' => 'Sniff de protocolo',
			'protocolSniffOverrideDestination' => 'O nome de domínio detectado pelo Sniff substitui o endereço de destino da conexão',
			'edgeRuntimeNotInstalled' => 'O dispositivo atual não possui o Edge WebView2 runtime instalado, portanto a página não pode ser exibida. Baixe e instale o Edge WebView2 runtime (x64), reinicie o aplicativo e tente novamente.',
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
			'hotkeys.title' => 'Configurações de atalhos',
			'hotkeys.enableGlobal' => 'Ativar atalhos globais',
			'hotkeys.enableGlobalTip' => 'Responder a atalhos mesmo em segundo plano ou inativo',
			'hotkeys.shortcutsList' => 'Lista de atalhos',
			'hotkeys.shortcutsDesc' => 'Configure atalhos globais e alternâncias em todo o sistema',
			'hotkeys.toggleWindow' => 'Mostrar / Ocultar janela principal',
			'hotkeys.toggleWindowTip' => 'Alterna rapidamente a visibilidade entre a área de trabalho e a bandeja',
			'hotkeys.toggleProxy' => 'Conectar / Desconectar proxy',
			'hotkeys.toggleProxyTip' => 'Alterna o estado da conexão do proxy do núcleo com uma tecla',
			'hotkeys.toggleSystemProxy' => 'Alternar proxy do sistema',
			'hotkeys.toggleSystemProxyTip' => 'Ativa ou desativa rapidamente o proxy do sistema',
			'hotkeys.cycleMode' => 'Alternar modo de roteamento',
			'hotkeys.cycleModeTip' => 'Alterna sequencialmente: Regra ➔ Global ➔ Direto',
			'hotkeys.resetDefault' => 'Restaurar padrões',
			'hotkeys.toggleTun' => 'Alternar modo TUN',
			'hotkeys.toggleTunTip' => 'Ativa ou desativa rapidamente o adaptador virtual TUN',
			'hotkeys.pressShortcut' => 'Pressione o atalho...',
			'hotkeys.recordHint' => 'Clique em um atalho para redefinir. Pressione Esc para cancelar, Backspace para limpar.',
			'hotkeys.unbound' => 'Não definido',
			'hotkeys.conflictTip' => ({required Object action}) => 'O atalho conflita com "${action}"',
			'hotkeys.modifierRequired' => 'Inclua pelo menos uma tecla modificadora (Ctrl / Alt / Shift / ⌘)',
			'hotkeys.registerFailed' => 'Falha no registro (pode estar em uso)',
			'hotkeys.clearShortcut' => 'Limpar atalho',
			'chain_proxy.title' => 'Proxy em cadeia',
			'chain_proxy.desc' => 'Encadeie 2 ou mais nós (Relé de entrada ➔ Trânsito ➔ Saída) via dialer-proxy para combinar baixa latência com desbloqueio de IP residencial e sincronize automaticamente nos grupos seletores.',
			'chain_proxy.add' => 'Novo proxy em cadeia',
			'chain_proxy.edit' => 'Editar proxy em cadeia',
			'chain_proxy.delete' => 'Excluir',
			'chain_proxy.delete_confirm' => 'Tem certeza de que deseja excluir este proxy em cadeia?',
			'chain_proxy.name' => 'Nome do proxy em cadeia',
			'chain_proxy.name_hint' => 'ex.: Trânsito HK ➔ Residencial EUA',
			'chain_proxy.hop1' => 'Salto 1: Relé de entrada (Trânsito)',
			'chain_proxy.hop1_select_title' => 'Selecionar nó do Salto 1 (Relé de entrada)',
			'chain_proxy.hop1_placeholder' => 'Nó do Salto 1',
			'chain_proxy.hop2' => 'Salto 2: Destino de saída (Alvo)',
			'chain_proxy.hop2_select_title' => 'Selecionar nó do Salto 2 (Destino de saída)',
			'chain_proxy.hop2_placeholder' => 'Nó do Salto 2',
			'chain_proxy.select_node' => 'Toque para selecionar um nó',
			'chain_proxy.preview' => 'Pré-visualização da topologia',
			'chain_proxy.local_device' => 'Dispositivo',
			'chain_proxy.internet' => 'Internet',
			'chain_proxy.save_success' => 'Proxy em cadeia salvo e sincronizado nos grupos seletores',
			'chain_proxy.empty_tip' => 'Ainda não há proxies em cadeia. Toque acima para criar um.',
			'chain_proxy.test_latency' => 'Ping',
			'chain_proxy.node_missing_warning' => 'Alguns saltos não existem no perfil atual e foram ignorados com segurança.',
			'chain_proxy.name_empty_warning' => 'Digite um nome para o proxy em cadeia',
			'chain_proxy.hop1_empty_warning' => 'Selecione o nó de entrada',
			'chain_proxy.hop2_empty_warning' => 'Selecione o nó de saída',
			'chain_proxy.hop_same_warning' => 'Saltos na mesma cadeia não podem repetir o mesmo nó',
			'chain_proxy.active_count' => ({required Object active, required Object total}) => '${active} / ${total} ativos',
			'chain_proxy.hop_count_badge' => ({required Object count}) => '${count} saltos',
			_ => null,
		} ?? switch (path) {
			'chain_proxy.hop_entry' => 'Salto 1: Relé de entrada',
			'chain_proxy.hop_transit' => ({required Object index}) => 'Salto ${index}: Trânsito',
			'chain_proxy.hop_exit' => ({required Object index}) => 'Salto ${index}: Destino de saída',
			'chain_proxy.add_transit_hop' => 'Adicionar salto de trânsito',
			'chain_proxy.swap_hops' => 'Trocar saltos adjacentes',
			'chain_proxy.remove_hop' => 'Remover salto',
			'chain_proxy.reset_name' => 'Nomear automaticamente pelos saltos',
			'chain_proxy.use_now' => 'Usar agora',
			'chain_proxy.switched_to_chain' => ({required Object group, required Object name}) => 'Alternado "${group}" para "${name}"',
			'chain_proxy.enable_before_use' => 'Ative este proxy em cadeia primeiro',
			'chain_proxy.enable_before_test' => 'Ative este proxy em cadeia antes de testar a latência',
			'chain_proxy.hop_duplicate_warning' => 'Não é possível selecionar nós duplicados na mesma cadeia',
			'chain_proxy.hop_group_not_exit_warning' => 'Saltos de trânsito e saída devem ser nós proxy concretos, não grupos de política',
			'chain_proxy.picker_entry_hint' => 'O salto de entrada suporta tanto nós proxy quanto grupos de política',
			'chain_proxy.picker_node_only_hint' => 'Saltos de trânsito e saída suportam apenas nós proxy concretos',
			'chain_proxy.hops_label' => 'Sequência de saltos (Arraste para reordenar / Trocar)',
			'chain_proxy.all_nodes' => 'Todos',
			'widget.statusTitle' => 'Status do nó',
			'widget.statusDesc' => 'Veja o estado da conexão VPN, latência do nó e alterne o proxy com um toque',
			'widget.trafficTitle' => 'Tráfego ao vivo',
			'widget.trafficDesc' => 'Monitore velocidades de upload/download, tráfego da sessão e cota do plano',
			'widget.quickSwitchTitle' => 'Troca rápida',
			'widget.quickSwitchDesc' => 'Alterne nós proxy, modos de saída e perfis na tela inicial',
			'widget.upload' => 'Upload',
			'widget.download' => 'Download',
			'widget.sessionTotal' => 'Sessão',
			'widget.quota' => 'Cota do plano',
			'widget.remaining' => 'Restante',
			'widget.noProfile' => 'Sem perfil',
			'widget.noNodes' => 'Sem nós',
			'widget.tapToConnect' => 'Toque para conectar',
			'widget.tapToDisconnect' => 'Toque para parar',
			'widget.modeRule' => 'Regra',
			'widget.modeGlobal' => 'Global',
			'widget.modeDirect' => 'Direto',
			'widget.refresh' => 'Atualizar',
			'widget.switchNode' => 'Trocar nó',
			'widget.switchProfile' => 'Trocar perfil',
			'script.newScript' => 'Novo script JS (modelo)',
			'script.createFailed' => 'Falha ao criar script',
			'script.dryRun' => 'Executar teste do script',
			'script.dryRunFailed' => 'Falha no teste de execução do script',
			'script.dryRunSuccess' => ({required Object profile, required Object ms}) => 'Teste concluído com sucesso (${profile} · ${ms}ms)',
			'script.truncated' => ({required Object total}) => '... (truncado, ${total} caracteres no total)',
			'script.overlay' => 'Sobreposição',
			'script.overlayOrder' => ({required Object order}) => 'Sobreposição #${order}',
			'script.overlayOnTip' => 'Sobreposição global ativada (toque para desativar)',
			'script.overlayOffTip' => 'Ativar sobreposição global de scripts (executa vários scripts em ordem)',
			'script.bannerTip' => 'Suporta sobrescritas YAML e scripts JS (main(config, profileName)). Ative "Sobreposição" para executar vários scripts JS globalmente na ordem da lista.',
			'settingTips.redirPort' => 'redir-port\nPorta de proxy transparente Linux REDIRECT (vazio = desativado).',
			'settingTips.tproxyPort' => 'tproxy-port\nPorta de proxy transparente Linux TPROXY TCP/UDP (vazio = desativado).',
			'settingTips.globalUa' => 'global-ua\nUser-Agent HTTP global para assinaturas e regras.',
			'settingTips.etagSupport' => 'etag-support\nAtivar cache HTTP ETag para evitar downloads repetidos.',
			'settingTips.inboundTfo' => 'inbound-tfo\nAtivar TCP Fast Open de entrada (requer suporte do kernel).',
			'settingTips.inboundMptcp' => 'inbound-mptcp\nAtivar MultiPath TCP de entrada (requer suporte do kernel).',
			'settingTips.interfaceName' => 'interface-name\nVincular interface física de saída (ex. eth0, en0).',
			'settingTips.routingMark' => 'routing-mark\nMarca fwmark para roteamento Linux.',
			'settingTips.geodataLoader' => 'geodata-loader\nCarregador Geo:\n• memconservative: pouca memória\n• standard: busca mais rápida',
			'settingTips.geositeMatcher' => 'geosite-matcher\nMotor GeoSite:\n• succinct: compacto\n• mph: mais rápido em listas grandes',
			'settingTips.skipAuthPrefixes' => 'skip-auth-prefixes\nFaixas IP CIDR sem autenticação LAN.',
			'settingTips.lanAllowedIps' => 'lan-allowed-ips\nLista branca IP CIDR para LAN (vazio = todos).',
			'settingTips.lanDisallowedIps' => 'lan-disallowed-ips\nLista negra IP CIDR para LAN.',
			'settingTips.gso' => 'gso\nAtivar Linux GSO para maior desempenho TUN.',
			'settingTips.gsoMaxSize' => 'gso-max-size\nTamanho máximo GSO em bytes (padrão 65536).',
			'settingTips.routeAddress' => 'route-address\nFaixas IP CIDR enviadas ao TUN.',
			'settingTips.routeExcludeAddress' => 'route-exclude-address\nFaixas IP CIDR excluídas do TUN.',
			'settingTips.includeInterface' => 'include-interface\nCapturar apenas as interfaces informadas.',
			'settingTips.excludeInterface' => 'exclude-interface\nExcluir as interfaces informadas do TUN.',
			'settingTips.includeUid' => 'include-uid\nUsar proxy apenas para os UIDs informados (separados por vírgula).',
			'settingTips.excludeUid' => 'exclude-uid\nExcluir os UIDs informados do proxy.',
			'settingTips.includeAllNetworks' => 'includeAllNetworks (iOS / macOS)\nForçar todo o tráfego pelo túnel NetworkExtension.',
			'settingTips.excludeLocalNetworks' => 'excludeLocalNetworks (iOS / macOS)\nManter tráfego LAN (AirPlay, AirDrop) direto.',
			'settingTips.excludeCellularServices' => 'excludeCellularServices (iOS / macOS)\nExcluir serviços celulares (VoWiFi, SMS) da VPN.',
			'settingTips.excludeApns' => 'excludeApns (iOS / macOS)\nExcluir Apple Push (APNs) para notificações confiáveis.',
			'settingTips.excludeDeviceCommunication' => 'excludeDeviceCommunication (iOS / macOS)\nExcluir comunicação P2P entre dispositivos.',
			'settingTips.enforceRoutes' => 'enforceRoutes (iOS / macOS)\nPriorizar estritamente as rotas do túnel.',
			'settingTips.autoRouteUseSubRangesByDefault' => 'autoRouteUseSubRangesByDefault (iOS / macOS)\nUsar sub-redes divididas em vez de 0.0.0.0/0.',
			'settingTips.ntpDialerProxy' => 'dialer-proxy\nProxy/grupo para NTP (vazio = direto).',
			'settingTips.snifferForceDomain' => 'force-domain\nDomínios com sniffing forçado.',
			'settingTips.snifferSkipDomain' => 'skip-domain\nDomínios excluídos do sniffing.',
			'settingTips.snifferSkipSrcAddress' => 'skip-src-address\nFaixas IP CIDR de origem excluídas.',
			'settingTips.snifferSkipDstAddress' => 'skip-dst-address\nFaixas IP CIDR de destino excluídas.',
			'settingTips.snifferPortWhitelist' => 'port-whitelist\nPortas/faixas para sniffing (ex. 80, 443).',
			'uiCustom.sectionGlobal' => 'Aparência e tamanho',
			'uiCustom.sectionHome' => 'Estilo dos cartões',
			'uiCustom.density' => 'Densidade da interface',
			'uiCustom.densityCompact' => 'Compacta',
			'uiCustom.densityStandard' => 'Padrão',
			'uiCustom.densityComfortable' => 'Confortável',
			'uiCustom.densityLarge' => 'Grande',
			'uiCustom.fontScale' => 'Escala da fonte',
			'uiCustom.cardRadius' => 'Raio dos cantos',
			'uiCustom.radiusSmall' => 'Pequeno (6px)',
			'uiCustom.radiusMedium' => 'Médio (14px)',
			'uiCustom.radiusDefault' => 'Padrão (18px)',
			'uiCustom.radiusLarge' => 'Grande (24px)',
			'uiCustom.cardStyle' => 'Estilo do cartão',
			'uiCustom.cardStyleOutlined' => 'Contorno',
			'uiCustom.cardStyleElevated' => 'Sombra',
			'uiCustom.cardStyleFlat' => 'Plano',
			'uiCustom.amoledDark' => 'Preto puro (AMOLED)',
			'uiCustom.amoledDarkTips' => 'Usar fundo preto puro no modo escuro',
			'uiCustom.sidebarDefaultCollapsed' => 'Recolher barra lateral por padrão',
			'uiCustom.sidebarWidth' => 'Largura da barra lateral',
			'uiCustom.listRowDensity' => 'Densidade das linhas',
			'uiCustom.homeTopDensity' => 'Tamanho do cartão superior',
			'uiCustom.homeConnectStyle' => 'Controle de conexão',
			'uiCustom.connectStyleButton' => 'Botão',
			'uiCustom.connectStyleSwitch' => 'Interruptor',
			'uiCustom.homeTopLayout' => 'Layout superior',
			'uiCustom.topLayoutAuto' => 'Auto',
			'uiCustom.topLayoutSplit' => 'Dividido',
			'uiCustom.topLayoutStacked' => 'Empilhado',
			'uiCustom.homeCardSpacing' => 'Espaçamento dos cartões',
			'uiCustom.homeSplitRatio' => 'Proporção das colunas',
			'uiCustom.ratioLeftNarrow' => '42:58',
			'uiCustom.ratioBalanced' => '50:50',
			'uiCustom.ratioLeftWide' => '58:42',
			_ => null,
		};
	}
}
