module DECODE (
    input                   [31 : 0]            inst,

    output                  [ 4 : 0]            alu_op,
    output                  [31 : 0]            imm,

    output                  [ 4 : 0]            rf_ra0,
    output                  [ 4 : 0]            rf_ra1,
    output                  [ 4 : 0]            rf_wa,
    output                  [ 0 : 0]            rf_we,

    output                  [ 0 : 0]            alu_src0_sel,
    output                  [ 0 : 0]            alu_src1_sel
    // output                  [ 0 : 0]            pc_en,
    // output                  [ 0 : 0]            mem_write_en,
    // output                  [ 0 : 0]            mem_read_en
);

`define ADD                 5'B00000    
`define SUB                 5'B00010  
`define SLT                 5'B00100
`define SLTU                5'B00101
`define AND                 5'B01001
`define NOR                 5'B01000
`define OR                  5'B01010
`define XOR                 5'B01011
`define SLL                 5'B01110   
`define SRL                 5'B01111    
`define SRA                 5'B10000  
`define SRC0                5'B10001
`define SRC1                5'B10010

    assign rf_ra0 = inst[9:5];
    assign rf_ra1 = inst[14:10];
    assign rf_wa = inst[4:0];

    assign alu_op = op_res;
    assign imm = imm_reg;
    assign rf_we = we;
    assign alu_src0_sel = sel0;
    assign alu_src1_sel = sel1;

    //reg flag;//lars仿真框架需要补齐case值，然而如果默认default为31，则后续的res会出错
    reg [4:0] op_res, wa;
    reg flag;
    reg sel0, sel1;
    reg we;
    //reg mem_read_en_reg;
    reg [31:0] imm_reg;
    
    //认为当alu_src0_sel=1选择pc，alu_src0_sel=0选择rd0
    //alu_src1_sel=0选择rd1，alu_src1_sel=1选择imm

    reg [6:0] temp0;
    reg [9:0] temp1;
    always @(*) begin
        temp0 = inst[21:15];
        temp1 = inst[24:15];
    end
    //首先判断inst[15:31]，即inst为R型
    always @(*) begin
        case (inst[31:15])
            17'd32: begin
                op_res = `ADD;
                sel0 = 0;
                sel1 = 0;
                we = 1;
                imm_reg = 32'b0;
            end 
            17'd34: begin
                op_res = `SUB;
                sel0 = 0;
                sel1 = 0;
                we = 1;
                imm_reg = 32'b0;
            end
            17'd36: begin
                op_res = `SLT;
                sel0 = 0;
                sel1 = 0;
                we = 1;
                imm_reg = 32'b0;
            end
            17'd37: begin
                op_res = `SLTU;
                sel0 = 0;
                sel1 = 0;
                we = 1;
                imm_reg = 32'b0;
            end
            17'd40: begin
                op_res = `NOR;
                sel0 = 0;
                sel1 = 0;
                we = 1;
                imm_reg = 32'b0;
            end
            17'd41: begin
                op_res = `AND;
                sel0 = 0;
                sel1 = 0;
                we = 1;
                imm_reg = 32'b0;
            end
            17'd42: begin
                op_res = `OR;
                sel0 = 0;
                sel1 = 0;
                we = 1;
                imm_reg = 32'b0;
            end
            17'd43: begin
                op_res = `XOR;
                sel0 = 0;
                sel1 = 0;
                we = 1;
                imm_reg = 32'b0;
            end
            17'd46: begin
                op_res = `SLL;
                sel0 = 0;
                sel1 = 0;
                we = 1;
                imm_reg = 32'b0;
            end
            17'd47: begin
                op_res = `SRL;
                sel0 = 0;
                sel1 = 0;
                we = 1;
                imm_reg = 32'b0;
            end
            17'd48: begin
                op_res = `SRA;
                sel0 = 0;
                sel1 = 0;
                we = 1;
                imm_reg = 32'b0;
            end
            17'd129: begin
                op_res = `SLL;
                sel0 = 0;
                we = 1;
                imm_reg = {27'b0, inst[14:10]};
                sel1 = 1;
            end
            17'd137: begin
                op_res = `SRL;
                sel0 = 0;
                we = 1;
                imm_reg = {27'b0, inst[14:10]};
                sel1 = 1;
            end
            17'd145: begin
                op_res = `SRA;
                sel0 = 0;
                we = 1;
                imm_reg = {27'b0, inst[14:10]};
                sel1 = 1;
            end
            {10'd8, temp0}: begin
                sel1 = 1;
                sel0 = 0;
                we = 1;
                imm_reg = {{20{inst[21]}}, inst[21:10]};
                op_res = `SLT;
            end
            {10'd9, temp0}: begin
                sel1 = 1;
                sel0 = 0;
                we = 1;
                imm_reg = {{20{inst[21]}}, inst[21:10]};
                op_res = `SLTU;
            end
            {10'd10, temp0}: begin
                sel1 = 1;
                op_res = `ADD;
                imm_reg = {{20{inst[21]}}, inst[21:10]};
            end
            {10'd13, temp0}: begin
                sel1 = 1;
                sel0 = 0;
                we = 1;
                imm_reg = {20'b0, inst[21:10]};
                op_res = `AND;
            end
            {10'd14, temp0}: begin
                sel1 = 1;
                sel0 = 0;
                we = 1;
                imm_reg = {20'b0, inst[21:10]};
                op_res = `OR;
            end
            {10'd15, temp0}: begin
                sel1 = 1;
                sel0 = 0;
                we = 1;
                imm_reg = {20'b0, inst[21:10]};
                op_res = `XOR;
            end
            {7'd10, temp1}: begin
                //LU12I
                imm_reg = {inst[24:5], 12'b0};
                sel1 = 1;
                sel0 = 0;
                we = 1;
                op_res = `SRC1;
            end 
            {7'd14, temp1}: begin
                op_res = `ADD;
                we = 1;
                sel0 = 1;
                sel1 = 1;
                imm_reg = {inst[24:5], 12'b0};
            end
            17'd65536: we = 0;
            default: flag = 1;
        endcase
    end

    //判断inst[22:31]，即为I型
    // always @(*) begin
    //     case (inst[31:22])
    //         10'd8: begin
    //             sel1 = 1;
    //             imm_reg = {{20{inst[21]}}, inst[21:10]};
    //             op_res = `SLT;
    //         end
    //         10'd9: begin
    //             sel1 = 1;
    //             imm_reg = {{20{inst[21]}}, inst[21:10]};
    //             op_res = `SLTU;
    //         end
    //         10'd10: begin
    //             sel1 = 1;
    //             op_res = `ADD;
    //             imm_reg = {{20{inst[21]}}, inst[21:10]};
    //         end
    //         10'd13: begin
    //             sel1 = 1;
    //             imm_reg = {20'b0, inst[21:10]};
    //             op_res = `AND;
    //         end
    //         10'd14: begin
    //             sel1 = 1;
    //             imm_reg = {20'b0, inst[21:10]};
    //             op_res = `OR;
    //         end
            
    //         default: flag = 1;
    //     endcase
    // end
    //LU12i.W,PCADDU12I
    // always @(*) begin
    //     case (inst[31:25])
    //         7'd10: begin
    //             //LU12I
    //             imm_reg = {inst[24:5], 12'b0};
    //             sel1 = 1;
    //             op_res = `SRC1;
    //         end 
    //         7'd14: begin
    //             op_res = `ADD;
    //             sel0 = 1;
    //             sel1 = 1;
    //             imm_reg = {inst[24:5], 12'b0};
    //         end
    //         default: flag = 1;
    //     endcase
    // end
    //读写内存
    // always @(*) begin
    //     case (inst[31:22])
    //         10'd162: begin
    //             op_res = `ADD;//LD.w 
    //             sel1 = 1;
    //             imm_reg = {{20{inst[21]}} ,inst[21:10]};
    //             //此时ALU得到的结果为内存的值的地址，
    //         end
    //         10'd166: begin
    //             op_res = `ADD;//ST.w 
    //             sel1 = 1;
    //             we = 0;//此时应该写入内存而非寄存器文件
    //             imm_reg = {{20{inst[21]}} ,inst[21:10]};
    //             //此时ALU得到的结果为内存的值的地址，
    //         end
    //     endcase
    // end
    //跳转
    // always @(*) begin
    //     case (inst[31:26])
    //         6'd20: begin
    //             //b label
    //             imm_reg = {{4{inst[9]}}, inst[9:0], inst[25:10], 2'b0};
    //             sel0 = 1;
    //             sel1 = 1;
    //             op_res = `ADD;
    //             we = 0;
    //             en = 1;
    //         end
    //         6'd20: begin
    //             //bl label
    //             imm_reg = {{4{inst[9]}}, inst[9:0], inst[25:10], 2'b0};
    //             sel0 = 1;
    //             sel1 = 1;
    //             op_res = `ADD;
    //             wa = 5'd1;
    //             en = 1;
    //             //注意此时PC+4需要写入r[1]中，
    //         end
    //         default: 
    //     endcase
    // end
endmodule