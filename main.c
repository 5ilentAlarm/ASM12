#include "common.h"
#include "bsp.h"
#include "plib_pm.h"
#include "blink.h"
#include "uart.h"

/** 
    @brief Main entry
*/

int main(void)
{
    Initialize_Bsp();

    SERCOM0_Init();

    blink_init();

    vTaskStartScheduler();
    
    while(1)
    {
        /* Should never reach here */
    }
    return 0;
}