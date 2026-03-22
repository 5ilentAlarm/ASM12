#include "common.h"
#include "blink.h"
#include "com.h"
#include "usb_task.h"
#include "io.h"
#include "timer.h"
#include "dma.h"
#include "led_task.h"
#include "led.h"
#include "ssd1306.h"
#include "i2c.h"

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
    I2C_Init();
    // I2C_ForceStop();
    I2C_Master_SendAddress(SSD1306_I2C_ADDR, I2C_READ);
    uint8_t data = I2C_Master_Read();
    // Nop_Delay(500); /* Allow power up to complete */
    // I2C_ForceStop();
    // I2C_ManualClock();
    
//     led_task_Init();
    
//     usb_task_init();

//     blink_init();

// #ifdef DEBUG
//     com_init();
// #endif /* DEBUG */

//     vTaskStartScheduler();
    
    while(1)
    {

    }
    return 0;
}