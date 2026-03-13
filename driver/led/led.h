/* LED */
#ifndef LED_H_
#define LED_H_

#include <stdint.h>

#define LD2_Pin 
#define LD2_GPIO_Port 

#define RBG_BYTES 3u
#define RESET_PULSE_LENGTH 50u

extern uint8_t Data_Sent;

/* LED color modes */
typedef enum
{
    LED_COLOR_GREEN,
    LED_COLOR_YELLOW,
    LED_COLOR_RED,
    LED_COLOR_BLUE,
    LED_COLOR_OFF
} Led_Color_T;

void WS2812_Transmit(void);
void LED_Set_Color(uint8_t Led_Index, Led_Color_T Color);

#endif /* LED_H_ */