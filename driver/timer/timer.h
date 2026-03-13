/* Sebastian Mesrobian*/
#ifndef TIMER_H_
#define TIMER_H_

#include <stdint.h>

#define PWM_PORT    0u  /* Port A */
#define PWM_PIN     16u /* Pin 16 */

void Timer1_Init(void);
void Timer2_Init(void);

extern void TC1_Handler(void);

#endif