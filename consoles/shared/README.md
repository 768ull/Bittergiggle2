# Assets compartilhados

Os projetos recebem os arquivos originais extraídos do VPK, após verificação de SHA-256.

Na raiz do repositório:

```sh
python3 scripts/prepare_console_assets.py
```

O script gera `Bittergiggle.png` (960×544), `Bittergiggle.ogg`, `Bittergiggle-icon.png` e `asset-manifest.json` com origem, tamanho e SHA-256.

Para preparar cópias específicas dos quatro consoles retrô:

```sh
python3 -m pip install Pillow
python3 scripts/prepare_retro_console_assets.py
```

As cópias convertidas ficam em `build/retro-assets/<console>/`; os arquivos originais nunca são sobrescritos. O manifesto registra hashes, resolução, profundidade de cor, taxa de amostragem e limitações de áudio.
