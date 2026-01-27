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

#ifndef BOARD_TUD_MAX_SPEED
#define BOARD_TUD_MAX_SPEED OPT_MODE_DEFAULT_SPEED /* CM2532 Supports FS */
#endif /* BOARD_TUD_RHPORT */

#ifndef CFG_TUSB_MCU
#define OPT_MCU_PIC32CM2532
#endif /* CFG_TUSB_MCU */

#ifndef CFG_TUSB_OS 
#define CFG_TUSB_OS OPT_OS_FREERTOS
#endif /* CFG_TUSB_OS */












#endif