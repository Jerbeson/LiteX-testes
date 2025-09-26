ENTRY(_start)

MEMORY { MAIN (rwx) : ORIGIN = 0x40000000, LENGTH = 0x00020000 } /* 128 KiB */
SECTIONS {
  .text : { KEEP(*(.text.start)) *(.text*) *(.rodata*) } > MAIN
  .data : { *(.data*) } > MAIN
  .bss  : { __bss_start = .; *(.bss*) *(COMMON) __bss_end = .; } > MAIN
}
