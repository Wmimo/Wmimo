import 'package:board_service/crypto.dart';
import 'package:wmimo/app/utils/did.dart';

/// Binds local secret encryption to this install's device id.
///
/// Existing ciphertext written with the historical app-wide salt still
/// decrypts via [Crypto]'s legacy fallback, then gets rewritten on the next
/// save.
abstract final class CryptoDeviceKey {
  static Future<void> bind() async {
    final did = await Did.getDid();
    if (Did.isPersisted && did.isNotEmpty) {
      Crypto.setDefaultKey(did);
    }
  }
}
