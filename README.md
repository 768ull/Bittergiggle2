# Bittergiggle for the Android

Repositório dedicado exclusivamente à versão Android do **Bittergiggle**.

- Package: `com.bittergiggle.android`
- Última versão comprovadamente publicada: **1.4.4**
- Código de desenvolvimento atual: **1.4.5** (inclui controle de velocidade de áudio; ainda precisa de compilação e validação)
- Certificado de atualização APK: `bbce40fd0aa0ca559a1dc5c59d7ba61c5fb933179d156c95ea00ba0aae050bcc`

## Arquivos da versão 1.4.4

Execute **Actions → Migrate Android 1.4.4** para copiar os binários originais, validar os hashes SHA-256 e criar a Release `v1.4.4` neste repositório.

## Compilação

O ambiente está em `.devcontainer/devcontainer.json`. Abra este repositório no GitHub Codespaces e execute:

```bash
bash scripts/build_android_codespaces.sh
```

Para compilar pelo GitHub Actions, configure o secret `BITTERGIGGLE_PRIVATE_REPO_TOKEN` conforme `CONFIGURAR-ASSINATURA-E-COMPILAR.md` e execute **Actions → Build Android APK**.

## Segurança

Este repositório é público. **Nunca** coloque nele arquivos `.p12`, senhas, tokens ou outras chaves privadas. As chaves originais continuam no repositório privado `768ull/Bittergiggle`; os workflows só as recuperam temporariamente com acesso de leitura. A chave APK precisa permanecer a mesma para permitir a atualização por cima da versão 1.4.4.
