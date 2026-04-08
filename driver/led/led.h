/* LED */
#ifndef LED_H_
#define LED_H_

#include <stdint.h>

#define RBG_BYTES 3u
#define RESET_PULSE_LENGTH 55u
#define RESET_PULSE_WORKAROUND_LENGTH 10u
#define MAX_INTENSITY 255u

#define LED_0 0u
#define LED_1 1u
#define LED_2 2u
#define LED_3 3u

extern uint8_t Data_Sent;

/* LED color modes */
typedef enum
{
    GREEN,
    YELLOW,
    RED,
    BLUE,
    PURPLE,
    CYAN,
    MAGENTA,
    WHITE,

    OFF
} Led_Color_T;

void WS2812_Transmit(void);
void LED_SetColor(uint8_t Led_Index, Led_Color_T Color, uint8_t brightness);
void LED_SetRGB(uint8_t index, uint8_t red, uint8_t blue, uint8_t green);

#endif /* LED_H_ */