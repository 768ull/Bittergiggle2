# Assinatura e compilação — Bittergiggle2

## Onde ficam as chaves

As duas chaves privadas permanecem no repositório privado original `768ull/Bittergiggle`, em pré-releases privadas:

- `bittergiggle-android-signing-key`: `bittergiggle-release.p12`, alias `bittergiggle-release`, usado para APKs instaláveis e atualizações.
- `bittergiggle-android-play-upload-key`: `bittergiggle-play-upload.p12`, alias `bittergiggle-play-upload`, usado para assinar o AAB do Google Play.

O certificado de atualização APK é SHA-256 `bbce40fd0aa0ca559a1dc5c59d7ba61c5fb933179d156c95ea00ba0aae050bcc`.

**Não copie os arquivos .p12 nem as senhas para este repositório público.** Não gere uma chave APK nova: ela não atualizaria por cima da instalação 1.4.4.

## Configurar GitHub Actions

O workflow precisa ler os backups no repositório privado original. Crie um Fine-grained personal access token com acesso somente a `768ull/Bittergiggle` e permissão **Contents: Read-only** (Metadata é padrão).

1. Crie o token em [Fine-grained personal access tokens](https://github.com/settings/personal-access-tokens/new).
2. Em **Repository access**, escolha **Only select repositories** e marque apenas `Bittergiggle`.
3. Conceda **Contents: Read-only**. Não conceda escrita.
4. Abra [Bittergiggle2 → Settings → Secrets and variables → Actions](https://github.com/768ull/Bittergiggle2/settings/secrets/actions).
5. Crie o secret `BITTERGIGGLE_PRIVATE_REPO_TOKEN` e cole o token.

Não cole o token nesta conversa nem em arquivo do repositório. O workflow só o usa para ler as pré-releases privadas. O `GITHUB_TOKEN` do repositório público é usado separadamente para publicar releases em Bittergiggle2.

Depois, execute **Actions → Migrate Android 1.4.4 and original PS3 PSP PS Vita packages** para copiar os três pacotes originais (PS3, PSP e PS Vita), além dos binários Android 1.4.4, conferir os hashes e publicar a Release `v1.4.4`. O repositório antigo não continha um pacote/projeto PS4. Em seguida, execute **Actions → Build Android APK** para compilar o código atual 1.4.5. Os outros projetos de console gerados posteriormente foram excluídos desta migração.

## O que o workflow gera

O workflow **Build Android APK** gera no mesmo build:

- `Bittergiggle-Android.apk`: APK de produção (`release`), assinado com `bittergiggle-release.p12`, a chave original de atualização. Mantém o certificado da instalação 1.4.4.
- `Bittergiggle-Android.apk.idsig`: assinatura V4 correspondente exatamente a esse APK.
- `Bittergiggle-Android.aab`: pacote Android App Bundle assinado separadamente com `bittergiggle-play-upload.p12`, a chave de upload da Play Store.
- `SHA256SUMS.txt`: hashes para conferir os três arquivos.

Antes de publicar o artefato, a automação verifica a assinatura APK V1/V2/V3 e seu certificado de atualização, verifica a assinatura do AAB contra o certificado da chave de upload Google Play e confirma que os dois certificados são distintos. As chaves e senhas são baixadas somente durante o job para uma pasta temporária do runner e não são enviadas ao repositório nem aos artefatos.

## Compilar no Codespaces

A conta autenticada no Codespaces precisa ter acesso ao repositório privado original. Execute:

```bash
bash scripts/build_android_codespaces.sh
```

## Não misture as chaves

A chave APK de atualização e a chave de upload Google Play têm finalidades diferentes. Nunca substitua a chave de atualização pela chave de upload ou por um keystore novo. O V4 `.idsig` também não é uma chave: pertence a um APK específico.
