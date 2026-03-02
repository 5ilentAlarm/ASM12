/** 
    @file bsp.c Source file for board-specific functions
    @author Sebastian Mesrobian
    @brief Functions to control main peripherals
*/

#include "bsp.h"

/** 
    @brief Initialize and attach the 48Mhz internal clock to the Main Clock
*/
static void Initialize_Clock(void)
{
    /* Attach the internal 32k Oscillator to a GCLK instance */
    GCLK_REGS->GCLK_GENCTRL[1] = 
        GCLK_GENCTRL_SRC(3) |       
        GCLK_GENCTRL_DIV(1) |       
        GCLK_GENCTRL_GENEN_Msk;
    while ((GCLK_REGS->GCLK_SYNCBUSY & GCLK_SYNCBUSY_GENCTRL1_Msk));

    GCLK_REGS->GCLK_PCHCTRL[3] = GCLK_PCHCTRL_GEN(1) | GCLK_PCHCTRL_CHEN_Msk;

    /* Set up the 48Mhz Oscillator */
    SUPC_REGS->SUPC_VREGPLL = SUPC_VREGPLL_ENABLE_Msk;
    while ((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) == 0);

    OSCCTRL_REGS->OSCCTRL_DFLLCTRL &= ~OSCCTRL_DFLLCTRL_ONDEMAND_Msk;

    while ((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) == 0);

    uint8_t calibCoarse = (uint8_t)(((*(uint32_t*)0x00806020U) >> 25U ) & 0x3fU);

    OSCCTRL_REGS->OSCCTRL_DFLLMUL = OSCCTRL_DFLLMUL_MUL(1465) | OSCCTRL_DFLLMUL_CSTEP(1) | OSCCTRL_DFLLMUL_FSTEP(1);

    OSCCTRL_REGS->OSCCTRL_DFLLVAL = OSCCTRL_DFLLVAL_COARSE((uint32_t)calibCoarse) | OSCCTRL_DFLLVAL_FINE((uint32_t)512U);
    while ((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) == 0);

    OSCCTRL_REGS->OSCCTRL_DFLLCTRL = OSCCTRL_DFLLCTRL_ENABLE_Msk | OSCCTRL_DFLLCTRL_MODE_Msk;

    while ((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) == 0);

    while ((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLLCKC_Msk) == 0); 

    GCLK_REGS->GCLK_GENCTRL[0] = 
        GCLK_GENCTRL_SRC(7) |       
        GCLK_GENCTRL_DIV(1) |       
        GCLK_GENCTRL_GENEN_Msk;

    while ((GCLK_REGS->GCLK_SYNCBUSY & GCLK_SYNCBUSY_GENCTRL0_Msk));
}

/** 
    @brief Initialize the power manager (to level 2)
    @return 0 if failed, 1 if successful
*/
static uint8_t Initialize_Power_Manager(void)
{
    uint8_t status = FALSE;

    /* Write the value only if Performance Level Disable is not set */
    if ((PM_REGS->PM_PLCFG & PM_PLCFG_PLDIS_Msk) == 0U)
    {
        if((PM_REGS->PM_PLCFG & PM_PLCFG_PLSEL_Msk) != (uint8_t)PM_PLCFG_PLSEL_PL2)
        {
            PM_REGS->PM_INTFLAG |= (uint8_t)PM_INTENCLR_PLRDY_Msk;

            PM_REGS->PM_PLCFG  = (uint8_t)PM_PLCFG_PLSEL_PL2;

            while((PM_REGS->PM_INTFLAG & PM_INTFLAG_PLRDY_Msk) == 0U)
            {}

            status = TRUE;
        }
    }

    return status;
}

/** 
    @brief Initialize on-board LED's to output
*/
static void Initialize_Led(void)
{
    PORT_REGS->GROUP[LED_PORT].PORT_DIR |= (OUTPUT << LED_1_PIN) | (OUTPUT << LED_2_PIN);
    PORT_REGS->GROUP[LED_PORT].PORT_PINCFG[LED_1_PIN] |= PORT_PINCFG_DRVSTR(1u);
    PORT_REGS->GROUP[LED_PORT].PORT_PINCFG[LED_2_PIN] |= PORT_PINCFG_DRVSTR(1u);
    PORT_REGS->GROUP[LED_PORT].PORT_PMUX[LED_1_PIN] = 0x0U;
    PORT_REGS->GROUP[LED_PORT].PORT_PMUX[LED_2_PIN] = 0x0U;
}

/** 
    @brief Setup required functions
    @return 0 if failed, 1 if successful
*/
uint8_t Initialize_Bsp(void)
{
    uint8_t ret = TRUE;

    /* Initialize interrupts */
    __DMB();
    __enable_irq();

    /* Set the flash read-wait states in preparation for 48Mhz clock */
    NVMCTRL_REGS->NVMCTRL_CTRLB = (3 << 1);

    /* Initialize the clock */
    Initialize_Clock();

    /* Initialize the power manager */
    Initialize_Power_Manager();

    /* Initialize On-board LED's */
    Initialize_Led();

    return ret;
}

/* Loops for "nop" amount of cycles. */
void Nop_Delay(uint32_t nop)
{
    for(uint32_t i = 0; i < nop; i++)
    {
        __NOP();
    }
}