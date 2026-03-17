// Barebones DSi test — no nds.h needed
volatile unsigned short* videoBuffer = (volatile unsigned short*)0x06000000;

int main(void) {
    // Fill screen with blue
    for(int i = 0; i < 256*192; i++) {
        videoBuffer[i] = 0x001F; // Blue
    }

    // Infinite loop
    while(1) {}

    return 0;
}