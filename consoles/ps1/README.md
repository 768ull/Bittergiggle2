# Bittergiggle for PlayStation 1

**Pasta dedicada:** `consoles/ps1/`  
**SDK/toolchain:** PSn00bSDK  
**Status:** estrutura criada; port nativo e binários ainda não concluídos.

## Formatos finais deste console

- Bittergiggle-PS1.cue + Bittergiggle-PS1.bin (imagem de CD homebrew)
- MAIN.EXE / PS-X EXE (executável interno do disco)

## Comportamento pretendido

- Arte em tela cheia, com proporção preservada e sem cortar o personagem.
- Trilha original em loop, convertida para codec/sample rate suportados pelo console.
- Encerramento pelos controles nativos da plataforma, sem botão X virtual.
- Arte e trilha originais permanecem imutáveis; conversões ficam em diretórios de build.

## SDK

https://github.com/Lameguy64/PSn00bSDK

Assets comuns, depois de extraídos:
- `../shared/assets/Bittergiggle.png`
- `../shared/assets/Bittergiggle.ogg`

Prepare-os na raiz do repositório com `python3 scripts/prepare_console_assets.py`.

## Particularidades

- O disco precisa de estrutura de CD e SYSTEM.CNF apontando para MAIN.EXE.
- A arte 960×544 terá de ser reduzida para os modos gráficos do PS1; OGG terá de ser convertido para áudio compatível com o SPU.
- O .BIN acompanhado de .CUE é imagem de CD, enquanto MAIN.EXE é o executável PS-X.

## Próxima etapa

Esta pasta ainda não contém um build de produção. Falta implementar renderer e áudio nativos, adicionar o projeto/Makefile do SDK e validar o arquivo final em emulador e hardware. Não renomeie executáveis de outra plataforma nem publique imagens de disco vazias.

Não inclua firmware, BIOS, chaves privadas ou jogos comerciais.


## Build e pacote automático

A compilação cria imagem de CD `.BIN/.CUE` usando PSn00bSDK e mkpsxiso. O workflow paralelo cria um ZIP de instalação/distribuição com o executável, assets originais e instruções. Estes primeiros builds são smoke-test/boot previews; o renderizador final e o áudio ainda serão portados.
