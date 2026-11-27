# Bittergiggle for PlayStation 2

**Pasta dedicada:** `consoles/ps2/`  
**SDK/toolchain:** PS2SDK / ps2dev  
**Status:** estrutura criada; port nativo e binários ainda não concluídos.

## Formatos finais deste console

- Bittergiggle-PS2.elf (aplicativo homebrew)
- Bittergiggle-PS2.iso (imagem de CD/DVD opcional)

## Comportamento pretendido

- Arte em tela cheia, com proporção preservada e sem cortar o personagem.
- Trilha original em loop, convertida para codec/sample rate suportados pelo console.
- Encerramento pelos controles nativos da plataforma, sem botão X virtual.
- Arte e trilha originais permanecem imutáveis; conversões ficam em diretórios de build.

## SDK

https://github.com/ps2dev/ps2sdk

Assets comuns, depois de extraídos:
- `../shared/assets/Bittergiggle.png`
- `../shared/assets/Bittergiggle.ogg`

Prepare-os na raiz do repositório com `python3 scripts/prepare_console_assets.py`.

## Particularidades

- ELF é o executável homebrew principal.
- ISO é uma imagem de disco opcional; o ELF também pode ser iniciado por carregadores homebrew compatíveis.
- Renderer e áudio serão implementados com bibliotecas PS2SDK.

## Próxima etapa

Esta pasta ainda não contém um build de produção. Falta implementar renderer e áudio nativos, adicionar o projeto/Makefile do SDK e validar o arquivo final em emulador e hardware. Não renomeie executáveis de outra plataforma nem publique imagens de disco vazias.

Não inclua firmware, BIOS, chaves privadas ou jogos comerciais.


## Build e pacote automático

A compilação cria `.ELF` com PS2SDK/ps2dev. O workflow paralelo cria um ZIP de instalação/distribuição com o executável, assets originais e instruções. Estes primeiros builds são smoke-test/boot previews; o renderizador final e o áudio ainda serão portados.
