module clk_divider #(
    parameter INPUT_FREQ = 27_000_000   // 27 MHz for Tang Nano
) (
    input clk_in,
    input rst,
    output reg clk_1hz   // 1 Hz output for seconds
);
    reg [31:0] clk_count;

    always @(posedge clk_in or posedge rst) begin
        if(rst)  begin
            clk_count<=32'd0;
            clk_1hz <= 0;
        end 

        else begin           
            if(clk_count== (INPUT_FREQ / 2) - 1) begin
                clk_1hz<=~clk_1hz;
                clk_count<=32'd0;
            end

            else  clk_count <= clk_count +1 ;
        end
    end
    
endmodule
