#include "common.h"
#include "blink.h"
#include "com.h"

/** 
    @brief Main entry
*/

int main(void)
{
    Initialize_Bsp();

    SERCOM0_Init();

    blink_init();

    com_init();

    vTaskStartScheduler();
    
    while(1)
    {
        /* Should never reach here */
    }
    return 0;
}