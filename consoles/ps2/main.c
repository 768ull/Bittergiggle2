#include <sifrpc.h>
#include <debug.h>
#include <unistd.h>

int main(int argc, char **argv) {
    (void)argc; (void)argv;
    sceSifInitRpc(0);
    init_scr();
    scr_clear();
    scr_printf("BITTERGIGGLE FOR PLAYSTATION 2\n");
    scr_printf("\nHOME BREW BOOT TEST\n");
    scr_printf("Native artwork/audio port: next stage\n");
    for (;;) sleep(1);
    return 0;
}
