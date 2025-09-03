# 0 "driver/plib_nvmctrl.c"
# 1 "/home/sebastian/projects/ASM-60//"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "driver/plib_nvmctrl.c"
# 50 "driver/plib_nvmctrl.c"
# 1 "/usr/include/newlib/string.h" 1 3
# 10 "/usr/include/newlib/string.h" 3
# 1 "/usr/include/newlib/_ansi.h" 1 3
# 10 "/usr/include/newlib/_ansi.h" 3
# 1 "/usr/include/newlib/nano/newlib.h" 1 3 4
# 10 "/usr/include/newlib/nano/newlib.h" 3 4
# 1 "/usr/include/newlib/_newlib_version.h" 1 3 4
# 11 "/usr/include/newlib/nano/newlib.h" 2 3 4
# 11 "/usr/include/newlib/_ansi.h" 2 3
# 1 "/usr/include/newlib/sys/config.h" 1 3



# 1 "/usr/include/newlib/machine/ieeefp.h" 1 3
# 5 "/usr/include/newlib/sys/config.h" 2 3
# 1 "/usr/include/newlib/sys/features.h" 1 3
# 6 "/usr/include/newlib/sys/config.h" 2 3
# 12 "/usr/include/newlib/_ansi.h" 2 3
# 11 "/usr/include/newlib/string.h" 2 3
# 1 "/usr/include/newlib/sys/reent.h" 1 3
# 13 "/usr/include/newlib/sys/reent.h" 3
# 1 "/usr/include/newlib/_ansi.h" 1 3
# 14 "/usr/include/newlib/sys/reent.h" 2 3
# 1 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stddef.h" 1 3 4
# 145 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stddef.h" 3 4

# 145 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stddef.h" 3 4
typedef int ptrdiff_t;
# 214 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stddef.h" 3 4
typedef unsigned int size_t;
# 329 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stddef.h" 3 4
typedef unsigned int wchar_t;
# 15 "/usr/include/newlib/sys/reent.h" 2 3
# 1 "/usr/include/newlib/sys/cdefs.h" 1 3
# 45 "/usr/include/newlib/sys/cdefs.h" 3
# 1 "/usr/include/newlib/machine/_default_types.h" 1 3
# 41 "/usr/include/newlib/machine/_default_types.h" 3
typedef signed char __int8_t;

typedef unsigned char __uint8_t;
# 55 "/usr/include/newlib/machine/_default_types.h" 3
typedef short int __int16_t;

typedef short unsigned int __uint16_t;
# 77 "/usr/include/newlib/machine/_default_types.h" 3
typedef long int __int32_t;

typedef long unsigned int __uint32_t;
# 103 "/usr/include/newlib/machine/_default_types.h" 3
typedef long long int __int64_t;

typedef long long unsigned int __uint64_t;
# 134 "/usr/include/newlib/machine/_default_types.h" 3
typedef signed char __int_least8_t;

typedef unsigned char __uint_least8_t;
# 160 "/usr/include/newlib/machine/_default_types.h" 3
typedef short int __int_least16_t;

typedef short unsigned int __uint_least16_t;
# 182 "/usr/include/newlib/machine/_default_types.h" 3
typedef long int __int_least32_t;

typedef long unsigned int __uint_least32_t;
# 200 "/usr/include/newlib/machine/_default_types.h" 3
typedef long long int __int_least64_t;

typedef long long unsigned int __uint_least64_t;
# 214 "/usr/include/newlib/machine/_default_types.h" 3
typedef long long int __intmax_t;







typedef long long unsigned int __uintmax_t;







typedef int __intptr_t;

typedef unsigned int __uintptr_t;
# 46 "/usr/include/newlib/sys/cdefs.h" 2 3

# 1 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stddef.h" 1 3 4
# 48 "/usr/include/newlib/sys/cdefs.h" 2 3
# 16 "/usr/include/newlib/sys/reent.h" 2 3
# 1 "/usr/include/newlib/sys/_types.h" 1 3
# 24 "/usr/include/newlib/sys/_types.h" 3
# 1 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stddef.h" 1 3 4
# 359 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stddef.h" 3 4
typedef unsigned int wint_t;
# 25 "/usr/include/newlib/sys/_types.h" 2 3


# 1 "/usr/include/newlib/machine/_types.h" 1 3
# 28 "/usr/include/newlib/sys/_types.h" 2 3


typedef long __blkcnt_t;



typedef long __blksize_t;



typedef __uint64_t __fsblkcnt_t;



typedef __uint32_t __fsfilcnt_t;



typedef long _off_t;





typedef int __pid_t;



typedef short __dev_t;



typedef unsigned short __uid_t;


typedef unsigned short __gid_t;



typedef __uint32_t __id_t;







typedef unsigned short __ino_t;
# 90 "/usr/include/newlib/sys/_types.h" 3
typedef __uint32_t __mode_t;





__extension__ typedef long long _off64_t;





typedef _off_t __off_t;


typedef _off64_t __loff_t;


typedef long __key_t;







typedef long _fpos_t;
# 131 "/usr/include/newlib/sys/_types.h" 3
typedef unsigned int __size_t;
# 147 "/usr/include/newlib/sys/_types.h" 3
typedef signed int _ssize_t;
# 158 "/usr/include/newlib/sys/_types.h" 3
typedef _ssize_t __ssize_t;



typedef struct
{
  int __count;
  union
  {
    wint_t __wch;
    unsigned char __wchb[4];
  } __value;
} _mbstate_t;




typedef void *_iconv_t;






typedef unsigned long __clock_t;






typedef __int_least64_t __time_t;





typedef unsigned long __clockid_t;


typedef long __daddr_t;



typedef unsigned long __timer_t;


typedef __uint8_t __sa_family_t;



typedef __uint32_t __socklen_t;


typedef int __nl_item;
typedef unsigned short __nlink_t;
typedef long __suseconds_t;
typedef unsigned long __useconds_t;







typedef __builtin_va_list __va_list;
# 17 "/usr/include/newlib/sys/reent.h" 2 3






typedef unsigned long __ULong;
# 35 "/usr/include/newlib/sys/reent.h" 3
# 1 "/usr/include/newlib/sys/lock.h" 1 3
# 11 "/usr/include/newlib/sys/lock.h" 3
typedef int _LOCK_T;
typedef int _LOCK_RECURSIVE_T;
# 36 "/usr/include/newlib/sys/reent.h" 2 3
typedef _LOCK_RECURSIVE_T _flock_t;







struct _reent;

struct __locale_t;






struct _Bigint
{
  struct _Bigint *_next;
  int _k, _maxwds, _sign, _wds;
  __ULong _x[1];
};


struct __tm
{
  int __tm_sec;
  int __tm_min;
  int __tm_hour;
  int __tm_mday;
  int __tm_mon;
  int __tm_year;
  int __tm_wday;
  int __tm_yday;
  int __tm_isdst;
};







struct _on_exit_args {
 void * _fnargs[32];
 void * _dso_handle[32];

 __ULong _fntypes;


 __ULong _is_cxa;
};


struct _atexit {
 struct _atexit *_next;
 int _ind;
 void (*_fns[32])(void);
        struct _on_exit_args * _on_exit_args_ptr;
};
# 116 "/usr/include/newlib/sys/reent.h" 3
struct __sbuf {
 unsigned char *_base;
 int _size;
};
# 153 "/usr/include/newlib/sys/reent.h" 3
struct __sFILE {
  unsigned char *_p;
  int _r;
  int _w;
  short _flags;
  short _file;
  struct __sbuf _bf;
  int _lbfsize;


  struct _reent *_data;



  void * _cookie;

  int (*_read) (struct _reent *, void *,
        char *, int);
  int (*_write) (struct _reent *, void *,
         const char *,
         int);
  _fpos_t (*_seek) (struct _reent *, void *, _fpos_t, int);
  int (*_close) (struct _reent *, void *);


  struct __sbuf _ub;
  unsigned char *_up;
  int _ur;


  unsigned char _ubuf[3];
  unsigned char _nbuf[1];


  struct __sbuf _lb;


  int _blksize;
  _off_t _offset;






  _flock_t _lock;

  _mbstate_t _mbstate;
  int _flags2;
};
# 270 "/usr/include/newlib/sys/reent.h" 3
typedef struct __sFILE __FILE;



extern __FILE __sf[3];

struct _glue
{
  struct _glue *_next;
  int _niobs;
  __FILE *_iobs;
};

extern struct _glue __sglue;
# 306 "/usr/include/newlib/sys/reent.h" 3
struct _rand48 {
  unsigned short _seed[3];
  unsigned short _mult[3];
  unsigned short _add;


  __extension__ unsigned long long _rand_next;

};
# 348 "/usr/include/newlib/sys/reent.h" 3
struct _mprec
{

  struct _Bigint *_result;
  int _result_k;
  struct _Bigint *_p5s;
  struct _Bigint **_freelist;
};


struct _misc_reent
{

  char *_strtok_last;
  _mbstate_t _mblen_state;
  _mbstate_t _wctomb_state;
  _mbstate_t _mbtowc_state;
  char _l64a_buf[8];
  int _getdate_err;
  _mbstate_t _mbrlen_state;
  _mbstate_t _mbrtowc_state;
  _mbstate_t _mbsrtowcs_state;
  _mbstate_t _wcrtomb_state;
  _mbstate_t _wcsrtombs_state;
};



struct _reent
{


  int _errno;




  __FILE *_stdin, *_stdout, *_stderr;

  int _inc;

  char *_emergency;





  struct __locale_t *_locale;

  struct _mprec *_mp;

  void (*__cleanup) (struct _reent *);

  int _gamma_signgam;


  int _cvtlen;
  char *_cvtbuf;

  struct _rand48 *_r48;
  struct __tm *_localtime_buf;
  char *_asctime_buf;


  void (** _sig_func)(int);







  __FILE *__sf;
  struct _misc_reent *_misc;
  char *_signal_buf;
};
# 459 "/usr/include/newlib/sys/reent.h" 3
# 1 "/usr/include/newlib/assert.h" 1 3
# 39 "/usr/include/newlib/assert.h" 3
void __assert (const char *, int, const char *)
     __attribute__ ((__noreturn__));
void __assert_func (const char *, int, const char *, const char *)
     __attribute__ ((__noreturn__));
# 460 "/usr/include/newlib/sys/reent.h" 2 3
# 782 "/usr/include/newlib/sys/reent.h" 3
extern struct _reent *_impure_ptr ;





extern struct _reent _impure_data ;
# 900 "/usr/include/newlib/sys/reent.h" 3
extern struct _atexit *__atexit;
extern struct _atexit __atexit0;

extern void (*__stdio_exit_handler) (void);

void _reclaim_reent (struct _reent *);

extern int _fwalk_sglue (struct _reent *, int (*)(struct _reent *, __FILE *),
    struct _glue *);
# 12 "/usr/include/newlib/string.h" 2 3





# 1 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stddef.h" 1 3 4
# 18 "/usr/include/newlib/string.h" 2 3
# 27 "/usr/include/newlib/string.h" 3


void * memchr (const void *, int, size_t);
int memcmp (const void *, const void *, size_t);
void * memcpy (void *restrict, const void *restrict, size_t);
void * memmove (void *, const void *, size_t);
void * memset (void *, int, size_t);
char *strcat (char *restrict, const char *restrict);
char *strchr (const char *, int);
int strcmp (const char *, const char *);
int strcoll (const char *, const char *);
char *strcpy (char *restrict, const char *restrict);
size_t strcspn (const char *, const char *);
char *strerror (int);
size_t strlen (const char *);
char *strncat (char *restrict, const char *restrict, size_t);
int strncmp (const char *, const char *, size_t);
char *strncpy (char *restrict, const char *restrict, size_t);
char *strpbrk (const char *, const char *);
char *strrchr (const char *, int);
size_t strspn (const char *, const char *);
char *strstr (const char *, const char *);

char *strtok (char *restrict, const char *restrict);

size_t strxfrm (char *restrict, const char *restrict, size_t);
# 86 "/usr/include/newlib/string.h" 3
char *_strdup_r (struct _reent *, const char *);



char *_strndup_r (struct _reent *, const char *, size_t);
# 112 "/usr/include/newlib/string.h" 3
char * _strerror_r (struct _reent *, int, int, int *);
# 175 "/usr/include/newlib/string.h" 3
# 1 "/usr/include/newlib/sys/string.h" 1 3
# 176 "/usr/include/newlib/string.h" 2 3


# 51 "driver/plib_nvmctrl.c" 2
# 1 "driver/plib_nvmctrl.h" 1
# 53 "driver/plib_nvmctrl.h"
# 1 "driver/device.h" 1
# 47 "driver/device.h"
 
# 47 "driver/device.h"
#pragma GCC diagnostic push

#pragma GCC diagnostic ignored "-Wnested-externs"

#pragma GCC diagnostic ignored "-Wsign-conversion"
#pragma GCC diagnostic ignored "-Wattributes"
#pragma GCC diagnostic ignored "-Wundef"






# 1 "driver/pic32cm2532le00048.h" 1
# 44 "driver/pic32cm2532le00048.h"
# 1 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stdint.h" 1 3 4
# 34 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stdint.h" 3 4

# 34 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stdint.h" 3 4
typedef signed char int8_t;


typedef short int int16_t;


typedef long int int32_t;


typedef long long int int64_t;


typedef unsigned char uint8_t;


typedef short unsigned int uint16_t;


typedef long unsigned int uint32_t;


typedef long long unsigned int uint64_t;




typedef signed char int_least8_t;
typedef short int int_least16_t;
typedef long int int_least32_t;
typedef long long int int_least64_t;
typedef unsigned char uint_least8_t;
typedef short unsigned int uint_least16_t;
typedef long unsigned int uint_least32_t;
typedef long long unsigned int uint_least64_t;



typedef int int_fast8_t;
typedef int int_fast16_t;
typedef int int_fast32_t;
typedef long long int int_fast64_t;
typedef unsigned int uint_fast8_t;
typedef unsigned int uint_fast16_t;
typedef unsigned int uint_fast32_t;
typedef long long unsigned int uint_fast64_t;




typedef int intptr_t;


typedef unsigned int uintptr_t;




typedef long long int intmax_t;
typedef long long unsigned int uintmax_t;
# 45 "driver/pic32cm2532le00048.h" 2
# 71 "driver/pic32cm2532le00048.h"

# 71 "driver/pic32cm2532le00048.h"
typedef enum IRQn
{

  Reset_IRQn = -15,
  NonMaskableInt_IRQn = -14,
  HardFault_IRQn = -13,
  SVCall_IRQn = -5,
  PendSV_IRQn = -2,
  SysTick_IRQn = -1,


  MCLK_IRQn = 0,
  OSC32KCTRL_IRQn = 0,
  OSCCTRL_IRQn = 0,
  PM_IRQn = 0,
  SUPC_IRQn = 0,
  WDT_IRQn = 1,
  RTC_IRQn = 2,
  EIC_EXTINT_0_IRQn = 3,
  EIC_EXTINT_1_IRQn = 4,
  EIC_EXTINT_2_IRQn = 5,
  EIC_EXTINT_3_IRQn = 6,
  EIC_EXTINT_4_IRQn = 7,
  EIC_EXTINT_5_IRQn = 8,
  EIC_EXTINT_6_IRQn = 9,
  EIC_EXTINT_7_IRQn = 10,
  EIC_OTHER_IRQn = 11,
  FREQM_IRQn = 12,
  NVMCTRL_IRQn = 13,
  DMAC_0_IRQn = 15,
  DMAC_1_IRQn = 16,
  DMAC_2_IRQn = 17,
  DMAC_3_IRQn = 18,
  DMAC_OTHER_IRQn = 19,
  USB_IRQn = 20,
  EVSYS_0_IRQn = 21,
  EVSYS_1_IRQn = 22,
  EVSYS_2_IRQn = 23,
  EVSYS_3_IRQn = 24,
  EVSYS_4_IRQn = 25,
  EVSYS_5_IRQn = 26,
  EVSYS_6_IRQn = 27,
  EVSYS_7_IRQn = 28,
  PAC_IRQn = 30,
  SERCOM0_0_IRQn = 31,
  SERCOM0_1_IRQn = 32,
  SERCOM0_2_IRQn = 33,
  SERCOM0_OTHER_IRQn = 34,
  SERCOM1_0_IRQn = 35,
  SERCOM1_1_IRQn = 36,
  SERCOM1_2_IRQn = 37,
  SERCOM1_OTHER_IRQn = 38,
  SERCOM2_0_IRQn = 39,
  SERCOM2_1_IRQn = 40,
  SERCOM2_2_IRQn = 41,
  SERCOM2_OTHER_IRQn = 42,
  SERCOM3_0_IRQn = 43,
  SERCOM3_1_IRQn = 44,
  SERCOM3_2_IRQn = 45,
  SERCOM3_OTHER_IRQn = 46,
  SERCOM4_0_IRQn = 47,
  SERCOM4_1_IRQn = 48,
  SERCOM4_2_IRQn = 49,
  SERCOM4_OTHER_IRQn = 50,
  SERCOM5_0_IRQn = 51,
  SERCOM5_1_IRQn = 52,
  SERCOM5_2_IRQn = 53,
  SERCOM5_OTHER_IRQn = 54,
  TC0_IRQn = 55,
  TC1_IRQn = 56,
  TC2_IRQn = 57,
  TCC0_IRQn = 58,
  TCC1_IRQn = 59,
  TCC2_IRQn = 60,
  TCC3_IRQn = 61,
  ADC_OTHER_IRQn = 62,
  ADC_RESRDY_IRQn = 63,
  AC_IRQn = 64,
  DAC_UNDERRUN_IRQn = 65,
  DAC_EMPTY_IRQn = 66,
  PTC_IRQn = 67,
  TRNG_IRQn = 68,
  I2S_IRQn = 69,
  TRAM_IRQn = 70,

  PERIPH_MAX_IRQn = 70
} IRQn_Type;



typedef struct _DeviceVectors
{

  void* pvStack;

  void* pfnReset_Handler;
  void* pfnNonMaskableInt_Handler;
  void* pfnHardFault_Handler;
  void* pvReservedC12;
  void* pvReservedC11;
  void* pvReservedC10;
  void* pvReservedC9;
  void* pvReservedC8;
  void* pvReservedC7;
  void* pvReservedC6;
  void* pfnSVCall_Handler;
  void* pvReservedC4;
  void* pvReservedC3;
  void* pfnPendSV_Handler;
  void* pfnSysTick_Handler;


  void* pfnSYSTEM_Handler;
  void* pfnWDT_Handler;
  void* pfnRTC_Handler;
  void* pfnEIC_EXTINT_0_Handler;
  void* pfnEIC_EXTINT_1_Handler;
  void* pfnEIC_EXTINT_2_Handler;
  void* pfnEIC_EXTINT_3_Handler;
  void* pfnEIC_EXTINT_4_Handler;
  void* pfnEIC_EXTINT_5_Handler;
  void* pfnEIC_EXTINT_6_Handler;
  void* pfnEIC_EXTINT_7_Handler;
  void* pfnEIC_OTHER_Handler;
  void* pfnFREQM_Handler;
  void* pfnNVMCTRL_Handler;
  void* pvReserved14;
  void* pfnDMAC_0_Handler;
  void* pfnDMAC_1_Handler;
  void* pfnDMAC_2_Handler;
  void* pfnDMAC_3_Handler;
  void* pfnDMAC_OTHER_Handler;
  void* pfnUSB_Handler;
  void* pfnEVSYS_0_Handler;
  void* pfnEVSYS_1_Handler;
  void* pfnEVSYS_2_Handler;
  void* pfnEVSYS_3_Handler;
  void* pfnEVSYS_4_Handler;
  void* pfnEVSYS_5_Handler;
  void* pfnEVSYS_6_Handler;
  void* pfnEVSYS_7_Handler;
  void* pvReserved29;
  void* pfnPAC_Handler;
  void* pfnSERCOM0_0_Handler;
  void* pfnSERCOM0_1_Handler;
  void* pfnSERCOM0_2_Handler;
  void* pfnSERCOM0_OTHER_Handler;
  void* pfnSERCOM1_0_Handler;
  void* pfnSERCOM1_1_Handler;
  void* pfnSERCOM1_2_Handler;
  void* pfnSERCOM1_OTHER_Handler;
  void* pfnSERCOM2_0_Handler;
  void* pfnSERCOM2_1_Handler;
  void* pfnSERCOM2_2_Handler;
  void* pfnSERCOM2_OTHER_Handler;
  void* pfnSERCOM3_0_Handler;
  void* pfnSERCOM3_1_Handler;
  void* pfnSERCOM3_2_Handler;
  void* pfnSERCOM3_OTHER_Handler;
  void* pfnSERCOM4_0_Handler;
  void* pfnSERCOM4_1_Handler;
  void* pfnSERCOM4_2_Handler;
  void* pfnSERCOM4_OTHER_Handler;
  void* pfnSERCOM5_0_Handler;
  void* pfnSERCOM5_1_Handler;
  void* pfnSERCOM5_2_Handler;
  void* pfnSERCOM5_OTHER_Handler;
  void* pfnTC0_Handler;
  void* pfnTC1_Handler;
  void* pfnTC2_Handler;
  void* pfnTCC0_Handler;
  void* pfnTCC1_Handler;
  void* pfnTCC2_Handler;
  void* pfnTCC3_Handler;
  void* pfnADC_OTHER_Handler;
  void* pfnADC_RESRDY_Handler;
  void* pfnAC_Handler;
  void* pfnDAC_UNDERRUN_Handler;
  void* pfnDAC_EMPTY_Handler;
  void* pfnPTC_Handler;
  void* pfnTRNG_Handler;
  void* pfnI2S_Handler;
  void* pfnTRAM_Handler;
} DeviceVectors;
# 353 "driver/pic32cm2532le00048.h"
# 1 "CMSIS/core_cm23.h" 1
# 30 "CMSIS/core_cm23.h"
#pragma GCC diagnostic ignored "-Wpedantic"
# 65 "CMSIS/core_cm23.h"
# 1 "CMSIS/cmsis_version.h" 1
# 66 "CMSIS/core_cm23.h" 2
# 117 "CMSIS/core_cm23.h"
# 1 "CMSIS/cmsis_compiler.h" 1
# 54 "CMSIS/cmsis_compiler.h"
# 1 "CMSIS/cmsis_gcc.h" 1
# 29 "CMSIS/cmsis_gcc.h"
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wsign-conversion"
#pragma GCC diagnostic ignored "-Wconversion"
#pragma GCC diagnostic ignored "-Wunused-parameter"
# 71 "CMSIS/cmsis_gcc.h"
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wpacked"
#pragma GCC diagnostic ignored "-Wattributes"
  struct __attribute__((packed)) T_UINT32 { uint32_t v; };
#pragma GCC diagnostic pop



#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wpacked"
#pragma GCC diagnostic ignored "-Wattributes"
  struct __attribute__((packed, aligned(1))) T_UINT16_WRITE { uint16_t v; };
#pragma GCC diagnostic pop



#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wpacked"
#pragma GCC diagnostic ignored "-Wattributes"
  struct __attribute__((packed, aligned(1))) T_UINT16_READ { uint16_t v; };
#pragma GCC diagnostic pop



#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wpacked"
#pragma GCC diagnostic ignored "-Wattributes"
  struct __attribute__((packed, aligned(1))) T_UINT32_WRITE { uint32_t v; };
#pragma GCC diagnostic pop



#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wpacked"
#pragma GCC diagnostic ignored "-Wattributes"
  struct __attribute__((packed, aligned(1))) T_UINT32_READ { uint32_t v; };
#pragma GCC diagnostic pop
# 131 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline __attribute__((__noreturn__)) void __cmsis_start(void)
{
  extern void _start(void) __attribute__((__noreturn__));

  typedef struct {
    uint32_t const* src;
    uint32_t* dest;
    uint32_t wlen;
  } __copy_table_t;

  typedef struct {
    uint32_t* dest;
    uint32_t wlen;
  } __zero_table_t;

  extern const __copy_table_t __copy_table_start__;
  extern const __copy_table_t __copy_table_end__;
  extern const __zero_table_t __zero_table_start__;
  extern const __zero_table_t __zero_table_end__;

  for (__copy_table_t const* pTable = &__copy_table_start__; pTable < &__copy_table_end__; ++pTable) {
    for(uint32_t i=0u; i<pTable->wlen; ++i) {
      pTable->dest[i] = pTable->src[i];
    }
  }

  for (__zero_table_t const* pTable = &__zero_table_start__; pTable < &__zero_table_end__; ++pTable) {
    for(uint32_t i=0u; i<pTable->wlen; ++i) {
      pTable->dest[i] = 0u;
    }
  }

  _start();
}
# 258 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline void __ISB(void)
{
  __asm volatile ("isb 0xF":::"memory");
}







__attribute__((always_inline)) static inline void __DSB(void)
{
  __asm volatile ("dsb 0xF":::"memory");
}







__attribute__((always_inline)) static inline void __DMB(void)
{
  __asm volatile ("dmb 0xF":::"memory");
}
# 292 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline uint32_t __REV(uint32_t value)
{

  return __builtin_bswap32(value);






}
# 311 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline uint32_t __REV16(uint32_t value)
{
  uint32_t result;

  __asm ("rev16 %0, %1" : "=l" (result) : "l" (value) );
  return result;
}
# 326 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline int16_t __REVSH(int16_t value)
{

  return (int16_t)__builtin_bswap16(value);






}
# 346 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline uint32_t __ROR(uint32_t op1, uint32_t op2)
{
  op2 %= 32U;
  if (op2 == 0U)
  {
    return op1;
  }
  return (op1 >> op2) | (op1 << (32U - op2));
}
# 373 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline uint32_t __RBIT(uint32_t value)
{
  uint32_t result;






  uint32_t s = (4U * 8U) - 1U;

  result = value;
  for (value >>= 1U; value != 0U; value >>= 1U)
  {
    result <<= 1U;
    result |= value & 1U;
    s--;
  }
  result <<= s;

  return result;
}
# 403 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline uint8_t __CLZ(uint32_t value)
{
# 414 "CMSIS/cmsis_gcc.h"
  if (value == 0U)
  {
    return 32U;
  }
  return __builtin_clz(value);
}
# 432 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline uint8_t __LDREXB(volatile uint8_t *addr)
{
    uint32_t result;


   __asm volatile ("ldrexb %0, %1" : "=r" (result) : "Q" (*addr) );






   return ((uint8_t) result);
}
# 454 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline uint16_t __LDREXH(volatile uint16_t *addr)
{
    uint32_t result;


   __asm volatile ("ldrexh %0, %1" : "=r" (result) : "Q" (*addr) );






   return ((uint16_t) result);
}
# 476 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline uint32_t __LDREXW(volatile uint32_t *addr)
{
    uint32_t result;

   __asm volatile ("ldrex %0, %1" : "=r" (result) : "Q" (*addr) );
   return(result);
}
# 493 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline uint32_t __STREXB(uint8_t value, volatile uint8_t *addr)
{
   uint32_t result;

   __asm volatile ("strexb %0, %2, %1" : "=&r" (result), "=Q" (*addr) : "r" ((uint32_t)value) );
   return(result);
}
# 510 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline uint32_t __STREXH(uint16_t value, volatile uint16_t *addr)
{
   uint32_t result;

   __asm volatile ("strexh %0, %2, %1" : "=&r" (result), "=Q" (*addr) : "r" ((uint32_t)value) );
   return(result);
}
# 527 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline uint32_t __STREXW(uint32_t value, volatile uint32_t *addr)
{
   uint32_t result;

   __asm volatile ("strex %0, %2, %1" : "=&r" (result), "=Q" (*addr) : "r" (value) );
   return(result);
}






__attribute__((always_inline)) static inline void __CLREX(void)
{
  __asm volatile ("clrex" ::: "memory");
}
# 707 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline int32_t __SSAT(int32_t val, uint32_t sat)
{
  if ((sat >= 1U) && (sat <= 32U))
  {
    const int32_t max = (int32_t)((1U << (sat - 1U)) - 1U);
    const int32_t min = -1 - max ;
    if (val > max)
    {
      return max;
    }
    else if (val < min)
    {
      return min;
    }
  }
  return val;
}
# 732 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline uint32_t __USAT(int32_t val, uint32_t sat)
{
  if (sat <= 31U)
  {
    const uint32_t max = ((1U << sat) - 1U);
    if (val > (int32_t)max)
    {
      return max;
    }
    else if (val < 0)
    {
      return 0U;
    }
  }
  return (uint32_t)val;
}
# 762 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline uint8_t __LDAB(volatile uint8_t *ptr)
{
    uint32_t result;

   __asm volatile ("ldab %0, %1" : "=r" (result) : "Q" (*ptr) : "memory" );
   return ((uint8_t) result);
}
# 777 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline uint16_t __LDAH(volatile uint16_t *ptr)
{
    uint32_t result;

   __asm volatile ("ldah %0, %1" : "=r" (result) : "Q" (*ptr) : "memory" );
   return ((uint16_t) result);
}
# 792 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline uint32_t __LDA(volatile uint32_t *ptr)
{
    uint32_t result;

   __asm volatile ("lda %0, %1" : "=r" (result) : "Q" (*ptr) : "memory" );
   return(result);
}
# 807 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline void __STLB(uint8_t value, volatile uint8_t *ptr)
{
   __asm volatile ("stlb %1, %0" : "=Q" (*ptr) : "r" ((uint32_t)value) : "memory" );
}
# 819 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline void __STLH(uint16_t value, volatile uint16_t *ptr)
{
   __asm volatile ("stlh %1, %0" : "=Q" (*ptr) : "r" ((uint32_t)value) : "memory" );
}
# 831 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline void __STL(uint32_t value, volatile uint32_t *ptr)
{
   __asm volatile ("stl %1, %0" : "=Q" (*ptr) : "r" ((uint32_t)value) : "memory" );
}
# 843 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline uint8_t __LDAEXB(volatile uint8_t *ptr)
{
    uint32_t result;

   __asm volatile ("ldaexb %0, %1" : "=r" (result) : "Q" (*ptr) : "memory" );
   return ((uint8_t) result);
}
# 858 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline uint16_t __LDAEXH(volatile uint16_t *ptr)
{
    uint32_t result;

   __asm volatile ("ldaexh %0, %1" : "=r" (result) : "Q" (*ptr) : "memory" );
   return ((uint16_t) result);
}
# 873 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline uint32_t __LDAEX(volatile uint32_t *ptr)
{
    uint32_t result;

   __asm volatile ("ldaex %0, %1" : "=r" (result) : "Q" (*ptr) : "memory" );
   return(result);
}
# 890 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline uint32_t __STLEXB(uint8_t value, volatile uint8_t *ptr)
{
   uint32_t result;

   __asm volatile ("stlexb %0, %2, %1" : "=&r" (result), "=Q" (*ptr) : "r" ((uint32_t)value) : "memory" );
   return(result);
}
# 907 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline uint32_t __STLEXH(uint16_t value, volatile uint16_t *ptr)
{
   uint32_t result;

   __asm volatile ("stlexh %0, %2, %1" : "=&r" (result), "=Q" (*ptr) : "r" ((uint32_t)value) : "memory" );
   return(result);
}
# 924 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline uint32_t __STLEX(uint32_t value, volatile uint32_t *ptr)
{
   uint32_t result;

   __asm volatile ("stlex %0, %2, %1" : "=&r" (result), "=Q" (*ptr) : "r" ((uint32_t)value) : "memory" );
   return(result);
}
# 949 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline void __enable_irq(void)
{
  __asm volatile ("cpsie i" : : : "memory");
}







__attribute__((always_inline)) static inline void __disable_irq(void)
{
  __asm volatile ("cpsid i" : : : "memory");
}







__attribute__((always_inline)) static inline uint32_t __get_CONTROL(void)
{
  uint32_t result;

  __asm volatile ("MRS %0, control" : "=r" (result) );
  return(result);
}
# 1001 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline void __set_CONTROL(uint32_t control)
{
  __asm volatile ("MSR control, %0" : : "r" (control) : "memory");
  __ISB();
}
# 1027 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline uint32_t __get_IPSR(void)
{
  uint32_t result;

  __asm volatile ("MRS %0, ipsr" : "=r" (result) );
  return(result);
}







__attribute__((always_inline)) static inline uint32_t __get_APSR(void)
{
  uint32_t result;

  __asm volatile ("MRS %0, apsr" : "=r" (result) );
  return(result);
}







__attribute__((always_inline)) static inline uint32_t __get_xPSR(void)
{
  uint32_t result;

  __asm volatile ("MRS %0, xpsr" : "=r" (result) );
  return(result);
}







__attribute__((always_inline)) static inline uint32_t __get_PSP(void)
{
  uint32_t result;

  __asm volatile ("MRS %0, psp" : "=r" (result) );
  return(result);
}
# 1099 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline void __set_PSP(uint32_t topOfProcStack)
{
  __asm volatile ("MSR psp, %0" : : "r" (topOfProcStack) : );
}
# 1123 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline uint32_t __get_MSP(void)
{
  uint32_t result;

  __asm volatile ("MRS %0, msp" : "=r" (result) );
  return(result);
}
# 1153 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline void __set_MSP(uint32_t topOfMainStack)
{
  __asm volatile ("MSR msp, %0" : : "r" (topOfMainStack) : );
}
# 1204 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline uint32_t __get_PRIMASK(void)
{
  uint32_t result;

  __asm volatile ("MRS %0, primask" : "=r" (result) );
  return(result);
}
# 1234 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline void __set_PRIMASK(uint32_t priMask)
{
  __asm volatile ("MSR primask, %0" : : "r" (priMask) : "memory");
}
# 1414 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline uint32_t __get_PSPLIM(void)
{



  return 0U;





}
# 1459 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline void __set_PSPLIM(uint32_t ProcStackPtrLimit)
{



  (void)ProcStackPtrLimit;



}
# 1501 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline uint32_t __get_MSPLIM(void)
{



  return 0U;





}
# 1547 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline void __set_MSPLIM(uint32_t MainStackPtrLimit)
{



  (void)MainStackPtrLimit;



}
# 1588 "CMSIS/cmsis_gcc.h"
__attribute__((always_inline)) static inline uint32_t __get_FPSCR(void)
{
# 1604 "CMSIS/cmsis_gcc.h"
  return(0U);

}







__attribute__((always_inline)) static inline void __set_FPSCR(uint32_t fpscr)
{
# 1627 "CMSIS/cmsis_gcc.h"
  (void)fpscr;

}
# 2209 "CMSIS/cmsis_gcc.h"
#pragma GCC diagnostic pop
# 55 "CMSIS/cmsis_compiler.h" 2
# 118 "CMSIS/core_cm23.h" 2
# 235 "CMSIS/core_cm23.h"
typedef union
{
  struct
  {
    uint32_t _reserved0:28;
    uint32_t V:1;
    uint32_t C:1;
    uint32_t Z:1;
    uint32_t N:1;
  } b;
  uint32_t w;
} APSR_Type;
# 265 "CMSIS/core_cm23.h"
typedef union
{
  struct
  {
    uint32_t ISR:9;
    uint32_t _reserved0:23;
  } b;
  uint32_t w;
} IPSR_Type;
# 283 "CMSIS/core_cm23.h"
typedef union
{
  struct
  {
    uint32_t ISR:9;
    uint32_t _reserved0:15;
    uint32_t T:1;
    uint32_t _reserved1:3;
    uint32_t V:1;
    uint32_t C:1;
    uint32_t Z:1;
    uint32_t N:1;
  } b;
  uint32_t w;
} xPSR_Type;
# 322 "CMSIS/core_cm23.h"
typedef union
{
  struct
  {
    uint32_t nPRIV:1;
    uint32_t SPSEL:1;
    uint32_t _reserved1:30;
  } b;
  uint32_t w;
} CONTROL_Type;
# 353 "CMSIS/core_cm23.h"
typedef struct
{
  volatile uint32_t ISER[16U];
        uint32_t RESERVED0[16U];
  volatile uint32_t ICER[16U];
        uint32_t RSERVED1[16U];
  volatile uint32_t ISPR[16U];
        uint32_t RESERVED2[16U];
  volatile uint32_t ICPR[16U];
        uint32_t RESERVED3[16U];
  volatile uint32_t IABR[16U];
        uint32_t RESERVED4[16U];
  volatile uint32_t ITNS[16U];
        uint32_t RESERVED5[16U];
  volatile uint32_t IPR[124U];
} NVIC_Type;
# 383 "CMSIS/core_cm23.h"
typedef struct
{
  volatile const uint32_t CPUID;
  volatile uint32_t ICSR;

  volatile uint32_t VTOR;



  volatile uint32_t AIRCR;
  volatile uint32_t SCR;
  volatile uint32_t CCR;
        uint32_t RESERVED1;
  volatile uint32_t SHPR[2U];
  volatile uint32_t SHCSR;
} SCB_Type;
# 560 "CMSIS/core_cm23.h"
typedef struct
{
  volatile uint32_t CTRL;
  volatile uint32_t LOAD;
  volatile uint32_t VAL;
  volatile const uint32_t CALIB;
} SysTick_Type;
# 612 "CMSIS/core_cm23.h"
typedef struct
{
  volatile uint32_t CTRL;
        uint32_t RESERVED0[6U];
  volatile const uint32_t PCSR;
  volatile uint32_t COMP0;
        uint32_t RESERVED1[1U];
  volatile uint32_t FUNCTION0;
        uint32_t RESERVED2[1U];
  volatile uint32_t COMP1;
        uint32_t RESERVED3[1U];
  volatile uint32_t FUNCTION1;
        uint32_t RESERVED4[1U];
  volatile uint32_t COMP2;
        uint32_t RESERVED5[1U];
  volatile uint32_t FUNCTION2;
        uint32_t RESERVED6[1U];
  volatile uint32_t COMP3;
        uint32_t RESERVED7[1U];
  volatile uint32_t FUNCTION3;
        uint32_t RESERVED8[1U];
  volatile uint32_t COMP4;
        uint32_t RESERVED9[1U];
  volatile uint32_t FUNCTION4;
        uint32_t RESERVED10[1U];
  volatile uint32_t COMP5;
        uint32_t RESERVED11[1U];
  volatile uint32_t FUNCTION5;
        uint32_t RESERVED12[1U];
  volatile uint32_t COMP6;
        uint32_t RESERVED13[1U];
  volatile uint32_t FUNCTION6;
        uint32_t RESERVED14[1U];
  volatile uint32_t COMP7;
        uint32_t RESERVED15[1U];
  volatile uint32_t FUNCTION7;
        uint32_t RESERVED16[1U];
  volatile uint32_t COMP8;
        uint32_t RESERVED17[1U];
  volatile uint32_t FUNCTION8;
        uint32_t RESERVED18[1U];
  volatile uint32_t COMP9;
        uint32_t RESERVED19[1U];
  volatile uint32_t FUNCTION9;
        uint32_t RESERVED20[1U];
  volatile uint32_t COMP10;
        uint32_t RESERVED21[1U];
  volatile uint32_t FUNCTION10;
        uint32_t RESERVED22[1U];
  volatile uint32_t COMP11;
        uint32_t RESERVED23[1U];
  volatile uint32_t FUNCTION11;
        uint32_t RESERVED24[1U];
  volatile uint32_t COMP12;
        uint32_t RESERVED25[1U];
  volatile uint32_t FUNCTION12;
        uint32_t RESERVED26[1U];
  volatile uint32_t COMP13;
        uint32_t RESERVED27[1U];
  volatile uint32_t FUNCTION13;
        uint32_t RESERVED28[1U];
  volatile uint32_t COMP14;
        uint32_t RESERVED29[1U];
  volatile uint32_t FUNCTION14;
        uint32_t RESERVED30[1U];
  volatile uint32_t COMP15;
        uint32_t RESERVED31[1U];
  volatile uint32_t FUNCTION15;
} DWT_Type;
# 727 "CMSIS/core_cm23.h"
typedef struct
{
  volatile const uint32_t SSPSR;
  volatile uint32_t CSPSR;
        uint32_t RESERVED0[2U];
  volatile uint32_t ACPR;
        uint32_t RESERVED1[55U];
  volatile uint32_t SPPR;
        uint32_t RESERVED2[131U];
  volatile const uint32_t FFSR;
  volatile uint32_t FFCR;
  volatile uint32_t PSCR;
        uint32_t RESERVED3[759U];
  volatile const uint32_t TRIGGER;
  volatile const uint32_t ITFTTD0;
  volatile uint32_t ITATBCTR2;
        uint32_t RESERVED4[1U];
  volatile const uint32_t ITATBCTR0;
  volatile const uint32_t ITFTTD1;
  volatile uint32_t ITCTRL;
        uint32_t RESERVED5[39U];
  volatile uint32_t CLAIMSET;
  volatile uint32_t CLAIMCLR;
        uint32_t RESERVED7[8U];
  volatile const uint32_t DEVID;
  volatile const uint32_t DEVTYPE;
} TPI_Type;
# 901 "CMSIS/core_cm23.h"
typedef struct
{
  volatile const uint32_t TYPE;
  volatile uint32_t CTRL;
  volatile uint32_t RNR;
  volatile uint32_t RBAR;
  volatile uint32_t RLAR;
        uint32_t RESERVED0[7U];
  union {
  volatile uint32_t MAIR[2];
  struct {
  volatile uint32_t MAIR0;
  volatile uint32_t MAIR1;
  };
  };
} MPU_Type;
# 1066 "CMSIS/core_cm23.h"
typedef struct
{
  volatile uint32_t DHCSR;
  volatile uint32_t DCRSR;
  volatile uint32_t DCRDR;
  volatile uint32_t DEMCR;
        uint32_t RESERVED0[1U];
  volatile uint32_t DAUTHCTRL;
  volatile uint32_t DSCSR;
} CoreDebug_Type;
# 1167 "CMSIS/core_cm23.h"
typedef struct
{
  volatile uint32_t DHCSR;
  volatile uint32_t DCRSR;
  volatile uint32_t DCRDR;
  volatile uint32_t DEMCR;
        uint32_t RESERVED0[1U];
  volatile uint32_t DAUTHCTRL;
  volatile uint32_t DSCSR;
} DCB_Type;
# 1279 "CMSIS/core_cm23.h"
typedef struct
{
  volatile uint32_t DLAR;
  volatile const uint32_t DLSR;
  volatile const uint32_t DAUTHSTATUS;
  volatile const uint32_t DDEVARCH;
  volatile const uint32_t DDEVTYPE;
} DIB_Type;
# 1524 "CMSIS/core_cm23.h"
static inline void __NVIC_EnableIRQ(IRQn_Type IRQn)
{
  if ((int32_t)(IRQn) >= 0)
  {
    __asm volatile("":::"memory");
    ((NVIC_Type *) ((0xE000E000UL) + 0x0100UL) )->ISER[(((uint32_t)IRQn) >> 5UL)] = (uint32_t)(1UL << (((uint32_t)IRQn) & 0x1FUL));
    __asm volatile("":::"memory");
  }
}
# 1543 "CMSIS/core_cm23.h"
static inline uint32_t __NVIC_GetEnableIRQ(IRQn_Type IRQn)
{
  if ((int32_t)(IRQn) >= 0)
  {
    return((uint32_t)(((((NVIC_Type *) ((0xE000E000UL) + 0x0100UL) )->ISER[(((uint32_t)IRQn) >> 5UL)] & (1UL << (((uint32_t)IRQn) & 0x1FUL))) != 0UL) ? 1UL : 0UL));
  }
  else
  {
    return(0U);
  }
}
# 1562 "CMSIS/core_cm23.h"
static inline void __NVIC_DisableIRQ(IRQn_Type IRQn)
{
  if ((int32_t)(IRQn) >= 0)
  {
    ((NVIC_Type *) ((0xE000E000UL) + 0x0100UL) )->ICER[(((uint32_t)IRQn) >> 5UL)] = (uint32_t)(1UL << (((uint32_t)IRQn) & 0x1FUL));
    __DSB();
    __ISB();
  }
}
# 1581 "CMSIS/core_cm23.h"
static inline uint32_t __NVIC_GetPendingIRQ(IRQn_Type IRQn)
{
  if ((int32_t)(IRQn) >= 0)
  {
    return((uint32_t)(((((NVIC_Type *) ((0xE000E000UL) + 0x0100UL) )->ISPR[(((uint32_t)IRQn) >> 5UL)] & (1UL << (((uint32_t)IRQn) & 0x1FUL))) != 0UL) ? 1UL : 0UL));
  }
  else
  {
    return(0U);
  }
}
# 1600 "CMSIS/core_cm23.h"
static inline void __NVIC_SetPendingIRQ(IRQn_Type IRQn)
{
  if ((int32_t)(IRQn) >= 0)
  {
    ((NVIC_Type *) ((0xE000E000UL) + 0x0100UL) )->ISPR[(((uint32_t)IRQn) >> 5UL)] = (uint32_t)(1UL << (((uint32_t)IRQn) & 0x1FUL));
  }
}
# 1615 "CMSIS/core_cm23.h"
static inline void __NVIC_ClearPendingIRQ(IRQn_Type IRQn)
{
  if ((int32_t)(IRQn) >= 0)
  {
    ((NVIC_Type *) ((0xE000E000UL) + 0x0100UL) )->ICPR[(((uint32_t)IRQn) >> 5UL)] = (uint32_t)(1UL << (((uint32_t)IRQn) & 0x1FUL));
  }
}
# 1632 "CMSIS/core_cm23.h"
static inline uint32_t __NVIC_GetActive(IRQn_Type IRQn)
{
  if ((int32_t)(IRQn) >= 0)
  {
    return((uint32_t)(((((NVIC_Type *) ((0xE000E000UL) + 0x0100UL) )->IABR[(((uint32_t)IRQn) >> 5UL)] & (1UL << (((uint32_t)IRQn) & 0x1FUL))) != 0UL) ? 1UL : 0UL));
  }
  else
  {
    return(0U);
  }
}
# 1721 "CMSIS/core_cm23.h"
static inline void __NVIC_SetPriority(IRQn_Type IRQn, uint32_t priority)
{
  if ((int32_t)(IRQn) >= 0)
  {
    ((NVIC_Type *) ((0xE000E000UL) + 0x0100UL) )->IPR[( (((uint32_t)(int32_t)(IRQn)) >> 2UL) )] = ((uint32_t)(((NVIC_Type *) ((0xE000E000UL) + 0x0100UL) )->IPR[( (((uint32_t)(int32_t)(IRQn)) >> 2UL) )] & ~(0xFFUL << ( ((((uint32_t)(int32_t)(IRQn)) ) & 0x03UL) * 8UL))) |
       (((priority << (8U - 2)) & (uint32_t)0xFFUL) << ( ((((uint32_t)(int32_t)(IRQn)) ) & 0x03UL) * 8UL)));
  }
  else
  {
    ((SCB_Type *) ((0xE000E000UL) + 0x0D00UL) )->SHPR[( (((((uint32_t)(int32_t)(IRQn)) & 0x0FUL)-8UL) >> 2UL) )] = ((uint32_t)(((SCB_Type *) ((0xE000E000UL) + 0x0D00UL) )->SHPR[( (((((uint32_t)(int32_t)(IRQn)) & 0x0FUL)-8UL) >> 2UL) )] & ~(0xFFUL << ( ((((uint32_t)(int32_t)(IRQn)) ) & 0x03UL) * 8UL))) |
       (((priority << (8U - 2)) & (uint32_t)0xFFUL) << ( ((((uint32_t)(int32_t)(IRQn)) ) & 0x03UL) * 8UL)));
  }
}
# 1745 "CMSIS/core_cm23.h"
static inline uint32_t __NVIC_GetPriority(IRQn_Type IRQn)
{

  if ((int32_t)(IRQn) >= 0)
  {
    return((uint32_t)(((((NVIC_Type *) ((0xE000E000UL) + 0x0100UL) )->IPR[ ( (((uint32_t)(int32_t)(IRQn)) >> 2UL) )] >> ( ((((uint32_t)(int32_t)(IRQn)) ) & 0x03UL) * 8UL) ) & (uint32_t)0xFFUL) >> (8U - 2)));
  }
  else
  {
    return((uint32_t)(((((SCB_Type *) ((0xE000E000UL) + 0x0D00UL) )->SHPR[( (((((uint32_t)(int32_t)(IRQn)) & 0x0FUL)-8UL) >> 2UL) )] >> ( ((((uint32_t)(int32_t)(IRQn)) ) & 0x03UL) * 8UL) ) & (uint32_t)0xFFUL) >> (8U - 2)));
  }
}
# 1770 "CMSIS/core_cm23.h"
static inline uint32_t NVIC_EncodePriority (uint32_t PriorityGroup, uint32_t PreemptPriority, uint32_t SubPriority)
{
  uint32_t PriorityGroupTmp = (PriorityGroup & (uint32_t)0x07UL);
  uint32_t PreemptPriorityBits;
  uint32_t SubPriorityBits;

  PreemptPriorityBits = ((7UL - PriorityGroupTmp) > (uint32_t)(2)) ? (uint32_t)(2) : (uint32_t)(7UL - PriorityGroupTmp);
  SubPriorityBits = ((PriorityGroupTmp + (uint32_t)(2)) < (uint32_t)7UL) ? (uint32_t)0UL : (uint32_t)((PriorityGroupTmp - 7UL) + (uint32_t)(2));

  return (
           ((PreemptPriority & (uint32_t)((1UL << (PreemptPriorityBits)) - 1UL)) << SubPriorityBits) |
           ((SubPriority & (uint32_t)((1UL << (SubPriorityBits )) - 1UL)))
         );
}
# 1797 "CMSIS/core_cm23.h"
static inline void NVIC_DecodePriority (uint32_t Priority, uint32_t PriorityGroup, uint32_t* const pPreemptPriority, uint32_t* const pSubPriority)
{
  uint32_t PriorityGroupTmp = (PriorityGroup & (uint32_t)0x07UL);
  uint32_t PreemptPriorityBits;
  uint32_t SubPriorityBits;

  PreemptPriorityBits = ((7UL - PriorityGroupTmp) > (uint32_t)(2)) ? (uint32_t)(2) : (uint32_t)(7UL - PriorityGroupTmp);
  SubPriorityBits = ((PriorityGroupTmp + (uint32_t)(2)) < (uint32_t)7UL) ? (uint32_t)0UL : (uint32_t)((PriorityGroupTmp - 7UL) + (uint32_t)(2));

  *pPreemptPriority = (Priority >> SubPriorityBits) & (uint32_t)((1UL << (PreemptPriorityBits)) - 1UL);
  *pSubPriority = (Priority ) & (uint32_t)((1UL << (SubPriorityBits )) - 1UL);
}
# 1821 "CMSIS/core_cm23.h"
static inline void __NVIC_SetVector(IRQn_Type IRQn, uint32_t vector)
{

  uint32_t *vectors = (uint32_t *)((SCB_Type *) ((0xE000E000UL) + 0x0D00UL) )->VTOR;



  vectors[(int32_t)IRQn + 16] = vector;
  __DSB();
}
# 1841 "CMSIS/core_cm23.h"
static inline uint32_t __NVIC_GetVector(IRQn_Type IRQn)
{

  uint32_t *vectors = (uint32_t *)((SCB_Type *) ((0xE000E000UL) + 0x0D00UL) )->VTOR;



  return vectors[(int32_t)IRQn + 16];
}






__attribute__((__noreturn__)) static inline void __NVIC_SystemReset(void)
{
  __DSB();

  ((SCB_Type *) ((0xE000E000UL) + 0x0D00UL) )->AIRCR = ((0x5FAUL << 16U) |
                 (1UL << 2U));
  __DSB();

  for(;;)
  {
    __asm volatile ("nop");
  }
}
# 2046 "CMSIS/core_cm23.h"
# 1 "CMSIS/mpu_armv8.h" 1
# 122 "CMSIS/mpu_armv8.h"
typedef struct {
  uint32_t RBAR;
  uint32_t RLAR;
} ARM_MPU_Region_t;




static inline void ARM_MPU_Enable(uint32_t MPU_Control)
{
  __DMB();
  ((MPU_Type *) ((0xE000E000UL) + 0x0D90UL) )->CTRL = MPU_Control | (1UL );



  __DSB();
  __ISB();
}



static inline void ARM_MPU_Disable(void)
{
  __DMB();



  ((MPU_Type *) ((0xE000E000UL) + 0x0D90UL) )->CTRL &= ~(1UL );
  __DSB();
  __ISB();
}
# 188 "CMSIS/mpu_armv8.h"
static inline void ARM_MPU_SetMemAttrEx(MPU_Type* mpu, uint8_t idx, uint8_t attr)
{
  const uint8_t reg = idx / 4U;
  const uint32_t pos = ((idx % 4U) * 8U);
  const uint32_t mask = 0xFFU << pos;

  if (reg >= (sizeof(mpu->MAIR) / sizeof(mpu->MAIR[0]))) {
    return;
  }

  mpu->MAIR[reg] = ((mpu->MAIR[reg] & ~mask) | ((attr << pos) & mask));
}





static inline void ARM_MPU_SetMemAttr(uint8_t idx, uint8_t attr)
{
  ARM_MPU_SetMemAttrEx(((MPU_Type *) ((0xE000E000UL) + 0x0D90UL) ), idx, attr);
}
# 225 "CMSIS/mpu_armv8.h"
static inline void ARM_MPU_ClrRegionEx(MPU_Type* mpu, uint32_t rnr)
{
  mpu->RNR = rnr;
  mpu->RLAR = 0U;
}




static inline void ARM_MPU_ClrRegion(uint32_t rnr)
{
  ARM_MPU_ClrRegionEx(((MPU_Type *) ((0xE000E000UL) + 0x0D90UL) ), rnr);
}
# 255 "CMSIS/mpu_armv8.h"
static inline void ARM_MPU_SetRegionEx(MPU_Type* mpu, uint32_t rnr, uint32_t rbar, uint32_t rlar)
{
  mpu->RNR = rnr;
  mpu->RBAR = rbar;
  mpu->RLAR = rlar;
}






static inline void ARM_MPU_SetRegion(uint32_t rnr, uint32_t rbar, uint32_t rlar)
{
  ARM_MPU_SetRegionEx(((MPU_Type *) ((0xE000E000UL) + 0x0D90UL) ), rnr, rbar, rlar);
}
# 289 "CMSIS/mpu_armv8.h"
static inline void ARM_MPU_OrderedMemcpy(volatile uint32_t* dst, const uint32_t* 
# 289 "CMSIS/mpu_armv8.h" 3
                                                                                  restrict 
# 289 "CMSIS/mpu_armv8.h"
                                                                                             src, uint32_t len)
{
  uint32_t i;
  for (i = 0U; i < len; ++i)
  {
    dst[i] = src[i];
  }
}







static inline void ARM_MPU_LoadEx(MPU_Type* mpu, uint32_t rnr, ARM_MPU_Region_t const* table, uint32_t cnt)
{
  const uint32_t rowWordSize = sizeof(ARM_MPU_Region_t)/4U;
  if (cnt == 1U) {
    mpu->RNR = rnr;
    ARM_MPU_OrderedMemcpy(&(mpu->RBAR), &(table->RBAR), rowWordSize);
  } else {
    uint32_t rnrBase = rnr & ~(1U -1U);
    uint32_t rnrOffset = rnr % 1U;

    mpu->RNR = rnrBase;
    while ((rnrOffset + cnt) > 1U) {
      uint32_t c = 1U - rnrOffset;
      ARM_MPU_OrderedMemcpy(&(mpu->RBAR)+(rnrOffset*2U), &(table->RBAR), c*rowWordSize);
      table += c;
      cnt -= c;
      rnrOffset = 0U;
      rnrBase += 1U;
      mpu->RNR = rnrBase;
    }

    ARM_MPU_OrderedMemcpy(&(mpu->RBAR)+(rnrOffset*2U), &(table->RBAR), cnt*rowWordSize);
  }
}






static inline void ARM_MPU_Load(uint32_t rnr, ARM_MPU_Region_t const* table, uint32_t cnt)
{
  ARM_MPU_LoadEx(((MPU_Type *) ((0xE000E000UL) + 0x0D90UL) ), rnr, table, cnt);
}
# 2047 "CMSIS/core_cm23.h" 2
# 2066 "CMSIS/core_cm23.h"
static inline uint32_t SCB_GetFPUType(void)
{
    return 0U;
}
# 2127 "CMSIS/core_cm23.h"
static inline void DCB_SetAuthCtrl(uint32_t value)
{
    __DSB();
    __ISB();
    ((DCB_Type *) (0xE000EDF0UL) )->DAUTHCTRL = value;
    __DSB();
    __ISB();
}







static inline uint32_t DCB_GetAuthCtrl(void)
{
    return (((DCB_Type *) (0xE000EDF0UL) )->DAUTHCTRL);
}
# 2194 "CMSIS/core_cm23.h"
static inline uint32_t DIB_GetAuthStatus(void)
{
    return (((DIB_Type *) (0xE000EFB0UL) )->DAUTHSTATUS);
}
# 2238 "CMSIS/core_cm23.h"
static inline uint32_t SysTick_Config(uint32_t ticks)
{
  if ((ticks - 1UL) > (0xFFFFFFUL ))
  {
    return (1UL);
  }

  ((SysTick_Type *) ((0xE000E000UL) + 0x0010UL) )->LOAD = (uint32_t)(ticks - 1UL);
  __NVIC_SetPriority (SysTick_IRQn, (1UL << 2) - 1UL);
  ((SysTick_Type *) ((0xE000E000UL) + 0x0010UL) )->VAL = 0UL;
  ((SysTick_Type *) ((0xE000E000UL) + 0x0010UL) )->CTRL = (1UL << 2U) |
                   (1UL << 1U) |
                   (1UL );
  return (0UL);
}
# 354 "driver/pic32cm2532le00048.h" 2







# 1 "driver/component/ac.h" 1
# 500 "driver/component/ac.h"
typedef struct
{
  volatile uint8_t AC_CTRLA;
  volatile uint8_t AC_CTRLB;
  volatile uint16_t AC_EVCTRL;
  volatile uint8_t AC_INTENCLR;
  volatile uint8_t AC_INTENSET;
  volatile uint8_t AC_INTFLAG;
  volatile const uint8_t AC_STATUSA;
  volatile const uint8_t AC_STATUSB;
  volatile uint8_t AC_DBGCTRL;
  volatile uint8_t AC_WINCTRL;
  volatile const uint8_t Reserved1[0x01];
  volatile uint8_t AC_SCALER[4];
  volatile uint32_t AC_COMPCTRL[4];
  volatile const uint32_t AC_SYNCBUSY;
} ac_registers_t;
# 362 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/adc.h" 1
# 508 "driver/component/adc.h"
typedef struct
{
  volatile uint8_t ADC_CTRLA;
  volatile uint8_t ADC_CTRLB;
  volatile uint8_t ADC_REFCTRL;
  volatile uint8_t ADC_EVCTRL;
  volatile uint8_t ADC_INTENCLR;
  volatile uint8_t ADC_INTENSET;
  volatile uint8_t ADC_INTFLAG;
  volatile const uint8_t ADC_SEQSTATUS;
  volatile uint16_t ADC_INPUTCTRL;
  volatile uint16_t ADC_CTRLC;
  volatile uint8_t ADC_AVGCTRL;
  volatile uint8_t ADC_SAMPCTRL;
  volatile uint16_t ADC_WINLT;
  volatile uint16_t ADC_WINUT;
  volatile uint16_t ADC_GAINCORR;
  volatile uint16_t ADC_OFFSETCORR;
  volatile const uint8_t Reserved1[0x02];
  volatile uint8_t ADC_SWTRIG;
  volatile const uint8_t Reserved2[0x03];
  volatile uint8_t ADC_DBGCTRL;
  volatile const uint8_t Reserved3[0x03];
  volatile const uint16_t ADC_SYNCBUSY;
  volatile const uint8_t Reserved4[0x02];
  volatile const uint16_t ADC_RESULT;
  volatile const uint8_t Reserved5[0x02];
  volatile uint32_t ADC_SEQCTRL;
  volatile uint16_t ADC_CALIB;
} adc_registers_t;
# 363 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/ccl.h" 1
# 215 "driver/component/ccl.h"
typedef struct
{
  volatile uint8_t CCL_CTRL;
  volatile const uint8_t Reserved1[0x03];
  volatile uint8_t CCL_SEQCTRL[2];
  volatile const uint8_t Reserved2[0x02];
  volatile uint32_t CCL_LUTCTRL[4];
} ccl_registers_t;
# 364 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/dac.h" 1
# 328 "driver/component/dac.h"
typedef struct
{
  volatile uint8_t DAC_CTRLA;
  volatile uint8_t DAC_CTRLB;
  volatile uint8_t DAC_EVCTRL;
  volatile const uint8_t Reserved1[0x01];
  volatile uint8_t DAC_INTENCLR;
  volatile uint8_t DAC_INTENSET;
  volatile uint8_t DAC_INTFLAG;
  volatile const uint8_t DAC_STATUS;
  volatile const uint32_t DAC_SYNCBUSY;
  volatile uint16_t DAC_DACCTRL[2];
  volatile uint16_t DAC_DATA[2];
  volatile uint16_t DAC_DATABUF[2];
  volatile uint8_t DAC_DBGCTRL;
} dac_registers_t;
# 365 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/dmac.h" 1
# 923 "driver/component/dmac.h"
typedef struct
{
  volatile uint16_t DMAC_BTCTRL;
  volatile uint16_t DMAC_BTCNT;
  volatile uint32_t DMAC_SRCADDR;
  volatile uint32_t DMAC_DSTADDR;
  volatile uint32_t DMAC_DESCADDR;
} dmac_descriptor_registers_t

  __attribute__ ((aligned (8)))

;


typedef struct
{
  volatile uint16_t DMAC_CTRL;
  volatile uint16_t DMAC_CRCCTRL;
  volatile uint32_t DMAC_CRCDATAIN;
  volatile uint32_t DMAC_CRCCHKSUM;
  volatile uint8_t DMAC_CRCSTATUS;
  volatile uint8_t DMAC_DBGCTRL;
  volatile uint8_t DMAC_QOSCTRL;
  volatile const uint8_t Reserved1[0x01];
  volatile uint32_t DMAC_SWTRIGCTRL;
  volatile uint32_t DMAC_PRICTRL0;
  volatile const uint8_t Reserved2[0x08];
  volatile uint16_t DMAC_INTPEND;
  volatile const uint8_t Reserved3[0x02];
  volatile const uint32_t DMAC_INTSTATUS;
  volatile const uint32_t DMAC_BUSYCH;
  volatile const uint32_t DMAC_PENDCH;
  volatile const uint32_t DMAC_ACTIVE;
  volatile uint32_t DMAC_BASEADDR;
  volatile uint32_t DMAC_WRBADDR;
  volatile const uint8_t Reserved4[0x03];
  volatile uint8_t DMAC_CHID;
  volatile uint8_t DMAC_CHCTRLA;
  volatile const uint8_t Reserved5[0x03];
  volatile uint32_t DMAC_CHCTRLB;
  volatile const uint8_t Reserved6[0x04];
  volatile uint8_t DMAC_CHINTENCLR;
  volatile uint8_t DMAC_CHINTENSET;
  volatile uint8_t DMAC_CHINTFLAG;
  volatile const uint8_t DMAC_CHSTATUS;
} dmac_registers_t;
# 366 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/dsu.h" 1
# 416 "driver/component/dsu.h"
typedef struct
{
  volatile uint8_t DSU_CTRL;
  volatile uint8_t DSU_STATUSA;
  volatile const uint8_t DSU_STATUSB;
  volatile const uint8_t Reserved1[0x01];
  volatile uint32_t DSU_ADDR;
  volatile uint32_t DSU_LENGTH;
  volatile uint32_t DSU_DATA;
  volatile uint32_t DSU_DCC[2];
  volatile const uint32_t DSU_DID;
  volatile uint32_t DSU_CFG;
  volatile uint32_t DSU_BCC[2];
  volatile const uint8_t Reserved2[0xFD8];
  volatile const uint32_t DSU_ENTRY0;
  volatile const uint32_t DSU_ENTRY1;
  volatile const uint32_t DSU_END;
  volatile const uint8_t Reserved3[0xFC0];
  volatile const uint32_t DSU_MEMTYPE;
  volatile const uint32_t DSU_PID4;
  volatile const uint32_t DSU_PID5;
  volatile const uint32_t DSU_PID6;
  volatile const uint32_t DSU_PID7;
  volatile const uint32_t DSU_PID0;
  volatile const uint32_t DSU_PID1;
  volatile const uint32_t DSU_PID2;
  volatile const uint32_t DSU_PID3;
  volatile const uint32_t DSU_CID0;
  volatile const uint32_t DSU_CID1;
  volatile const uint32_t DSU_CID2;
  volatile const uint32_t DSU_CID3;
} dsu_registers_t;
# 367 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/eic.h" 1
# 945 "driver/component/eic.h"
typedef struct
{
  volatile uint8_t EIC_CTRLA;
  volatile uint8_t EIC_NMICTRL;
  volatile uint8_t EIC_NMIFLAG;
  volatile const uint8_t Reserved1[0x01];
  volatile const uint32_t EIC_SYNCBUSY;
  volatile uint32_t EIC_EVCTRL;
  volatile uint32_t EIC_INTENCLR;
  volatile uint32_t EIC_INTENSET;
  volatile uint32_t EIC_INTFLAG;
  volatile uint32_t EIC_ASYNCH;
  volatile uint32_t EIC_CONFIG0;
  volatile uint32_t EIC_CONFIG1;
  volatile const uint8_t Reserved2[0x0C];
  volatile uint32_t EIC_DEBOUNCEN;
  volatile uint32_t EIC_DPRESCALER;
  volatile const uint32_t EIC_PINSTATE;
} eic_registers_t;
# 368 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/evsys.h" 1
# 375 "driver/component/evsys.h"
typedef struct
{
  volatile uint32_t EVSYS_CHANNEL;
  volatile uint8_t EVSYS_CHINTENCLR;
  volatile uint8_t EVSYS_CHINTENSET;
  volatile uint8_t EVSYS_CHINTFLAG;
  volatile const uint8_t EVSYS_CHSTATUS;
} evsys_channel_registers_t;




typedef struct
{
  volatile uint8_t EVSYS_CTRLA;
  volatile const uint8_t Reserved1[0x03];
  volatile uint32_t EVSYS_SWEVT;
  volatile uint8_t EVSYS_PRICTRL;
  volatile const uint8_t Reserved2[0x07];
  volatile uint16_t EVSYS_INTPEND;
  volatile const uint8_t Reserved3[0x02];
  volatile const uint32_t EVSYS_INTSTATUS;
  volatile const uint32_t EVSYS_BUSYCH;
  volatile const uint32_t EVSYS_READYUSR;
        evsys_channel_registers_t CHANNEL[12];
  volatile const uint8_t Reserved4[0xA0];
  volatile uint8_t EVSYS_USER[52];
} evsys_registers_t;
# 369 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/freqm.h" 1
# 134 "driver/component/freqm.h"
typedef struct
{
  volatile uint8_t FREQM_CTRLA;
  volatile uint8_t FREQM_CTRLB;
  volatile uint16_t FREQM_CFGA;
  volatile const uint8_t Reserved1[0x04];
  volatile uint8_t FREQM_INTENCLR;
  volatile uint8_t FREQM_INTENSET;
  volatile uint8_t FREQM_INTFLAG;
  volatile uint8_t FREQM_STATUS;
  volatile const uint32_t FREQM_SYNCBUSY;
  volatile const uint32_t FREQM_VALUE;
} freqm_registers_t;
# 370 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/fuses.h" 1
# 188 "driver/component/fuses.h"
typedef struct
{
  volatile const uint32_t FUSES_SW_CALIB_WORD_0;
} fuses_sw_calib_fuses_registers_t;


typedef struct
{
  volatile const uint8_t Reserved1[0x04];
  volatile uint32_t FUSES_BOCOR_WORD_1;
  volatile const uint8_t Reserved2[0x38];
  volatile uint32_t FUSES_BOCOR_WORD_16;
  volatile uint32_t FUSES_BOCOR_WORD_17;
  volatile uint32_t FUSES_BOCOR_WORD_18;
  volatile uint32_t FUSES_BOCOR_WORD_19;
} fuses_bocor_fuses_registers_t;


typedef struct
{
  volatile const uint32_t FUSES_OTP1_WORD_0;
  volatile const uint32_t FUSES_OTP1_WORD_1;
} fuses_otp1_fuses_registers_t;


typedef struct
{
  volatile const uint8_t Reserved1[0x04];
  volatile const uint32_t FUSES_OTP2_WORD_1;
} fuses_otp2_fuses_registers_t;


typedef struct
{
  volatile uint32_t FUSES_USER_WORD_0;
  volatile uint32_t FUSES_USER_WORD_1;
} fuses_user_fuses_registers_t;
# 371 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/gclk.h" 1
# 207 "driver/component/gclk.h"
typedef struct
{
  volatile uint8_t GCLK_CTRLA;
  volatile const uint8_t Reserved1[0x03];
  volatile const uint32_t GCLK_SYNCBUSY;
  volatile const uint8_t Reserved2[0x18];
  volatile uint32_t GCLK_GENCTRL[8];
  volatile const uint8_t Reserved3[0x40];
  volatile uint32_t GCLK_PCHCTRL[35];
} gclk_registers_t;
# 372 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/i2s.h" 1
# 557 "driver/component/i2s.h"
typedef struct
{
  volatile uint8_t I2S_CTRLA;
  volatile const uint8_t Reserved1[0x03];
  volatile uint32_t I2S_CLKCTRL[2];
  volatile uint16_t I2S_INTENCLR;
  volatile const uint8_t Reserved2[0x02];
  volatile uint16_t I2S_INTENSET;
  volatile const uint8_t Reserved3[0x02];
  volatile uint16_t I2S_INTFLAG;
  volatile const uint8_t Reserved4[0x02];
  volatile const uint16_t I2S_SYNCBUSY;
  volatile const uint8_t Reserved5[0x06];
  volatile uint32_t I2S_TXCTRL;
  volatile uint32_t I2S_RXCTRL;
  volatile const uint8_t Reserved6[0x08];
  volatile uint32_t I2S_TXDATA;
  volatile const uint32_t I2S_RXDATA;
} i2s_registers_t;
# 373 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/mclk.h" 1
# 282 "driver/component/mclk.h"
typedef struct
{
  volatile uint8_t MCLK_CTRLA;
  volatile uint8_t MCLK_INTENCLR;
  volatile uint8_t MCLK_INTENSET;
  volatile uint8_t MCLK_INTFLAG;
  volatile uint8_t MCLK_CPUDIV;
  volatile const uint8_t Reserved1[0x0B];
  volatile uint32_t MCLK_AHBMASK;
  volatile uint32_t MCLK_APBAMASK;
  volatile uint32_t MCLK_APBBMASK;
  volatile uint32_t MCLK_APBCMASK;
} mclk_registers_t;
# 374 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/nvmctrl.h" 1
# 331 "driver/component/nvmctrl.h"
typedef struct
{
  volatile uint16_t NVMCTRL_CTRLA;
  volatile const uint8_t Reserved1[0x02];
  volatile uint32_t NVMCTRL_CTRLB;
  volatile uint8_t NVMCTRL_CTRLC;
  volatile const uint8_t Reserved2[0x01];
  volatile uint8_t NVMCTRL_EVCTRL;
  volatile const uint8_t Reserved3[0x01];
  volatile uint8_t NVMCTRL_INTENCLR;
  volatile const uint8_t Reserved4[0x03];
  volatile uint8_t NVMCTRL_INTENSET;
  volatile const uint8_t Reserved5[0x03];
  volatile uint8_t NVMCTRL_INTFLAG;
  volatile const uint8_t Reserved6[0x03];
  volatile const uint16_t NVMCTRL_STATUS;
  volatile const uint8_t Reserved7[0x02];
  volatile uint32_t NVMCTRL_ADDR;
  volatile uint16_t NVMCTRL_SULCK;
  volatile uint16_t NVMCTRL_NSULCK;
  volatile uint32_t NVMCTRL_PARAM;
  volatile const uint8_t Reserved8[0x0C];
  volatile uint32_t NVMCTRL_SECCTRL;
  volatile uint32_t NVMCTRL_SCFGB;
  volatile uint32_t NVMCTRL_SCFGAD;
} nvmctrl_registers_t;
# 375 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/opamp.h" 1
# 404 "driver/component/opamp.h"
typedef struct
{
  volatile uint8_t OPAMP_CTRLA;
  volatile const uint8_t Reserved1[0x01];
  volatile const uint8_t OPAMP_STATUS;
  volatile const uint8_t Reserved2[0x01];
  volatile uint32_t OPAMP_OPAMPCTRL0;
  volatile uint32_t OPAMP_OPAMPCTRL1;
  volatile uint32_t OPAMP_OPAMPCTRL2;
  volatile uint8_t OPAMP_RESCTRL;
} opamp_registers_t;
# 376 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/osc32kctrl.h" 1
# 192 "driver/component/osc32kctrl.h"
typedef struct
{
  volatile uint32_t OSC32KCTRL_INTENCLR;
  volatile uint32_t OSC32KCTRL_INTENSET;
  volatile uint32_t OSC32KCTRL_INTFLAG;
  volatile const uint32_t OSC32KCTRL_STATUS;
  volatile uint8_t OSC32KCTRL_RTCCTRL;
  volatile const uint8_t Reserved1[0x03];
  volatile uint16_t OSC32KCTRL_XOSC32K;
  volatile uint8_t OSC32KCTRL_CFDCTRL;
  volatile uint8_t OSC32KCTRL_EVCTRL;
  volatile const uint8_t Reserved2[0x04];
  volatile uint32_t OSC32KCTRL_OSCULP32K;
} osc32kctrl_registers_t;
# 377 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/oscctrl.h" 1
# 712 "driver/component/oscctrl.h"
typedef struct
{
  volatile uint8_t OSCCTRL_EVCTRL;
  volatile const uint8_t Reserved1[0x03];
  volatile uint32_t OSCCTRL_INTENCLR;
  volatile uint32_t OSCCTRL_INTENSET;
  volatile uint32_t OSCCTRL_INTFLAG;
  volatile const uint32_t OSCCTRL_STATUS;
  volatile uint16_t OSCCTRL_XOSCCTRL;
  volatile uint8_t OSCCTRL_CFDPRESC;
  volatile const uint8_t Reserved2[0x01];
  volatile uint8_t OSCCTRL_OSC16MCTRL;
  volatile const uint8_t Reserved3[0x03];
  volatile uint16_t OSCCTRL_DFLLULPCTRL;
  volatile uint8_t OSCCTRL_DFLLULPDITHER;
  volatile uint8_t OSCCTRL_DFLLULPRREQ;
  volatile uint32_t OSCCTRL_DFLLULPDLY;
  volatile uint32_t OSCCTRL_DFLLULPRATIO;
  volatile const uint32_t OSCCTRL_DFLLULPSYNCBUSY;
  volatile const uint8_t Reserved4[0x04];
  volatile uint16_t OSCCTRL_DFLLCTRL;
  volatile const uint8_t Reserved5[0x02];
  volatile uint32_t OSCCTRL_DFLLVAL;
  volatile uint32_t OSCCTRL_DFLLMUL;
  volatile uint8_t OSCCTRL_DFLLSYNC;
  volatile const uint8_t Reserved6[0x03];
  volatile uint8_t OSCCTRL_DPLLCTRLA;
  volatile const uint8_t Reserved7[0x03];
  volatile uint32_t OSCCTRL_DPLLRATIO;
  volatile uint32_t OSCCTRL_DPLLCTRLB;
  volatile uint8_t OSCCTRL_DPLLPRESC;
  volatile const uint8_t Reserved8[0x03];
  volatile const uint8_t OSCCTRL_DPLLSYNCBUSY;
  volatile const uint8_t Reserved9[0x03];
  volatile const uint8_t OSCCTRL_DPLLSTATUS;
} oscctrl_registers_t;
# 378 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/pac.h" 1
# 420 "driver/component/pac.h"
typedef struct
{
  volatile uint32_t PAC_WRCTRL;
  volatile uint8_t PAC_EVCTRL;
  volatile const uint8_t Reserved1[0x03];
  volatile uint8_t PAC_INTENCLR;
  volatile uint8_t PAC_INTENSET;
  volatile const uint8_t Reserved2[0x06];
  volatile uint32_t PAC_INTFLAGAHB;
  volatile uint32_t PAC_INTFLAGA;
  volatile uint32_t PAC_INTFLAGB;
  volatile uint32_t PAC_INTFLAGC;
  volatile const uint8_t Reserved3[0x14];
  volatile const uint32_t PAC_STATUSA;
  volatile const uint32_t PAC_STATUSB;
  volatile const uint32_t PAC_STATUSC;
} pac_registers_t;
# 379 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/pm.h" 1
# 149 "driver/component/pm.h"
typedef struct
{
  volatile const uint8_t Reserved1[0x01];
  volatile uint8_t PM_SLEEPCFG;
  volatile uint8_t PM_PLCFG;
  volatile uint8_t PM_PWCFG;
  volatile uint8_t PM_INTENCLR;
  volatile uint8_t PM_INTENSET;
  volatile uint8_t PM_INTFLAG;
  volatile const uint8_t Reserved2[0x01];
  volatile uint16_t PM_STDBYCFG;
} pm_registers_t;
# 380 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/port.h" 1
# 337 "driver/component/port.h"
typedef struct
{
  volatile uint32_t PORT_DIR;
  volatile uint32_t PORT_DIRCLR;
  volatile uint32_t PORT_DIRSET;
  volatile uint32_t PORT_DIRTGL;
  volatile uint32_t PORT_OUT;
  volatile uint32_t PORT_OUTCLR;
  volatile uint32_t PORT_OUTSET;
  volatile uint32_t PORT_OUTTGL;
  volatile const uint32_t PORT_IN;
  volatile uint32_t PORT_CTRL;
  volatile uint32_t PORT_WRCONFIG;
  volatile uint32_t PORT_EVCTRL;
  volatile uint8_t PORT_PMUX[16];
  volatile uint8_t PORT_PINCFG[32];
  volatile const uint8_t Reserved1[0x20];
} port_group_registers_t;




typedef struct
{
        port_group_registers_t GROUP[3];
} port_registers_t;
# 381 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/ptc.h" 1
# 32 "driver/component/ptc.h"
typedef void Ptc;
# 382 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/rstc.h" 1
# 61 "driver/component/rstc.h"
typedef struct
{
  volatile const uint8_t RSTC_RCAUSE;
} rstc_registers_t;
# 383 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/rtc.h" 1
# 1534 "driver/component/rtc.h"
typedef struct
{
  volatile uint16_t RTC_CTRLA;
  volatile uint16_t RTC_CTRLB;
  volatile uint32_t RTC_EVCTRL;
  volatile uint16_t RTC_INTENCLR;
  volatile uint16_t RTC_INTENSET;
  volatile uint16_t RTC_INTFLAG;
  volatile uint8_t RTC_DBGCTRL;
  volatile const uint8_t Reserved1[0x01];
  volatile const uint32_t RTC_SYNCBUSY;
  volatile uint8_t RTC_FREQCORR;
  volatile const uint8_t Reserved2[0x03];
  volatile uint32_t RTC_COUNT;
  volatile const uint8_t Reserved3[0x04];
  volatile uint32_t RTC_COMP0;
  volatile const uint8_t Reserved4[0x1C];
  volatile uint32_t RTC_GP[2];
  volatile const uint8_t Reserved5[0x18];
  volatile uint32_t RTC_TAMPCTRL;
  volatile const uint32_t RTC_TIMESTAMP;
  volatile uint32_t RTC_TAMPID;
  volatile uint32_t RTC_TAMPCTRLB;
} rtc_mode0_registers_t;


typedef struct
{
  volatile uint16_t RTC_CTRLA;
  volatile uint16_t RTC_CTRLB;
  volatile uint32_t RTC_EVCTRL;
  volatile uint16_t RTC_INTENCLR;
  volatile uint16_t RTC_INTENSET;
  volatile uint16_t RTC_INTFLAG;
  volatile uint8_t RTC_DBGCTRL;
  volatile const uint8_t Reserved1[0x01];
  volatile const uint32_t RTC_SYNCBUSY;
  volatile uint8_t RTC_FREQCORR;
  volatile const uint8_t Reserved2[0x03];
  volatile uint16_t RTC_COUNT;
  volatile const uint8_t Reserved3[0x02];
  volatile uint16_t RTC_PER;
  volatile const uint8_t Reserved4[0x02];
  volatile uint16_t RTC_COMP[2];
  volatile const uint8_t Reserved5[0x1C];
  volatile uint32_t RTC_GP[2];
  volatile const uint8_t Reserved6[0x18];
  volatile uint32_t RTC_TAMPCTRL;
  volatile const uint32_t RTC_TIMESTAMP;
  volatile uint32_t RTC_TAMPID;
  volatile uint32_t RTC_TAMPCTRLB;
} rtc_mode1_registers_t;


typedef struct
{
  volatile uint16_t RTC_CTRLA;
  volatile uint16_t RTC_CTRLB;
  volatile uint32_t RTC_EVCTRL;
  volatile uint16_t RTC_INTENCLR;
  volatile uint16_t RTC_INTENSET;
  volatile uint16_t RTC_INTFLAG;
  volatile uint8_t RTC_DBGCTRL;
  volatile const uint8_t Reserved1[0x01];
  volatile const uint32_t RTC_SYNCBUSY;
  volatile uint8_t RTC_FREQCORR;
  volatile const uint8_t Reserved2[0x03];
  volatile uint32_t RTC_CLOCK;
  volatile const uint8_t Reserved3[0x04];
  volatile uint32_t RTC_ALARM0;
  volatile uint8_t RTC_MASK0;
  volatile const uint8_t Reserved4[0x1B];
  volatile uint32_t RTC_GP[2];
  volatile const uint8_t Reserved5[0x18];
  volatile uint32_t RTC_TAMPCTRL;
  volatile const uint32_t RTC_TIMESTAMP;
  volatile uint32_t RTC_TAMPID;
  volatile uint32_t RTC_TAMPCTRLB;
} rtc_mode2_registers_t;


typedef union
{
       rtc_mode0_registers_t MODE0;
       rtc_mode1_registers_t MODE1;
       rtc_mode2_registers_t MODE2;
} rtc_registers_t;
# 384 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/sercom.h" 1
# 2427 "driver/component/sercom.h"
typedef struct
{
  volatile uint32_t SERCOM_CTRLA;
  volatile uint32_t SERCOM_CTRLB;
  volatile uint32_t SERCOM_CTRLC;
  volatile uint32_t SERCOM_BAUD;
  volatile const uint8_t Reserved1[0x04];
  volatile uint8_t SERCOM_INTENCLR;
  volatile const uint8_t Reserved2[0x01];
  volatile uint8_t SERCOM_INTENSET;
  volatile const uint8_t Reserved3[0x01];
  volatile uint8_t SERCOM_INTFLAG;
  volatile const uint8_t Reserved4[0x01];
  volatile uint16_t SERCOM_STATUS;
  volatile const uint32_t SERCOM_SYNCBUSY;
  volatile const uint8_t Reserved5[0x04];
  volatile uint32_t SERCOM_ADDR;
  volatile uint32_t SERCOM_DATA;
  volatile const uint8_t Reserved6[0x04];
  volatile uint8_t SERCOM_DBGCTRL;
  volatile const uint8_t Reserved7[0x03];
  volatile const uint16_t SERCOM_FIFOSPACE;
  volatile uint16_t SERCOM_FIFOPTR;
} sercom_i2cm_registers_t;


typedef struct
{
  volatile uint32_t SERCOM_CTRLA;
  volatile uint32_t SERCOM_CTRLB;
  volatile uint32_t SERCOM_CTRLC;
  volatile const uint8_t Reserved1[0x08];
  volatile uint8_t SERCOM_INTENCLR;
  volatile const uint8_t Reserved2[0x01];
  volatile uint8_t SERCOM_INTENSET;
  volatile const uint8_t Reserved3[0x01];
  volatile uint8_t SERCOM_INTFLAG;
  volatile const uint8_t Reserved4[0x01];
  volatile uint16_t SERCOM_STATUS;
  volatile const uint32_t SERCOM_SYNCBUSY;
  volatile const uint8_t Reserved5[0x02];
  volatile uint16_t SERCOM_LENGTH;
  volatile uint32_t SERCOM_ADDR;
  volatile uint32_t SERCOM_DATA;
  volatile const uint8_t Reserved6[0x08];
  volatile const uint16_t SERCOM_FIFOSPACE;
  volatile uint16_t SERCOM_FIFOPTR;
} sercom_i2cs_registers_t;


typedef struct
{
  volatile uint32_t SERCOM_CTRLA;
  volatile uint32_t SERCOM_CTRLB;
  volatile uint32_t SERCOM_CTRLC;
  volatile uint8_t SERCOM_BAUD;
  volatile const uint8_t Reserved1[0x07];
  volatile uint8_t SERCOM_INTENCLR;
  volatile const uint8_t Reserved2[0x01];
  volatile uint8_t SERCOM_INTENSET;
  volatile const uint8_t Reserved3[0x01];
  volatile uint8_t SERCOM_INTFLAG;
  volatile const uint8_t Reserved4[0x01];
  volatile uint16_t SERCOM_STATUS;
  volatile const uint32_t SERCOM_SYNCBUSY;
  volatile const uint8_t Reserved5[0x02];
  volatile uint16_t SERCOM_LENGTH;
  volatile uint32_t SERCOM_ADDR;
  volatile uint32_t SERCOM_DATA;
  volatile const uint8_t Reserved6[0x04];
  volatile uint8_t SERCOM_DBGCTRL;
  volatile const uint8_t Reserved7[0x03];
  volatile const uint16_t SERCOM_FIFOSPACE;
  volatile uint16_t SERCOM_FIFOPTR;
} sercom_spis_registers_t;


typedef struct
{
  volatile uint32_t SERCOM_CTRLA;
  volatile uint32_t SERCOM_CTRLB;
  volatile uint32_t SERCOM_CTRLC;
  volatile uint8_t SERCOM_BAUD;
  volatile const uint8_t Reserved1[0x07];
  volatile uint8_t SERCOM_INTENCLR;
  volatile const uint8_t Reserved2[0x01];
  volatile uint8_t SERCOM_INTENSET;
  volatile const uint8_t Reserved3[0x01];
  volatile uint8_t SERCOM_INTFLAG;
  volatile const uint8_t Reserved4[0x01];
  volatile uint16_t SERCOM_STATUS;
  volatile const uint32_t SERCOM_SYNCBUSY;
  volatile const uint8_t Reserved5[0x02];
  volatile uint16_t SERCOM_LENGTH;
  volatile uint32_t SERCOM_ADDR;
  volatile uint32_t SERCOM_DATA;
  volatile const uint8_t Reserved6[0x04];
  volatile uint8_t SERCOM_DBGCTRL;
  volatile const uint8_t Reserved7[0x03];
  volatile const uint16_t SERCOM_FIFOSPACE;
  volatile uint16_t SERCOM_FIFOPTR;
} sercom_spim_registers_t;


typedef struct
{
  volatile uint32_t SERCOM_CTRLA;
  volatile uint32_t SERCOM_CTRLB;
  volatile uint32_t SERCOM_CTRLC;
  volatile uint16_t SERCOM_BAUD;
  volatile uint8_t SERCOM_RXPL;
  volatile const uint8_t Reserved1[0x05];
  volatile uint8_t SERCOM_INTENCLR;
  volatile const uint8_t Reserved2[0x01];
  volatile uint8_t SERCOM_INTENSET;
  volatile const uint8_t Reserved3[0x01];
  volatile uint8_t SERCOM_INTFLAG;
  volatile const uint8_t Reserved4[0x01];
  volatile uint16_t SERCOM_STATUS;
  volatile const uint32_t SERCOM_SYNCBUSY;
  volatile const uint8_t SERCOM_RXERRCNT;
  volatile const uint8_t Reserved5[0x01];
  volatile uint16_t SERCOM_LENGTH;
  volatile const uint8_t Reserved6[0x04];
  volatile uint32_t SERCOM_DATA;
  volatile const uint8_t Reserved7[0x04];
  volatile uint8_t SERCOM_DBGCTRL;
  volatile const uint8_t Reserved8[0x03];
  volatile const uint16_t SERCOM_FIFOSPACE;
  volatile uint16_t SERCOM_FIFOPTR;
} sercom_usart_ext_registers_t;


typedef struct
{
  volatile uint32_t SERCOM_CTRLA;
  volatile uint32_t SERCOM_CTRLB;
  volatile uint32_t SERCOM_CTRLC;
  volatile uint16_t SERCOM_BAUD;
  volatile uint8_t SERCOM_RXPL;
  volatile const uint8_t Reserved1[0x05];
  volatile uint8_t SERCOM_INTENCLR;
  volatile const uint8_t Reserved2[0x01];
  volatile uint8_t SERCOM_INTENSET;
  volatile const uint8_t Reserved3[0x01];
  volatile uint8_t SERCOM_INTFLAG;
  volatile const uint8_t Reserved4[0x01];
  volatile uint16_t SERCOM_STATUS;
  volatile const uint32_t SERCOM_SYNCBUSY;
  volatile const uint8_t SERCOM_RXERRCNT;
  volatile const uint8_t Reserved5[0x01];
  volatile uint16_t SERCOM_LENGTH;
  volatile const uint8_t Reserved6[0x04];
  volatile uint32_t SERCOM_DATA;
  volatile const uint8_t Reserved7[0x04];
  volatile uint8_t SERCOM_DBGCTRL;
  volatile const uint8_t Reserved8[0x03];
  volatile const uint16_t SERCOM_FIFOSPACE;
  volatile uint16_t SERCOM_FIFOPTR;
} sercom_usart_int_registers_t;


typedef union
{
       sercom_i2cm_registers_t I2CM;
       sercom_i2cs_registers_t I2CS;
       sercom_spis_registers_t SPIS;
       sercom_spim_registers_t SPIM;
       sercom_usart_ext_registers_t USART_EXT;
       sercom_usart_int_registers_t USART_INT;
} sercom_registers_t;
# 385 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/supc.h" 1
# 311 "driver/component/supc.h"
typedef struct
{
  volatile uint32_t SUPC_INTENCLR;
  volatile uint32_t SUPC_INTENSET;
  volatile uint32_t SUPC_INTFLAG;
  volatile const uint32_t SUPC_STATUS;
  volatile uint32_t SUPC_BOD33;
  volatile const uint8_t Reserved1[0x04];
  volatile uint32_t SUPC_VREG;
  volatile uint32_t SUPC_VREF;
  volatile uint32_t SUPC_VREGPLL;
  volatile const uint8_t Reserved2[0x08];
  volatile uint32_t SUPC_EVCTRL;
} supc_registers_t;
# 386 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/tc.h" 1
# 560 "driver/component/tc.h"
typedef struct
{
  volatile uint32_t TC_CTRLA;
  volatile uint8_t TC_CTRLBCLR;
  volatile uint8_t TC_CTRLBSET;
  volatile uint16_t TC_EVCTRL;
  volatile uint8_t TC_INTENCLR;
  volatile uint8_t TC_INTENSET;
  volatile uint8_t TC_INTFLAG;
  volatile uint8_t TC_STATUS;
  volatile uint8_t TC_WAVE;
  volatile uint8_t TC_DRVCTRL;
  volatile const uint8_t Reserved1[0x01];
  volatile uint8_t TC_DBGCTRL;
  volatile const uint32_t TC_SYNCBUSY;
  volatile uint8_t TC_COUNT;
  volatile const uint8_t Reserved2[0x06];
  volatile uint8_t TC_PER;
  volatile uint8_t TC_CC[2];
  volatile const uint8_t Reserved3[0x11];
  volatile uint8_t TC_PERBUF;
  volatile uint8_t TC_CCBUF[2];
} tc_count8_registers_t;


typedef struct
{
  volatile uint32_t TC_CTRLA;
  volatile uint8_t TC_CTRLBCLR;
  volatile uint8_t TC_CTRLBSET;
  volatile uint16_t TC_EVCTRL;
  volatile uint8_t TC_INTENCLR;
  volatile uint8_t TC_INTENSET;
  volatile uint8_t TC_INTFLAG;
  volatile uint8_t TC_STATUS;
  volatile uint8_t TC_WAVE;
  volatile uint8_t TC_DRVCTRL;
  volatile const uint8_t Reserved1[0x01];
  volatile uint8_t TC_DBGCTRL;
  volatile const uint32_t TC_SYNCBUSY;
  volatile uint16_t TC_COUNT;
  volatile const uint8_t Reserved2[0x04];
  volatile uint16_t TC_PER;
  volatile uint16_t TC_CC[2];
  volatile const uint8_t Reserved3[0x0E];
  volatile uint16_t TC_PERBUF;
  volatile uint16_t TC_CCBUF[2];
} tc_count16_registers_t;


typedef struct
{
  volatile uint32_t TC_CTRLA;
  volatile uint8_t TC_CTRLBCLR;
  volatile uint8_t TC_CTRLBSET;
  volatile uint16_t TC_EVCTRL;
  volatile uint8_t TC_INTENCLR;
  volatile uint8_t TC_INTENSET;
  volatile uint8_t TC_INTFLAG;
  volatile uint8_t TC_STATUS;
  volatile uint8_t TC_WAVE;
  volatile uint8_t TC_DRVCTRL;
  volatile const uint8_t Reserved1[0x01];
  volatile uint8_t TC_DBGCTRL;
  volatile const uint32_t TC_SYNCBUSY;
  volatile uint32_t TC_COUNT;
  volatile uint32_t TC_PER;
  volatile uint32_t TC_CC[2];
  volatile const uint8_t Reserved2[0x08];
  volatile uint32_t TC_PERBUF;
  volatile uint32_t TC_CCBUF[2];
} tc_count32_registers_t;


typedef union
{
       tc_count8_registers_t COUNT8;
       tc_count16_registers_t COUNT16;
       tc_count32_registers_t COUNT32;
} tc_registers_t;
# 387 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/tcc.h" 1
# 1358 "driver/component/tcc.h"
typedef struct
{
  volatile uint32_t TCC_CTRLA;
  volatile uint8_t TCC_CTRLBCLR;
  volatile uint8_t TCC_CTRLBSET;
  volatile const uint8_t Reserved1[0x02];
  volatile const uint32_t TCC_SYNCBUSY;
  volatile uint32_t TCC_FCTRLA;
  volatile uint32_t TCC_FCTRLB;
  volatile uint32_t TCC_WEXCTRL;
  volatile uint32_t TCC_DRVCTRL;
  volatile const uint8_t Reserved2[0x02];
  volatile uint8_t TCC_DBGCTRL;
  volatile const uint8_t Reserved3[0x01];
  volatile uint32_t TCC_EVCTRL;
  volatile uint32_t TCC_INTENCLR;
  volatile uint32_t TCC_INTENSET;
  volatile uint32_t TCC_INTFLAG;
  volatile uint32_t TCC_STATUS;
  volatile uint32_t TCC_COUNT;
  volatile uint16_t TCC_PATT;
  volatile const uint8_t Reserved4[0x02];
  volatile uint32_t TCC_WAVE;
  volatile uint32_t TCC_PER;
  volatile uint32_t TCC_CC[4];
  volatile const uint8_t Reserved5[0x10];
  volatile uint16_t TCC_PATTBUF;
  volatile const uint8_t Reserved6[0x06];
  volatile uint32_t TCC_PERBUF;
  volatile uint32_t TCC_CCBUF[4];
} tcc_registers_t;
# 388 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/tram.h" 1
# 294 "driver/component/tram.h"
typedef struct
{
  volatile uint8_t TRAM_CTRLA;
  volatile const uint8_t Reserved1[0x03];
  volatile uint8_t TRAM_INTENCLR;
  volatile uint8_t TRAM_INTENSET;
  volatile uint8_t TRAM_INTFLAG;
  volatile const uint8_t TRAM_STATUS;
  volatile const uint32_t TRAM_SYNCBUSY;
  volatile uint32_t TRAM_DSCC;
  volatile const uint8_t Reserved2[0x1F0];
  volatile uint32_t TRAM_RAM[128];
} tram_registers_t;
# 389 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/trng.h" 1
# 93 "driver/component/trng.h"
typedef struct
{
  volatile uint8_t TRNG_CTRLA;
  volatile const uint8_t Reserved1[0x03];
  volatile uint8_t TRNG_EVCTRL;
  volatile const uint8_t Reserved2[0x03];
  volatile uint8_t TRNG_INTENCLR;
  volatile uint8_t TRNG_INTENSET;
  volatile uint8_t TRNG_INTFLAG;
  volatile const uint8_t Reserved3[0x15];
  volatile const uint32_t TRNG_DATA;
} trng_registers_t;
# 390 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/usb.h" 1
# 1088 "driver/component/usb.h"
typedef struct
{
  volatile uint32_t USB_ADDR;
  volatile uint32_t USB_PCKSIZE;
  volatile uint16_t USB_EXTREG;
  volatile uint8_t USB_STATUS_BK;
  volatile const uint8_t Reserved1[0x05];
} usb_device_desc_bank_registers_t;


typedef struct
{
  volatile uint32_t USB_ADDR;
  volatile uint32_t USB_PCKSIZE;
  volatile uint16_t USB_EXTREG;
  volatile uint8_t USB_STATUS_BK;
  volatile const uint8_t Reserved1[0x01];
  volatile uint16_t USB_CTRL_PIPE;
  volatile uint16_t USB_STATUS_PIPE;
} usb_host_desc_bank_registers_t;


typedef struct
{
  volatile uint8_t USB_EPCFG;
  volatile const uint8_t Reserved1[0x03];
  volatile uint8_t USB_EPSTATUSCLR;
  volatile uint8_t USB_EPSTATUSSET;
  volatile const uint8_t USB_EPSTATUS;
  volatile uint8_t USB_EPINTFLAG;
  volatile uint8_t USB_EPINTENCLR;
  volatile uint8_t USB_EPINTENSET;
  volatile const uint8_t Reserved2[0x16];
} usb_device_endpoint_registers_t;


typedef struct
{
  volatile uint8_t USB_PCFG;
  volatile const uint8_t Reserved1[0x02];
  volatile uint8_t USB_BINTERVAL;
  volatile uint8_t USB_PSTATUSCLR;
  volatile uint8_t USB_PSTATUSSET;
  volatile const uint8_t USB_PSTATUS;
  volatile uint8_t USB_PINTFLAG;
  volatile uint8_t USB_PINTENCLR;
  volatile uint8_t USB_PINTENSET;
  volatile const uint8_t Reserved2[0x16];
} usb_host_pipe_registers_t;




typedef struct
{
        usb_device_desc_bank_registers_t DEVICE_DESC_BANK[2];
} usb_descriptor_device_registers_t;




typedef struct
{
        usb_host_desc_bank_registers_t HOST_DESC_BANK[2];
} usb_descriptor_host_registers_t;


typedef union
{
       usb_descriptor_device_registers_t DEVICE;
       usb_descriptor_host_registers_t HOST;
} usb_descriptor_registers_t;




typedef struct
{
  volatile uint8_t USB_CTRLA;
  volatile const uint8_t Reserved1[0x01];
  volatile const uint8_t USB_SYNCBUSY;
  volatile uint8_t USB_QOSCTRL;
  volatile const uint8_t Reserved2[0x04];
  volatile uint16_t USB_CTRLB;
  volatile uint8_t USB_DADD;
  volatile const uint8_t Reserved3[0x01];
  volatile const uint8_t USB_STATUS;
  volatile const uint8_t USB_FSMSTATUS;
  volatile const uint8_t Reserved4[0x02];
  volatile uint16_t USB_FNUM;
  volatile const uint8_t Reserved5[0x02];
  volatile uint16_t USB_INTENCLR;
  volatile const uint8_t Reserved6[0x02];
  volatile uint16_t USB_INTENSET;
  volatile const uint8_t Reserved7[0x02];
  volatile uint16_t USB_INTFLAG;
  volatile const uint8_t Reserved8[0x02];
  volatile const uint16_t USB_EPINTSMRY;
  volatile const uint8_t Reserved9[0x02];
  volatile uint32_t USB_DESCADD;
  volatile uint16_t USB_PADCAL;
  volatile const uint8_t Reserved10[0xD6];
        usb_device_endpoint_registers_t DEVICE_ENDPOINT[8];
} usb_device_registers_t;




typedef struct
{
  volatile uint8_t USB_CTRLA;
  volatile const uint8_t Reserved1[0x01];
  volatile const uint8_t USB_SYNCBUSY;
  volatile uint8_t USB_QOSCTRL;
  volatile const uint8_t Reserved2[0x04];
  volatile uint16_t USB_CTRLB;
  volatile uint8_t USB_HSOFC;
  volatile const uint8_t Reserved3[0x01];
  volatile const uint8_t USB_STATUS;
  volatile const uint8_t USB_FSMSTATUS;
  volatile const uint8_t Reserved4[0x02];
  volatile uint16_t USB_FNUM;
  volatile const uint8_t USB_FLENHIGH;
  volatile const uint8_t Reserved5[0x01];
  volatile uint16_t USB_INTENCLR;
  volatile const uint8_t Reserved6[0x02];
  volatile uint16_t USB_INTENSET;
  volatile const uint8_t Reserved7[0x02];
  volatile uint16_t USB_INTFLAG;
  volatile const uint8_t Reserved8[0x02];
  volatile const uint16_t USB_PINTSMRY;
  volatile const uint8_t Reserved9[0x02];
  volatile uint32_t USB_DESCADD;
  volatile uint16_t USB_PADCAL;
  volatile const uint8_t Reserved10[0xD6];
        usb_host_pipe_registers_t HOST_PIPE[8];
} usb_host_registers_t;


typedef union
{
       usb_device_registers_t DEVICE;
       usb_host_registers_t HOST;
} usb_registers_t;
# 391 "driver/pic32cm2532le00048.h" 2
# 1 "driver/component/wdt.h" 1
# 208 "driver/component/wdt.h"
typedef struct
{
  volatile uint8_t WDT_CTRLA;
  volatile uint8_t WDT_CONFIG;
  volatile uint8_t WDT_EWCTRL;
  volatile const uint8_t Reserved1[0x01];
  volatile uint8_t WDT_INTENCLR;
  volatile uint8_t WDT_INTENSET;
  volatile uint8_t WDT_INTFLAG;
  volatile const uint8_t Reserved2[0x01];
  volatile const uint32_t WDT_SYNCBUSY;
  volatile uint8_t WDT_CLEAR;
} wdt_registers_t;
# 392 "driver/pic32cm2532le00048.h" 2




# 1 "driver/instance/ac.h" 1
# 397 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/adc.h" 1
# 398 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/ccl.h" 1
# 399 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/dac.h" 1
# 400 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/dmac.h" 1
# 401 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/dsu.h" 1
# 402 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/eic.h" 1
# 403 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/evsys.h" 1
# 404 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/freqm.h" 1
# 405 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/fuses.h" 1
# 406 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/gclk.h" 1
# 407 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/i2s.h" 1
# 408 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/mclk.h" 1
# 409 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/nvmctrl.h" 1
# 410 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/opamp.h" 1
# 411 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/osc32kctrl.h" 1
# 412 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/oscctrl.h" 1
# 413 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/pac.h" 1
# 414 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/pm.h" 1
# 415 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/port.h" 1
# 416 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/ptc.h" 1
# 417 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/rstc.h" 1
# 418 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/rtc.h" 1
# 419 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/sercom0.h" 1
# 420 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/sercom1.h" 1
# 421 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/sercom2.h" 1
# 422 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/sercom3.h" 1
# 423 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/sercom4.h" 1
# 424 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/sercom5.h" 1
# 425 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/supc.h" 1
# 426 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/tc0.h" 1
# 427 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/tc1.h" 1
# 428 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/tc2.h" 1
# 429 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/tcc0.h" 1
# 430 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/tcc1.h" 1
# 431 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/tcc2.h" 1
# 432 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/tcc3.h" 1
# 433 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/tram.h" 1
# 434 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/trng.h" 1
# 435 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/usb.h" 1
# 436 "driver/pic32cm2532le00048.h" 2
# 1 "driver/instance/wdt.h" 1
# 437 "driver/pic32cm2532le00048.h" 2
# 591 "driver/pic32cm2532le00048.h"
# 1 "driver/pio/pic32cm2532le00048.h" 1
# 592 "driver/pic32cm2532le00048.h" 2
# 61 "driver/device.h" 2
#pragma GCC diagnostic pop
# 1 "driver/device_cache.h" 1
# 58 "driver/device_cache.h"
# 1 "driver/device.h" 1
# 59 "driver/device_cache.h" 2
# 63 "driver/device.h" 2
# 1 "driver/toolchain_specifics.h" 1
# 31 "driver/toolchain_specifics.h"
#pragma GCC diagnostic push

#pragma GCC diagnostic ignored "-Wnested-externs"

#pragma GCC diagnostic ignored "-Wsign-conversion"
#pragma GCC diagnostic ignored "-Wattributes"
#pragma GCC diagnostic ignored "-Wundef"
# 1 "CMSIS/cmsis_compiler.h" 1
# 39 "driver/toolchain_specifics.h" 2
#pragma GCC diagnostic pop

# 1 "/usr/include/newlib/sys/types.h" 1 3
# 28 "/usr/include/newlib/sys/types.h" 3

# 28 "/usr/include/newlib/sys/types.h" 3
typedef __uint8_t u_int8_t;


typedef __uint16_t u_int16_t;


typedef __uint32_t u_int32_t;


typedef __uint64_t u_int64_t;

typedef __intptr_t register_t;






# 1 "/usr/include/newlib/sys/_stdint.h" 1 3
# 20 "/usr/include/newlib/sys/_stdint.h" 3
typedef __int8_t int8_t ;



typedef __uint8_t uint8_t ;







typedef __int16_t int16_t ;



typedef __uint16_t uint16_t ;







typedef __int32_t int32_t ;



typedef __uint32_t uint32_t ;







typedef __int64_t int64_t ;



typedef __uint64_t uint64_t ;






typedef __intmax_t intmax_t;




typedef __uintmax_t uintmax_t;




typedef __intptr_t intptr_t;




typedef __uintptr_t uintptr_t;
# 47 "/usr/include/newlib/sys/types.h" 2 3
# 97 "/usr/include/newlib/sys/types.h" 3
typedef __blkcnt_t blkcnt_t;




typedef __blksize_t blksize_t;




typedef unsigned long clock_t;





typedef __int_least64_t time_t;




typedef __daddr_t daddr_t;


typedef char * caddr_t;




typedef __fsblkcnt_t fsblkcnt_t;
typedef __fsfilcnt_t fsfilcnt_t;




typedef __id_t id_t;




typedef __ino_t ino_t;
# 155 "/usr/include/newlib/sys/types.h" 3
typedef __off_t off_t;



typedef __dev_t dev_t;



typedef __uid_t uid_t;



typedef __gid_t gid_t;




typedef __pid_t pid_t;




typedef __key_t key_t;




typedef _ssize_t ssize_t;




typedef __mode_t mode_t;




typedef __nlink_t nlink_t;




typedef __clockid_t clockid_t;





typedef __timer_t timer_t;





typedef __useconds_t useconds_t;




typedef __suseconds_t suseconds_t;



typedef __int64_t sbintime_t;


# 1 "/usr/include/newlib/sys/_pthreadtypes.h" 1 3
# 222 "/usr/include/newlib/sys/types.h" 2 3
# 1 "/usr/include/newlib/machine/types.h" 1 3
# 223 "/usr/include/newlib/sys/types.h" 2 3
# 42 "driver/toolchain_specifics.h" 2
# 64 "driver/device.h" 2
# 54 "driver/plib_nvmctrl.h" 2

# 1 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stdbool.h" 1 3 4
# 56 "driver/plib_nvmctrl.h" 2
# 1 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stddef.h" 1 3 4
# 57 "driver/plib_nvmctrl.h" 2
# 93 "driver/plib_nvmctrl.h"

# 93 "driver/plib_nvmctrl.h"
typedef uint8_t NVMCTRL_ERROR;

typedef enum
{
    NVMCTRL_MEMORY_REGION_APPLICATION = (((uint16_t)(0x1)) << ((uint16_t)(1))),
    NVMCTRL_MEMORY_REGION_DATA = (((uint16_t)(0x1)) << ((uint16_t)(2)))
} NVMCTRL_MEMORY_REGION;

typedef enum
{
    NVMCTRL_SECURE_MEMORY_REGION_BOOTLOADER = (((uint16_t)(0x1)) << ((uint16_t)(0))),
} NVMCTRL_SECURE_MEMORY_REGION;


void NVMCTRL_Initialize(void);


# 109 "driver/plib_nvmctrl.h" 3 4
_Bool 
# 109 "driver/plib_nvmctrl.h"
    NVMCTRL_Read( uint32_t *data, uint32_t length,const uint32_t address );


# 111 "driver/plib_nvmctrl.h" 3 4
_Bool 
# 111 "driver/plib_nvmctrl.h"
    NVMCTRL_PageWrite( uint32_t* data,const uint32_t address );


# 113 "driver/plib_nvmctrl.h" 3 4
_Bool 
# 113 "driver/plib_nvmctrl.h"
    NVMCTRL_RowErase( uint32_t address );

NVMCTRL_ERROR NVMCTRL_ErrorGet( void );


# 117 "driver/plib_nvmctrl.h" 3 4
_Bool 
# 117 "driver/plib_nvmctrl.h"
    NVMCTRL_IsBusy( void );

void NVMCTRL_RegionLock (NVMCTRL_MEMORY_REGION region);

void NVMCTRL_RegionUnlock (NVMCTRL_MEMORY_REGION region);

void NVMCTRL_SecureRegionLock (NVMCTRL_SECURE_MEMORY_REGION region);

void NVMCTRL_SecureRegionUnlock (NVMCTRL_SECURE_MEMORY_REGION region);



void NVMCTRL_CacheInvalidate ( void );


# 131 "driver/plib_nvmctrl.h" 3 4
_Bool 
# 131 "driver/plib_nvmctrl.h"
    NVMCTRL_PageBufferWrite( uint32_t *data, const uint32_t address);


# 133 "driver/plib_nvmctrl.h" 3 4
_Bool 
# 133 "driver/plib_nvmctrl.h"
    NVMCTRL_PageBufferCommit( const uint32_t address);


# 135 "driver/plib_nvmctrl.h" 3 4
_Bool 
# 135 "driver/plib_nvmctrl.h"
    NVMCTRL_USER_ROW_PageWrite( uint32_t *data, const uint32_t address );


# 137 "driver/plib_nvmctrl.h" 3 4
_Bool 
# 137 "driver/plib_nvmctrl.h"
    NVMCTRL_USER_ROW_RowErase( uint32_t address );


# 139 "driver/plib_nvmctrl.h" 3 4
_Bool 
# 139 "driver/plib_nvmctrl.h"
    NVMCTRL_BOCOR_ROW_PageWrite( uint32_t *data, const uint32_t address );


# 141 "driver/plib_nvmctrl.h" 3 4
_Bool 
# 141 "driver/plib_nvmctrl.h"
    NVMCTRL_BOCOR_ROW_RowErase( uint32_t address );
# 52 "driver/plib_nvmctrl.c" 2
# 61 "driver/plib_nvmctrl.c"
void NVMCTRL_Initialize(void)
{
    ((nvmctrl_registers_t*)0x41004000)->NVMCTRL_CTRLB = (((uint32_t)(0x0)) << ((uint32_t)(16))) | (((uint32_t)(0x0)) << ((uint32_t)(8))) | ((((uint32_t)(0xF)) << ((uint32_t)(1))) & (((uint32_t)(3U)) << ((uint32_t)(1)))) ;
    ((nvmctrl_registers_t*)0x41004000)->NVMCTRL_CTRLC = (((uint8_t)(0x1)) << ((uint8_t)(0)));
}

void NVMCTRL_CacheInvalidate(void)
{
    ((nvmctrl_registers_t*)0x41004000)->NVMCTRL_CTRLA = (((uint16_t)(0x46)) << ((uint16_t)(0))) | (((uint16_t)(0xA5)) << ((uint16_t)(8)));
}


# 72 "driver/plib_nvmctrl.c" 3 4
_Bool 
# 72 "driver/plib_nvmctrl.c"
    NVMCTRL_Read( uint32_t *data, uint32_t length, const uint32_t address )
{
    uint32_t *pAddress = (uint32_t *)address;
    (void)memcpy(data, pAddress, length);
    return 
# 76 "driver/plib_nvmctrl.c" 3 4
          1
# 76 "driver/plib_nvmctrl.c"
              ;
}


# 79 "driver/plib_nvmctrl.c" 3 4
_Bool 
# 79 "driver/plib_nvmctrl.c"
    NVMCTRL_PageWrite( uint32_t *data, const uint32_t address )
{
    uint32_t i = 0;
    uint32_t * paddress = (uint32_t *)address;

    ((nvmctrl_registers_t*)0x41004000)->NVMCTRL_ADDR = 0;

    if((address & ((uint32_t)(0x00400000))) == ((uint32_t)(0x00400000)))
    {
        ((nvmctrl_registers_t*)0x41004000)->NVMCTRL_ADDR = (((uint32_t)(0x1)) << ((uint32_t)(22)));
    }


    for (i = 0; i < ((64U)/4U); i++)
    {
        *paddress = data[i];
         paddress++;
    }


    ((nvmctrl_registers_t*)0x41004000)->NVMCTRL_ADDR |= address;

    ((nvmctrl_registers_t*)0x41004000)->NVMCTRL_CTRLA = ((uint16_t)(0x4)) | (((uint16_t)(0xA5)) << ((uint16_t)(8)));

    return 
# 103 "driver/plib_nvmctrl.c" 3 4
          1
# 103 "driver/plib_nvmctrl.c"
              ;
}


# 106 "driver/plib_nvmctrl.c" 3 4
_Bool 
# 106 "driver/plib_nvmctrl.c"
    NVMCTRL_RowErase( uint32_t address )
{
    ((nvmctrl_registers_t*)0x41004000)->NVMCTRL_ADDR = 0;
    if((address & ((uint32_t)(0x00400000))) == ((uint32_t)(0x00400000)))
    {
        ((nvmctrl_registers_t*)0x41004000)->NVMCTRL_ADDR = (((uint32_t)(0x1)) << ((uint32_t)(22)));
    }

    ((nvmctrl_registers_t*)0x41004000)->NVMCTRL_ADDR |= address;

    ((nvmctrl_registers_t*)0x41004000)->NVMCTRL_CTRLA = ((uint16_t)(0x2)) | (((uint16_t)(0xA5)) << ((uint16_t)(8)));

    return 
# 118 "driver/plib_nvmctrl.c" 3 4
          1
# 118 "driver/plib_nvmctrl.c"
              ;
}


# 121 "driver/plib_nvmctrl.c" 3 4
_Bool 
# 121 "driver/plib_nvmctrl.c"
    NVMCTRL_PageBufferWrite( uint32_t *data, const uint32_t address)
{
    uint32_t i = 0;
    uint32_t * paddress = (uint32_t *)address;

    if ((((nvmctrl_registers_t*)0x41004000)->NVMCTRL_STATUS & (((uint16_t)(0x1)) << ((uint16_t)(1)))) == 0U)
    {
        ((nvmctrl_registers_t*)0x41004000)->NVMCTRL_ADDR = 0;

        if((address & ((uint32_t)(0x00400000))) == ((uint32_t)(0x00400000)))
        {
            ((nvmctrl_registers_t*)0x41004000)->NVMCTRL_ADDR = (((uint32_t)(0x1)) << ((uint32_t)(22)));
        }
    }


    for (i = 0; i < ((64U)/4U); i++)
    {
        *paddress = data[i];
         paddress++;
    }

    return 
# 143 "driver/plib_nvmctrl.c" 3 4
          1
# 143 "driver/plib_nvmctrl.c"
              ;
}


# 146 "driver/plib_nvmctrl.c" 3 4
_Bool 
# 146 "driver/plib_nvmctrl.c"
    NVMCTRL_PageBufferCommit( const uint32_t address)
{

    ((nvmctrl_registers_t*)0x41004000)->NVMCTRL_ADDR |= address;

    ((nvmctrl_registers_t*)0x41004000)->NVMCTRL_CTRLA = ((uint16_t)(0x4)) | (((uint16_t)(0xA5)) << ((uint16_t)(8)));


    return 
# 154 "driver/plib_nvmctrl.c" 3 4
          1
# 154 "driver/plib_nvmctrl.c"
              ;
}


# 157 "driver/plib_nvmctrl.c" 3 4
_Bool 
# 157 "driver/plib_nvmctrl.c"
    NVMCTRL_USER_ROW_PageWrite( uint32_t *data, const uint32_t address )
{
    
# 159 "driver/plib_nvmctrl.c" 3 4
   _Bool 
# 159 "driver/plib_nvmctrl.c"
        status = 
# 159 "driver/plib_nvmctrl.c" 3 4
                 0
# 159 "driver/plib_nvmctrl.c"
                      ;

    if ((address >= (0x00804000U)) && (address <= (((0x00804000U) + (0x100U)) - (64U))))
    {
        status = NVMCTRL_PageWrite(data, address);
    }

    return status;
}


# 169 "driver/plib_nvmctrl.c" 3 4
_Bool 
# 169 "driver/plib_nvmctrl.c"
    NVMCTRL_USER_ROW_RowErase( uint32_t address )
{
    
# 171 "driver/plib_nvmctrl.c" 3 4
   _Bool 
# 171 "driver/plib_nvmctrl.c"
        status = 
# 171 "driver/plib_nvmctrl.c" 3 4
                 0
# 171 "driver/plib_nvmctrl.c"
                      ;

    if ((address >= (0x00804000U)) && (address <= ((0x00804000U) + (0x100U))))
    {
        status = NVMCTRL_RowErase(address);
    }

    return status;
}


# 181 "driver/plib_nvmctrl.c" 3 4
_Bool 
# 181 "driver/plib_nvmctrl.c"
    NVMCTRL_BOCOR_ROW_PageWrite( uint32_t *data, const uint32_t address )
{
    
# 183 "driver/plib_nvmctrl.c" 3 4
   _Bool 
# 183 "driver/plib_nvmctrl.c"
        status = 
# 183 "driver/plib_nvmctrl.c" 3 4
                 0
# 183 "driver/plib_nvmctrl.c"
                      ;

    if ((address >= (0x0080C000U)) && (address <= (((0x0080C000U) + (0x100U)) - (64U))))
    {
        status = NVMCTRL_PageWrite(data, address);
    }

    return status;
}


# 193 "driver/plib_nvmctrl.c" 3 4
_Bool 
# 193 "driver/plib_nvmctrl.c"
    NVMCTRL_BOCOR_ROW_RowErase( uint32_t address )
{
    
# 195 "driver/plib_nvmctrl.c" 3 4
   _Bool 
# 195 "driver/plib_nvmctrl.c"
        status = 
# 195 "driver/plib_nvmctrl.c" 3 4
                 0
# 195 "driver/plib_nvmctrl.c"
                      ;

    if ((address >= (0x0080C000U)) && (address <= ((0x0080C000U) + (0x100U))))
    {
        status = NVMCTRL_RowErase(address);
    }

    return status;
}

NVMCTRL_ERROR NVMCTRL_ErrorGet( void )
{
    volatile uint32_t nvm_error = 0;


    nvm_error = (uint32_t)((uint32_t)((nvmctrl_registers_t*)0x41004000)->NVMCTRL_INTFLAG & ((((uint8_t)(0x1)) << ((uint8_t)(1))) | (((uint8_t)(0x1)) << ((uint8_t)(2))) | (((uint8_t)(0x1)) << ((uint8_t)(3))) | (((uint8_t)(0x1)) << ((uint8_t)(4)))));


    ((nvmctrl_registers_t*)0x41004000)->NVMCTRL_INTFLAG |= (uint8_t)nvm_error;

    return ((NVMCTRL_ERROR) nvm_error);
}


# 218 "driver/plib_nvmctrl.c" 3 4
_Bool 
# 218 "driver/plib_nvmctrl.c"
    NVMCTRL_IsBusy(void)
{
    return (
# 220 "driver/plib_nvmctrl.c" 3 4
           _Bool
# 220 "driver/plib_nvmctrl.c"
               )((((nvmctrl_registers_t*)0x41004000)->NVMCTRL_STATUS & (((uint16_t)(0x1)) << ((uint16_t)(2)))) == 0U);
}

void NVMCTRL_RegionLock(NVMCTRL_MEMORY_REGION region)
{
    ((nvmctrl_registers_t*)0x41004000)->NVMCTRL_NSULCK = (((nvmctrl_registers_t*)0x41004000)->NVMCTRL_NSULCK & ~((uint16_t)region)) | (((uint16_t)(0xA5)) << ((uint16_t)(8)));
}

void NVMCTRL_RegionUnlock(NVMCTRL_MEMORY_REGION region)
{
    ((nvmctrl_registers_t*)0x41004000)->NVMCTRL_NSULCK |= (((uint16_t)(0xA5)) << ((uint16_t)(8))) | (uint16_t)region;
}

void NVMCTRL_SecureRegionLock (NVMCTRL_SECURE_MEMORY_REGION region)
{
    ((nvmctrl_registers_t*)0x41004000)->NVMCTRL_SULCK = (((nvmctrl_registers_t*)0x41004000)->NVMCTRL_SULCK & ~((uint16_t)region)) | (((uint16_t)(0xA5)) << ((uint16_t)(8)));
}

void NVMCTRL_SecureRegionUnlock (NVMCTRL_SECURE_MEMORY_REGION region)
{
    ((nvmctrl_registers_t*)0x41004000)->NVMCTRL_SULCK |= (((uint16_t)(0xA5)) << ((uint16_t)(8))) | (uint16_t)region;
}
