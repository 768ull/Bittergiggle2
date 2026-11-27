# Bittergiggle for the Android

Repositório do **Bittergiggle** com o projeto Android e os pacotes originais de console preservados.

- Package: `com.bittergiggle.android`
- Última versão comprovadamente publicada: **1.4.4**
- Código de desenvolvimento atual: **1.4.5** (inclui controle de velocidade de áudio; ainda precisa de compilação e validação)
- Certificado de atualização APK: `bbce40fd0aa0ca559a1dc5c59d7ba61c5fb933179d156c95ea00ba0aae050bcc`

## Arquivos originais de console

A migração traz somente os pacotes originais de **PS3, PSP e PS Vita** para `original-console-sources/`. O repositório antigo não contém um pacote ou projeto PS4 identificável; a pasta PS4 será apenas um marcador até o arquivo original ser localizado. Os projetos de PS1, PS2, Dreamcast, GameCube, Wii, Wii U, NES, SNES, Mega Drive, Master System e N64 criados posteriormente não fazem parte deste repositório.

## Arquivos da versão Android 1.4.4

Execute **Actions → Migrate Android 1.4.4 and original PS3 PSP PS Vita packages** para copiar os três pacotes originais, os binários Android 1.4.4 e validar os hashes SHA-256.

## Compilação

<https://github.com/768ull/Bittergiggle2/actions/workflows/build-android.yml>

**[Abrir a ação Build Android APK no GitHub Actions](https://github.com/768ull/Bittergiggle2/actions/workflows/build-android.yml)**

O workflow também é iniciado automaticamente quando o código Android, os scripts de build ou o próprio workflow são alterados na branch `main`. Para iniciar manualmente, abra o link acima e selecione **Run workflow**.

O ambiente local está em `.devcontainer/devcontainer.json`. Abra este repositório no GitHub Codespaces e execute:

```bash
bash scripts/build_android_codespaces.sh
```

Antes da compilação, configure o secret `BITTERGIGGLE_PRIVATE_REPO_TOKEN` conforme `CONFIGURAR-ASSINATURA-E-COMPILAR.md`.

## Segurança

Este repositório é público. **Nunca** coloque nele arquivos `.p12`, senhas, tokens ou outras chaves privadas. As chaves originais continuam no repositório privado `768ull/Bittergiggle`; os workflows só as recuperam temporariamente com acesso de leitura. A chave APK precisa permanecer a mesma para permitir a atualização por cima da versão 1.4.4.
