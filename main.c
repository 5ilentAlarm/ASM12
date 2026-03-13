#include "common.h"
#include "blink.h"
#include "com.h"
#include "usb_task.h"
#include "io.h"
#include "timer.h"
#include "dma.h"
#include "led.h"

/** 
    @brief Main entry
*/
int main(void)
{
    Initialize_Bsp();

    SERCOM0_Init();
    Nop_Delay(24000); /* Allow power up to complete */
    GPIO_Init();
    Timer1_Init();
    DMA_Init();
    Timer2_Init();

    LED_Set_Color(0, LED_COLOR_RED);
    WS2812_Transmit();
    LED_Set_Color(1, LED_COLOR_BLUE);
    WS2812_Transmit();
    LED_Set_Color(2, LED_COLOR_BLUE);
    WS2812_Transmit();
    LED_Set_Color(3, LED_COLOR_RED);
    WS2812_Transmit();
    // WS2812_Transmit();

    
//     usb_task_init();

//     blink_init();

// #ifdef DEBUG
//     com_init();
// #endif /* DEBUG */

//     vTaskStartScheduler();
    
    while(1)
    {
        // WS2812_Transmit();
    }
    return 0;
}