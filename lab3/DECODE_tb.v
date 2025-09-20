module DECODE_tb ();
    reg [31:0] inst;
    reg [31:0] test;
    always @(*) begin
        test = {10'd14, inst[21:0]};
    end
    initial begin
        inst = {17'd32, 5'd8, 5'd9, 5'd10};//ADD
        #40 inst = {17'd129, 5'd8, 5'd9, 5'd10};//SLLI
        #40 inst = {10'd8, 12'd2049, 5'd3, 5'd13};//SLTI
        #40 inst = {10'd13, 12'd2049, 5'd1, 5'd10};//ANDI
        #40 inst = {7'd10, 20'd19, 5'd10};//LU12I
        #40 inst = {7'd14, 20'd19, 5'd10};//PAC
        #40 inst = 32'h0391a000;
        #40 inst = 32'h00122994;
        
    end
    wire [31:0] imm;
    wire [4:0] alu_op, rf_ra0, rf_ra1, rf_wa;
    wire rf_we, alu_src0_sel, alu_src1_sel;
    DECODE decode(
        .inst(inst),
        .alu_op(alu_op),
        .imm(imm),
        .rf_ra0(rf_ra0),
        .rf_ra1(rf_ra1),
        .rf_wa(rf_wa),
        .rf_we(rf_we),
        .alu_src0_sel(alu_src0_sel),
        .alu_src1_sel(alu_src1_sel)
    );
endmodule