#include <stdio.h>
#include <libdragon.h>

int main(void) {
    init_interrupts();
    display_init(RESOLUTION_320x240, DEPTH_16_BPP, 2, GAMMA_NONE, ANTIALIAS_RESAMPLE);
    console_init();
    controller_init();
    printf("BITTERGIGGLE FOR NINTENDO 64\n");
    printf("\nHOME BREW BOOT TEST\n");
    printf("Press START to return to the loader.\n");
    printf("Native artwork/audio port: next stage\n");
    for (;;) {
        controller_scan();
        struct controller_data keys = get_keys_down();
        if (keys.c[0].start) break;
    }
    return 0;
}
