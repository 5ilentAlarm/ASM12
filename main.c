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

    LOG("Initializing tasks");

    blink_init();

    msg_init();

    vTaskStartScheduler();
    
    while(1)
    {
        /* Should never reach here */
    }
    return 0;
}