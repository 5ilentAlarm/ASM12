#include "oled.h"
#include "common.h"
#include "ssd1306.h"
#include "ssd1306_fonts.h"

TaskHandle_t xoled_task = NULL;

static void oled_task(void *pvParameters)
{
    ssd1306_Init();
    while(1)
    {
        taskYIELD();
    }
}

void oled_task_init(void)
{
    xTaskCreate(oled_task, "oled_task", 64, NULL, 1u, &xoled_task);
}