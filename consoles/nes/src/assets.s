.segment "CHARS"
.incbin "build/retro-assets/nes/tiles.chr"

.segment "DMC"
.export _dmc_sample
_dmc_sample:
.incbin "build/retro-assets/nes/music.dmc"
