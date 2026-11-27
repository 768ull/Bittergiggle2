# Bittergiggle — projetos homebrew por console

Os projetos clássicos continuam separados por console. Os alvos PS1, PS2, GameCube, Dreamcast, Wii, Wii U e N64 permanecem no workflow `.github/workflows/build-console-homebrew.yml`.

## Formato das versões retrô

A entrega correta para os quatro consoles desta etapa é **um arquivo ROM individual por plataforma**, carregável por emulador ou cartucho flash:

- NES / Nintendinho: `Bittergiggle-NES.nes`
- Super Nintendo: `Bittergiggle-SNES.sfc`
- Mega Drive: `Bittergiggle-Mega-Drive.bin`
- Master System: `Bittergiggle-Master-System.sms`

## Situação dos arquivos retrô

Os diretórios `nes/`, `snes/`, `megadrive/` e `mastersystem/` documentam as especificações de mídia e os formatos pretendidos. Os scripts extraem a arte/trilha originais e geram cópias gráficas e de áudio adaptadas por console.

**Importante:** a conversão de mídia, sozinha, não é um instalador nem uma ROM. Antes de publicar os quatro arquivos individuais ainda é necessário integrar código executável nativo, renderização, controles e reprodução de áudio em cada plataforma, e validar cada imagem em emulador.

Os antigos ZIPs de recursos foram retirados da pré-release porque não eram instaladores. Consulte `RETRO-CONSOLE-INSTALLERS.md` para o formato final e o estado exato.
