/* hello.c — programa mínimo para LiteX (UART em 0xF0001800) */
#define UART_RXTX    0xF0001800u  /* csr_register, uart_rxtx */
#define UART_TXFULL  0xF0001804u  /* csr_register, uart_txfull */

static inline void mmio_write(unsigned int addr, unsigned int value) {
    *(volatile unsigned int *)addr = value;
}
static inline unsigned int mmio_read(unsigned int addr) {
    return *(volatile unsigned int *)addr;
}

static void uart_putchar(char c) {
    /* espera até TX não estar cheio (bit0 == 0) */
    while (mmio_read(UART_TXFULL) & 1u) { }
    mmio_write(UART_RXTX, (unsigned char)c);
}

static void uart_puts(const char *s) {
    while (*s) {
        if (*s == '\n') uart_putchar('\r'); /* CR+LF */
        uart_putchar(*s++);
    }
}

int main(void) {
    uart_puts("Bem-vindo ao LiteX!. O hello.bin carregado no modo ad hoc.\n");
    for (;;) { }
    return 0;
}
