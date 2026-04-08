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
		for (int j = 23; j >= 0; j--)
		{
			if (color & (1<<j))
			{
				Pwm_Data[index] = 40;  /* 2/3 of TOP(PRE), Logic high for bit in 'color' */
			}
			else 
            {
                Pwm_Data[index] = 20;  /* 1/3 of TOP(PRE), logic low for bit in 'color' */
            }
			index++;
		}
	}

    /* Fix an issue where the reset pulse affect the last byte */
    for (int i = 0; i < RESET_PULSE_WORKAROUND_LENGTH; i++)
    {
        Pwm_Data[index] = 20;
        index++;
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

void LED_SetRGB(uint8_t index, uint8_t red, uint8_t blue, uint8_t green)
{
    Led_Data[index][0] = green;
    Led_Data[index][1] = red;
    Led_Data[index][2] = blue;
}

void LED_SetColor(uint8_t Led_Index, Led_Color_T Color, uint8_t brightness)
{
    uint8_t R, G, B;
    switch(Color)
    {
        case(GREEN):
            R = 0u;
            G = (uint8_t)(((uint32_t)MAX_INTENSITY * (uint32_t)brightness) / (uint32_t)100u);
            B = 0u;
            break;
        case(RED):
            R = (uint8_t)(((uint32_t)MAX_INTENSITY * (uint32_t)brightness) / (uint32_t)100u);
            G = 0u;
            B = 0u;
            break;
        case(YELLOW):
            R = (uint8_t)(((uint32_t)MAX_INTENSITY * (uint32_t)brightness) / (uint32_t)100u);
            G = (uint8_t)(((uint32_t)MAX_INTENSITY * (uint32_t)brightness) / (uint32_t)100u);
            B = 0u;
            break;
        case(BLUE):
            R = 0u;
            G = 0u;
            B = (uint8_t)(((uint32_t)MAX_INTENSITY * (uint32_t)brightness) / (uint32_t)100u);
            break;
        case(PURPLE):
            R = (uint8_t)(((uint32_t)MAX_INTENSITY * (uint32_t)brightness) / (uint32_t)100u);
            G = 0u;
            B = (uint8_t)(((uint32_t)MAX_INTENSITY * (uint32_t)brightness) / (uint32_t)100u);
            break;
        case(CYAN):
            R = 0u;
            G = (uint8_t)(((uint32_t)MAX_INTENSITY * (uint32_t)brightness) / (uint32_t)100u);
            B = (uint8_t)(((uint32_t)MAX_INTENSITY * (uint32_t)brightness) / (uint32_t)100u);
            break;
        case(WHITE):
            R = (uint8_t)(((uint32_t)MAX_INTENSITY * (uint32_t)brightness) / (uint32_t)100u);
            G = (uint8_t)(((uint32_t)MAX_INTENSITY * (uint32_t)brightness) / (uint32_t)100u);
            B = (uint8_t)(((uint32_t)MAX_INTENSITY * (uint32_t)brightness) / (uint32_t)100u);
            break;
        case(OFF):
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