import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';

/// Salted SHA-256 PIN hashing. Deliberately not bcrypt/argon2: the threat
/// model here is physical access to the same device the sqlite file lives
/// on (a shared household tablet), not a remote attacker harvesting a
/// credential database over a network — salted SHA-256 is enough to prevent
/// casual cleartext exposure without adding a KDF dependency the threat
/// model doesn't call for.
class PinHasher {
  PinHasher._();

  static const int _saltBytes = 16;

  static String generateSalt() {
    final rand = Random.secure();
    final bytes = List<int>.generate(_saltBytes, (_) => rand.nextInt(256));
    return base64Url.encode(bytes);
  }

  static String hash(String pin, String salt) {
    final bytes = utf8.encode('$salt:$pin');
    return sha256.convert(bytes).toString();
  }

  static bool verify(String pin, String salt, String storedHash) =>
      hash(pin, salt) == storedHash;
}
