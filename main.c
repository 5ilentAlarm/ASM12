#include "pic32cm2532le00048.h"
#include "plib_port.h"
#include "plib_pm.h"
// #include "plib_systick.h"
#include "plib_clock.h"
#include "FreeRTOS.h"
#include "task.h"
#include "blink.h"

TaskHandle_t xblink_task;

static void init_48M_clock(void)
{
    SUPC_REGS->SUPC_VREGPLL = SUPC_VREGPLL_ENABLE_Msk;
    while ((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) == 0);

    // Step 2: Clear ONDEMAND to force it to run continuously
    OSCCTRL_REGS->OSCCTRL_DFLLCTRL &= ~OSCCTRL_DFLLCTRL_ONDEMAND_Msk;

    // Step 4: Wait for DFLL to be ready
    while ((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) == 0);

    uint8_t calibCoarse = (uint8_t)(((*(uint32_t*)0x00806020U) >> 25U ) & 0x3fU);

    OSCCTRL_REGS->OSCCTRL_DFLLVAL = OSCCTRL_DFLLVAL_COARSE((uint32_t)calibCoarse) | OSCCTRL_DFLLVAL_FINE((uint32_t)512U);
    while ((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) == 0);


    // Step 3: Enable DFLL in open-loop mode
    OSCCTRL_REGS->OSCCTRL_DFLLCTRL = 
        OSCCTRL_DFLLCTRL_ENABLE_Msk;

    // Step 4: Wait for DFLL to be ready
    while ((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) == 0);

    // Step 5: Configure GCLK0 (Main Clock) to use DFLL48M (SRC=7)
    GCLK_REGS->GCLK_GENCTRL[0] = 
        GCLK_GENCTRL_SRC(7) |         // DFLL48M = 7
        GCLK_GENCTRL_DIV(1) |         // No division
        GCLK_GENCTRL_GENEN_Msk;

    while ((GCLK_REGS->GCLK_SYNCBUSY & GCLK_SYNCBUSY_GENCTRL0_Msk));

    // // Step 6: Set CPU Clock to full speed (no division)
    // MCLK_REGS->MCLK_CPUDIV = 0x1;
}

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

    PORT_REGS->GROUP[0].PORT_DIR |= (1 << 16);
    PORT_REGS->GROUP[0].PORT_OUT |= (1 << 16);
    PORT_REGS->GROUP[0].PORT_PMUX[16] = 0x0U;

}

int main(void)
{
    __DMB();
    __enable_irq();
    NVMCTRL_REGS->NVMCTRL_CTRLB = (3 << 1);
    init_48M_clock();
    NVIC_EnableIRQ(SysTick_IRQn);
    NVIC_SetPriority(SysTick_IRQn, 3);
    /* Write to high */
    initialize_led();

    BaseType_t ret = (blink_task, "blink_task", 128, NULL, 1u, NULL);
    if(ret == pdPASS)
    {
        while(1){}
    }
    vTaskStartScheduler();
    while(1)
    {
        // /* Should never reach here */
        PORT_REGS->GROUP[0].PORT_OUT = 0x03;
        PORT_REGS->GROUP[0].PORT_OUT = 0x00;
    }
    return 0;
}