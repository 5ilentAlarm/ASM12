/* 
    Sebastian Mesrobian
    Header file for the GPIO switches
*/
#include <stdint.h>

#ifndef IO_H_
#define IO_H_

#define COLS 4u
#define ROWS 3u

#define ROW_PORT    0
#define ROW0_PIN    20
#define ROW1_PIN    19
#define ROW2_PIN    18
#define COL_PORT    1
#define COL0_PIN    3
#define COL1_PIN    2
#define COL2_PIN    23
#define COL3_PORT   0
#define COL3_PIN    21

typedef struct 
{
    uint8_t row;
    uint8_t col;
    uint8_t value;
    uint8_t prev_value;
    uint8_t kc;
} key_t;

enum {
    KEY0,
    KEY1,
    KEY2,
    KEY3,
    KEY4,
    KEY5,
    KEY6,
    KEY7,
    KEY8,
    KEY9,
    KEY10,
    KEY11,
    NUM_OF_KEYS,
};

void GPIO_Init(void);
uint8_t GPIO_Read(uint32_t pin);
void Matrix_Scan(void);

#endif /* IO_H_ */