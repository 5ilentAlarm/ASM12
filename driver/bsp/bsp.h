#ifndef BSP_H_
#define BSP_H_

#include "common.h"

#define LED_PORT    0
#define LED_1_PIN   0
#define LED_2_PIN   1

uint8_t Initialize_Bsp(void);
void Nop_Delay(uint32_t nop);


#endif