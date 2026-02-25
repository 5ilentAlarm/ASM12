/*
    Sebastian Mesrobian
    Definitions for the UART peripheral
*/
#ifndef UART_H_
#define UART_H_

void SERCOM0_Init(void);
void Uart_Write(char * data, uint16_t data_length);
void Uart_PutChar(char character);
uint8_t u16_to_str(uint16_t val, char *buf);


#endif