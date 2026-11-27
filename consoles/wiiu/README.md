# Bittergiggle for Nintendo Wii U

**Pasta dedicada:** `consoles/wiiu/`  
**SDK/toolchain:** devkitPro wiiu-dev / WUT  
**Status:** estrutura criada; port nativo e binários ainda não concluídos.

## Formatos finais deste console

- Bittergiggle-WiiU.rpx (aplicativo homebrew)
- Bittergiggle-WiiU.rpl (módulo, se separado)
- Bittergiggle-WiiU.wuhb (pacote homebrew, quando a ferramenta estiver disponível)

## Comportamento pretendido

- Arte em tela cheia, com proporção preservada e sem cortar o personagem.
- Trilha original em loop, convertida para codec/sample rate suportados pelo console.
- Encerramento pelos controles nativos da plataforma, sem botão X virtual.
- Arte e trilha originais permanecem imutáveis; conversões ficam em diretórios de build.

## SDK

https://github.com/devkitPro/wut

Assets comuns, depois de extraídos:
- `../shared/assets/Bittergiggle.png`
- `../shared/assets/Bittergiggle.ogg`

Prepare-os na raiz do repositório com `python3 scripts/prepare_console_assets.py`.

## Particularidades

- RPX é o executável nativo Wii U; RPL é um módulo carregável.
- WUHB é um contêiner homebrew para Homebrew Launcher e requer empacotador/metadados próprios.
- WUD é dump de disco Wii U, não será fabricado como formato de saída deste aplicativo.

## Próxima etapa

Esta pasta ainda não contém um build de produção. Falta implementar renderer e áudio nativos, adicionar o projeto/Makefile do SDK e validar o arquivo final em emulador e hardware. Não renomeie executáveis de outra plataforma nem publique imagens de disco vazias.

Não inclua firmware, BIOS, chaves privadas ou jogos comerciais.


## Build e pacote automático

A compilação cria `.RPX` e `.WUHB` usando WUT. O workflow paralelo cria um ZIP de instalação/distribuição com o executável, assets originais e instruções. Estes primeiros builds são smoke-test/boot previews; o renderizador final e o áudio ainda serão portados.
