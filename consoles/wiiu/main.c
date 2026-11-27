#include <whb/proc.h>
#include <whb/gfx.h>

int main(void) {
    WHBProcInit();
    WHBGfxInit();
    while (WHBProcIsRunning()) {
        WHBGfxBeginRender();
        WHBGfxFinishRender();
    }
    WHBGfxShutdown();
    WHBProcShutdown();
    return 0;
}
