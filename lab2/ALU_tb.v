module ALU_tb();
    reg [31:0] src0, src1;
    reg [4:0] sel;
    initial begin
        src0=32'hffff; src1=32'hffff; sel=4'H0;
        #20
        repeat(19) begin
            sel = sel + 1;
            #20;
            src0 = 32'h12;
            src1 = 32'h6;
        end
        #20 sel = 5'B00100;
        src0 = -22;
        src1 = 32'd1;
        #20 src0 = 39;
        #20 src1 = -19;
        src0 = -22;
        #20 sel = 16;
        src0 = 32'hd177f99f;
        src1 = 32'h2081e28d;
    end
    wire [31:0] res;
    ALU alu(
        .alu_src0(src0),
        .alu_src1(src1),
        .alu_op(sel),
        .alu_res(res)
    );
endmodule
