#include "com.h"
#include "bsp.h"
#include "uart.h"

TaskHandle_t xmsg_task = NULL;

static void msg_task(void *pvParameters)
{
    while(1)
    {
        uint8_t msg[4] = {0xDE, 0xAD, 0xBE, 0xEF};
        Uart_Write(msg, 4);
        vTaskDelay(1000 / portTICK_PERIOD_MS);
    }
}

void msg_init(void)
{
    xTaskCreate(msg_task, "msg_task", 128, NULL, 2u, &xmsg_task);   
}