#include "common.h"
#include "blink.h"
#include "com.h"
#include "usb_task.h"

/** 
    @brief Main entry
*/

int main(void)
{
    Initialize_Bsp();

    SERCOM0_Init();

    usb_task_init();

    // blink_init();

    // com_init();

    vTaskStartScheduler();
    
    while(1)
    {
        /* Should never reach here */
    }
    return 0;
}