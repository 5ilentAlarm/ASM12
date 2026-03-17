/*
    Source files for the GPIO Switches
*/

#include "io.h"
#include "common.h"
#include "hid.h"
#include "hid_device.h"
#include "usbd.h"

/* !!!! COL3 IS ON A DIFFERENT PORT !!!! */
/* 
    KEY8    KEY9    KEY10    KEY11
    KEY4    KEY5    KEY6    KEY7
    KEY0    KEY1    KEY2    KEY3
*/
key_t matrix[12] = 
{
    {ROW0_PIN, COL0_PIN, 0, 0, HID_KEY_A}, {ROW0_PIN, COL1_PIN, 0, 0, HID_KEY_B}, {ROW0_PIN, COL2_PIN, 0, 0, HID_KEY_C}, {ROW0_PIN, COL3_PIN, 0, 0, HID_KEY_D},
    {ROW1_PIN, COL0_PIN, 0, 0, HID_KEY_E}, {ROW1_PIN, COL1_PIN, 0, 0, HID_KEY_F}, {ROW1_PIN, COL2_PIN, 0, 0, HID_KEY_G}, {ROW1_PIN, COL3_PIN, 0, 0, HID_KEY_H},
    {ROW2_PIN, COL0_PIN, 0, 0, HID_KEY_I}, {ROW2_PIN, COL1_PIN, 0, 0, HID_KEY_J}, {ROW2_PIN, COL2_PIN, 0, 0, HID_KEY_K}, {ROW2_PIN, COL3_PIN, 0, 0, HID_KEY_L},
};

uint8_t keycode_history[12] = {0};

/* Create an HID array of the 12-keys */
uint8_t keycode[6] = {0};
uint8_t key_count = 0;

static void SetColumnHigh(uint8_t column_port, uint8_t column_pin)
{
    PORT_REGS->GROUP[column_port].PORT_OUT |= (HIGH << column_pin);
}

static void SetColumnLow(uint8_t column_port, uint8_t column_pin)
{
    PORT_REGS->GROUP[column_port].PORT_OUT &= ~(1 << column_pin);
}

void Matrix_Scan(void)
{
    for(uint8_t key = 0; key < NUM_OF_KEYS; key++)
    {
        /* Read the state of the key */
        uint8_t column_port = COL_PORT;
        if(key == KEY3 || key == KEY7 || key == KEY11) { column_port = COL3_PORT; }
        SetColumnHigh(column_port, matrix[key].col);
        /* Now that the column is high, Read the row */
        matrix[key].value = GPIO_Read(matrix[key].row);
        if(matrix[key].value != matrix[key].prev_value)
        {
            // LOG("Key %d CHANGED\r\n", key);
            matrix[key].prev_value = matrix[key].value;
            if(matrix[key].value)
            {
                keycode_history[key] = key_count;
                keycode[key_count++] = matrix[key].kc;   
            }
            else
            {
                /* Set any key previously registerd in the keycode array back to zero */
                keycode[keycode_history[key]] = 0u;
                key_count--;
            }
        }
        SetColumnLow(column_port, matrix[key].col);
    }
    if(!(tud_suspended()))
    {
        if(tud_hid_n_ready(0))
        {
            tud_hid_n_keyboard_report(0, 0, 0, keycode);
        }    
    }
    else
    {
        /* If we are suspended, send a wakeup signal */
        tud_remote_wakeup();
    }
}

/* 
    Initialize the GPIO's
    COL pins will be set to ouputs and set to HIGH.
    ROW pins will be set to inputes.
*/
void GPIO_Init(void)
{
    /* Set up the Columns to be outputs */
    PORT_REGS->GROUP[COL_PORT].PORT_DIR |= (OUTPUT << COL0_PIN) | (OUTPUT << COL1_PIN) | (OUTPUT << COL2_PIN);
    PORT_REGS->GROUP[COL3_PORT].PORT_DIR |= (OUTPUT << COL3_PIN);
    PORT_REGS->GROUP[COL_PORT].PORT_PINCFG[COL0_PIN] |= PORT_PINCFG_DRVSTR(0u);
    PORT_REGS->GROUP[COL_PORT].PORT_PINCFG[COL1_PIN] |= PORT_PINCFG_DRVSTR(0u);
    PORT_REGS->GROUP[COL_PORT].PORT_PINCFG[COL2_PIN] |= PORT_PINCFG_DRVSTR(0u);
    PORT_REGS->GROUP[COL3_PORT].PORT_PINCFG[COL3_PIN] |= PORT_PINCFG_DRVSTR(0u);
    PORT_REGS->GROUP[COL_PORT].PORT_PMUX[COL0_PIN] = 0x0U;
    PORT_REGS->GROUP[COL_PORT].PORT_PMUX[COL1_PIN] = 0x0U;
    PORT_REGS->GROUP[COL_PORT].PORT_PMUX[COL2_PIN] = 0x0U;
    PORT_REGS->GROUP[COL3_PORT].PORT_PMUX[COL3_PIN] = 0x0U;
    PORT_REGS->GROUP[COL_PORT].PORT_OUT = (LOW << COL0_PIN) | (LOW << COL1_PIN) | (LOW << COL2_PIN);
    PORT_REGS->GROUP[COL3_PORT].PORT_OUT &= ~(1 << COL3_PIN);

    /* Set the Rows to be inputs */
    PORT_REGS->GROUP[ROW_PORT].PORT_DIR |= (INPUT << ROW0_PIN) | (INPUT << ROW1_PIN) | (INPUT << ROW2_PIN);
    PORT_REGS->GROUP[ROW_PORT].PORT_OUT = (LOW << ROW0_PIN) | (LOW << ROW1_PIN) | (LOW << ROW2_PIN);
    PORT_REGS->GROUP[ROW_PORT].PORT_PINCFG[ROW0_PIN] |= PORT_PINCFG_INEN(1u) |PORT_PINCFG_PULLEN(1u); /* Enable the internal pulldown, Table 49-14 */
    PORT_REGS->GROUP[ROW_PORT].PORT_PINCFG[ROW1_PIN] |= PORT_PINCFG_INEN(1u) |PORT_PINCFG_PULLEN(1u); /* Enable the internal pulldown, Table 49-14 */
    PORT_REGS->GROUP[ROW_PORT].PORT_PINCFG[ROW2_PIN] |= PORT_PINCFG_INEN(1u) |PORT_PINCFG_PULLEN(1u); /* Enable the internal pulldown, Table 49-14 */
    PORT_REGS->GROUP[ROW_PORT].PORT_PMUX[ROW0_PIN] = 0x0U;
    PORT_REGS->GROUP[ROW_PORT].PORT_PMUX[ROW1_PIN] = 0x0U;
    PORT_REGS->GROUP[ROW_PORT].PORT_PMUX[ROW2_PIN] = 0x0U;
}

uint8_t GPIO_Read(uint32_t pin)
{
    return (PORT_REGS->GROUP[ROW_PORT].PORT_IN >> pin & 0x1u);
}

