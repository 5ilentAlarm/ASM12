/** 
    @author Sebastian Mesrobian
    @brief Source file to handle WS2812B control
*/
#include "led.h"
#include "common.h"
#include "dma.h"

/* LED Data Arrays */
static uint8_t Led_Data[MAX_LED][RBG_BYTES];

void WS2812_Transmit(void)
{
	uint8_t index=0;
	uint32_t color;

	for (int i= 0; i < MAX_LED; i++)
	{
        /* Fill up the the 24-bits that we went to send out through PWM */
		color = ((Led_Data[i][0]<<16) | (Led_Data[i][1]<<8) | (Led_Data[i][2]));

        /* PWM logic based on timer configuration  */
		for (int i = 23; i >= 0; i--)
		{
			if (color & (1<<i))
			{
				Pwm_Data[index] = 39;  /* 2/3 of TOP(PRE), Logic high for bit in 'color' */
			}
			else 
            {
                Pwm_Data[index] = 20;  /* 1/3 of TOP(PRE), logic low for bit in 'color' */
            }
			index++;
		}
	}

    /* Set the upper 50 half-words to 0, 50us low reset pulse as specified in the datasheet */
	for (int i = 0; i < RESET_PULSE_LENGTH; i++)
	{
		Pwm_Data[index] = 0;
		index++;
	}

    /* Begin a DMA transmission and wait for timer callback once PWM is finished */
    DMA_Start();
	while (!Data_Sent){};
	Data_Sent = 0;
}

void LED_Set_Color(uint8_t Led_Index, Led_Color_T Color)
{
    uint8_t R, G, B;
    switch(Color)
    {
        case(LED_COLOR_GREEN):
            R = 0u;
            G = 150;
            B = 0u;
            break;
        case(LED_COLOR_RED):
            R = 150;
            G = 0u;
            B = 0u;
            break;
        case(LED_COLOR_YELLOW):
            R = 150u;
            G = 150u;
            B = 0u;
            break;
        case(LED_COLOR_BLUE):
            R = 0u;
            G = 0u;
            B = 150u;
            break;
        case(LED_COLOR_OFF):
        default:
            R = 0;
            G = 0;
            B = 0;
    }
    // Led_Data[Led_Index][0] = Led_Index;
    Led_Data[Led_Index][0] = G;
	Led_Data[Led_Index][1] = R;
	Led_Data[Led_Index][2] = B;
}