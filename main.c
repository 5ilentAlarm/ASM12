#include "common.h"
#include "blink.h"
#include "com.h"
#include "usb_task.h"
#include "io.h"
#include "timer.h"
#include "dma.h"
#include "led_task.h"
#include "led.h"
#include "captouch.h"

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
    Captouch_Init();
    
//     led_task_Init();
    
//     usb_task_init();

//     blink_init();

// #ifdef DEBUG
//     com_init();
// #endif /* DEBUG */

//     vTaskStartScheduler();
    
    while(1)
    {
        uint32_t val = (PORT_REGS->GROUP[CAPTOUCH_PORT].PORT_IN);
        uint32_t eic_val = (EIC_REGS->EIC_PINSTATE);
    }
    return 0;
}