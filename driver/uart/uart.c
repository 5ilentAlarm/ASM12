/*
    Sebastian Mesrobian
    UART Initialization and supporting functions

    Debug is connected to SERCOM0.
*/
#include "bsp.h"
#include "semphr.h"

/* Mutex to protect the UART blocking write */
static SemaphoreHandle_t uart_mutex;

/** 
    @brief initialize SERCOM0 
*/
void SERCOM0_Init(void)
{
    PORT_REGS->GROUP[0].PORT_DIRSET = (1 << 22);
    PORT_REGS->GROUP[0].PORT_OUTSET = (1 << 22);
    /* CLK_SERCOM0_APBC is the peripheral clock */
    MCLK_REGS->MCLK_APBCMASK |= MCLK_APBCMASK_SERCOM0_Msk;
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

    /* Set Pad[0] to TX */
    SERCOM0_REGS->USART_INT.SERCOM_CTRLA &= ~(1 << 16);
    SERCOM0_REGS->USART_INT.SERCOM_CTRLA &= ~(1 << 17);

    /* Configure the character size 8N1 */
    SERCOM0_REGS->USART_INT.SERCOM_CTRLB &= ~(1 << 0);
    SERCOM0_REGS->USART_INT.SERCOM_CTRLB &= ~(1 << 1);  
    SERCOM0_REGS->USART_INT.SERCOM_CTRLB &= ~(1 << 2);  

    /* LSB First */
    SERCOM0_REGS->USART_INT.SERCOM_CTRLA |= (1 << 30);

    /** @note Partity and stop bits are set to zero by default */

    /* Set the baud rate */
    SERCOM0_REGS->USART_INT.SERCOM_BAUD = 63021u; /* Calculated from Datasheet equation */
    /* Enable the peripheral */
    SERCOM0_REGS->USART_INT.SERCOM_CTRLA |= (1 << 1);
    while(SERCOM0_REGS->USART_INT.SERCOM_SYNCBUSY & 0x2){}

    /* Enable Rx (17) and Tx (16) */
    SERCOM0_REGS->USART_INT.SERCOM_CTRLB |= (1 << 17);
    while(SERCOM0_REGS->USART_INT.SERCOM_SYNCBUSY & 0x4){}

    SERCOM0_REGS->USART_INT.SERCOM_CTRLB |= (1 << 16);
    while(SERCOM0_REGS->USART_INT.SERCOM_SYNCBUSY & 0x4){}

    while((SERCOM0_REGS->USART_INT.SERCOM_INTFLAG & SERCOM_USART_INT_INTFLAG_DRE_Msk) == 0){}

    /* Configure PA23 and PA22 */
    PORT_REGS->GROUP[0].PORT_PINCFG[22] |= PORT_PINCFG_PMUXEN_Msk;
    PORT_REGS->GROUP[0].PORT_PINCFG[23] |= PORT_PINCFG_PMUXEN_Msk;
    PORT_REGS->GROUP[0].PORT_PMUX[11] = (0x2 << 0) | (0x2 << 4);

    /* Disable all SERCOM0 interrupts */
    SERCOM0_REGS->USART_INT.SERCOM_INTENCLR = 0xFF;
    
    /* Clear any pending interrupt flags */
    SERCOM0_REGS->USART_INT.SERCOM_INTFLAG = 0xFF;

    /* Create a semaphore */
    // uart_mutex = xSemaphoreCreateMutex();
}

#ifdef DEBUG
/** 
    @brief Blocking UART Write 
*/
void Uart_Write(char * data, uint16_t data_length)
{
    // xSemaphoreTake(uart_mutex, portMAX_DELAY);
    for(uint16_t i = 0; i < data_length; i++)
    {
        while((SERCOM0_REGS->USART_INT.SERCOM_INTFLAG & SERCOM_USART_INT_INTFLAG_DRE_Msk) == 0){}
        /* Write byte to the data register */
        SERCOM0_REGS->USART_INT.SERCOM_DATA = data[i];
    }
    /*  
        There seems to be an issue with USART output at 115200 BAUD where intermittenly random characters would be send
        Adding this ~0.25ms NOP delay seems to remove the occurence of this. 
    */
    Nop_Delay(6000);
    // xSemaphoreGive(uart_mutex);
}

void Uart_PutChar(char character)
{
    SERCOM0_REGS->USART_INT.SERCOM_DATA = character;
}
#endif /* DEBUG */