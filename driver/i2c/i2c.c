#include "i2c.h"
#include "common.h"
#include "sercom.h"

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

void I2C_Test(void)
{
    /* Force the bus state */
    SERCOM1_REGS->I2CM.SERCOM_STATUS |= SERCOM_I2CM_STATUS_BUSSTATE_IDLE;

    /* Write to the address register to switch to owner state, and create a start condition */
    SERCOM1_REGS->I2CM.SERCOM_ADDR |= 0xF5;

    /* Should have transmitted by now */
}