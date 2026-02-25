#include "com.h"
#include "bsp.h"
#include "uart.h"

TaskHandle_t xmsg_task = NULL;

ComState_t state = HELP_MESSAGE;

static void Idle_State(void)
{
    if(true)
    {
        state = COM_IDLE;
    }
}

static void msg_task(void *pvParameters)
{
    while(1)
    {
        switch (state)
        {
            case HELP_MESSAGE:
                LOG("===== ASM60M Debug =====");
                state = COM_IDLE;
                break;
            case COM_IDLE:
                Idle_State();
                break;
            default:
                break;
        }
        vTaskDelay(1000 / portTICK_PERIOD_MS);
    }
}

void com_init(void)
{
    xTaskCreate(msg_task, "msg_task", 1024, NULL, 2u, &xmsg_task);   
}