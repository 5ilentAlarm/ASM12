#include "blink.h"
#include "FreeRTOS.h"
#include "FreeRTOS/portable/portmacrocommon.h"
#include "portmacro.h"
#include "plib_port.h"
#include "plib_pm.h"

TaskHandle_t xblink_task = NULL;

static void blink_task(void *pvParameters)
{

    while(1)
    {
        PORT_REGS->GROUP[0].PORT_OUT |= (1 << 1);
        vTaskDelay(1000 / portTICK_PERIOD_MS);
        PORT_REGS->GROUP[0].PORT_OUT &= ~(1 << 1);
        vTaskDelay(1000 / portTICK_PERIOD_MS);
    }
}

void blink_init(void)
{
    xTaskCreate(blink_task, "blink_task", 64, NULL, 1u, &xblink_task);   
}