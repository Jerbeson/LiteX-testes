ENTRY(_start)


MEMORY {
  ROM (rx) : ORIGIN = 0x00000000, LENGTH = 0x00020000  /* 128 KiB */
}

SECTIONS {
  .text : {
    KEEP(*(.init))
    *(.text*)
    *(.rodata*)
  } > ROM

  .data : {
    *(.data*)
  } > ROM

  .bss : {
    __bss_start = .;
    *(.bss*)
    *(COMMON)
    __bss_end = .;
  } > ROM
}
