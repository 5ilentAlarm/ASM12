#include "common.h"
#include "usb_device.h"

usb_descriptor_device_registers_t endpointDescrptorTable[USB_ENDPOINT_NUM];

/** 
    @brief Initialize the USB peripheral

    Set CTRLA to Device mode 
*/
void init_usb(void)
{
    /* Set up the pins PA25(D_P) and PA24(D_N) */
    PORT_REGS->GROUP[0].PORT_PINCFG[24] |= PORT_PINCFG_PMUXEN_Msk;
    PORT_REGS->GROUP[0].PORT_PINCFG[25] |= PORT_PINCFG_PMUXEN_Msk;
    PORT_REGS->GROUP[0].PORT_PMUX[12] = (0x6 << 0) | (0x6 << 4);
    
    /* Setup the clock, using internal 48Mhz DFLLULP */
    GCLK_REGS->GCLK_PCHCTRL[7] = GCLK_PCHCTRL_GEN(0x0)  | GCLK_PCHCTRL_CHEN_Msk;
    while ((GCLK_REGS->GCLK_PCHCTRL[7] & GCLK_PCHCTRL_CHEN_Msk) != GCLK_PCHCTRL_CHEN_Msk){}

    USB_REGS->DEVICE.USB_CTRLA = USB_CTRLA_SWRST_Msk;
    while((USB_REGS->DEVICE.USB_SYNCBUSY & USB_SYNCBUSY_SWRST_Msk) != 0){}

    /* Memory access priority */
    USB_REGS->DEVICE.USB_QOSCTRL = (USB_QOSCTRL_CQOS(2) | USB_QOSCTRL_DQOS(2));

    /* Configure calibration value s*/
    volatile uint32_t usb_calib = (((*(uint32_t*)0x00806020U) >> 12U ) & 0x1FFFU);
    uint8_t usb_transn_padcal = (usb_calib & 0x1F);
    USB_REGS->DEVICE.USB_PADCAL |= USB_PADCAL_TRANSN_Msk & (usb_transn_padcal << USB_PADCAL_TRANSN_Pos);
    uint8_t usb_transp_padcal = ((usb_calib >> 5) & 0x1F);
    USB_REGS->DEVICE.USB_PADCAL |= USB_PADCAL_TRANSP_Msk & (usb_transp_padcal << USB_PADCAL_TRANSP_Pos);
    uint8_t usb_trim_padcal = ((usb_calib >> 7) & 0x7);
    USB_REGS->DEVICE.USB_PADCAL |= USB_PADCAL_TRIM_Msk & (usb_trim_padcal << USB_PADCAL_TRIM_Pos);

    /* Run in Standby mode */
    USB_REGS->DEVICE.USB_CTRLA |= USB_CTRLA_RUNSTDBY_Msk;

    /* Set to device mode */
    USB_REGS->DEVICE.USB_DESCADD = (uint32_t) (endpointDescrptorTable);

    /* Set the speed */
    uint32_t val = USB_REGS->DEVICE.USB_CTRLB;
    val &= ~USB_DEVICE_CTRLB_SPDCONF_Msk;
    val |= (USB_DEVICE_CTRLB_SPDCONF_Msk & (val << USB_DEVICE_CTRLB_SPDCONF_Pos));
    USB_REGS->DEVICE.USB_CTRLB = val;

    /* Device mode specific driver initialization.... */


    /* Enable the device mode operation */
    USB_REGS->DEVICE.USB_CTRLA |= USB_CTRLA_ENABLE_Msk;
    while((USB_REGS->DEVICE.USB_SYNCBUSY & USB_SYNCBUSY_ENABLE_Msk) == USB_SYNCBUSY_ENABLE_Msk){}
}