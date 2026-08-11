module tb_top_clock;
reg clk,rst;
reg set_mode;
reg min_button;
reg hour_button;
wire [5:0] sec_counter;
wire [5:0] min_counter;
wire [4:0] hour_counter ;

top_clock #(
    .INPUT_FREQ(20)
)tb(
    .clk(clk),
    .rst(rst),
    .set_mode(set_mode),
    .min_button(min_button),
    .hour_button(hour_button),
    .sec_counter(sec_counter),
    .min_counter(min_counter),
    .hour_counter(hour_counter)
);

// 1. Clock Generator (Period = 10ns)
initial begin
    clk=0;
    forever #5 clk=~clk; 
end
// 2. Stimulus Block
initial begin
    // Initialize Inputs
    rst=1;
    set_mode = 0;
    min_button = 0;
    hour_button = 0;

    // Release Reset after 20ns
    #20 rst=0;
    
    //Test 1: Manual Time Setting
    #20 set_mode=1;

    // Increment Minutes 3 times
        #200 min_button = 1;
        #400 min_button = 0;

        // Increment Hours 2 times
        #200 hour_button = 1;
        #400 hour_button = 0;

        //Test 2: Normal Clock Mode
        #100 set_mode = 0;

        // Let it run to observe normal counting
        #50000;
        $finish;
end

// 3. Monitor Signals
initial begin
        $monitor("Time=%0t | rst=%b | set_mode=%b | min_btn=%b | hr_btn=%b | Time => %02d:%02d:%02d",
                 $time, rst, set_mode, min_button, hour_button, hour_counter, min_counter, sec_counter);
    end
endmodule
