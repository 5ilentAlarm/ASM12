#ifndef COM_H_
#define COM_H_


void com_init(void);

/* State transitions */
typedef enum 
{
    HELP_MESSAGE,
    COM_IDLE,
} ComState_t;


#endif