#include "dma.h"
#include "common.h"
#include "led.h"

uint8_t Data_Sent = 0u;
uint8_t Pwm_Data[(24 * MAX_LED) + RESET_PULSE_WORKAROUND_LENGTH + RESET_PULSE_LENGTH];

void DMAC_0_Handler()
{
    /* Clear the interrupt flag */
    DMAC_REGS->DMAC_CHID = 0u;
    DMAC_REGS->DMAC_CHINTFLAG |= DMAC_CHINTFLAG_TCMPL_Msk;
    Data_Sent = 1u;
    DMA_Stop();
}

/* Descriptors */
__attribute__((aligned(16))) transfer_descriptor_t descriptor_section[1];
__attribute__((aligned(16))) transfer_descriptor_t writeback_section[1];

/* 
    Set up the DMA peripheral to transfer from memory to peripheral, specifically to the timer peripheral
    Specifically, data is going to be put into the CC0 register 

    Transfer will be triggered by software

    Interrupt when transfer is completed 
*/
void DMA_Init(void)
{
    /* CLK_DMAC_AHB */
    MCLK_REGS->MCLK_AHBMASK |= MCLK_AHBMASK_DMAC_Msk;
    
    /* Set up DMA */
    /* Disable the DMA Controller */
    DMAC_REGS->DMAC_CTRL &= ~(DMAC_CTRL_DMAENABLE_Msk);
    DMAC_REGS->DMAC_CTRL &= ~(DMAC_CTRL_CRCENABLE_Msk);
    DMAC_REGS->DMAC_CHCTRLA &= ~(DMAC_CHCTRLA_ENABLE_Msk);
    
    /* Set up descriptor addresses */
    DMAC_REGS->DMAC_BASEADDR = (uint32_t)descriptor_section;
    DMAC_REGS->DMAC_WRBADDR = (uint32_t)writeback_section;

    /* Set up the channel */
    DMAC_REGS->DMAC_CHID = 0u;
    DMAC_REGS->DMAC_CHCTRLB = DMAC_CHCTRLB_TRIGACT(2u) | DMAC_CHCTRLB_TRIGSRC(TCC2_DMAC_ID_OVF) | DMAC_CHCTRLB_LVL_LVL0; /* Block transfer */
    DMAC_REGS->DMAC_CTRL |= DMAC_CTRL_LVLEN0_Msk;

    /* Set up the descriptor */
    descriptor_section[0].btctrl = DMAC_BTCTRL_BEATSIZE(0x0) | DMAC_BTCTRL_VALID_Msk | DMAC_BTCTRL_SRCINC_Msk | DMAC_BTCTRL_BLOCKACT_INT;
    descriptor_section[0].btcnt = DMAC_BTCNT_BTCNT(sizeof(Pwm_Data));

    /* Select the source address */
    descriptor_section[0].srcaddr = (uint32_t)Pwm_Data + sizeof(Pwm_Data);

    /* Select the destination address */
    descriptor_section[0].dstaddr = (uint32_t)&TCC2_REGS->TCC_CC[0];

    /* Set the desc addr */
    descriptor_section[0].descaddr = 0x0;

    /* Set up the interrupt */
    DMAC_REGS->DMAC_CHINTENSET = DMAC_CHINTENSET_TCMPL_Msk;
    NVIC_EnableIRQ(DMAC_0_IRQn);

    /* Re-enable */
    DMAC_REGS->DMAC_CTRL |= DMAC_CTRL_DMAENABLE_Msk;
    DMAC_REGS->DMAC_CHCTRLA |= DMAC_CHCTRLA_ENABLE_Msk;
}

/* Stop the DMA transfer */
void DMA_Stop(void)
{
    DMAC_REGS->DMAC_CHID = 0u;
    DMAC_REGS->DMAC_CHCTRLA &= ~DMAC_CHCTRLA_ENABLE_Msk;
}

/* Begin a DMA transmission */
void DMA_Start(void)
{
    /* Restart the counter, to prevent stale counter data from affecting our transfer */
    TCC2_REGS->TCC_COUNT = 0;
    while (TCC2_REGS->TCC_SYNCBUSY & TCC_SYNCBUSY_COUNT_Msk);

    DMAC_REGS->DMAC_CHID = 0u;
    descriptor_section[0].srcaddr = (uint32_t)Pwm_Data + sizeof(Pwm_Data);
    descriptor_section[0].btcnt = sizeof(Pwm_Data);
    descriptor_section[0].btctrl |= DMAC_BTCTRL_VALID_Msk;
    DMAC_REGS->DMAC_CHCTRLA |= DMAC_CHCTRLA_ENABLE_Msk;
    
    /* Restart the counter, to prevent stale counter data from affecting our transfer */
    TCC2_REGS->TCC_COUNT = 0;
    while (TCC2_REGS->TCC_SYNCBUSY & TCC_SYNCBUSY_COUNT_Msk);
}