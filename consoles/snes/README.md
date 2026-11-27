# Bittergiggle for Super Nintendo Entertainment System (SNES / Super Famicom)

**Arquivo individual planejado:** `Bittergiggle-SNES.sfc`  
**Gráficos preparados:** 256×224, 16 cores, tiles planares 4bpp.  
**Áudio preparado:** BRR de 4 bits, 8 kHz, trecho candidato de 12 segundos.

O BRR é o formato de amostra do S-DSP. O arquivo de amostra, por si só, não toca: é necessário um driver SPC700, carregar dados em ARAM e programar o S-DSP.

## Estado

Extração e conversão de recursos estão implementadas. **A ROM `.sfc` inicializável ainda não foi implementada**: falta código 65C816, inicialização/renderização PPU/DMA, leitura do controle e integração do player SPC700/BRR. Não renomeie arquivos de mídia para `.sfc`.

Os dados podem ser regenerados a partir da raiz do repositório:

```sh
python3 scripts/prepare_console_assets.py
python3 -m pip install Pillow
python3 scripts/prepare_retro_console_assets.py
```

A arte e a trilha originais permanecem intactas.
