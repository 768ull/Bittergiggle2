# Bittergiggle for the Android

Repositório do **Bittergiggle** com o projeto Android e os cinco pacotes originais fornecidos pelo usuário.

- Package: `com.bittergiggle.android`
- Última versão Android comprovadamente publicada: **1.4.4**
- Código de desenvolvimento: **1.4.6** (controles quadrados com emojis e menu próprio de velocidade; aguardando compilação e validação)
- Certificado de atualização APK: `bbce40fd0aa0ca559a1dc5c59d7ba61c5fb933179d156c95ea00ba0aae050bcc`

## Arquivos originais e segurança

Os cinco pacotes originais e as duas chaves de assinatura permanecem exclusivamente no repositório privado [768ull/Bittergiggle](https://github.com/768ull/Bittergiggle). O workflow público baixa os arquivos temporariamente para compilar e validar o APK/AAB; não os copia para este repositório público nem inclui keystores ou senhas nos artifacts.

## Android

A release `v1.4.4` é a última versão publicada comprovadamente funcional. A versão `1.4.6` mantém o controle de velocidade de áudio, exibe os botões ❌ e ⏩ em quadrados de mesmo tamanho e usa um painel de velocidade próprio do aplicativo. Ela ainda precisa passar pela compilação e validação no GitHub Actions.

[Build Android APK 1.4.6](https://github.com/768ull/Bittergiggle2/actions/workflows/build-android.yml)

A compilação roda neste repositório público com runner padrão do GitHub, sem consumir a cota de runner privado. O segredo dá acesso somente de leitura ao repositório privado; os arquivos `.p12` e as senhas são baixados para uma pasta temporária no runner e nunca são commitados nem anexados ao artifact. Para produzir a Release `v1.4.6`, marque `publish_release` ao executar o workflow.

Para compilar no Codespaces:

```bash
bash scripts/build_android_codespaces.sh
```
