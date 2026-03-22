#include "led_task.h"
#include "common.h"
#include "FreeRTOS.h"
#include "FreeRTOS/portable/portmacrocommon.h"
#include "portmacro.h"
#include "led.h"

TaskHandle_t xled_task = NULL;

static void led_task(void *pvParameters)
{
    // /* Initialize the LEDs to a certain color */
    LED_SetColor(LED_0, OFF, 5);
    LED_SetColor(LED_1, OFF, 5);
    LED_SetColor(LED_2, OFF, 5);
    LED_SetColor(LED_3, OFF, 5);
    WS2812_Transmit();
    while(1)
    {
        // /* Breathe the LED's */
        // for(int8_t brightness = 0; brightness < 25; brightness++)
        // {
        //     LED_SetColor(LED_0, GREEN, brightness);
        //     LED_SetColor(LED_1, PURPLE, brightness);
        //     LED_SetColor(LED_2, RED, brightness);
        //     LED_SetColor(LED_3, GREEN, brightness);
        //     WS2812_Transmit();
        //     vTaskDelay(75 / portTICK_PERIOD_MS);
        // }
        // for(int8_t brightness = 25; brightness >= 0; brightness--)
        // {
        //     LED_SetColor(LED_0, GREEN, brightness);
        //     LED_SetColor(LED_1, PURPLE, brightness);
        //     LED_SetColor(LED_2, RED, brightness);
        //     LED_SetColor(LED_3, GREEN, brightness);
        //     WS2812_Transmit();
        //     vTaskDelay(75 / portTICK_PERIOD_MS);
        // }
        taskYIELD();
    }
}

void led_task_Init(void)
{
    xTaskCreate(led_task, "led_task", 128, NULL, 1u, &xled_task);   
}