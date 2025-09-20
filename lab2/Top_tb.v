module Top_tb ();
    reg clk, rst, enable;
    reg [4:0] in;
    reg [1:0] ctrl;
    wire [3:0] seg_data;
    wire [2:0] seg_an;
    initial begin
        clk = 1;
        rst = 1;
        enable = 1;
        #10 rst = 0;
        ctrl = 2'b00;
        in = 5'b00010;
        #30 ctrl = 2'b01;
        in = 5'b01011;
        #30 ctrl = 2'b10;
        in = 5'b01000;
        #30 ctrl = 2'b11;
        #200 rst = 1;
        #30 ctrl = 2'b11;

    end

    always #1 clk = ~clk;

    TOP top(
        .clk(clk),
        .rst(rst),
        .enable(enable),
        .in(in),
        .ctrl(ctrl),
        .seg_data(seg_data),
        .seg_an(seg_an)
    );
endmodule