import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';
import '../../services/firebase_remote_config_service.dart';
import 'drama_crypto_engine.dart';

class DramaBootstrapConfig {
  final String appCode;
  final String primaryApiUrl;
  final List<String> fallbackApiUrls;
  final String mediaCdnUrl;
  final String cryptoSalt;
  final List<String> sslPins;
  final int reviewVersionCode;
  final bool isMaintenance;
  final String maintenanceMessage;

  const DramaBootstrapConfig({
    required this.appCode,
    required this.primaryApiUrl,
    required this.fallbackApiUrls,
    required this.mediaCdnUrl,
    required this.cryptoSalt,
    required this.sslPins,
    required this.reviewVersionCode,
    required this.isMaintenance,
    required this.maintenanceMessage,
  });

  /// Ghép URL đầy đủ cho link `/v1/stream/{token}.mp4` hoặc `.vtt`
  /// Lưu ý: Đường dẫn `/v1/stream/...` đi qua primaryApiUrl để xác thực Opaque Token rồi 302 sang CDN!
  String resolveMediaUrl(String relativeOrFullUrl) {
    if (relativeOrFullUrl.startsWith('http://') || relativeOrFullUrl.startsWith('https://')) {
      return relativeOrFullUrl;
    }
    return '${primaryApiUrl.replaceAll(RegExp(r'/+$'), '')}$relativeOrFullUrl';
  }
}

class DramaRemoteConfigService {
  final DramaCryptoEngine cryptoEngine;
  final String compiledDefaultApiUrl;

  DramaRemoteConfigService({
    required this.cryptoEngine,
    required this.compiledDefaultApiUrl,
  });

  static List<String> _splitCsv(String raw) => raw
      .split(',')
      .map((s) => s.trim().replaceAll(RegExp(r'/+$'), ''))
      .where((s) => s.isNotEmpty)
      .toList();

  Future<DramaBootstrapConfig> fetchAndDecryptBootstrap() async {
    if (Firebase.apps.isEmpty) {
      debugPrint(
        '[DramaRemoteConfig] Firebase is not initialized; using compiled defaults.',
      );
      return DramaBootstrapConfig(
        appCode: cryptoEngine.appCode,
        primaryApiUrl: compiledDefaultApiUrl,
        fallbackApiUrls: const [],
        mediaCdnUrl: '',
        cryptoSalt: cryptoEngine.activeSalt,
        sslPins: const [],
        reviewVersionCode: 0,
        isMaintenance: false,
        maintenanceMessage: 'System maintenance in progress.',
      );
    }

    final rc = FirebaseRemoteConfig.instance;
    await rc.setConfigSettings(RemoteConfigSettings(
      fetchTimeout: const Duration(seconds: 4),
      minimumFetchInterval: FirebaseRemoteConfigService.minimumFetchInterval,
    ));

    // Merge with ad placement defaults so setDefaults never wipes out ad flags on the shared instance.
    await rc.setDefaults({
      ...FirebaseRemoteConfigService.defaultValues,
      'rc_app_code': '',
      'rc_api_url_primary': '',
      'rc_api_url_fallback': '',
      'rc_media_cdn': '',
      'rc_crypto_salt': '',
      'rc_ssl_pins': '',
      'rc_review_ver': '0',
      'rc_maintenance_enabled': 'false',
      'rc_maintenance_msg': 'System maintenance in progress.',
    });

    await FirebaseRemoteConfigService.fetchLatest(
      timeout: const Duration(seconds: 4),
    );

    // 1. Đọc rc_app_code (Plaintext) ĐẦU TIÊN để đồng bộ appCode trước khi dẫn xuất RC_V2!
    final rcAppCode = rc.getString('rc_app_code').trim();
    if (rcAppCode.isNotEmpty) {
      cryptoEngine.appCode = rcAppCode;
    }

    // 2. Ba key Plaintext vận hành nhanh (0% JSON)
    final maintRaw = rc.getString('rc_maintenance_enabled').trim().toLowerCase();
    final isMaint = maintRaw == 'true' || maintRaw == '1';
    final maintMsg = rc.getString('rc_maintenance_msg').trim().isNotEmpty
        ? rc.getString('rc_maintenance_msg').trim()
        : 'System maintenance in progress.';
    final reviewVer = int.tryParse(rc.getString('rc_review_ver').trim()) ?? 0;

    Future<String> safeDecrypt(String rcKeyName, String rawValue) async {
      final trimmed = rawValue.trim();
      if (trimmed.isEmpty) return '';
      try {
        return (await cryptoEngine.decryptRemoteConfigKey(
          rcKeyName: rcKeyName,
          encryptedValue: trimmed,
        )).trim();
      } catch (e) {
        debugPrint(
          '[DramaRemoteConfig] Failed to decrypt "$rcKeyName", using compiled fallback: $e',
        );
        return '';
      }
    }

    // 3. Giải mã trực tiếp 5 key chuỗi phẳng enc_v2: (AAD = tên key, không cần jsonDecode!)
    String primaryUrl = compiledDefaultApiUrl;
    final decPri = (await safeDecrypt(
      'rc_api_url_primary',
      rc.getString('rc_api_url_primary'),
    )).replaceAll(RegExp(r'/+$'), '');
    if (decPri.startsWith('http')) {
      primaryUrl = decPri;
    }

    final decFb = await safeDecrypt(
      'rc_api_url_fallback',
      rc.getString('rc_api_url_fallback'),
    );
    final List<String> fallbacks = decFb.isNotEmpty ? _splitCsv(decFb) : [];

    final String cdnUrl = (await safeDecrypt(
      'rc_media_cdn',
      rc.getString('rc_media_cdn'),
    )).replaceAll(RegExp(r'/+$'), '');

    String salt = cryptoEngine.activeSalt;
    final decSalt = await safeDecrypt(
      'rc_crypto_salt',
      rc.getString('rc_crypto_salt'),
    );
    if (decSalt.isNotEmpty) {
      salt = decSalt;
    }
    cryptoEngine.activeSalt = salt;

    final decPins = await safeDecrypt(
      'rc_ssl_pins',
      rc.getString('rc_ssl_pins'),
    );
    final List<String> pins = decPins.isNotEmpty
        ? decPins
            .split(',')
            .map((s) => s.trim())
            .where((s) => s.startsWith('sha256/'))
            .toList()
        : [];

    return DramaBootstrapConfig(
      appCode: cryptoEngine.appCode,
      primaryApiUrl: primaryUrl,
      fallbackApiUrls: fallbacks,
      mediaCdnUrl: cdnUrl,
      cryptoSalt: salt,
      sslPins: pins,
      reviewVersionCode: reviewVer,
      isMaintenance: isMaint,
      maintenanceMessage: maintMsg,
    );
  }
}
