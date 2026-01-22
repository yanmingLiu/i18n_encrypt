import 'dart:convert';

import 'package:flutter/services.dart';

class CipherUtil {
  static const String _key = "7xR2kM9qN5wB1vL8zP4jH6fC3aT0sYcX";

  static Future<Map<String, String>> loadAndDecrypt(String assetPath) async {
    try {
      String base64Str = await rootBundle.loadString(assetPath);
      Uint8List encryptedBytes = base64.decode(base64Str.trim());

      List<int> decrypted = [];
      for (int i = 0; i < encryptedBytes.length; i++) {
        decrypted.add(encryptedBytes[i] ^ _key.codeUnitAt(i % _key.length));
      }

      String jsonStr = utf8.decode(decrypted);
      return Map<String, String>.from(json.decode(jsonStr));
    } catch (e) {
      print("CipherUtil Error: $e");
      return {};
    }
  }
}
