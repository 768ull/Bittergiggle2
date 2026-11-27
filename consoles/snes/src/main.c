#include <snes.h>

extern char patterns, patterns_end;
extern char palette, palette_end;
extern char map, map_end;
extern char soundbrr, soundbrrend;

brrsamples bittergiggle_sound;

static void play_music_sample(void) {
    /* Index 0 is the most recently registered BRR sample. */
    spcPlaySound(0);
    spcFlush();
}

int main(void) {
    u16 frame = 0;

    /* Start the SPC700 driver and reserve room for the 2.5-second BRR. */
    spcBoot();
    spcAllocateSoundRegion(48);

    bgInitTileSet(0, &patterns, &palette, 0,
                  (&patterns_end - &patterns),
                  (&palette_end - &palette), BG_16COLORS, 0x4000);
    bgInitMapSet(0, &map, (&map_end - &map), SC_32x32, 0x0000);

    setMode(BG_MODE1, 0);
    bgSetDisable(1);
    bgSetDisable(2);
    setScreenOn();

    spcSetSoundEntry(15, 8, 4,
                     &soundbrrend - &soundbrr,
                     &soundbrr, &bittergiggle_sound);

    play_music_sample();

    while (1) {
        spcProcess();
        WaitForVBlank();

        /*
         * The BRR resource is a short preview excerpt. Restart it
         * automatically so the console does not fall silent after
         * the first sample has ended.
         */
        if (++frame >= 150) {
            frame = 0;
            play_music_sample();
        }
    }
    return 0;
}
