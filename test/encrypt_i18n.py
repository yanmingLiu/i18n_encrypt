import json
import base64
import os

# 密钥：必须与 Dart 代码一致
SECRET_KEY = "7xR2kM9qN5wB1vL8zP4jH6fC3aT0sYcX"

def encrypt_file(input_json, output_bin):
    with open(input_json, 'r', encoding='utf-8') as f:
        raw_data = f.read()

    data_bytes = raw_data.encode('utf-8')
    encrypted = bytearray([(data_bytes[i] ^ ord(SECRET_KEY[i % len(SECRET_KEY)])) for i in range(len(data_bytes))])
    encoded = base64.b64encode(encrypted)

    with open(output_bin, 'wb') as f:
        f.write(encoded)

    print(f"✨ 成功：{os.path.basename(input_json)} -> {os.path.basename(output_bin)}")

def build_i18n():
    current_dir = os.path.dirname(os.path.abspath(__file__))
    project_root = os.path.abspath(os.path.join(current_dir, "../"))
    output_dir = os.path.join(project_root, "assets", "i18n")

    if not os.path.exists(output_dir):
        os.makedirs(output_dir)

    import glob
    json_files = glob.glob(os.path.join(current_dir, "*.json"))

    if not json_files:
        print("❌ 错误: 找不到任何 JSON 文件")
        return

    for input_json in json_files:
        locale_name = os.path.splitext(os.path.basename(input_json))[0]
        output_bin = os.path.join(output_dir, f"{locale_name}.bin")
        encrypt_file(input_json, output_bin)

if __name__ == "__main__":
    build_i18n()