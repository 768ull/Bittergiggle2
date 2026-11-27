#include <gccore.h>
#include <ogcsys.h>
#include <stdio.h>

int main(void) {
    VIDEO_Init();
    PAD_Init();
    GXRModeObj *mode = VIDEO_GetPreferredMode(NULL);
    void *xfb = MEM_K0_TO_K1(SYS_AllocateFramebuffer(mode));
    console_init(xfb, 20, 20, mode->fbWidth, mode->xfbHeight,
                 mode->fbWidth * VI_DISPLAY_PIX_SZ);
    VIDEO_Configure(mode);
    VIDEO_SetNextFramebuffer(xfb);
    VIDEO_SetBlack(FALSE);
    VIDEO_Flush();
    VIDEO_WaitVSync();
    if (mode->viTVMode & VI_NON_INTERLACE) VIDEO_WaitVSync();
    printf("\x1b[2;0H");
    printf("BITTERGIGGLE FOR NINTENDO GAMECUBE\n");
    printf("\nHOME BREW BOOT TEST\n");
    printf("Press START to return to the loader.\n");
    printf("Native artwork/audio port: next stage\n");
    for (;;) {
        PAD_ScanPads();
        if (PAD_ButtonsDown(0) & PAD_BUTTON_START) break;
        VIDEO_WaitVSync();
    }
    return 0;
}
