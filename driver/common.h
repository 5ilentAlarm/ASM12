#ifndef COMMON_H_
#define COMMON_H_

/* Common includes */
#include "pic32cm2532le00048.h"
#include "FreeRTOS.h"
#include "task.h"
#include "uart.h"
#include "bsp.h"
#include "plib_pm.h"
#include "logging.h"

/* Common defines */
#define TRUE 	1
#define FALSE 	0
#define OUTPUT 	1
#define INPUT	0
#define HIGH    1
#define LOW     0

#define SIZEOF_ARR(arr) (sizeof(arr) / sizeof((arr)[0]))

#define WELCOME_STR "ASM12 Debug Interface\r\n"

#define MAX_LED 4

#endif