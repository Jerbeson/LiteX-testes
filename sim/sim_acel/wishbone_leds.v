// wishbone_leds.v com LEDs virtuais
module wishbone_leds #(
    parameter DATA_WIDTH = 32,
    parameter ADDR_WIDTH = 1,
    parameter NLEDS      = 6
)(
    input                          clk,
    input                          rst,
    input                          wb_cyc_i,
    input                          wb_stb_i,
    input                          wb_we_i,
    input      [ADDR_WIDTH-1:0]    wb_adr_i,
    input      [DATA_WIDTH-1:0]    wb_dat_i,
    input      [DATA_WIDTH/8-1:0]  wb_sel_i,
    output reg [DATA_WIDTH-1:0]    wb_dat_o,
    output reg                     wb_ack_o,
    output reg [NLEDS-1:0]         leds_o
);

    integer i; 

    always @(posedge clk) begin
        if (rst) begin
            leds_o   <= {NLEDS{1'b0}};
            wb_dat_o <= {DATA_WIDTH{1'b0}};
            wb_ack_o <= 1'b0;
        end else begin
            wb_ack_o <= 1'b0;

            if (wb_cyc_i & wb_stb_i & ~wb_ack_o) begin
                wb_ack_o <= 1'b1;

                if (wb_we_i) begin
                    if (wb_adr_i == {ADDR_WIDTH{1'b0}}) begin
                        leds_o <= wb_dat_i[NLEDS-1:0];

                        // Mostra a lista dos LEDs
                        `ifndef SYNTHESIS
                        for (i = 0; i < NLEDS; i = i + 1) begin
                            if (wb_dat_i[i])
                                $write("Led-%0.2d: on%s",  i+1, (i==NLEDS-1) ? "\n" : ", ");
                            else
                                $write("Led-%0.2d: off%s", i+1, (i==NLEDS-1) ? "\n" : ", ");
                        end
                        `endif
                    end
                end else begin
                    if (wb_adr_i == {ADDR_WIDTH{1'b0}}) begin
                        wb_dat_o <= {{(DATA_WIDTH-NLEDS){1'b0}}, leds_o};
                    end else begin
                        wb_dat_o <= {DATA_WIDTH{1'b0}};
                    end
                end
            end
        end
    end
endmodule
