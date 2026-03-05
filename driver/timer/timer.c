/* Sebastian Mesrobian */
#include "timer.h"
#include "common.h"

volatile uint32_t tci_count = 0;
void TC1_Handler(void)
{
    tci_count++;
    TC1_REGS->COUNT16.TC_INTFLAG = TC_INTFLAG_OVF_Msk;
}

void Timer1_Init(void)
{
    GCLK_REGS->GCLK_GENCTRL[5] = 
        GCLK_GENCTRL_SRC(7) |       
        GCLK_GENCTRL_DIV(1) |       
        GCLK_GENCTRL_GENEN_Msk;

    while ((GCLK_REGS->GCLK_SYNCBUSY & GCLK_SYNCBUSY_GENCTRL5_Msk));
    /* Ensure that peripheral clk is enabled: CLK_TC1_APB */
    // MCLK_REGS->MCLK_APBCMASK |= MCLK_APBCMASK_TC1_Msk;
    /* GCLK.PCHCTRL GCLK_TC0_TC1 (23) */
    GCLK_REGS->GCLK_PCHCTRL[23] |= GCLK_PCHCTRL_GEN(0x5) | GCLK_PCHCTRL_CHEN_Msk;
    while ((GCLK_REGS->GCLK_PCHCTRL[23] & GCLK_PCHCTRL_CHEN_Msk) != GCLK_PCHCTRL_CHEN_Msk){}

    /* Disable TC1 by initiating a software reset  */
    TC1_REGS->COUNT16.TC_CTRLA &= ~(TC_CTRLA_ENABLE_Msk);
    while ((TC1_REGS->COUNT16.TC_SYNCBUSY & TC_SYNCBUSY_ENABLE_Msk));

    /* Set the prescaler to / 64 */
    TC1_REGS->COUNT16.TC_CTRLA |= TC_CTRLA_PRESCALER_DIV64;

    /* Write 749 to PER for 1ms interrupt */
    TC1_REGS->COUNT16.TC_PER = 749;
    
    /* Set the overflow interrupt */
    TC1_REGS->COUNT16.TC_INTENSET |= TC_INTENSET_OVF_Msk;

    /* Enable the peripheral */
    TC1_REGS->COUNT16.TC_CTRLA |= (TC_CTRLA_ENABLE_Msk);
    while ((TC1_REGS->COUNT16.TC_SYNCBUSY & TC_SYNCBUSY_ENABLE_Msk));

    NVIC_SetPriority(TC1_IRQn, 2);
    NVIC_EnableIRQ(TC1_IRQn);
}