#include "captouch.h"
#include "common.h"

void EIC_EXTINT_3_Handler()
{
    EIC_REGS->EIC_INTFLAG |= EIC_INTFLAG_EXTINT3_Msk;
}


void Captouch_Init(void)
{
    /* Configure PA03 to be an input */
    PORT_REGS->GROUP[CAPTOUCH_PORT].PORT_DIR &= ~(1 << CAPTOUCH_PIN);
    PORT_REGS->GROUP[CAPTOUCH_PORT].PORT_PINCFG[CAPTOUCH_PIN] |= PORT_PINCFG_INEN(1u) | PORT_PINCFG_PULLEN(1u) | PORT_PINCFG_PMUXEN(1u);
    PORT_REGS->GROUP[CAPTOUCH_PORT].PORT_PMUX[2] = 0x0U << 4;

    /* Configure the clock for the EIC  */
    MCLK_REGS->MCLK_APBCMASK |= MCLK_APBAMASK_EIC_Msk;
    /* Setup the peripheral channel */
    GCLK_REGS->GCLK_PCHCTRL[4] = GCLK_PCHCTRL_GEN(0) | GCLK_PCHCTRL_CHEN_Msk;

    /* Disable the EIC */
    EIC_REGS->EIC_CTRLA &= ~(EIC_CTRLA_ENABLE_Msk);
    while(EIC_REGS->EIC_SYNCBUSY & 0x2){}
    EIC_REGS->EIC_CTRLA |= (EIC_CTRLA_SWRST_Msk);
    while(EIC_REGS->EIC_SYNCBUSY & 0x1){}

    /* Write the configuration n register, EXTINt[3] */
    EIC_REGS->EIC_CONFIG0 |= EIC_CONFIG0_SENSE3_BOTH; /* Maybe set rising, then set falling in the interrupt? */

    /* Enable the interrupt */
    EIC_REGS->EIC_INTENSET |= EIC_INTENSET_EXTINT3_Msk;
    NVIC_EnableIRQ(EIC_EXTINT_3_IRQn);   

    /* Enable the EIC */
    EIC_REGS->EIC_CTRLA &= ~(EIC_CTRLA_SWRST_Msk);
    while(EIC_REGS->EIC_SYNCBUSY & 0x1){}
    EIC_REGS->EIC_CTRLA |= (EIC_CTRLA_ENABLE_Msk);
    while(EIC_REGS->EIC_SYNCBUSY & 0x2){}
}