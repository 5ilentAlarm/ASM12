/* LED */
#ifndef LED_H_
#define LED_H_

#include <stdbool.h>
#include <stdint.h>

#define LD2_Pin 
#define LD2_GPIO_Port 
#define MAX_LED 1

#define RBG_BYTES 3u
#define RESET_PULSE_LENGTH 50u

extern bool Data_Sent_Flag;

/* LED color modes */
typedef enum
{
    LED_COLOR_GREEN,
    LED_COLOR_YELLOW,
    LED_COLOR_RED
} Led_Color_T;

void LED_Init(void);
void LED_Blink(uint32_t delay);
void LED_SetColor(uint8_t Led_Index, Led_Color_T Color);
void WS2812_Transmit(void);

#endif /* LED_H_ */