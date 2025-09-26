/* Para rodar na MAIN RAM (0x40000000) */
    .section .text.start,"ax",%progbits
    .globl _start
    .option norvc
    .align 4

    .equ MAIN_BASE, 0x40000000
    .equ MAIN_SIZE, 0x00020000

_start:
    /* zera .bss */
    la   t0, __bss_start
    la   t1, __bss_end
1:  beq  t0, t1, 2f
    sw   x0, 0(t0)
    addi t0, t0, 4
    blt  t0, t1, 1b
2:  /* pilha no topo da main_ram */
    li   sp, MAIN_BASE + MAIN_SIZE - 16
    /* entra no main */
    call main
3:  j 3b
