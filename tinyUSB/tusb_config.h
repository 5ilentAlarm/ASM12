/**
    @author Sebastian Mesrobian
    @file tusb_config.h 
    @brief TinyUSB global configuration definitions
*/
#ifndef TUSB_CONFIG_H_
#define TUSB_CONFIG_H_

/* Board Specific */
#ifndef BOARD_TUD_RHPORT
#define BOARD_TUD_RHPORT 0  /* Root Hub Port, only one USB controller on this MCU, so set this to zero */
#endif /* BOARD_TUD_RHPORT */

#define CFG_TUD_EP_MAX            8
#define CFG_TUSB_RHPORT0_MODE     OPT_MODE_DEVICE

#ifndef BOARD_TUD_MAX_SPEED
#define BOARD_TUD_MAX_SPEED OPT_MODE_DEFAULT_SPEED /* CM2532 Supports FS */
#endif /* BOARD_TUD_RHPORT */

#ifndef CFG_TUSB_MCU
#define CFG_TUSB_MCU OPT_MCU_PIC32CM
#endif /* CFG_TUSB_MCU */

#ifndef CFG_TUSB_OS 
#define CFG_TUSB_OS OPT_OS_FREERTOS
#endif /* CFG_TUSB_OS */

#define CFG_TUD_ENDPOINT0_SIZE  64

#ifndef CFG_TUSB_DEBUG
#define CFG_TUSB_DEBUG  0
#endif /* CFG_TUSB_DEBUG */

#define CFG_TUD_ENABLED 1 /* Enable the device stack */

#define CFG_TUD_MAX_SPEED BOARD_TUD_MAX_SPEED

/* USB DMA Alignment */
#ifndef CFG_TUSB_MEM_SECTION
#define CFG_TUSB_MEM_SECTION 
#endif /* CFG_TUSB_MEM_SECTION */

#ifndef CFG_TUSB_MEM_ALIGN
#define CFG_TUSB_MEM_ALIGN  __attribute__((aligned(32)))
#endif /* CFG_TUSB_MEM_ALIGN */

/* Device configuration */
#define CFG_TUD_HID         1
#define CFG_TUD_CDC         0
#define CFG_TUD_MSC         0
#define CFG_TUD_MIDI        0
#define CFG_TUD_VENDOR      0

#define CFG_TUD_HID_EP_BUFSIZE    64

#endif /* TUSB_CONFIG_H_ */