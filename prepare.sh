#!/bin/bash
set -e
echo "=== 1. Установка системных пакетов ==="
sudo apt update -qq
sudo apt install -y git zip unzip openjdk-17-jdk autoconf libtool pkg-config zlib1g-dev libffi-dev libssl-dev

echo "=== 2. Установка Rust (для cryptography) ==="
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
source "$HOME/.cargo/env"

echo "=== 3. Установка Python-пакетов ==="
pip install --upgrade pip buildozer cython pyarmor
pip install cryptography qrcode scapy mitmproxy

echo "=== 4. Проверка и инициализация Buildozer ==="
buildozer init || true

echo "=== 5. Загрузка Android SDK/NDK (если ещё нет) ==="
buildozer android update

echo "=== 6. Сборка APK ==="
buildozer android debug deploy run

echo "=== 7. Готово! APK находится в bin/fsociety-1.0.0-debug.apk ==="
