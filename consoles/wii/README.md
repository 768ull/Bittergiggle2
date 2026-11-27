# Bittergiggle for Nintendo Wii

**Pasta dedicada:** `consoles/wii/`  
**SDK/toolchain:** devkitPro devkitPPC + libogc  
**Status:** estrutura criada; port nativo e binários ainda não concluídos.

## Formatos finais deste console

- Bittergiggle-Wii.dol (aplicativo Homebrew Channel)
- Bittergiggle-Wii.elf (saída intermediária/de depuração)
- Bittergiggle-Wii.iso / .wbfs (imagem de disco opcional)
- WAD (somente canal homebrew legalmente montado e validado)

## Comportamento pretendido

- Arte em tela cheia, com proporção preservada e sem cortar o personagem.
- Trilha original em loop, convertida para codec/sample rate suportados pelo console.
- Encerramento pelos controles nativos da plataforma, sem botão X virtual.
- Arte e trilha originais permanecem imutáveis; conversões ficam em diretórios de build.

## SDK

https://github.com/devkitPro/libogc

Assets comuns, depois de extraídos:
- `../shared/assets/Bittergiggle.png`
- `../shared/assets/Bittergiggle.ogg`

Prepare-os na raiz do repositório com `python3 scripts/prepare_console_assets.py`.

## Particularidades

- DOL é o alvo usual para homebrew iniciado pelo Homebrew Channel.
- ISO/WBFS exige estrutura de disco Wii válida; WAD é pacote de título/canal, não formato genérico de aplicativo.
- O arquivo Bittergiggle - BITG.wad existente na raiz será preservado e analisado separadamente.

## Próxima etapa

Esta pasta ainda não contém um build de produção. Falta implementar renderer e áudio nativos, adicionar o projeto/Makefile do SDK e validar o arquivo final em emulador e hardware. Não renomeie executáveis de outra plataforma nem publique imagens de disco vazias.

Não inclua firmware, BIOS, chaves privadas ou jogos comerciais.


## Build e pacote automático

A compilação cria `.DOL` para Homebrew Channel. O workflow paralelo cria um ZIP de instalação/distribuição com o executável, assets originais e instruções. Estes primeiros builds são smoke-test/boot previews; o renderizador final e o áudio ainda serão portados.
