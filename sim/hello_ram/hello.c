#define UART_RXTX    0xF0001800u 
#define UART_TXFULL  0xF0001804u 

static inline void W(unsigned a, unsigned v){ *(volatile unsigned*)a = v; }
static inline unsigned R(unsigned a){ return *(volatile unsigned*)a; }

static void tx(char c){
    while (R(UART_TXFULL)&1u) { }
    W(UART_RXTX, (unsigned char)c);
}
static void puts_lx(const char* s){
    while(*s){ if(*s=='\n') tx('\r'); tx(*s++); }
}

int main(void){
    puts_lx("Bem-vindo à RAM do LiteX!\n");
    for(;;){}
}
