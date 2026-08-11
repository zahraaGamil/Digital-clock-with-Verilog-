module counters (
    input wire clk_1hz,
    input wire rst,
    input wire set_mode,
    input wire min_button,
    input wire hour_button,   

    output reg [5:0] sec_counter,
    output reg [5:0] min_counter,
    output reg [4:0] hour_counter 
);

always @(posedge clk_1hz or posedge rst) begin
    // 1. Async Reset
    if (rst) begin
        sec_counter  <= 6'd0;
        min_counter  <= 6'd0;
        hour_counter <= 5'd0;
    end
    
    // 2. Manual Time Set Mode
    else if (set_mode) begin
        sec_counter <= 6'd0; // reset to zero

        if (min_button) begin
            if (min_counter == 6'd59)
                min_counter <= 6'd0;
            else
                min_counter <= min_counter + 1'b1;
        end  

        else if (hour_button) begin
            if (hour_counter == 5'd23)
                hour_counter <= 5'd0;       
            else
                hour_counter <= hour_counter + 1'b1;
        end
    end

    // 3. Normal Digital Clock Mode (Cascaded Logic)
    else begin      
        if (sec_counter == 6'd59) begin
            sec_counter <= 6'd0;
            
            if (min_counter == 6'd59) begin
                min_counter <= 6'd0;
                
                if (hour_counter == 5'd23) begin
                    hour_counter <= 5'd0;
                end else begin
                    hour_counter <= hour_counter + 1'b1;
                end

            end else begin
                min_counter <= min_counter + 1'b1;
            end

        end else begin
            sec_counter <= sec_counter + 1'b1;
        end
    end
end

endmodule