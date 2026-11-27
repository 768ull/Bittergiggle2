# Bittergiggle for the Android

- Nome: `Bittergiggle for the Android`
- Package / applicationId: `com.bittergiggle.android`
- Última versão funcional: **1.4.4** (`versionCode 10`)
- Código atual em desenvolvimento: **1.4.5** (`versionCode 11`)
- Certificado APK SHA-256: `bbce40fd0aa0ca559a1dc5c59d7ba61c5fb933179d156c95ea00ba0aae050bcc`

## Arquivos 1.4.4

A migração copia, sem recompilar nem alterar os bytes:

- `downloads/Bittergiggle-Android.apk`
- `downloads/Bittergiggle-Android.apk.idsig` — V4 sidecar correspondente exatamente ao APK
- `downloads/Bittergiggle-Android.aab` — bundle assinado com a chave separada de upload Google Play
- `downloads/SHA256SUMS.txt`

## Código atual

O código 1.4.5 inclui o controle de velocidade de áudio (0,5×, 0,75×, 1×, 1,25×, 1,5×, 1,75× e 2×), com preferência salva. **Ele ainda não é uma versão publicada/validada até que uma compilação valide APK e AAB.**

A imagem original, a trilha sonora e os ícones são extraídos durante o build pelos scripts em `scripts/`. Antes da extração, o workflow faz checkout autenticado do repositório privado original `768ull/Bittergiggle` e copia temporariamente para o runner os cinco pacotes de mídia auditados. Eles não são commitados nem publicados no repositório Android; somente a arte, a trilha e os ícones extraídos são incorporados ao APK.

## Ambiente Android

JDK 17 · Gradle 9.8.2 · Android SDK Platform 36 · Build Tools 36.0.0 · minSdk 23 · targetSdk 36.

O projeto está configurado para JDK 17 e Android Gradle Plugin 9.5.0. Não troque para JDK 27 sem validar a compatibilidade do plugin e do build.

## Android Developer Verification

Se o Android Developer Console solicitar uma prova de propriedade da chave, copie o snippet exato fornecido pelo Console e crie o secret de Actions `ANDROID_DEV_VERIFICATION_SNIPPET`. Execute **Actions → Build Android APK** e marque `build_developer_verification_apk`. O workflow monta um APK Release temporário com `assets/adi-registration.properties`, verifica o package e o certificado e publica o artifact `Bittergiggle-Android-Developer-Verification` por 7 dias. O snippet não é commitado nem incluído no AAB ou na Release permanente.
