#!/usr/bin/env bash
set -euo pipefail

# CineForge Studio — Gerador Automático de APK (Android)
# Requer: Node.js 18+, Java JDK 17+ e Android SDK (ou Bubblewrap CLI)

APP_URL="${1:-https://ais-pre-2x5mkpy3l5bp2lgfje4odl-465092655847.us-west1.run.app}"

echo "=== CineForge Studio: Preparando compilação APK ==="
echo "URL do App: $APP_URL"

if command -v bubblewrap >/dev/null 2>&1; then
  echo "Usando Bubblewrap CLI para gerar APK TWA..."
  cd "$(dirname "$0")/android-twa"
  bubblewrap build
  echo "APK gerado em APK/android-twa/app-release-signed.apk"
  exit 0
fi

echo "Iniciando build via Capacitor Android..."
cd "$(dirname "$0")/.."
npm install
npm run build
npm install --no-save @capacitor/core @capacitor/cli @capacitor/android

node -e 'const fs=require("fs"); const cfg=JSON.parse(fs.readFileSync("APK/capacitor.config.json","utf8")); cfg.webDir="dist"; fs.writeFileSync("capacitor.config.json", JSON.stringify(cfg,null,2));'

if [ ! -d "android" ]; then
  npx cap add android
fi

npx cap sync android
cd android
./gradlew assembleDebug
cp app/build/outputs/apk/debug/app-debug.apk ../APK/CineForge-Studio.apk

echo "APK gerado com sucesso em APK/CineForge-Studio.apk"
