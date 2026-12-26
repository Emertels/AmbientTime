import os
import subprocess
import shutil
import sys

sys.stdout.reconfigure(encoding="utf-8")

PROJECT_DIR = r"C:\Projetos\Projetos APKS\AmbientTime"
TV_DIR = os.path.join(PROJECT_DIR, "AmbientTime_tv_unpacked")
TOOLS_DIR = r"C:\Projetos\Projetos APKS\Prime TV\tools"
APKTOOL = os.path.join(TOOLS_DIR, "apktool.jar")
SIGNER = os.path.join(TOOLS_DIR, "uber-apk-signer.jar")

VERSIONS_DIR = os.path.join(PROJECT_DIR, "_Versões")
TEMP_APK = os.path.join(PROJECT_DIR, "AmbientTime_tv_temp.apk")
FINAL_TV_APK = os.path.join(VERSIONS_DIR, "AmbientTime v1.2.12 - Modificação Relógio Android TV (03-09-2026_18h30).apk")

# Clean build directory if exists
build_dir = os.path.join(TV_DIR, "build")
if os.path.exists(build_dir):
    shutil.rmtree(build_dir, ignore_errors=True)
if os.path.exists(TEMP_APK):
    os.remove(TEMP_APK)
if not os.path.exists(VERSIONS_DIR):
    os.makedirs(VERSIONS_DIR, exist_ok=True)

print("1. Compiling AmbientTime Android TV APK with Apktool...")
cmd_build = f'java -jar "{APKTOOL}" b "{TV_DIR}" -o "{TEMP_APK}" -f'
res = subprocess.run(["powershell", "-Command", cmd_build], capture_output=True, text=True)
if res.returncode != 0:
    print("Build error:\n", res.stderr)
    print("Build stdout:\n", res.stdout)
    sys.exit(1)
print("Compilation successful!")

shutil.copyfile(TEMP_APK, FINAL_TV_APK)
if os.path.exists(TEMP_APK):
    os.remove(TEMP_APK)

print(f"2. Signing {FINAL_TV_APK} with uber-apk-signer...")
cmd_sign = f'java -jar "{SIGNER}" -a "{FINAL_TV_APK}" --overwrite'
res_sign = subprocess.run(["powershell", "-Command", cmd_sign], capture_output=True, text=True)
print(res_sign.stdout)
if res_sign.returncode != 0:
    print("Sign error:\n", res_sign.stderr)
    sys.exit(1)

size_kb = os.path.getsize(FINAL_TV_APK) / 1024
print("\n" + "="*60)
print(f">>> AMBIENTTIME ANDROID TV COMPILADO COM SUCESSO!")
print(f"Arquivo final: {FINAL_TV_APK}")
print(f"Tamanho: {size_kb:.2f} KB")
print("="*60)
