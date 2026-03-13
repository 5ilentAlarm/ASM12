#ifndef DMA_H_
#define DMA_H_

#include <stdint.h>

/* Descriptor struct */
typedef struct 
{
    uint16_t btctrl;
    uint16_t btcnt;
    uint32_t srcaddr;
    uint32_t dstaddr;
    uint32_t descaddr;
} transfer_descriptor_t;

extern uint8_t Pwm_Data[];

void DMA_Init(void);
void DMA_Stop(void);
void DMA_Start(void);

#endif /* DMA_H_ */