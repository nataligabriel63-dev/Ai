# Pasta APK — CineForge Studio (Android)

Esta pasta e o workflow em `.github/workflows/build-apk.yml` já estão prontos para compilar o **CineForge Studio** como arquivo `.apk` Android automaticamente assim que você enviar este repositório para o GitHub.

## Opção 1: Gerar e Baixar o `.apk` Automaticamente pelo GitHub (Recomendado)
1. Envie o projeto para o seu repositório no **GitHub** (branches `main` ou `master`).
2. O GitHub Actions executará automaticamente o workflow **Build CineForge Android APK** (`.github/workflows/build-apk.yml`).
3. Abra a aba **Actions** no seu repositório, clique na execução concluída e baixe o arquivo **`CineForge-Studio-APK`** (`CineForge-Studio.apk`).
4. Transfira o `.apk` para o celular Android e instale diretamente.

## Opção 2: Instalação Direta no Celular via Navegador (Sem Play Store)
1. Abra o link do aplicativo no **Google Chrome** do Android.
2. Toque em **Instalar App / Baixar App / APK** no cabeçalho superior (ou menu `⋮` → **Instalar aplicativo**).

## Opção 3: Compilar Localmente com Android SDK / JDK 17
```bash
chmod +x APK/build-apk.sh
./APK/build-apk.sh
```
O arquivo final será salvo em `APK/CineForge-Studio.apk`.
