/* start.S — RISC-V bare-metal + LiteX */
    .section .init
    .globl _start
    .option norvc

    .equ RAM_BASE, 0x10000000
    .equ RAM_SIZE, 0x00002000   /* 8 KiB */

_start:
    /* zera .bss */
    la   t0, __bss_start
    la   t1, __bss_end
    beq  t0, t1, 1f
0:
    sw   x0, 0(t0)
    addi t0, t0, 4
    blt  t0, t1, 0b
1:
    /* pilha no topo da SRAM */
    li   sp, RAM_BASE + RAM_SIZE - 16

    /* entra no main */
    call main

hang:
    j hang
