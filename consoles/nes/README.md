# Bittergiggle for Nintendo Entertainment System (NES / Nintendinho)

**Arquivo individual planejado:** `Bittergiggle-NES.nes`  
**Gráficos preparados:** 256×240, 4 cores, tiles 2bpp.  
**Áudio preparado:** DPCM de 1 bit para o canal DMC, trecho curto limitado pelo hardware.

O NES não possui um player PCM geral. O DMC usa delta modulation de 1 bit e limita uma amostra a 4.081 bytes. O pacote de mídia anterior continha um trecho de aproximadamente 7,6 segundos, não a trilha inteira.

## Estado

Extração e conversão de recursos estão implementadas. **A ROM `.nes` inicializável ainda não foi implementada**: falta código 6502, inicialização/renderização PPU, leitura do controle e inicialização/loop DMC. Não renomeie arquivos de mídia para `.nes`.

Os dados podem ser regenerados a partir da raiz do repositório:

```sh
python3 scripts/prepare_console_assets.py
python3 -m pip install Pillow
python3 scripts/prepare_retro_console_assets.py
```

A arte e a trilha originais permanecem intactas.
