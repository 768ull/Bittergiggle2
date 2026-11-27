#include <kos.h>
KOS_INIT_FLAGS(INIT_DEFAULT);

int main(int argc, char **argv) {
    (void)argc; (void)argv;
    printf("BITTERGIGGLE FOR SEGA DREAMCAST\n");
    printf("\nHOME BREW BOOT TEST\n");
    printf("Native artwork/audio port: next stage\n");
    for (;;) thd_sleep(1000);
    return 0;
}
