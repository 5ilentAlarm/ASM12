#ifndef CAPTOUCH_H_
#define CAPTOUCH_H_

#include <stdint.h>

#define CAPTOUCH_PORT   0u
#define CAPTOUCH_PIN    3u

void Captouch_Init(void);
void Reset_Captouch(void);

extern uint8_t tapped;
#endif /* CAPTOUCH_H_ */