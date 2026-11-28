# Bittergiggle for the Android

Repositório do **Bittergiggle** com o projeto Android e os cinco pacotes originais fornecidos pelo usuário.

- Package: `com.bittergiggle.android`
- Última versão Android comprovadamente publicada: **1.4.4**
- Código de desenvolvimento: **1.4.6** (controles quadrados com emojis e menu próprio de velocidade; aguardando compilação e validação)
- Certificado de atualização APK: `bbce40fd0aa0ca559a1dc5c59d7ba61c5fb933179d156c95ea00ba0aae050bcc`

## Arquivos originais e segurança

Os cinco pacotes originais e as duas chaves de assinatura permanecem exclusivamente no repositório privado [768ull/Bittergiggle](https://github.com/768ull/Bittergiggle). O workflow público baixa os arquivos temporariamente para compilar e validar o APK/AAB; não os copia para este repositório público nem inclui keystores ou senhas nos artifacts.

## Autorizar a compilação com as chaves privadas

O último log confirmou que o runner público iniciou corretamente, mas o segredo `BITTERGIGGLE_PRIVATE_REPO_TOKEN` ainda está vazio. Configure-o uma única vez:

1. Crie um [Fine-grained personal access token](https://github.com/settings/personal-access-tokens/new), com **Resource owner: 768ull**.
2. Em **Repository access**, escolha **Only select repositories** e selecione somente **Bittergiggle**.
3. Em **Repository permissions**, defina **Contents: Read-only**. Gere o token.
4. Abra [Bittergiggle2 → Settings → Secrets and variables → Actions → New repository secret](https://github.com/768ull/Bittergiggle2/settings/secrets/actions/new).
5. Em **Name**, escreva exatamente `BITTERGIGGLE_PRIVATE_REPO_TOKEN`; em **Secret**, cole o token e salve.

Não envie o token por mensagem, não o coloque no código e não o adicione a arquivos do projeto. Ele será usado somente pelo workflow para ler o repositório privado e baixar temporariamente as chaves de assinatura.

## Android

A release `v1.4.4` é a última versão publicada comprovadamente funcional. A versão `1.4.6` mantém o controle de velocidade de áudio, exibe os botões ❌ e ⏩ em quadrados de mesmo tamanho e usa um painel de velocidade próprio do aplicativo. Ela ainda precisa passar pela compilação e validação no GitHub Actions.

[Build Android APK 1.4.6](https://github.com/768ull/Bittergiggle2/actions/workflows/build-android.yml)

A compilação roda neste repositório público com runner padrão do GitHub, sem consumir a cota de runner privado. O segredo dá acesso somente de leitura ao repositório privado; os arquivos `.p12` e as senhas são baixados para uma pasta temporária no runner e nunca são commitados nem anexados ao artifact. Para produzir a Release `v1.4.6`, marque `publish_release` ao executar o workflow.

Para compilar no Codespaces:

```bash
bash scripts/build_android_codespaces.sh
```
