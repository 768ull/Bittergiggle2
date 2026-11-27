# Bittergiggle for Sega Dreamcast

**Pasta dedicada:** `consoles/dreamcast/`  
**SDK/toolchain:** KallistiOS  
**Status:** estrutura criada; port nativo e binários ainda não concluídos.

## Formatos finais deste console

- Bittergiggle-Dreamcast.cdi (imagem self-boot)
- Bittergiggle-Dreamcast.gdi (imagem para GDEMU/emuladores, se gerada)
- 1ST_READ.BIN (executável dentro da imagem)

## Comportamento pretendido

- Arte em tela cheia, com proporção preservada e sem cortar o personagem.
- Trilha original em loop, convertida para codec/sample rate suportados pelo console.
- Encerramento pelos controles nativos da plataforma, sem botão X virtual.
- Arte e trilha originais permanecem imutáveis; conversões ficam em diretórios de build.

## SDK

https://github.com/KallistiOS/KallistiOS

Assets comuns, depois de extraídos:
- `../shared/assets/Bittergiggle.png`
- `../shared/assets/Bittergiggle.ogg`

Prepare-os na raiz do repositório com `python3 scripts/prepare_console_assets.py`.

## Particularidades

- O fluxo self-boot converte o ELF em binário de boot, cria a sessão de dados e empacota CDI/GDI.
- CDI e GDI não são intercambiáveis em todos os gravadores, emuladores e ODEs.
- O suporte de áudio será validado com os componentes KOS escolhidos.

## Próxima etapa

Esta pasta ainda não contém um build de produção. Falta implementar renderer e áudio nativos, adicionar o projeto/Makefile do SDK e validar o arquivo final em emulador e hardware. Não renomeie executáveis de outra plataforma nem publique imagens de disco vazias.

Não inclua firmware, BIOS, chaves privadas ou jogos comerciais.


## Build e pacote automático

A compilação cria `.ELF` com KallistiOS; CDI/GDI self-boot ainda não foi gerado. O workflow paralelo cria um ZIP de instalação/distribuição com o executável, assets originais e instruções. Estes primeiros builds são smoke-test/boot previews; o renderizador final e o áudio ainda serão portados.
