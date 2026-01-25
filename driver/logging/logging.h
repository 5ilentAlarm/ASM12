#ifndef LOGGING_H_
#define LOGGING_H_

#include "common.h"
#include "stdio.h"

#define LOG(fmt, ...) do {                                                  \
    char buf[128];                                                          \
    uint32_t length = snprintf(buf, sizeof(buf), "%s:%d " fmt "\r\n",       \
                        __FILE__, __LINE__, ##__VA_ARGS__);                 \
    Uart_Write(buf, length);                                                \
} while(0)




#endif