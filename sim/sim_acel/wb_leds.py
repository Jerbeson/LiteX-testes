# wb_leds.py - Acelerador em Verilog para uso no LiteX (SIM)
from migen import *
from litex.soc.interconnect import wishbone
from litex.soc.integration.soc import SoCRegion

class WBLeds(Module):
    def __init__(self, nleds=6, platform=None):
        # Barramento Wishbone: 32 bits.
        self.bus  = wishbone.Interface(data_width=32, adr_width=1)
        # Sinais dos LEDs.
        self.leds = Signal(nleds)

        # Instancia o módulo Verilog "wishbone_leds"
        self.specials += Instance("wishbone_leds",
            # Parâmetros
            p_DATA_WIDTH = 32,
            p_ADDR_WIDTH = 1,
            p_NLEDS      = nleds,

            # Clocks/Reset
            i_clk = ClockSignal("sys"),
            i_rst = ResetSignal("sys"),

            # Wishbone
            i_wb_cyc_i = self.bus.cyc,
            i_wb_stb_i = self.bus.stb,
            i_wb_we_i  = self.bus.we,
            i_wb_adr_i = self.bus.adr,   
            i_wb_dat_i = self.bus.dat_w,
            i_wb_sel_i = self.bus.sel,
            o_wb_dat_o = self.bus.dat_r,
            o_wb_ack_o = self.bus.ack,

            # LEDs (para visualização de lsim)
            o_leds_o   = self.leds
        )

    @staticmethod
    def region(size=0x1000):
        return SoCRegion(origin=None, size=size, cached=False, linker=False)

