ifeq ($(strip $(PVSNESLIB_HOME)),)
$(error PVSNESLIB_HOME must point to the PVSnesLib root directory)
endif

export ROMNAME := Bittergiggle-SNES
include ${PVSNESLIB_HOME}/devkitsnes/snes_rules

.PHONY: all bitmaps brrsound
all: bitmaps brrsound $(ROMNAME).sfc

pvsneslib.pic: pvsneslib.png
	$(GFXCONV) -s 8 -o 16 -u 16 -e 0 -p -m -i $<

bitmaps: pvsneslib.pic

Bittergiggle.brr: music.wav
	$(BRCONV) -e $< $@

brrsound: Bittergiggle.brr

clean: cleanBuildRes cleanRom cleanGfx cleanAudio
