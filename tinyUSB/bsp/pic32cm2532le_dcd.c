/*
 * The MIT License (MIT)
 *
 * Copyright (c) 2018, hathach (tinyusb.org)
 *
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in the Software without restriction, including without limitation the rights
 * to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
 * copies of the Software, and to permit persons to whom the Software is
 * furnished to do so, subject to the following conditions:
 *
 * The above copyright notice and this permission notice shall be included in
 * all copies or substantial portions of the Software.
 *
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
 * AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
 * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
 * THE SOFTWARE.
 *
 * This file is part of the TinyUSB stack.
 */

#include "tusb_option.h"

#if CFG_TUD_ENABLED && CFG_TUSB_MCU == OPT_MCU_PIC32CM

#include "device/dcd.h"
#include "common.h"
#include "usb.h"
#include "hid.h"
#include "usb_descriptors.h"

//--------------------------------------------------------------------+
// MACRO TYPEDEF CONSTANT ENUM DECLARATION
//--------------------------------------------------------------------+
CFG_TUSB_MEM_ALIGN static usb_descriptor_device_registers_t endpoint_descriptor_table[8];

/* Set up packet */
CFG_TUSB_MEM_ALIGN static uint8_t setup_packet[8];

/* Endpoint buffers */
CFG_TUSB_MEM_ALIGN static uint8_t ep0_out_buf[64];
CFG_TUSB_MEM_ALIGN static uint8_t ep0_in_buf[64];

/* Global test */
volatile uint32_t dbg_isr_count = 0;
volatile uint32_t dbg_reset_count = 0;
volatile uint32_t dbg_setup_count = 0;
volatile uint32_t dbg_xfer_in_count = 0;
volatile uint16_t interrupt_count = 0;
volatile uint32_t dbg_maybe_xfer_complete = 0;
volatile uint8_t dbg_total_bytes[10] = {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1};
volatile uint8_t dbg_bytes_counter = 0;
volatile uint8_t dbg_failed_total_bytes[10] = {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1};
volatile uint8_t dbg_failed_bytes_counter = 0;
volatile uint8_t dbg_config_data[16] = {0};
volatile uint8_t dbg_config_data_len = 0;
volatile uint32_t dbg_in_addrs[24];
volatile uint16_t dbg_in_sizes[24];
volatile uint8_t dbg_in_idx = 0;
volatile uint8_t dbg_setup_packets[20][8];
volatile uint8_t dbg_setup_idx = 0;
volatile uint32_t dbg_hid_report_addr = 0;
volatile uint16_t dbg_hid_report_len = 0;
volatile uint8_t dbg_hid_data[16] = {0};
volatile uint8_t dbg_hid_captured = 0;
volatile uint32_t dbg_trcpt1_addr = 0;
volatile uint16_t dbg_hid_trcpt1_size = 0;
volatile uint8_t dbg_hid_trcpt1_captured = 0;
/* USB Interrupt handler */
void USB_Handler(void)
{
  interrupt_count++;
  dcd_int_handler(0);
}

/*------------------------------------------------------------------*/
/* Device API
 *------------------------------------------------------------------*/

 static void prepare_setup(void) {
  endpoint_descriptor_table[0].DEVICE_DESC_BANK[0].USB_ADDR = (uint32_t)setup_packet;
  

  endpoint_descriptor_table[0].DEVICE_DESC_BANK[0].USB_PCKSIZE = USB_DEVICE_PCKSIZE_SIZE(0x3) | USB_DEVICE_PCKSIZE_MULTI_PACKET_SIZE(8); 
}

static void bus_reset(void)
{
  USB_REGS->DEVICE.USB_DADD = 0;
  USB_REGS->DEVICE.USB_DESCADD = (uint32_t)&endpoint_descriptor_table[0];

  endpoint_descriptor_table[0].DEVICE_DESC_BANK[TUSB_DIR_OUT].USB_ADDR = (uint32_t)setup_packet;
  endpoint_descriptor_table[0].DEVICE_DESC_BANK[TUSB_DIR_OUT].USB_PCKSIZE = USB_DEVICE_PCKSIZE_SIZE(0x3) | USB_DEVICE_PCKSIZE_AUTO_ZLP_Msk;  // 64 bytes max

  endpoint_descriptor_table[0].DEVICE_DESC_BANK[TUSB_DIR_IN].USB_ADDR = (uint32_t)ep0_in_buf;
  endpoint_descriptor_table[0].DEVICE_DESC_BANK[TUSB_DIR_IN].USB_PCKSIZE = USB_DEVICE_PCKSIZE_SIZE(0x3);

  USB_REGS->DEVICE.DEVICE_ENDPOINT[0].USB_EPCFG = USB_DEVICE_EPCFG_EPTYPE0(0x1) | USB_DEVICE_EPCFG_EPTYPE1(0x1);
  USB_REGS->DEVICE.DEVICE_ENDPOINT[0].USB_EPINTENSET = USB_DEVICE_EPINTENSET_TRCPT0_Msk | USB_DEVICE_EPINTENSET_TRCPT1_Msk | USB_DEVICE_EPINTENSET_RXSTP_Msk;
  USB_REGS->DEVICE.DEVICE_ENDPOINT[0].USB_EPSTATUSCLR = USB_DEVICE_EPSTATUSCLR_BK0RDY_Msk;
  prepare_setup();
  USB_REGS->DEVICE.USB_INTENSET = USB_DEVICE_INTENSET_EORST_Msk | USB_DEVICE_INTENSET_SUSPEND_Msk;
}

// Initialize controller to device mode
bool dcd_init(uint8_t rhport, const tusb_rhport_init_t* rh_init) {
  (void) rhport; (void) rh_init;

  /* Set up the pins PA25(D_P) and PA24(D_N) */
  PORT_REGS->GROUP[0].PORT_PINCFG[24] |= PORT_PINCFG_PMUXEN_Msk;
  PORT_REGS->GROUP[0].PORT_PINCFG[25] |= PORT_PINCFG_PMUXEN_Msk;
  PORT_REGS->GROUP[0].PORT_PMUX[12] = (0x6 << 0) | (0x6 << 4);
  
  /* Setup the clock, using internal 48Mhz DFLL48M */
  GCLK_REGS->GCLK_PCHCTRL[7] = GCLK_PCHCTRL_GEN(0x0)  | GCLK_PCHCTRL_CHEN_Msk;
  while ((GCLK_REGS->GCLK_PCHCTRL[7] & GCLK_PCHCTRL_CHEN_Msk) != GCLK_PCHCTRL_CHEN_Msk){}

  /* Initiate a software reset */
  USB_REGS->DEVICE.USB_CTRLA = USB_CTRLA_SWRST_Msk;
  while((USB_REGS->DEVICE.USB_CTRLA & USB_SYNCBUSY_SWRST_Msk) == 1){}

  /* Configure calibration value */
  volatile uint32_t usb_calib = (*(uint32_t*)0x00806020U);
  uint8_t usb_transn_padcal = ((usb_calib >> 12) & 0x1F);
  uint8_t usb_transp_padcal = ((usb_calib >> 17) & 0x1F);
  uint8_t usb_trim_padcal = ((usb_calib >> 22) & 0x07);
  USB_REGS->DEVICE.USB_PADCAL = USB_PADCAL_TRANSN(usb_transn_padcal) | USB_PADCAL_TRANSP(usb_transp_padcal) | USB_PADCAL_TRIM(usb_trim_padcal);

  /* Set to device mode */
  USB_REGS->DEVICE.USB_CTRLA &= ~(USB_CTRLA_MODE_Msk);

  /* Set the speed */
  USB_REGS->DEVICE.USB_CTRLB &= ~USB_DEVICE_CTRLB_SPDCONF_Msk;
  USB_REGS->DEVICE.USB_CTRLB |= USB_DEVICE_CTRLB_SPDCONF(0x0);

  /* Attach descriptors */
  memset(endpoint_descriptor_table, 0u, sizeof(endpoint_descriptor_table));
  endpoint_descriptor_table[0].DEVICE_DESC_BANK[0].USB_ADDR = (uint32_t)ep0_out_buf;
  endpoint_descriptor_table[0].DEVICE_DESC_BANK[0].USB_PCKSIZE = (0x3 << 28);
  
  endpoint_descriptor_table[0].DEVICE_DESC_BANK[1].USB_ADDR = (uint32_t)ep0_in_buf;
  endpoint_descriptor_table[0].DEVICE_DESC_BANK[1].USB_PCKSIZE = (0x3 << 28) |(1 << 31);

  USB_REGS->DEVICE.USB_DESCADD = (uint32_t)&endpoint_descriptor_table[0];

  /* Enable Interrupts */
  USB_REGS->DEVICE.USB_INTENSET |= USB_DEVICE_INTENSET_EORST_Msk | USB_DEVICE_INTENSET_SOF_Msk | USB_DEVICE_INTENSET_SUSPEND_Msk | USB_DEVICE_INTENSET_WAKEUP_Msk;

  /* Enable the peripheral */
  USB_REGS->DEVICE.USB_CTRLA |= USB_CTRLA_ENABLE_Msk;
  while((USB_REGS->DEVICE.USB_SYNCBUSY & USB_SYNCBUSY_ENABLE_Msk)){}

  /* Enable Pullups */
  USB_REGS->DEVICE.USB_CTRLB &= ~(USB_DEVICE_CTRLB_DETACH_Msk);

  dcd_int_enable(0);

  return true;
}

// Enable device interrupt
void dcd_int_enable (uint8_t rhport) {
  (void) rhport;
  NVIC_SetPriority(USB_IRQn, 4);
  NVIC_EnableIRQ(USB_IRQn);
}

// Disable device interrupt
void dcd_int_disable (uint8_t rhport) {
  (void) rhport;
  NVIC_DisableIRQ(USB_IRQn);
}

// Receive Set Address request, mcu port must also include status IN response
void dcd_set_address (uint8_t rhport, uint8_t dev_addr) {
  (void) rhport;
  (void) dev_addr;

  dcd_edpt_xfer(rhport, 0x80, NULL, 0, 0); /* TODO: is_isr? */

  USB_REGS->DEVICE.USB_INTFLAG = USB_DEVICE_INTFLAG_SUSPEND_Msk;
  USB_REGS->DEVICE.USB_INTENSET = USB_DEVICE_INTENSET_SUSPEND_Msk;
}

// Wake up host
void dcd_remote_wakeup (uint8_t rhport) {
  (void) rhport;
  USB_REGS->DEVICE.USB_CTRLB = USB_DEVICE_CTRLB_UPRSM_Msk;
}

// Connect by enabling internal pull-up resistor on D+/D-
void dcd_connect(uint8_t rhport) {
  (void) rhport;
  USB_REGS->DEVICE.USB_CTRLB &= ~(USB_DEVICE_CTRLB_DETACH_Msk);
}

// Disconnect by disabling internal pull-up resistor on D+/D-
void dcd_disconnect(uint8_t rhport) {
  (void) rhport;
  USB_REGS->DEVICE.USB_CTRLB |= USB_DEVICE_CTRLB_DETACH_Msk;
}

void dcd_sof_enable(uint8_t rhport, bool en) {
  (void) rhport;
  if(en)
  {
    USB_REGS->DEVICE.USB_INTENSET = USB_DEVICE_INTENSET_SOF_Msk;
  }
  else
  {
    USB_REGS->DEVICE.USB_INTENCLR = USB_DEVICE_INTENCLR_SOF_Msk;
  }
}

//--------------------------------------------------------------------+
// Endpoint API
//--------------------------------------------------------------------+

void dcd_edpt0_status_complete(uint8_t rhport, tusb_control_request_t const * request) {
    (void) rhport;

    if (request->bRequest == TUSB_REQ_SET_ADDRESS) {
        USB_REGS->DEVICE.USB_DADD = USB_DEVICE_DADD_ADDEN_Msk | USB_DEVICE_DADD_DADD(request->wValue);
    }
}

// Configure endpoint's registers according to descriptor
bool dcd_edpt_open (uint8_t rhport, tusb_desc_endpoint_t const * ep_desc) {
  (void) rhport;
  (void) ep_desc;

  uint8_t endpoint = tu_edpt_number(ep_desc->bEndpointAddress);
  uint8_t dir      = tu_edpt_dir(ep_desc->bEndpointAddress);

  usb_device_desc_bank_registers_t* bank = &endpoint_descriptor_table[endpoint].DEVICE_DESC_BANK[dir];

  uint16_t packet_size = tu_edpt_packet_size(ep_desc);
  uint32_t size = 0;
  while(size < 7)
  {
    if((1 << (size + 3)) >= packet_size)
    {
      break;
    }
    size++;
  }

  if (size == 7 && packet_size > 1023) 
  {
    return false;
  }

  bank->USB_PCKSIZE = (bank->USB_PCKSIZE &(~0x7<<28)) | (size << 28);

  if(dir == TUSB_DIR_OUT)
  {
    USB_REGS->DEVICE.DEVICE_ENDPOINT[endpoint].USB_EPCFG |= USB_DEVICE_EPCFG_EPTYPE0(ep_desc->bmAttributes.xfer + 1);

    USB_REGS->DEVICE.DEVICE_ENDPOINT[endpoint].USB_EPSTATUSCLR = USB_DEVICE_EPSTATUS_STALLRQ0_Msk | USB_DEVICE_EPSTATUS_DTGLOUT_Msk;

    USB_REGS->DEVICE.DEVICE_ENDPOINT[endpoint].USB_EPINTENSET = USB_DEVICE_EPINTENSET_TRCPT0_Msk;
  }
  else
  {
    USB_REGS->DEVICE.DEVICE_ENDPOINT[endpoint].USB_EPCFG |= USB_DEVICE_EPCFG_EPTYPE1(ep_desc->bmAttributes.xfer + 1);

    USB_REGS->DEVICE.DEVICE_ENDPOINT[endpoint].USB_EPSTATUSCLR = USB_DEVICE_EPSTATUS_STALLRQ1_Msk | USB_DEVICE_EPSTATUS_DTGLIN_Msk;

    USB_REGS->DEVICE.DEVICE_ENDPOINT[endpoint].USB_EPINTENSET = USB_DEVICE_EPINTENSET_TRCPT1_Msk;
  }

  return true;
}

// Allocate packet buffer used by ISO endpoints
// Some MCU need manual packet buffer allocation, we allocate the largest size to avoid clustering
bool dcd_edpt_iso_alloc(uint8_t rhport, uint8_t ep_addr, uint16_t largest_packet_size) {
  (void) rhport;
  (void) ep_addr;
  (void) largest_packet_size;
  return false;
}

// Configure and enable an ISO endpoint according to descriptor
bool dcd_edpt_iso_activate(uint8_t rhport, tusb_desc_endpoint_t const * desc_ep) {
  (void) rhport;
  (void) desc_ep;
  return false;
}

void dcd_edpt_close_all (uint8_t rhport) {
  (void) rhport;
}

// Submit a transfer, When complete dcd_event_xfer_complete() is invoked to notify the stack
bool dcd_edpt_xfer(uint8_t rhport, uint8_t ep_addr, uint8_t * buffer, uint16_t total_bytes, bool is_isr) {
  (void) is_isr;
  (void) rhport;

  uint8_t endpoint_num = tu_edpt_number(ep_addr);
  uint8_t dir          = tu_edpt_dir(ep_addr);

  usb_device_desc_bank_registers_t * bank = &endpoint_descriptor_table[endpoint_num].DEVICE_DESC_BANK[dir];

  bank->USB_ADDR = (uint32_t)buffer;

  // if((endpoint_num == 0) && (buffer == NULL) && (total_bytes == 0) && (dir != tu_edpt_dir(setup_packet[0])))
  // {
  //   prepare_setup();
  // }

  if(dir == TUSB_DIR_OUT)
  {
    if(buffer != NULL)
    {
      bank->USB_ADDR = (uint32_t)buffer;
    }
    else
    {
      bank->USB_ADDR = (uint32_t)ep0_out_buf;
    }
    bank->USB_PCKSIZE = (bank->USB_PCKSIZE & ~0x0FFFC000) | ((uint32_t)total_bytes << 14);
    bank->USB_PCKSIZE &= ~0x3FFF;  

    USB_REGS->DEVICE.DEVICE_ENDPOINT[endpoint_num].USB_EPSTATUSCLR = USB_DEVICE_EPSTATUSCLR_BK0RDY_Msk;
        
    USB_REGS->DEVICE.DEVICE_ENDPOINT[endpoint_num].USB_EPINTFLAG = USB_DEVICE_EPINTFLAG_TRFAIL0_Msk;

  }
  else
  {
    dbg_xfer_in_count++;
    bank->USB_PCKSIZE = (bank->USB_PCKSIZE & ~(0x0FFFC000 | 0x3FFF)) | ((uint32_t)total_bytes & 0x3FFF);

    USB_REGS->DEVICE.DEVICE_ENDPOINT[endpoint_num].USB_EPINTFLAG = USB_DEVICE_EPINTFLAG_TRFAIL1_Msk;
    USB_REGS->DEVICE.DEVICE_ENDPOINT[endpoint_num].USB_EPSTATUSSET = USB_DEVICE_EPSTATUSSET_BK1RDY_Msk;


    if(total_bytes > 34 && dbg_hid_captured == 0)
    {
        dbg_hid_captured = 1;
        dbg_hid_report_addr = (uint32_t)buffer;
        dbg_hid_report_len = total_bytes;
        for(int i = 0; i < 16 && i < total_bytes; i++)
        {
            dbg_hid_data[i] = buffer[i];
        }
    }
  }

  return true;
}

// Submit a transfer where is managed by FIFO, When complete dcd_event_xfer_complete() is invoked to notify the stack - optional, however, must be listed in usbd.c
bool dcd_edpt_xfer_fifo(uint8_t rhport, uint8_t ep_addr, tu_fifo_t * ff, uint16_t total_bytes, bool is_isr) {
  (void) is_isr;
  (void) rhport;
  (void) ep_addr;
  (void) ff;
  (void) total_bytes;
  return false;
}

// Stall endpoint
void dcd_edpt_stall (uint8_t rhport, uint8_t ep_addr) {
  (void) rhport;

  uint8_t epnum = tu_edpt_number(ep_addr);

  if(tu_edpt_dir(ep_addr) == TUSB_DIR_IN)
  {
    USB_REGS->DEVICE.DEVICE_ENDPOINT[epnum].USB_EPSTATUSSET = USB_DEVICE_EPSTATUSSET_STALLRQ1_Msk;
  }
  else
  {
    USB_REGS->DEVICE.DEVICE_ENDPOINT[epnum].USB_EPSTATUSSET = USB_DEVICE_EPSTATUSSET_STALLRQ0_Msk;
  }
}

// clear stall, data toggle is also reset to DATA0
void dcd_edpt_clear_stall (uint8_t rhport, uint8_t ep_addr) {
  (void) rhport;
  uint8_t epnum = tu_edpt_number(ep_addr);

  if(tu_edpt_dir(ep_addr) == TUSB_DIR_IN)
  {
    USB_REGS->DEVICE.DEVICE_ENDPOINT[epnum].USB_EPSTATUSCLR = USB_DEVICE_EPSTATUSCLR_STALLRQ1_Msk | USB_DEVICE_EPSTATUSCLR_DTGLIN_Msk;
  }
  else
  {
    USB_REGS->DEVICE.DEVICE_ENDPOINT[epnum].USB_EPSTATUSCLR = USB_DEVICE_EPSTATUSCLR_STALLRQ0_Msk | USB_DEVICE_EPSTATUSCLR_DTGLOUT_Msk;
  }
}

static void maybe_transfer_complete(void)
{
  uint32_t endpoints = USB_REGS->DEVICE.USB_EPINTSMRY;

  for(uint8_t epnum = 0; epnum < USB_EPT_NUM; epnum++)
  {
    if((endpoints & (1 << epnum)) == 0)
    {
      continue;
    }

    uint32_t endpoint_int_flag = USB_REGS->DEVICE.DEVICE_ENDPOINT[epnum].USB_EPINTFLAG;

    if(endpoint_int_flag & USB_DEVICE_EPINTFLAG_TRCPT1_Msk)
    {
      dbg_trcpt1_addr = endpoint_descriptor_table[epnum].DEVICE_DESC_BANK[TUSB_DIR_IN].USB_ADDR;
      dbg_maybe_xfer_complete++;
      uint16_t total_transfer_size = endpoint_descriptor_table[epnum].DEVICE_DESC_BANK[TUSB_DIR_IN].USB_PCKSIZE & USB_DEVICE_PCKSIZE_BYTE_COUNT_Msk;
      if(total_transfer_size > 34 && dbg_hid_trcpt1_captured == 0)
      {
          dbg_hid_trcpt1_captured = 1;
          dbg_hid_trcpt1_size = total_transfer_size;
      }
      dbg_failed_total_bytes[dbg_failed_bytes_counter] = total_transfer_size;
      if(dbg_failed_bytes_counter < 10)
      {
        dbg_failed_bytes_counter++;
      }
      else
      {
        dbg_failed_bytes_counter = 0;
      }
      dcd_event_xfer_complete(0, epnum | TUSB_DIR_IN_MASK, total_transfer_size, XFER_RESULT_SUCCESS, true);
      USB_REGS->DEVICE.DEVICE_ENDPOINT[epnum].USB_EPINTFLAG = USB_DEVICE_EPINTFLAG_TRCPT1_Msk;
    }

    if(endpoint_int_flag & USB_DEVICE_EPINTFLAG_TRCPT0_Msk)
    {
      uint16_t total_transfer_size = endpoint_descriptor_table[epnum].DEVICE_DESC_BANK[TUSB_DIR_OUT].USB_PCKSIZE & USB_DEVICE_PCKSIZE_BYTE_COUNT_Msk;
      dcd_event_xfer_complete(0, epnum, total_transfer_size, XFER_RESULT_SUCCESS, true);
      USB_REGS->DEVICE.DEVICE_ENDPOINT[epnum].USB_EPINTFLAG = USB_DEVICE_EPINTFLAG_TRCPT0_Msk;
      if(epnum == 0)
      {
        prepare_setup();
      }
    }
  }
}

void dcd_int_handler(uint8_t rhport)
{
  (void)rhport;

  uint32_t interrupt_status = USB_REGS->DEVICE.USB_INTFLAG & USB_REGS->DEVICE.USB_INTENSET;

  if(interrupt_status & USB_DEVICE_INTFLAG_SOF_Msk)
  {
    USB_REGS->DEVICE.USB_INTFLAG = USB_DEVICE_INTFLAG_SOF_Msk;
    uint32_t frame = USB_REGS->DEVICE.USB_FNUM & USB_DEVICE_FNUM_FNUM_Msk;
    dcd_event_sof(0, frame, true);
  }

  /* Handle the SUSPEND interrupt */
  if(interrupt_status & USB_DEVICE_INTFLAG_SUSPEND_Msk)
  {
    USB_REGS->DEVICE.USB_INTFLAG = USB_DEVICE_INTFLAG_SUSPEND_Msk;

    /* Wakeup */
    USB_REGS->DEVICE.USB_INTFLAG = USB_DEVICE_INTFLAG_WAKEUP_Msk;
    USB_REGS->DEVICE.USB_INTENSET = USB_DEVICE_INTENSET_WAKEUP_Msk;

    dcd_event_bus_signal(0, DCD_EVENT_SUSPEND, true);
  }

  if(interrupt_status & USB_DEVICE_INTFLAG_WAKEUP_Msk)
  {
    USB_REGS->DEVICE.USB_INTFLAG = USB_DEVICE_INTFLAG_WAKEUP_Msk;

    USB_REGS->DEVICE.USB_INTENCLR = USB_DEVICE_INTENCLR_WAKEUP_Msk;
    dcd_event_bus_signal(0, DCD_EVENT_RESUME, true);
  }

  if(interrupt_status & USB_DEVICE_INTFLAG_EORST_Msk)
  {
    dbg_reset_count++;
    USB_REGS->DEVICE.USB_INTFLAG = USB_DEVICE_INTFLAG_EORST_Msk;

    USB_REGS->DEVICE.USB_INTENCLR = USB_DEVICE_INTENCLR_EORST_Msk | USB_DEVICE_INTENCLR_SUSPEND_Msk;

    bus_reset();
    dcd_event_bus_reset(rhport, TUSB_SPEED_FULL, true);
  }
  /* Handler the complete transfer */
  maybe_transfer_complete();
  if(USB_REGS->DEVICE.DEVICE_ENDPOINT[0].USB_EPINTFLAG & USB_DEVICE_EPINTFLAG_RXSTP_Msk)
  {
    dbg_setup_count++;
    if(dbg_setup_idx < 20)
    {
        memcpy((void*)dbg_setup_packets[dbg_setup_idx], setup_packet, 8);
        dbg_setup_idx++;
    }
    dcd_event_setup_received(0, setup_packet, true);

    USB_REGS->DEVICE.DEVICE_ENDPOINT[0].USB_EPINTFLAG = USB_DEVICE_EPINTFLAG_RXSTP_Msk;
    USB_REGS->DEVICE.DEVICE_ENDPOINT[0].USB_EPSTATUSCLR = USB_DEVICE_EPSTATUSCLR_BK0RDY_Msk;
    prepare_setup();
  }
}

uint16_t tud_hid_get_report_cb(uint8_t instance, uint8_t report_id, hid_report_type_t report_type, uint8_t* buffer, uint16_t reqlen)
{
  // TODO not Implemented
  (void) instance;
  (void) report_id;
  (void) report_type;
  (void) buffer;
  (void) reqlen;

  return 0;
}

void tud_hid_set_report_cb(uint8_t instance, uint8_t report_id, hid_report_type_t report_type, uint8_t const* buffer, uint16_t bufsize)
{
  (void) instance;

  if (report_type == HID_REPORT_TYPE_OUTPUT)
  {
    // Set keyboard LED e.g Capslock, Numlock etc...
    if (report_id == REPORT_ID_KEYBOARD)
    {

    }
  }
}

#endif /* CFG_TUD_ENABLED && CFG_TUSB_MCU */
