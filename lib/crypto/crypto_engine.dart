import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';
import 'package:crypto/crypto.dart';

/// Pure crypto functions — no UI dependency
class CryptoEngine {
  // ========== Hash ==========
  static String computeHash(String algorithm, String input) {
    final bytes = utf8.encode(input);
    return switch (algorithm) {
      'MD5' => md5.convert(bytes).toString(),
      'SHA-1' => sha1.convert(bytes).toString(),
      'SHA-256' => sha256.convert(bytes).toString(),
      'SHA-384' => sha384.convert(bytes).toString(),
      'SHA-512' => sha512.convert(bytes).toString(),
      _ => sha256.convert(bytes).toString(),
    };
  }

  static String computeHMAC(String algorithm, String input, String key) {
    final keyBytes = utf8.encode(key);
    final inputBytes = utf8.encode(input);
    final hmacObj = switch (algorithm) {
      'SHA-256' => Hmac(sha256, keyBytes),
      'SHA-512' => Hmac(sha512, keyBytes),
      'MD5' => Hmac(md5, keyBytes),
      _ => Hmac(sha256, keyBytes),
    };
    return hmacObj.convert(inputBytes).toString();
  }

  // ========== Base64 ==========
  static String base64Encode(String input) {
    return base64.encode(utf8.encode(input));
  }

  static String base64Decode(String input) {
    try {
      return utf8.decode(base64.decode(input));
    } catch (e) {
      return 'Error: Invalid Base64 input';
    }
  }

  static String base64UrlEncode(String input) {
    return base64Url.encode(utf8.encode(input));
  }

  // ========== XOR Encrypt (demo) ==========
  static String xorEncrypt(String plaintext, String key) {
    if (key.isEmpty) return '';
    final keyBytes = utf8.encode(key);
    final plainBytes = utf8.encode(plaintext);
    final encrypted = Uint8List(plainBytes.length);
    for (int i = 0; i < plainBytes.length; i++) {
      encrypted[i] = plainBytes[i] ^ keyBytes[i % keyBytes.length];
    }
    return base64.encode(encrypted);
  }

  static String xorDecrypt(String cipherBase64, String key) {
    if (key.isEmpty) return '';
    try {
      final keyBytes = utf8.encode(key);
      final cipherBytes = base64.decode(cipherBase64);
      final decrypted = Uint8List(cipherBytes.length);
      for (int i = 0; i < cipherBytes.length; i++) {
        decrypted[i] = cipherBytes[i] ^ keyBytes[i % keyBytes.length];
      }
      return utf8.decode(decrypted);
    } catch (e) {
      return 'Error: $e';
    }
  }

  // ========== Key Generation ==========
  static String generateHexKey(int bytes) {
    final random = Random.secure();
    return List.generate(bytes, (_) => random.nextInt(256))
        .map((b) => b.toRadixString(16).padLeft(2, '0'))
        .join();
  }

  static String generateBase64Key(int bytes) {
    final random = Random.secure();
    final keyBytes = List.generate(bytes, (_) => random.nextInt(256));
    return base64.encode(keyBytes);
  }

  // ========== Password Generator ==========
  static String generatePassword({
    int length = 16,
    bool uppercase = true,
    bool lowercase = true,
    bool digits = true,
    bool symbols = true,
  }) {
    final random = Random.secure();
    String chars = '';
    if (uppercase) chars += 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    if (lowercase) chars += 'abcdefghijklmnopqrstuvwxyz';
    if (digits) chars += '0123456789';
    if (symbols) chars += '!@#\$%^&*()-_=+[]{}|;:,.<>?';
    if (chars.isEmpty) chars = 'abcdefghijklmnopqrstuvwxyz';
    return List.generate(length, (_) => chars[random.nextInt(chars.length)]).join();
  }

  static double passwordStrength(String password) {
    if (password.isEmpty) return 0;
    double score = 0;
    if (password.length >= 8) score += 0.15;
    if (password.length >= 12) score += 0.15;
    if (password.length >= 16) score += 0.1;
    if (password.contains(RegExp(r'[a-z]'))) score += 0.15;
    if (password.contains(RegExp(r'[A-Z]'))) score += 0.15;
    if (password.contains(RegExp(r'[0-9]'))) score += 0.15;
    if (password.contains(RegExp(r'[!@#$%^&*()\-_=+\[\]{}|;:,.<>?]'))) score += 0.15;
    return score.clamp(0.0, 1.0);
  }
}
