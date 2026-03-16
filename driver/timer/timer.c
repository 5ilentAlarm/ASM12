/* Sebastian Mesrobian */
#include "timer.h"
#include "common.h"
#include "io.h"
#include "dma.h"
#include "captouch.h"

uint64_t tapped_time = 0u;
uint8_t tapped_init = 0u;
uint64_t scan_counter = 0u;

static void Debounce_Helper(void)
{
    if(tapped)
    {
        if(!tapped_init)
        {
            tapped_time = scan_counter;
            tapped_init = 1u;
        }

        if(!(PORT_REGS->GROUP[CAPTOUCH_PORT].PORT_IN >> CAPTOUCH_PIN & 0x1u)) /* Check if the signal is low */
        {
            if(scan_counter - tapped_time >= 2u)
            {
                Reset_Captouch();
                tapped_init = 0u;
                tapped = 0u;
                LOG("HIT");
            }
        }
        else
        {
            /* Debounce noise, restart counter */
            tapped_time = scan_counter;
        }
    }
}

/* Initiate a scan of the matrix & a debounce routing for the touch sensor */
void TC1_Handler(void)
{
    Matrix_Scan();
    // Debounce_Helper();
    // scan_counter++;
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

/* Initialize TCC2 for the PWM output */
void Timer2_Init(void)
{
    GCLK_REGS->GCLK_GENCTRL[6] = 
        GCLK_GENCTRL_SRC(7) |       
        GCLK_GENCTRL_DIV(1) |       
        GCLK_GENCTRL_GENEN_Msk;

    /* Initialize the PWM pin */
    PORT_REGS->GROUP[PWM_PORT].PORT_PINCFG[PWM_PIN] |= PORT_PINCFG_PMUXEN_Msk;
    PORT_REGS->GROUP[PWM_PORT].PORT_PMUX[8] = (0x4);

    /* Select the 48Mhz DFLL48M as the clock source (Which is mapped to Generator 5 already as per Timer1_Init) TODO: Move GENCTRL[5] Init to outside timer1_init */
    GCLK_REGS->GCLK_PCHCTRL[26] |= GCLK_PCHCTRL_GEN(0x6) | GCLK_PCHCTRL_CHEN_Msk;
    while ((GCLK_REGS->GCLK_PCHCTRL[26] & GCLK_PCHCTRL_CHEN_Msk) != GCLK_PCHCTRL_CHEN_Msk){}
    
    /* Disable TC2 by initiating a software reset  */
    TCC2_REGS->TCC_CTRLA = TCC_CTRLA_SWRST_Msk;
    while (TCC2_REGS->TCC_SYNCBUSY & TCC_SYNCBUSY_SWRST_Msk);

    /* Select the waveform generator, Normal PWM */
    TCC2_REGS->TCC_WAVE = 0x2; 

    /* 
        Configure the PWM Period 
        TOP = 49 using equation from 39.6.2.6.1, using frequency of 48Mhz
        In Normal PWM, TOP is controlled by the period register
        CCx controls the duty cycle
        WO[x] is cleared between a compare and match between COUNT and CCx
    */
    /*
        Normal PWM
            - TOP controls the period
            - CCx controls the duty cycle
    */
    TCC2_REGS->TCC_PER = 59;
    while ((TCC2_REGS->TCC_SYNCBUSY & TCC_SYNCBUSY_PER_Msk));

    /* Enable the timer */
    TCC2_REGS->TCC_CTRLA |= (TCC_CTRLA_ENABLE_Msk);
    while ((TCC2_REGS->TCC_SYNCBUSY & TCC_SYNCBUSY_ENABLE_Msk));
}