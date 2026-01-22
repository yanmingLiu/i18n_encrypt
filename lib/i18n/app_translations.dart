import 'package:get/get.dart';

import 'cipher_util.dart';

class AppTranslations extends Translations {
  static Map<String, Map<String, String>> _keys = {};

  // 在 main.dart 中预初始化  python3 test/encrypt_i18n.py
  static Future<void> init() async {
    // 加载所有语言文件
    final locales = ['en_US', 'zh_CN'];

    for (final locale in locales) {
      try {
        final translations = await CipherUtil.loadAndDecrypt('assets/i18n/$locale.bin');
        _keys[locale] = translations;
      } catch (e) {
        print('Failed to load $locale: $e');
      }
    }
  }

  @override
  Map<String, Map<String, String>> get keys => _keys;
}
