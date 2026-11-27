# Bittergiggle for Sega Mega Drive / Genesis

**Arquivo individual planejado:** `Bittergiggle-Mega-Drive.bin`  
**Gráficos preparados:** 320×224, 16 cores, tiles planares 4bpp.  
**Áudio preparado:** trilha completa em PCM mono unsigned de 8 bits a 11.025 Hz para o DAC do YM2612.

O PCM depende de um driver Z80/DAC e sincronização com o 68000. A amostra convertida não é, por si só, um jogo executável.

## Estado

Extração e conversão de recursos estão implementadas. **A ROM `.bin` inicializável ainda não foi implementada**: falta código 68000, inicialização/renderização VDP, leitura do controle e driver Z80/YM2612. Não renomeie arquivos de mídia para `.bin`.

Os dados podem ser regenerados a partir da raiz do repositório:

```sh
python3 scripts/prepare_console_assets.py
python3 -m pip install Pillow
python3 scripts/prepare_retro_console_assets.py
```

A arte e a trilha originais permanecem intactas.
