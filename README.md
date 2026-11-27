# Bittergiggle for the Android

Repositório do **Bittergiggle** com o projeto Android e os cinco pacotes originais fornecidos pelo usuário.

- Package: `com.bittergiggle.android`
- Última versão Android comprovadamente publicada: **1.4.4**
- Código de desenvolvimento: **1.4.5** (controle de velocidade de áudio; precisa concluir compilação e validação)
- Certificado de atualização APK: `bbce40fd0aa0ca559a1dc5c59d7ba61c5fb933179d156c95ea00ba0aae050bcc`

## Arquivos originais

A pasta `original-console-sources/` receberá, sem conversão, os cinco arquivos que você guardou no repositório privado:

- `BITTERGIGGLE.zip`
- `Bittergiggle - BITG.wad`
- `BittergigglePSP.zip (1)`
- `bittergiggle (1).vpk`
- `bittergigglePS3 (1).pkg`

**A cópia ainda não foi concluída.** Para executá-la, configure no repositório novo o secret `BITTERGIGGLE_PRIVATE_REPO_TOKEN` com permissão de leitura de Contents no repositório privado `768ull/Bittergiggle`. Não envie o token pelo chat. Depois abra [Migrate original console source packages](https://github.com/768ull/Bittergiggle2/actions/workflows/migrate-original-console-sources.yml) e selecione **Run workflow**. O workflow copia os cinco arquivos e cria `SHA256SUMS.txt` para comprovar a integridade.

Os arquivos originais incluem pacotes de Wii (WAD), PSP (ZIP/PBP), PS Vita (VPK) e PS3 (PKG), além do ZIP original adicional. Não foi encontrado um pacote PS4 identificável no inventário do repositório antigo. Os projetos experimentais de PS1, PS2, Dreamcast, GameCube, Wii, Wii U, NES, SNES, Mega Drive, Master System e N64 foram removidos deste repositório.

## Android

A release `v1.4.4` é a última versão publicada comprovadamente funcional. A versão `1.4.5` mantém o controle de velocidade de áudio e precisa passar pela compilação e validação.

[Build Android APK](https://github.com/768ull/Bittergiggle2/actions/workflows/build-android.yml)

O mesmo secret é usado para recuperar temporariamente as duas chaves originais de assinatura. Arquivos `.p12`, senhas e tokens não são armazenados neste repositório público.

Para compilar no Codespaces:

```bash
bash scripts/build_android_codespaces.sh
```
