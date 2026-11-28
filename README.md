# Bittergiggle for the Android

Repositório do **Bittergiggle** com o projeto Android e os cinco pacotes originais fornecidos pelo usuário.

- Package: `com.bittergiggle.android`
- Última versão Android comprovadamente publicada: **1.4.4**
- Código de desenvolvimento: **1.4.6** (controles quadrados com emojis e menu próprio de velocidade; aguardando compilação e validação)
- Certificado de atualização APK: `bbce40fd0aa0ca559a1dc5c59d7ba61c5fb933179d156c95ea00ba0aae050bcc`

## Arquivos originais

A pasta `original-console-sources/` receberá, sem conversão, os cinco arquivos originais que você enviou ao repositório privado:

- `BITTERGIGGLE.zip`
- `Bittergiggle - BITG.wad`
- `BittergigglePSP.zip (1)`
- `bittergiggle (1).vpk`
- `bittergigglePS3 (1).pkg`

A extensão identifica os formatos originais WAD, ZIP, VPK e PKG. Não substituí esses arquivos por projetos de outras plataformas nem por pacotes recriados.

**O acesso ao repositório privado ainda precisa ser autorizado.** O log do GitHub Actions confirmou que `BITTERGIGGLE_PRIVATE_REPO_TOKEN` está vazio. Crie um token Fine-grained com acesso somente ao repositório `768ull/Bittergiggle` e permissão `Contents: Read-only`; depois salve-o neste repositório em **Settings → Secrets and variables → Actions → New repository secret**, com o nome `BITTERGIGGLE_PRIVATE_REPO_TOKEN`. Não publique nem envie o token no chat. Esse segredo permite ao runner público ler os cinco pacotes e baixar temporariamente as chaves de assinatura privadas.

Os projetos experimentais de PS1, PS2, Dreamcast, GameCube, Wii, Wii U, NES, SNES, Mega Drive, Master System e N64 foram removidos. Não foi encontrado um arquivo original PS4 identificável no inventário antigo.

## Android

A release `v1.4.4` é a última versão publicada comprovadamente funcional. A versão `1.4.6` mantém o controle de velocidade de áudio, exibe os botões ❌ e ⏩ em quadrados de mesmo tamanho e usa um painel de velocidade próprio do aplicativo. Ela ainda precisa passar pela compilação e validação no GitHub Actions.

[Build Android APK 1.4.6](https://github.com/768ull/Bittergiggle2/actions/workflows/build-android.yml)

A compilação roda neste repositório público com runner padrão do GitHub, sem consumir a cota de runner privado. O segredo dá acesso somente de leitura ao repositório privado; os arquivos `.p12` e as senhas são baixados para uma pasta temporária no runner e nunca são commitados nem anexados ao artifact. Para produzir a Release `v1.4.6`, marque `publish_release` ao executar o workflow.

Para compilar no Codespaces:

```bash
bash scripts/build_android_codespaces.sh
```
