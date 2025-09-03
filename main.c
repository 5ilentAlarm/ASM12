#include "pic32cm2532le00048.h"
#include "plib_port.h"
#include "plib_pm.h"
#include "plib_systick.h"
#include "plib_clock.h"

static void initialize_led(void)
{
    PM_ConfigurePerformanceLevel(PLCFG_PLSEL2);

    /* Configure clock */
    OSCCTRL_REGS->OSCCTRL_OSC16MCTRL |= (3 << 2);
    
    PORT_REGS->GROUP[0].PORT_DIR = 0x3U; /* Set PA0 and PA1 to output */
    PORT_REGS->GROUP[0].PORT_PINCFG[0] |= (1 << 6); /* Set drive strength */
    PORT_REGS->GROUP[0].PORT_PINCFG[1] |= (1 << 6); /* Set drive strength */
    PORT_REGS->GROUP[0].PORT_PMUX[0] = 0x0U;
    PORT_REGS->GROUP[0].PORT_PMUX[1] = 0x0U;
    PORT_REGS->GROUP[0].PORT_OUT = 0x03;
}

int main(void)
{
    /* Start Systick timer */
    SYSTICK_TimerInitialize();
    SYSTICK_TimerStart();
    // /* Need to set APB register */
    // /* Apparently all synchronous clocks are enabled Datasheet section 9.2 */

    /* Write to high */
    initialize_led();

    while(1)
    {
        PORT_REGS->GROUP[0].PORT_OUT = 0x00;
        SYSTICK_DelayMs(1000);
        PORT_REGS->GROUP[0].PORT_OUT = 0x03;
        SYSTICK_DelayMs(1000);
    }
    return 0;
}