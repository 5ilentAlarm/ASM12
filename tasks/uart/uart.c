/*
    Sebastian Mesrobian
    UART Initialization and supporting functions

    Debug is connected to SERCOM0.
*/
#include "bsp.h"

/** 
    @brief initialize SERCOM0 
*/
void SERCOM0_Init(void)
{
    /* CLK_SERCOM0_APBC is the peripheral clock */
    MCLK_REGS->MCLK_APBCMASK = MCLK_APBCMASK_SERCOM0_Msk;
    /* SERCOM0 is dependent on GCLK_SERCOM0_CORE */
    GCLK_REGS->GCLK_PCHCTRL[17] = GCLK_PCHCTRL_GEN(0) | GCLK_PCHCTRL_CHEN_Msk;

    /* USART0 Configuration */
    /* Ensure that SERCOM0 CTRA.ENABLE = 0 */
    SERCOM0_REGS->USART_INT.SERCOM_CTRLA &= ~(1 << 1); 
    
    /* Set to internal clock mode */
    SERCOM0_REGS->USART_INT.SERCOM_CTRLA |= (1 << 2);

    /* Set to async mode */
    SERCOM0_REGS->USART_INT.SERCOM_CTRLA &= ~(1 << 28);

    /* Set Pad[1](PA23) to RX */
    SERCOM0_REGS->USART_INT.SERCOM_CTRLA |= (1 << 20);
    SERCOM0_REGS->USART_INT.SERCOM_CTRLA &= ~(1 << 21);

    /* Set Pad[0] to TX */
    SERCOM0_REGS->USART_INT.SERCOM_CTRLA &= ~(1 << 20);
    SERCOM0_REGS->USART_INT.SERCOM_CTRLA &= ~(1 << 21);

    /* Configure the character size 8N1 */
    SERCOM0_REGS->USART_INT.SERCOM_CTRLB &= ~(1 << 0);
    SERCOM0_REGS->USART_INT.SERCOM_CTRLB &= ~(1 << 1);  
    SERCOM0_REGS->USART_INT.SERCOM_CTRLB &= ~(1 << 2);  

    /* LSB First */
    SERCOM0_REGS->USART_INT.SERCOM_CTRLA |= (1 << 30);

    /** @note Partity and stop bits are set to zero by default */

    /* Set the baud rate */
    SERCOM0_REGS->USART_INT.SERCOM_BAUD = 63019u; /* Calculated from Datasheet equation */

    /* Enable Rx (17) and Tx (16) */
    SERCOM0_REGS->USART_INT.SERCOM_CTRLB |= (1 << 17);
    SERCOM0_REGS->USART_INT.SERCOM_CTRLB |= (1 << 16);

}