#include <nes.h>
#include "nes_assets.h"

static void load_background(void) {
    unsigned int i;
    PPU.control = 0;
    PPU.mask = 0;
    PPU.vram.address = 0x3F;
    PPU.vram.address = 0x00;
    for (i = 0; i < 16; ++i) PPU.vram.data = nes_palette[i];

    PPU.vram.address = 0x20;
    PPU.vram.address = 0x00;
    for (i = 0; i < 960; ++i) PPU.vram.data = nes_nametable[i];

    PPU.vram.address = 0x23;
    PPU.vram.address = 0xC0;
    for (i = 0; i < 64; ++i) PPU.vram.data = nes_attributes[i];

    PPU.control = 0x80;
    PPU.mask = 0x08;
}

static void start_music(void) {
    /* Silence the unused pulse, triangle and noise channels. */
    APU.fcontrol = 0x00;

    /*
     * DMC rate index 0 is approximately 4.18 kHz on NTSC.
     * Bit 6 enables looping; the previous 0x4F setting selected
     * the fastest DMC rate (about 33 kHz), making the track
     * play far too quickly.
     */
    APU.delta_mod.control = 0x40;
    APU.delta_mod.output = 64;
    APU.delta_mod.address = 0x00; /* DMC segment begins at $C000. */
    APU.delta_mod.length = (NES_DMC_LENGTH - 1) / 16;

    /* Enable only the DMC playback channel. */
    APU.fcontrol = 0x10;
}

int main(void) {
    load_background();
    start_music();
    for (;;) waitvsync();
    return 0;
}
