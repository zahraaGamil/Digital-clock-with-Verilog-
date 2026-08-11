module top_clock #(
    parameter INPUT_FREQ = 27_000_000   // 27 MHz for Tang Nano
)(
    input wire clk,
    input wire rst,
    input wire set_mode,
    input wire min_button,
    input wire hour_button,   

    output wire [5:0] sec_counter,
    output wire [5:0] min_counter,
    output wire [4:0] hour_counter 
);
wire clk_1hz;

//Clock devider
clk_divider #(
    .INPUT_FREQ(INPUT_FREQ)
) clkdiv(
    .clk_in(clk),
    .rst(rst),
    .clk_1hz(clk_1hz)
);

//Programme logic
counters cntr(
    .clk_1hz(clk_1hz),
    .rst(rst),
    .set_mode(set_mode),
    .min_button(min_button),
    .hour_button(hour_button),
    .sec_counter(sec_counter),
    .min_counter(min_counter),
    .hour_counter(hour_counter)
);

endmodule
