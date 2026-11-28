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

**A transferência ainda está pendente porque o secret de acesso ao repositório privado está vazio.** Configure `BITTERGIGGLE_PRIVATE_REPO_TOKEN` nas configurações de Actions deste repositório, com permissão `Contents: Read-only` no repositório `768ull/Bittergiggle`. Não envie o token no chat. Depois execute [Migrate original console source packages](https://github.com/768ull/Bittergiggle2/actions/workflows/migrate-original-console-sources.yml). A ação copiará os cinco arquivos, validará os hashes SHA-256 e iniciará explicitamente a compilação Android.

Os projetos experimentais de PS1, PS2, Dreamcast, GameCube, Wii, Wii U, NES, SNES, Mega Drive, Master System e N64 foram removidos. Não foi encontrado um arquivo original PS4 identificável no inventário antigo.

## Android

A release `v1.4.4` é a última versão publicada comprovadamente funcional. A versão `1.4.6` mantém o controle de velocidade de áudio, exibe os botões ❌ e ⏩ em quadrados de mesmo tamanho e usa um painel de velocidade próprio do aplicativo. Ela ainda precisa passar pela compilação e validação no GitHub Actions.

[Build Android APK](https://github.com/768ull/Bittergiggle/actions/workflows/build-android-from-public-main.yml)

O mesmo secret é usado para recuperar temporariamente as duas chaves originais de assinatura. Arquivos `.p12`, senhas e tokens não são armazenados neste repositório público.

Para compilar no Codespaces:

```bash
bash scripts/build_android_codespaces.sh
```
