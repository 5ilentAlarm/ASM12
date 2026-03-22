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
#include "i2c.h"
#include "oled.h"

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
    I2C_Init();
    
    led_task_Init();
    
    usb_task_init();

    blink_init();

    oled_task_init();

#ifdef DEBUG
    com_init();
#endif /* DEBUG */

    vTaskStartScheduler();
    
    while(1)
    {
    }
    return 0;
}