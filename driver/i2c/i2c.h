#ifndef I2C_H_
#define I2C_H_

#include <stdint.h>

typedef enum
{
    I2C_WRITE,
    I2C_READ
} i2c_write_t;

void I2C_Init(void);
void I2C_Test(void);
void I2C_Master_SendAddress(uint8_t address, i2c_write_t read);
uint8_t I2C_Master_Read(void);
void I2C_Master_Write(uint8_t * data, uint8_t len);
void I2C_Master_Write_Memory(uint8_t devaddr, uint8_t memaddr);
void I2C_ForceStop(void);
void I2C_ManualClock(void);


#endif /* I2C_H_ */