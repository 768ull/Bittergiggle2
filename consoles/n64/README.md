# Bittergiggle for Nintendo 64

**Pasta dedicada:** `consoles/n64/`  
**SDK/toolchain:** libdragon  
**Status:** estrutura criada; port nativo e binários ainda não concluídos.

## Formatos finais deste console

- Bittergiggle-N64.z64 (ROM homebrew, ordem de bytes nativa)

## Comportamento pretendido

- Arte em tela cheia, com proporção preservada e sem cortar o personagem.
- Trilha original em loop, convertida para codec/sample rate suportados pelo console.
- Encerramento pelos controles nativos da plataforma, sem botão X virtual.
- Arte e trilha originais permanecem imutáveis; conversões ficam em diretórios de build.

## SDK

https://libdragon.dev/

Assets comuns, depois de extraídos:
- `../shared/assets/Bittergiggle.png`
- `../shared/assets/Bittergiggle.ogg`

Prepare-os na raiz do repositório com `python3 scripts/prepare_console_assets.py`.

## Particularidades

- Z64 é a ROM N64 na ordem de bytes big-endian habitual; V64/N64 são variantes de byte order usadas por alguns flashcarts/emuladores.
- A arte precisa ser reduzida e otimizada para a memória e o formato de textura do N64.
- OGG continuará como fonte; o áudio terá de ser convertido para PCM/streaming compatível.

## Próxima etapa

Esta pasta ainda não contém um build de produção. Falta implementar renderer e áudio nativos, adicionar o projeto/Makefile do SDK e validar o arquivo final em emulador e hardware. Não renomeie executáveis de outra plataforma nem publique imagens de disco vazias.

Não inclua firmware, BIOS, chaves privadas ou jogos comerciais.


## Build e pacote automático

A compilação cria ROM `.Z64` usando libdragon. O workflow paralelo cria um ZIP de instalação/distribuição com o executável, assets originais e instruções. Estes primeiros builds são smoke-test/boot previews; o renderizador final e o áudio ainda serão portados.
