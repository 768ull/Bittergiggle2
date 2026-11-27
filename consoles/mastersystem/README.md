# Bittergiggle for Sega Master System

**Arquivo individual planejado:** `Bittergiggle-Master-System.sms`  
**Gráficos preparados:** 256×192, 16 cores, tiles planares 4bpp.  
**Áudio preparado:** stream mono de volume de 4 bits a 8 kHz para reprodução por software no PSG.

O PSG padrão do Master System não possui canal PCM dedicado. O stream exige escritas temporizadas no registrador de volume e ocupa um canal de tom.

## Estado

Extração e conversão de recursos estão implementadas. **A ROM `.sms` inicializável ainda não foi implementada**: falta código Z80, inicialização/renderização VDP, leitura do controle e player PSG temporizado. Não renomeie arquivos de mídia para `.sms`.

Os dados podem ser regenerados a partir da raiz do repositório:

```sh
python3 scripts/prepare_console_assets.py
python3 -m pip install Pillow
python3 scripts/prepare_retro_console_assets.py
```

A arte e a trilha originais permanecem intactas.
