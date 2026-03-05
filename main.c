#include "common.h"
#include "blink.h"
#include "com.h"
#include "usb_task.h"
#include "io.h"
#include "timer.h"

/** 
    @brief Main entry
*/
int main(void)
{
    Initialize_Bsp();

    SERCOM0_Init();
    Nop_Delay(24000); /* Allow power up to complete */
    GPIO_Init();
    Timer1_Init(); /* 1ms timer preventing USB from enumerating */
    
    usb_task_init();

    blink_init();

#ifdef DEBUG
    // com_init();
#endif /* DEBUG */

    vTaskStartScheduler();
    
    while(1)
    {
        /* Should never reach here */
    }
    return 0;
}