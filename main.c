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
#include "ssd1306_fonts.h"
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
    ssd1306_Init();
    // ssd1306_Fill(Black);
    // ssd1306_UpdateScreen();
    ssd1306_WriteChar('a', Font_16x26, White);
    ssd1306_UpdateScreen();
    // Nop_Delay(24000);
    // ssd1306_SetDisplayOn(0);


    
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