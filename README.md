# i18n_encrypt

[English](#english) | [中文](#中文)

---

## English

A Flutter internationalization (i18n) solution with XOR encryption to protect translation strings from reverse engineering.

### Features

- 🔐 XOR encryption for translation files
- 🌍 Multi-language support (en_US, zh_CN)
- 🚀 Runtime decryption with minimal performance impact
- 🎯 GetX integration for easy language switching
- 📦 Encrypted assets not readable in APK/IPA

### Project Architecture

```
i18n_encrypt/
├── lib/
│   ├── main.dart                    # App entry point
│   └── i18n/
│       ├── app_translations.dart    # GetX translations loader
│       └── cipher_util.dart         # Decryption utility (KEY #2)
├── test/
│   ├── encrypt_i18n.py             # Encryption script (KEY #1)
│   ├── en_US.json                  # English translations (source)
│   └── zh_CN.json                  # Chinese translations (source)
└── assets/
    └── i18n/
        ├── en_US.bin               # Encrypted English (generated)
        └── zh_CN.bin               # Encrypted Chinese (generated)
```

#### Why are JSON files in `test/` directory?

**Important**: Files in the `test/` directory are **NOT** included in the final app bundle. This is a Flutter convention where:
- Only files declared in `pubspec.yaml` under `assets:` are packaged
- The `test/` directory is excluded from production builds by default
- This keeps your source translation files secure and separate from the encrypted versions

By placing source JSON files and the encryption script in `test/`, we ensure:
1. ✅ Source translations are never exposed in the app
2. ✅ Only encrypted `.bin` files are bundled
3. ✅ Encryption script is available for development but not in production

### Usage

#### 1. Clone and Setup

```bash
git clone <your-repo>
cd i18n_encrypt
flutter pub get
```

#### 2. **IMPORTANT: Replace Encryption Key**

You **MUST** change the encryption key in **TWO** places:

**Location #1**: `test/encrypt_i18n.py`
```python
SECRET_KEY = "YOUR_CUSTOM_KEY_HERE_32_CHARS"  # Change this!
```

**Location #2**: `lib/i18n/cipher_util.dart`
```dart
static const String _key = "YOUR_CUSTOM_KEY_HERE_32_CHARS";  // Must match Python key!
```

⚠️ **Both keys must be identical** or decryption will fail.

#### 3. Add/Edit Translations

Edit JSON files in `test/` directory:

**test/en_US.json**:
```json
{
  "k1": "Button",
  "k2": "Hello World"
}
```

**test/zh_CN.json**:
```json
{
  "k1": "按钮",
  "k2": "你好世界"
}
```

#### 4. Encrypt Translations

Run the encryption script:

```bash
python3 test/encrypt_i18n.py
```

Output:
```
✨ 成功：en_US.json -> en_US.bin
✨ 成功：zh_CN.json -> zh_CN.bin
```

#### 5. Add New Language

1. Create `test/<locale>.json` (e.g., `test/ja_JP.json`)
2. Add locale to `lib/i18n/app_translations.dart`:
```dart
final locales = ['en_US', 'zh_CN', 'ja_JP'];  // Add here
```
3. Add to `lib/main.dart` supported locales:
```dart
supportedLocales: [
  Locale('en', 'US'),
  Locale('zh', 'CN'),
  Locale('ja', 'JP'),  // Add here
],
```
4. Run encryption script: `python3 test/encrypt_i18n.py`

#### 6. Run the App

```bash
flutter run
```

Use the language button (🌐) to switch between languages.

### How It Works

1. **Development**: Edit human-readable JSON files in `test/`
2. **Build Time**: Run Python script to encrypt JSON → binary files
3. **Runtime**: Flutter app loads encrypted `.bin` files from assets
4. **Decryption**: XOR cipher decrypts on-the-fly using the secret key
5. **Display**: GetX provides translations via `.tr` extension

### Security Notes

- XOR encryption provides **obfuscation**, not cryptographic security
- Determined attackers can still reverse engineer the key
- Suitable for protecting casual reverse engineering
- For sensitive data, use proper encryption libraries

---

## 中文

一个带有 XOR 加密的 Flutter 国际化（i18n）解决方案，用于保护翻译字符串免受逆向工程。

### 功能特性

- 🔐 翻译文件 XOR 加密
- 🌍 多语言支持（en_US、zh_CN）
- 🚀 运行时解密，性能影响最小
- 🎯 集成 GetX，轻松切换语言
- 📦 加密资源在 APK/IPA 中不可读

### 项目架构

```
i18n_encrypt/
├── lib/
│   ├── main.dart                    # 应用入口
│   └── i18n/
│       ├── app_translations.dart    # GetX 翻译加载器
│       └── cipher_util.dart         # 解密工具（密钥位置 #2）
├── test/
│   ├── encrypt_i18n.py             # 加密脚本（密钥位置 #1）
│   ├── en_US.json                  # 英文翻译（源文件）
│   └── zh_CN.json                  # 中文翻译（源文件）
└── assets/
    └── i18n/
        ├── en_US.bin               # 加密的英文（生成）
        └── zh_CN.bin               # 加密的中文（生成）
```

#### 为什么 JSON 文件放在 `test/` 目录？

**重要说明**：`test/` 目录中的文件**不会**被打包到最终的应用中。这是 Flutter 的约定：
- 只有在 `pubspec.yaml` 的 `assets:` 中声明的文件才会被打包
- `test/` 目录默认被排除在生产构建之外
- 这样可以保持源翻译文件的安全性，与加密版本分离

将源 JSON 文件和加密脚本放在 `test/` 目录的好处：
1. ✅ 源翻译文件永远不会暴露在应用中
2. ✅ 只有加密的 `.bin` 文件会被打包
3. ✅ 加密脚本可用于开发，但不会出现在生产环境

### 使用方法

#### 1. 克隆和设置

```bash
git clone <your-repo>
cd i18n_encrypt
flutter pub get
```

#### 2. **重要：替换加密密钥**

你**必须**在**两个**位置修改加密密钥：

**位置 #1**：`test/encrypt_i18n.py`
```python
SECRET_KEY = "YOUR_CUSTOM_KEY_HERE_32_CHARS"  # 修改这里！
```

**位置 #2**：`lib/i18n/cipher_util.dart`
```dart
static const String _key = "YOUR_CUSTOM_KEY_HERE_32_CHARS";  // 必须与 Python 密钥一致！
```

⚠️ **两个密钥必须完全相同**，否则解密会失败。

#### 3. 添加/编辑翻译

编辑 `test/` 目录中的 JSON 文件：

**test/en_US.json**：
```json
{
  "k1": "Button",
  "k2": "Hello World"
}
```

**test/zh_CN.json**：
```json
{
  "k1": "按钮",
  "k2": "你好世界"
}
```

#### 4. 加密翻译

运行加密脚本：

```bash
python3 test/encrypt_i18n.py
```

输出：
```
✨ 成功：en_US.json -> en_US.bin
✨ 成功：zh_CN.json -> zh_CN.bin
```

#### 5. 添加新语言

1. 创建 `test/<locale>.json`（例如 `test/ja_JP.json`）
2. 在 `lib/i18n/app_translations.dart` 中添加语言：
```dart
final locales = ['en_US', 'zh_CN', 'ja_JP'];  // 在这里添加
```
3. 在 `lib/main.dart` 中添加支持的语言：
```dart
supportedLocales: [
  Locale('en', 'US'),
  Locale('zh', 'CN'),
  Locale('ja', 'JP'),  // 在这里添加
],
```
4. 运行加密脚本：`python3 test/encrypt_i18n.py`

#### 6. 运行应用

```bash
flutter run
```

使用语言按钮（🌐）在语言之间切换。

### 工作原理

1. **开发阶段**：编辑 `test/` 中的可读 JSON 文件
2. **构建时**：运行 Python 脚本将 JSON 加密为二进制文件
3. **运行时**：Flutter 应用从 assets 加载加密的 `.bin` 文件
4. **解密**：使用密钥通过 XOR 算法即时解密
5. **显示**：GetX 通过 `.tr` 扩展提供翻译

### 安全说明

- XOR 加密提供**混淆**，而非密码学安全
- 有决心的攻击者仍然可以逆向工程密钥
- 适合防止一般性的逆向工程
- 对于敏感数据，请使用专业的加密库
