# Configurar os segredos do GitHub Actions — Bittergiggle 1.4.6

Este repositório é público. **Nunca envie arquivos .p12, senhas ou tokens para o Git.** As chaves devem ser cadastradas somente como Actions Secrets.

Abra: **Settings → Secrets and variables → Actions → New repository secret** em 768ull/Bittergiggle2.

Cadastre estes cinco segredos:

| Nome exato | Valor |
|---|---|
| `BITTERGIGGLE_PRIVATE_REPO_TOKEN` | Token fine-grained com acesso somente ao repositório privado `768ull/Bittergiggle` e permissão **Contents: Read-only**. Metadata: Read-only é automática. |
| `BITTERGIGGLE_RELEASE_KEYSTORE_BASE64` | Conteúdo do arquivo `BITTERGIGGLE_RELEASE_KEYSTORE_BASE64.txt` gerado a partir de `bittergiggle-release.p12`. |
| `ANDROID_KEYSTORE_PASSWORD` | Texto literal `Bittergiggle` (a cópia PKCS12 foi reexportada com essa senha; o certificado original foi preservado). |
| `BITTERGIGGLE_PLAY_UPLOAD_KEYSTORE_BASE64` | Conteúdo do arquivo `BITTERGIGGLE_PLAY_UPLOAD_KEYSTORE_BASE64.txt` gerado a partir de `bittergiggle-play-upload.p12`. |
| `ANDROID_PLAY_UPLOAD_KEYSTORE_PASSWORD` | Texto literal `Bittergiggle` (a cópia PKCS12 foi reexportada com essa senha; o certificado original foi preservado). |

**Por que ainda é necessário o token privado?** O workflow copia cinco pacotes originais que continuam armazenados no repositório privado `768ull/Bittergiggle`. O token é necessário somente para ler esse repositório; as duas chaves de assinatura agora são recebidas separadamente pelos segredos acima.

O workflow valida os aliases e compara os certificados com os fingerprints esperados antes de compilar. Os dois PKCS12 foram reexportados com a senha literal `Bittergiggle`, conforme autorizado. Eu validei os dois arquivos reexportados e confirmei que os fingerprints dos certificados continuam exatamente iguais aos originais.

Depois de cadastrar os cinco segredos, abra **Actions → Build Android APK → Run workflow**. Mantenha `publish_release` ativado para publicar a versão somente depois de todas as verificações passarem.

**Importante:** os segredos não são lidos de volta pela API e não ficam visíveis na página do repositório depois de salvos. Nunca os cole em issues, commits ou mensagens públicas.
