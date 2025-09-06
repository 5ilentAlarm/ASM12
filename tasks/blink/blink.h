#ifndef BLINK_H_
#define BLINK_H_

#include "FreeRTOS.h"
#include "task.h"

extern TaskHandle_t xblink_task;

void blink_task(void);
void blink_Tasks(  void *pvParameters  );


#endif /* BLINK_H_ */