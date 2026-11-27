#include <psxgpu.h>
#include <psxapi.h>

int main(void) {
    DISPENV disp;
    DRAWENV draw;
    ResetGraph(0);
    SetDefDispEnv(&disp, 0, 0, 320, 240);
    SetDefDrawEnv(&draw, 0, 0, 320, 240);
    setRGB0(&draw, 0, 0, 0);
    draw.isbg = 1;
    PutDispEnv(&disp);
    PutDrawEnv(&draw);
    FntLoad(960, 0);
    FntOpen(24, 32, 272, 176, 0, 512);
    SetDispMask(1);
    for (;;) {
        FntPrint("BITTERGIGGLE FOR PLAYSTATION 1\n\n");
        FntPrint("HOME BREW BOOT TEST\n");
        FntPrint("Native artwork/audio port: next stage\n");
        FntFlush(-1);
        VSync(0);
    }
    return 0;
}
