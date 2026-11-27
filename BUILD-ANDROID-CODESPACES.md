# Compilar Bittergiggle Android no GitHub Codespaces

O ambiente Android dedicado está definido em `.devcontainer/devcontainer.json`.

## Ambiente

- Imagem Android SDK 36
- JDK 17
- Gradle 9.8.2
- Android SDK Platform 36 e Build Tools 36.0.0 (instalados pelo script)
- Python 3, Pillow, FFmpeg/FFprobe, 7-Zip e GitHub CLI

## Iniciar

1. Abra [Bittergiggle2](https://github.com/768ull/Bittergiggle2).
2. Selecione **Code → Codespaces → Create codespace on main**.
3. Aguarde a preparação do contêiner.
4. Execute:

```bash
bash scripts/build_android_codespaces.sh
```

O script extrai imagem, trilha sonora e ícones, recupera temporariamente as duas chaves do repositório privado original e compila APK e AAB. A conta autenticada no Codespaces precisa ter acesso de leitura a `768ull/Bittergiggle`.

Para publicar os resultados em Bittergiggle2 e criar/atualizar a Release `v1.4.5`, execute:

```bash
bash scripts/build_android_codespaces.sh --publish
```

As chaves ficam em pasta temporária e são removidas ao final.

## Validações

O script exige package `com.bittergiggle.android`, versão 1.4.5/versionCode 11, APK de pelo menos 2.000.000 bytes, mesmo certificado SHA-256 da 1.4.4, assinaturas V1/V2/V3, sidecar V4 e AAB válido assinado com a chave de upload Google Play.

Não gere uma chave nova para contornar falta de acesso ao repositório privado: isso quebra a compatibilidade de atualização.
