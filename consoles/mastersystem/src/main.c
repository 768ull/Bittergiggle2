#include <SMSlib.h>
#include "sms_assets.h"

__sfr __at (0x7F) PSG_PORT;

static void configure_pcm_carrier(void) {
    /*
     * The Master System PSG has no PCM channel. We modulate channel 0's
     * volume with each 4-bit sample while keeping its tone carrier
     * around 7 kHz: PSG clock / (32 * period), with period 16.
     */
    const unsigned int tone_period = 16;
    PSG_PORT = (unsigned char)(0x80 | (tone_period & 0x0F));
    PSG_PORT = (unsigned char)((tone_period >> 4) & 0x3F);
}

static void play_short_theme(void) {
    unsigned int i;
    unsigned char sample;
    volatile unsigned int delay;

    for (;;) {
        for (i = 0; i < SMS_MUSIC_SIZE; ++i) {
            sample = sms_music[i];

            /* One 4-bit volume update per converted audio sample. */
            PSG_PORT = (unsigned char)(0x90 | ((sample >> 4) & 0x0F));
            for (delay = 0; delay < 74; ++delay) { }

            PSG_PORT = (unsigned char)(0x90 | (sample & 0x0F));
            for (delay = 0; delay < 74; ++delay) { }
        }
    }
}

void main(void) {
    SMS_init();
    SMS_displayOff();
    SMS_loadTiles(sms_tiles, 0, SMS_TILES_SIZE);
    SMS_loadBGPalette(sms_palette);
    SMS_loadTileMap(0, 0, sms_tilemap, SMS_TILEMAP_SIZE);
    SMS_setBackdropColor(0);

    configure_pcm_carrier();
    SMS_displayOn();

    play_short_theme();
}
