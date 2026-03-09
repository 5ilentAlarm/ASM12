#include "usb_task.h"
#include "tusb_config.h"
#include "tusb.h"
#include "common.h"

TaskHandle_t xusb_task = NULL;

static void usb_task(void *pvParameters)
{
    tusb_init();
    while(1)
    {
        tud_task();
        taskYIELD();
    }
}

void usb_task_init(void)
{
    xTaskCreate(usb_task, "usb_task", 256, NULL, configMAX_PRIORITIES-1, &xusb_task);   
}