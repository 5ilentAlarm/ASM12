#include "i2c.h"
#include "common.h"
#include "sercom.h"

/* State machine handled by the driver */

/* Initialize Sercom1 */
void I2C_Init(void)
{
    /* Configure SERCOM1/I2C Pins */
    PORT_REGS->GROUP[0].PORT_PINCFG[8] |= PORT_PINCFG_PMUXEN_Msk;
    PORT_REGS->GROUP[0].PORT_PINCFG[9] |= PORT_PINCFG_PMUXEN_Msk;
    PORT_REGS->GROUP[0].PORT_PMUX[4] = (0x2 << 0) | (0x2 << 4);

    /* Set up clocking */
    MCLK_REGS->MCLK_APBCMASK |= MCLK_APBCMASK_SERCOM1_Msk;
    GCLK_REGS->GCLK_PCHCTRL[18] = GCLK_PCHCTRL_GEN(0) | GCLK_PCHCTRL_CHEN_Msk;

    /* Disable the SERCOM1 peripheral */
    SERCOM1_REGS->I2CM.SERCOM_CTRLA &= ~(SERCOM_I2CM_CTRLA_ENABLE_Msk);
    SERCOM1_REGS->I2CM.SERCOM_CTRLA |= SERCOM_I2CM_CTRLA_SWRST_Msk;

    /* Set to Master mode */
    SERCOM1_REGS->I2CM.SERCOM_CTRLA |= SERCOM_I2CM_CTRLA_MODE_I2C_MASTER;

    /* Hold time value? */
    /* Low timeout? */
    /* Inactive bus timeout? */
    /* Set the baud rate, clock rate is 48Mhz. BAUD can be 63350 or 63351 */
    SERCOM1_REGS->I2CM.SERCOM_BAUD = 63350u;


    /* Re-enable the peripheral */
    SERCOM1_REGS->I2CM.SERCOM_CTRLA |= SERCOM_I2CM_CTRLA_ENABLE_Msk;
    SERCOM1_REGS->I2CM.SERCOM_CTRLA &= ~(SERCOM_I2CM_CTRLA_SWRST_Msk);
}

/** 
    TODO: Add error handling for NACK 
*/
void I2C_Master_SendAddress(uint8_t address, i2c_write_t read)
{
    /* Force the bus state */
    SERCOM1_REGS->I2CM.SERCOM_STATUS |= SERCOM_I2CM_STATUS_BUSSTATE_IDLE;
    while((SERCOM1_REGS->I2CM.SERCOM_SYNCBUSY & SERCOM_I2CM_SYNCBUSY_SYSOP_Msk)){}

    /* Write to the address register to switch to owner state, and create a start condition */
    SERCOM1_REGS->I2CM.SERCOM_ADDR = (uint8_t)((address) | read);
    while((SERCOM1_REGS->I2CM.SERCOM_SYNCBUSY & SERCOM_I2CM_SYNCBUSY_SYSOP_Msk)){}

    SERCOM1_REGS->I2CM.SERCOM_INTFLAG |= (SERCOM_I2CM_INTFLAG_MB_Msk);

    SERCOM1_REGS->I2CM.SERCOM_CTRLB = SERCOM_I2CM_CTRLB_CMD(0x3);
    while((SERCOM1_REGS->I2CM.SERCOM_SYNCBUSY & SERCOM_I2CM_SYNCBUSY_SYSOP_Msk)){}
}

uint8_t I2C_Master_Read(void)
{
    while(!((SERCOM1_REGS->I2CM.SERCOM_INTFLAG) & SERCOM_I2CM_INTFLAG_SB_Msk)){} /* Set when a data byte as been recieved */

    /* Read the data */
    uint8_t data = (uint8_t)(SERCOM1_REGS->I2CM.SERCOM_DATA & 0xFF);
    while((SERCOM1_REGS->I2CM.SERCOM_SYNCBUSY & SERCOM_I2CM_SYNCBUSY_SYSOP_Msk)){}

    /* Execute the configured ack action and then a stop condition */
    SERCOM1_REGS->I2CM.SERCOM_CTRLB = (1 << 18) | SERCOM_I2CM_CTRLB_CMD(0x3);
    while((SERCOM1_REGS->I2CM.SERCOM_SYNCBUSY & SERCOM_I2CM_SYNCBUSY_SYSOP_Msk)){}

    /* Clear the SB flag */
    SERCOM1_REGS->I2CM.SERCOM_INTFLAG |= (SERCOM_I2CM_INTFLAG_SB_Msk);

    return data;
}

/* Write a byte the data register, check for RXNACK */
void I2C_Master_Write(uint8_t * data, uint8_t len)
{
    while(!((SERCOM1_REGS->I2CM.SERCOM_INTFLAG) & SERCOM_I2CM_INTFLAG_MB_Msk)){}
    while(SERCOM1_REGS->I2CM.SERCOM_STATUS & SERCOM_I2CM_STATUS_RXNACK_Msk){}
    for(uint8_t i = 0; i < len; i++)
    {
        SERCOM1_REGS->I2CM.SERCOM_DATA = data[i];
        while((SERCOM1_REGS->I2CM.SERCOM_SYNCBUSY & SERCOM_I2CM_SYNCBUSY_SYSOP_Msk)){}
        while(SERCOM1_REGS->I2CM.SERCOM_STATUS & SERCOM_I2CM_STATUS_RXNACK_Msk){}
        while(!((SERCOM1_REGS->I2CM.SERCOM_INTFLAG) & SERCOM_I2CM_INTFLAG_MB_Msk)){}
    }
    SERCOM1_REGS->I2CM.SERCOM_CTRLB = SERCOM_I2CM_CTRLB_CMD(0x3);
    while((SERCOM1_REGS->I2CM.SERCOM_SYNCBUSY & SERCOM_I2CM_SYNCBUSY_SYSOP_Msk)){}
    SERCOM1_REGS->I2CM.SERCOM_INTFLAG |= (SERCOM_I2CM_INTFLAG_MB_Msk);
}

void I2C_Master_Write_Memory(uint8_t devaddr, uint8_t memaddr)
{
    /* Force the bus state */
    SERCOM1_REGS->I2CM.SERCOM_STATUS |= SERCOM_I2CM_STATUS_BUSSTATE_IDLE;
    while((SERCOM1_REGS->I2CM.SERCOM_SYNCBUSY & SERCOM_I2CM_SYNCBUSY_SYSOP_Msk)){}

    /* Write to the address register to switch to owner state, and create a start condition */
    SERCOM1_REGS->I2CM.SERCOM_ADDR = (uint8_t)((devaddr) | I2C_WRITE);
    while((SERCOM1_REGS->I2CM.SERCOM_SYNCBUSY & SERCOM_I2CM_SYNCBUSY_SYSOP_Msk)){}

    SERCOM1_REGS->I2CM.SERCOM_INTFLAG |= (SERCOM_I2CM_INTFLAG_MB_Msk);

    /* Now that the address has been sent, write to the memory address */
    while(!((SERCOM1_REGS->I2CM.SERCOM_INTFLAG) & SERCOM_I2CM_INTFLAG_MB_Msk)){}
    while(SERCOM1_REGS->I2CM.SERCOM_STATUS & SERCOM_I2CM_STATUS_RXNACK_Msk){}
    SERCOM1_REGS->I2CM.SERCOM_DATA = memaddr;
    while((SERCOM1_REGS->I2CM.SERCOM_SYNCBUSY & SERCOM_I2CM_SYNCBUSY_SYSOP_Msk)){}
    while(SERCOM1_REGS->I2CM.SERCOM_STATUS & SERCOM_I2CM_STATUS_RXNACK_Msk){}
    while(!((SERCOM1_REGS->I2CM.SERCOM_INTFLAG) & SERCOM_I2CM_INTFLAG_MB_Msk)){}
}

// /** 
//     Helper functions
// */
// void I2C_ForceStop(void)
// {
//     /* Force the I2C pins to a high state */
//     /* Disable the peripheral */
//     SERCOM1_REGS->I2CM.SERCOM_CTRLA &= ~(SERCOM_I2CM_CTRLA_ENABLE_Msk);
//     SERCOM1_REGS->I2CM.SERCOM_CTRLA |= SERCOM_I2CM_CTRLA_SWRST_Msk;

//     /* Re-configure the pins */
//     PORT_REGS->GROUP[0].PORT_PINCFG[8] &= ~(PORT_PINCFG_PMUXEN_Msk);
//     PORT_REGS->GROUP[0].PORT_PINCFG[9] &= ~(PORT_PINCFG_PMUXEN_Msk);
//     PORT_REGS->GROUP[0].PORT_DIR |= (OUTPUT << 8) | (OUTPUT << 9);

//     /* Set them both to high */
//     PORT_REGS->GROUP[0].PORT_OUT |= (HIGH << 8) | (HIGH << 9);

//     /* Re-initialize the peripheral */
//     I2C_Init();
// }

// void I2C_ManualClock(void)
// {
//     /* Force the I2C pins to a high state */
//     /* Disable the peripheral */
//     SERCOM1_REGS->I2CM.SERCOM_CTRLA &= ~(SERCOM_I2CM_CTRLA_ENABLE_Msk);
//     SERCOM1_REGS->I2CM.SERCOM_CTRLA |= SERCOM_I2CM_CTRLA_SWRST_Msk;

//     /* Re-configure the pins */
//     PORT_REGS->GROUP[0].PORT_PINCFG[9] &= ~(PORT_PINCFG_PMUXEN_Msk);
//     PORT_REGS->GROUP[0].PORT_DIR |= (OUTPUT << 9);

//     /* Set them both to high */
//     // PORT_REGS->GROUP[0].PORT_OUT |= (HIGH << 8) | (HIGH << 9);

//     /* Toggle the Clock pin */
//     for(uint8_t i = 0; i < 10; i++)
//     {
//         PORT_REGS->GROUP[0].PORT_OUT &= ~(1 << 9);
//         for(uint32_t i = 0; i < 100; i++)
//         {
//             __NOP();
//         }
//         PORT_REGS->GROUP[0].PORT_OUT |= (1 << 9);
//         for(uint32_t i = 0; i < 100; i++)
//         {
//             __NOP();
//         }
//     }

//     /* Re-initialize the peripheral */
//     I2C_Init();
// }