#include <genesis.h>
#include <snd/pcm/snd_pcm.h>
#include "resources.h"

int main(bool hardReset) {
    (void)hardReset;

    SYS_disableInts();
    VDP_setScreenWidth320();
    VDP_setPlaneSize(64, 32, TRUE);
    PAL_setPalette(PAL0, BittergiggleImage.palette->data, DMA);
    VDP_drawImageEx(BG_A, &BittergiggleImage,
                    TILE_ATTR_FULL(PAL0, FALSE, FALSE, FALSE, TILE_USER_INDEX),
                    0, 0, TRUE, DMA);
    SYS_enableInts();

    /*
     * Use SGDK's PCM-specific loader before starting the WAV resource.
     * The resource compiler exports this sample as signed 8-bit PCM,
     * 11.025 kHz, which is the format expected by Z80_DRIVER_PCM.
     */
    SND_PCM_loadDriver(TRUE);
    SND_PCM_startPlay(bittergiggleMusic, sizeof(bittergiggleMusic),
                      SOUND_PCM_RATE_11025, SOUND_PAN_CENTER, TRUE);

    while (TRUE) {
        SYS_doVBlankProcess();
    }
    return 0;
}
