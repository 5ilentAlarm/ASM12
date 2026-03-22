# Sebastian Mesrobian
# Makefile for the PIC32CM23

# Project Definitions
PROJECT_NAME = TEST
PART = PIC32CM2532LE
PROJECT_TOOLS = GCC
PART_ARCH = ARM_CM23_NTZ

# Source Directories
BUILD_DIR 		= build
DRIVER_DIR 		= driver
CMSIS_DIR 		= CMSIS
FREERTOS_DIR 	= FreeRTOS
TASKS_DIR 		= tasks
TINYUSB_DIR 	= tinyUSB

# Artifacts
OBJ_DIR = $(BUILD_DIR)/obj
LST_DIR = $(BUILD_DIR)/lst
OUT_DIR = $(BUILD_DIR)/Img

# Linker script and entry point
LDSCRIPT = pic32cm2532le00048_flash.ld
ENTRY = Reset_Handler

# Includes 
INCLUDES = -I .							\
-I $(CMSIS_DIR)							\
-I $(DRIVER_DIR)						\
-I $(DRIVER_DIR)/component				\
-I $(DRIVER_DIR)/instance				\
-I $(DRIVER_DIR)/pio					\
-I $(DRIVER_DIR)/plib					\
-I $(FREERTOS_DIR)/include				\
-I $(FREERTOS_DIR)/portable				\
-I $(FREERTOS_DIR)						\
-I $(TASKS_DIR)							\
-I $(TASKS_DIR)/blink					\
-I $(DRIVER_DIR)/uart					\
-I $(DRIVER_DIR)/printf					\
-I $(TASKS_DIR)/com						\
-I $(DRIVER_DIR)/logging				\
-I $(DRIVER_DIR)/usb					\
-I $(DRIVER_DIR)/bsp					\
-I $(DRIVER_DIR)/timer					\
-I $(TINYUSB_DIR)						\
-I $(TINYUSB_DIR)/bsp					\
-I $(TINYUSB_DIR)/common				\
-I $(TINYUSB_DIR)/device				\
-I $(TINYUSB_DIR)/hid					\
-I $(TINYUSB_DIR)/descriptor			\
-I $(TINYUSB_DIR)/osal					\
-I $(DRIVER_DIR)/io						\
-I $(DRIVER_DIR)/led					\
-I $(DRIVER_DIR)/dma					\
-I $(DRIVER_DIR)/captouch				\
-I $(TASKS_DIR)/usb						\
-I $(DRIVER_DIR)/i2c					\
-I $(DRIVER_DIR)/ssd1306				\
-I $(TASKS_DIR)/oled					\
-I $(TASKS_DIR)/led						

ASM_INCS = -I .							\

SRCS = startup_pic32cm2532le00048.c						\
system_pic32cm2532le00048.c								\
main.c  												\
$(DRIVER_DIR)/plib/plib_port.c							\
$(DRIVER_DIR)/plib/plib_pm.c							\
$(DRIVER_DIR)/plib/plib_clock.c							\
$(DRIVER_DIR)/plib/plib_nvic.c							\
$(DRIVER_DIR)/plib/plib_nvmctrl.c						\
$(DRIVER_DIR)/plib/plib_evsys.c							\
$(FREERTOS_DIR)/src/croutine.c							\
$(FREERTOS_DIR)/src/event_groups.c						\
$(FREERTOS_DIR)/src/list.c								\
$(FREERTOS_DIR)/src/queue.c								\
$(FREERTOS_DIR)/src/stream_buffer.c						\
$(FREERTOS_DIR)/src/task.c								\
$(FREERTOS_DIR)/src/timers.c							\
$(FREERTOS_DIR)/portable/mpu_wrappers_v2_asm.c			\
$(FREERTOS_DIR)/portable/port.c							\
$(FREERTOS_DIR)/portable/portasm.c						\
$(FREERTOS_DIR)/src/freertos_hooks.c					\
$(FREERTOS_DIR)/portable/newlib_wrapper.c				\
$(TASKS_DIR)/blink/blink.c								\
$(DRIVER_DIR)/uart/uart.c								\
$(DRIVER_DIR)/usb/usb_device.c							\
$(DRIVER_DIR)/io/io.c									\
$(DRIVER_DIR)/timer/timer.c								\
$(DRIVER_DIR)/led/led.c									\
$(DRIVER_DIR)/dma/dma.c									\
$(TASKS_DIR)/com/com.c									\
$(DRIVER_DIR)/bsp/bsp.c									\
$(DRIVER_DIR)/printf/printf.c							\
$(TINYUSB_DIR)/tusb.c									\
$(TINYUSB_DIR)/bsp/pic32cm2532le_dcd.c					\
$(TINYUSB_DIR)/bsp/board.c								\
$(TINYUSB_DIR)/common/tusb_fifo.c						\
$(TINYUSB_DIR)/device/usbd_control.c					\
$(TINYUSB_DIR)/device/usbd.c							\
$(TINYUSB_DIR)/descriptor/usb_descriptors.c				\
$(TINYUSB_DIR)/hid/hid_device.c							\
$(DRIVER_DIR)/captouch/captouch.c						\
$(TASKS_DIR)/led/led_task.c								\
$(DRIVER_DIR)/i2c/i2c.c									\
$(DRIVER_DIR)/ssd1306/ssd1306.c							\
$(DRIVER_DIR)/ssd1306/ssd1306_fonts.c					\
$(TASKS_DIR)/oled/oled.c								\
$(TASKS_DIR)/usb/usb_task.c										

# ASM sources
ASM_SOURCES =  \

# Object directories
OBJ_SUBDIRS = $(sort $(dir $(SRCS)))
OBJS = $(SRCS:%.c=$(OBJ_DIR)/%.o)

# Targets 

all: builddirs $(OUT_DIR)/$(PROJECT_NAME).elf

builddirs:
	@-(/bin/mkdir -p $(BUILD_DIR))
	@-(/bin/mkdir -p $(OBJ_DIR))
	@-$(foreach var,$(OBJ_SUBDIRS),/bin/mkdir -p $(OBJ_DIR)/$(var);)
	@-(/bin/mkdir -p $(LST_DIR))
	@-(/bin/mkdir -p $(OUT_DIR))

# Artifact targets

$(OUT_DIR)/$(PROJECT_NAME).elf : $(OBJS)

# Toolchain
CROSS := arm-none-eabi

CC = $(CROSS)-gcc
AS = $(CROSS)-as
AR = $(CROSS)-ar
LD = $(CROSS)-gcc
NM = $(CROSS)-nm
OBJCOPY = $(CROSS)-objcopy
OBJDUMP = $(CROSS)-objdump

# Compiler flags
CPU = -mcpu=cortex-m23
FPU = -mfloat-abi=soft

C_FLAGS = -mthumb		\
$(CPU)					\
$(FPU)					\
-ffunction-sections		\
-fdata-sections			\
-MD						\
-Wall					\
-Dgcc -g				\
-DDEBUG					\
-std=c99				\
--specs=nano.specs		\

LDFLAGS = -Wl,--gc-sections						\
$(CPU)											\
$(FPU)											\
-Wl,-Map=$(BUILD_DIR)/$(PROJECT_NAME).map		\
-Wl,--cref										\
-Wl,--print-memory-usage						\
--specs=nano.specs								\

# Binary libraries for linking
LIBGCC := $(shell $(CC) $(C_FLAGS) -print-libgcc-file-name)
LIBC := $(shell $(CC) $(C_FLAGS) -print-file-name=libc_nano.a)
LIBM := $(shell $(CC) $(C_FLAGS) -print-file-name=libm.a)
LIBS = $(LIBM) $(LIBC) $(LIBGCC)

# Append include paths
C_FLAGS += $(INCLUDES)

# Assembly listings
ASM_LST = -save-temps=obj -fverbose-asm -Wa,-ahls=$(LST_DIR)/$(*F).lst

# Building rules
$(OBJ_DIR)/%.o : %.c
	$(CC) -c $(C_FLAGS) $(ASM_LST) -o $@ $<

$(OUT_DIR)/%.elf : 
	$(LD) -T $(LDSCRIPT) --entry $(ENTRY) $(LDFLAGS) -o $@ $^ $(LIBS)

# Targets
clean:
	rm -rf build


