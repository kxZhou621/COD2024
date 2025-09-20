module DECODER (
    input                   [31 : 0]            inst,

    output      reg         [ 4 : 0]            alu_op,

    output                  [ 3 : 0]            dmem_access,

    output      reg         [31 : 0]            imm,

    output                  [ 4 : 0]            rf_ra0,
    output                  [ 4 : 0]            rf_ra1,
    output                  [ 4 : 0]            rf_wa,
    output                  [ 0 : 0]            rf_we,
    output      reg         [ 1 : 0]            rf_wd_sel,

    output                  [ 0 : 0]            alu_src0_sel,
    output                  [ 0 : 0]            alu_src1_sel,

    output                  [ 3 : 0]            br_type
);

//认为当alu_src0_sel=1选择pc，alu_src0_sel=0选择rd0
//alu_src1_sel=0选择rd1，alu_src1_sel=1选择imm
//rf_wd_sel为0选PCadd4，为1alu_res，为2dmem_data，为3ZERO
//约定br_sel:4'd0选择PC+4，4'd1PC=label，选择offset
//4'd2beq, 4'd3bne, 4'd4blt, 4'd5bge, 4'd6bltu, 4'd7bgeu
//约定dmem_access需要处理的访存类型有：加载半字4'd0，加载字节4'd1，无符号加载半字4'd2
//无符号加载字节4'd3，存储半字4'd4，存储字节4'd5，加载字4'd6，存储字4'd7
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


    //reg flag;//lars仿真框架需要补齐case值，然而如果默认default为31，则后续的res会出错
reg [4:0] op_res, wa;
reg [4:0] rf_ra1_reg;
reg sel0, sel1;
reg we;
reg [3:0] br_type_reg;
//reg mem_read_en_reg;
reg [31:0] imm_reg;
reg [3:0] dmem_access_reg;
reg [4:0] rf_wa_reg;
reg [6:0] temp0;
reg [9:0] temp1;
reg [10:0] temp2;
    assign rf_ra0 = inst[9:5];
    assign rf_ra1 = rf_ra1_reg;
    assign rf_wa = rf_wa_reg;
    assign br_type = br_type_reg;

    always @(*) begin
        alu_op = op_res; 
    end
    always @(*) begin
        imm = imm_reg;
    end
    assign dmem_access = dmem_access_reg;
    assign rf_we = we;
    assign alu_src0_sel = sel0;
    assign alu_src1_sel = sel1;
    

    always @(*) begin
        temp0 = inst[21:15];
        temp1 = inst[24:15];
        temp2 = inst[25:15];
    end
    //首先判断inst[15:31]，即inst为R型
    always @(*) begin
        case (inst[31:15])
            17'd32: begin
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                op_res = `ADD;
                sel0 = 0;
                sel1 = 0;
                we = 1;
                imm_reg = 32'b0;
                rf_wd_sel = 2'd1;
                br_type_reg = 4'd0;
                dmem_access_reg = 4'd0;
            end 
            17'd34: begin
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                op_res = `SUB;
                sel0 = 0;
                sel1 = 0;
                we = 1;
                imm_reg = 32'b0;
                rf_wd_sel = 2'd1;
                br_type_reg = 4'd0;
                dmem_access_reg = 4'd0;
            end
            17'd36: begin
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                op_res = `SLT;
                sel0 = 0;
                sel1 = 0;
                we = 1;
                imm_reg = 32'b0;
                rf_wd_sel = 2'd1;
                br_type_reg = 4'd0;
                dmem_access_reg = 4'd0;
            end
            17'd37: begin
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                op_res = `SLTU;
                sel0 = 0;
                sel1 = 0;
                we = 1;
                imm_reg = 32'b0;
                rf_wd_sel = 2'd1;
                br_type_reg = 4'd0;
                dmem_access_reg = 4'd0;
            end
            17'd40: begin
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                op_res = `NOR;
                sel0 = 0;
                sel1 = 0;
                we = 1;
                imm_reg = 32'b0;
                rf_wd_sel = 2'd1;
                br_type_reg = 4'd0;
                dmem_access_reg = 4'd0;
            end
            17'd41: begin
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                op_res = `AND;
                sel0 = 0;
                sel1 = 0;
                we = 1;
                imm_reg = 32'b0;
                rf_wd_sel = 2'd1;
                br_type_reg = 4'd0;
                dmem_access_reg = 4'd0;
            end
            17'd42: begin
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                op_res = `OR;
                sel0 = 0;
                sel1 = 0;
                we = 1;
                rf_wd_sel = 2'd1;
                imm_reg = 32'b0;
                br_type_reg = 4'd0;
                dmem_access_reg = 4'd0;
            end
            17'd43: begin
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                op_res = `XOR;
                sel0 = 0;
                sel1 = 0;
                we = 1;
                imm_reg = 32'b0;
                rf_wd_sel = 2'd1;
                br_type_reg = 4'd0;
                dmem_access_reg = 4'd0;
            end
            17'd46: begin
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                op_res = `SLL;
                sel0 = 0;
                sel1 = 0;
                we = 1;
                imm_reg = 32'b0;
                rf_wd_sel = 2'd1;
                br_type_reg = 4'd0;
                dmem_access_reg = 4'd0;
            end
            17'd47: begin
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                op_res = `SRL;
                sel0 = 0;
                sel1 = 0;
                we = 1;
                imm_reg = 32'b0;
                rf_wd_sel = 2'd1;
                br_type_reg = 4'd0;
                dmem_access_reg = 4'd0;
            end
            17'd48: begin
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                op_res = `SRA;
                sel0 = 0;
                sel1 = 0;
                we = 1;
                imm_reg = 32'b0;
                rf_wd_sel = 2'd1;
                br_type_reg = 4'd0;
                dmem_access_reg = 4'd0;
            end
            17'd129: begin
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                op_res = `SLL;
                sel0 = 0;
                we = 1;
                imm_reg = {27'b0, inst[14:10]};
                sel1 = 1;
                rf_wd_sel = 2'd1;
                br_type_reg = 4'd0;
                dmem_access_reg = 4'd0;
            end
            17'd137: begin
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                op_res = `SRL;
                sel0 = 0;
                we = 1;
                imm_reg = {27'b0, inst[14:10]};
                sel1 = 1;
                rf_wd_sel = 2'd1;
                br_type_reg = 4'd0;
                dmem_access_reg = 4'd0;
            end
            17'd145: begin
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                op_res = `SRA;
                sel0 = 0;
                we = 1;
                imm_reg = {27'b0, inst[14:10]};
                sel1 = 1;
                rf_wd_sel = 2'd1;
                br_type_reg = 4'd0;
                dmem_access_reg = 4'd0;
            end
            {10'd8, temp0}: begin
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                sel1 = 1;
                sel0 = 0;
                we = 1;
                imm_reg = {{20{inst[21]}}, inst[21:10]};
                op_res = `SLT;
                rf_wd_sel = 2'd1;
                br_type_reg = 4'd0;
                dmem_access_reg = 4'd0;
            end
            {10'd9, temp0}: begin
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                sel1 = 1;
                sel0 = 0;
                we = 1;
                imm_reg = {{20{inst[21]}}, inst[21:10]};
                rf_wd_sel = 2'd1;
                op_res = `SLTU;
                br_type_reg = 4'd0;
                dmem_access_reg = 4'd0;
            end
            {10'd10, temp0}: begin
                //addi.w
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                sel0 = 0;
                sel1 = 1;
                we = 1;
                op_res = `ADD;
                imm_reg = {{20{inst[21]}}, inst[21:10]};
                rf_wd_sel = 2'd1;
                br_type_reg = 4'd0;
                dmem_access_reg = 4'd0;
            end
            {10'd13, temp0}: begin
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                br_type_reg = 4'd0;
                sel1 = 1;
                sel0 = 0;
                we = 1;
                imm_reg = {20'b0, inst[21:10]};
                rf_wd_sel = 2'd1;
                op_res = `AND;
                dmem_access_reg = 4'd0;
            end
            {10'd14, temp0}: begin
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                sel1 = 1;
                sel0 = 0;
                we = 1;
                imm_reg = {20'b0, inst[21:10]};
                op_res = `OR;
                rf_wd_sel = 2'd1;
                br_type_reg = 4'd0;
                dmem_access_reg = 4'd0;
            end
            {10'd15, temp0}: begin
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                sel1 = 1;
                sel0 = 0;
                we = 1;
                imm_reg = {20'b0, inst[21:10]};
                rf_wd_sel = 2'd1;
                op_res = `XOR;
                br_type_reg = 4'd0;
                dmem_access_reg = 4'd0;
            end
            {7'd10, temp1}: begin
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                //LU12I
                imm_reg = {inst[24:5], 12'b0};
                sel1 = 1;
                sel0 = 0;
                we = 1;
                op_res = `SRC1;
                rf_wd_sel = 2'd1;
                br_type_reg = 4'd0;
                dmem_access_reg = 4'd0;
            end 
            {7'd14, temp1}: begin
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                op_res = `ADD;
                we = 1;
                sel0 = 1;
                sel1 = 1;
                imm_reg = {inst[24:5], 12'b0};
                rf_wd_sel = 2'd1;
                br_type_reg = 4'd0;
                dmem_access_reg = 4'd0;
            end
            17'd65536: begin
                //HALT
                we = 0;
                sel0 = 1;
                sel1 = 1;
                op_res = `ADD;
                dmem_access_reg = 4'd0;
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                imm_reg = 32'd0;
                rf_wd_sel = 2'd1;
                br_type_reg = 4'd0;
            end
            {6'd19, temp2}: begin
                //jirl
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                rf_wd_sel = 0;
                sel0 = 0;
                sel1 = 1;
                op_res = `ADD;//计算PC值
                imm_reg = {{14{inst[25]}}, inst[25:10],2'b00};
                we = 1;
                br_type_reg = 4'd1;
                dmem_access_reg = 4'd0;
            end
            {6'd20, temp2}: begin
                //B
                rf_wa_reg = inst[4:0];//其实无作用
                rf_ra1_reg = inst[14:10];
                rf_wd_sel = 1;
                sel0 = 1;//PC
                sel1 = 1;//imm
                op_res = `ADD;//计算PC值
                imm_reg = {{4{inst[9]}}, inst[9:0], inst[25:10], 2'b00};
                we = 0;
                br_type_reg = 4'd1;
                dmem_access_reg = 4'd0;
            end
            {6'd21, temp2}: begin
                //BL
                rf_ra1_reg = inst[14:10];
                rf_wa_reg = 5'd1;
                rf_wd_sel = 0;
                sel0 = 1;//PC
                sel1 = 1;//imm
                op_res = `ADD;//计算PC值
                imm_reg = {{4{inst[9]}}, inst[9:0], inst[25:10], 2'b00};
                we = 1;
                br_type_reg = 4'd1;
                dmem_access_reg = 4'd0;
            end
            {6'd22, temp2}: begin
                //beq
                rf_wa_reg = 5'd1;
                rf_ra1_reg = inst[4:0];
                rf_wd_sel = 0;
                sel0 = 1;//PC
                sel1 = 1;//imm
                op_res = `ADD;//计算PC值
                imm_reg = {{14{inst[25]}}, inst[25:10],2'b00};
                we = 0;
                br_type_reg = 4'd2;
                dmem_access_reg = 4'd0;
            end
            {6'd23, temp2}: begin
                //bne
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[4:0];
                rf_wd_sel = 0;
                sel0 = 1;//PC
                sel1 = 1;//imm
                op_res = `ADD;//计算PC值
                imm_reg = {{14{inst[25]}}, inst[25:10],2'b00};
                we = 0;
                br_type_reg = 4'd3;
                dmem_access_reg = 4'd0;
            end
            {6'd24, temp2}: begin
                //blt
                rf_ra1_reg = inst[4:0];
                rf_wa_reg = 5'd1;
                rf_wd_sel = 0;
                sel0 = 1;//PC
                sel1 = 1;//imm
                op_res = `ADD;//计算PC值
                imm_reg = {{14{inst[25]}}, inst[25:10],2'b00};
                we = 0;
                br_type_reg = 4'd4;
                dmem_access_reg = 4'd0;
            end
            {6'd25, temp2}: begin
                //bge
                rf_ra1_reg = inst[4:0];
                rf_wa_reg = 5'd1;
                rf_wd_sel = 0;
                sel0 = 1;//PC
                sel1 = 1;//imm
                op_res = `ADD;//计算PC值
                imm_reg = {{14{inst[25]}}, inst[25:10],2'b00};
                we = 0;
                br_type_reg = 4'd5;
                dmem_access_reg = 4'd0;
            end
            {6'd26, temp2}: begin
                //bltu
                rf_ra1_reg = inst[4:0];
                rf_wa_reg = 5'd1;
                rf_wd_sel = 0;
                sel0 = 1;//PC
                sel1 = 1;//imm
                op_res = `ADD;//计算PC值
                imm_reg = {{14{inst[25]}}, inst[25:10],2'b00};
                we = 0;
                br_type_reg = 4'd6;
                dmem_access_reg = 4'd0;
            end
            {6'd27, temp2}: begin
                //bgeu
                rf_ra1_reg = inst[4:0];
                rf_wa_reg = 5'd1;
                rf_wd_sel = 0;
                sel0 = 1;//PC
                sel1 = 1;//imm
                op_res = `ADD;//计算PC值
                imm_reg = {{14{inst[25]}}, inst[25:10],2'b00};
                we = 0;
                br_type_reg = 4'd7;
                dmem_access_reg = 4'd0;
            end
            {10'd160, temp0}: begin
                //LD.B
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                we = 1;
                sel0 = 0;//rj
                sel1 = 1;//imm
                imm_reg = {{20{inst[21]}}, inst[21:10]};
                op_res = `ADD;
                rf_wd_sel = 2;
                dmem_access_reg = 4'd1;
                br_type_reg = 4'd0;
            end
            {10'd161, temp0}: begin
                //LD.H
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                we = 1;
                sel0 = 0;//rj
                sel1 = 1;//imm
                imm_reg = {{20{inst[21]}}, inst[21:10]};
                op_res = `ADD;
                rf_wd_sel = 2;
                dmem_access_reg = 4'd0;
                br_type_reg = 4'd0;
            end
            {10'd162, temp0}: begin
                //LD.W
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                we = 1;
                sel0 = 0;//rj
                sel1 = 1;//imm
                imm_reg = {{20{inst[21]}}, inst[21:10]};
                op_res = `ADD;
                rf_wd_sel = 2;
                dmem_access_reg = 4'd6;
                br_type_reg = 4'd0;
            end
            {10'd164, temp0}: begin
                //ST.B
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[4:0];
                we = 0;
                sel0 = 0;//rj
                sel1 = 1;//imm
                imm_reg = {{20{inst[21]}}, inst[21:10]};
                op_res = `ADD;
                rf_wd_sel = 2;
                dmem_access_reg = 4'd5;
                br_type_reg = 4'd0;
            end
            {10'd165, temp0}: begin
                //ST.H
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[4:0];
                we = 0;
                sel0 = 0;//rj
                sel1 = 1;//imm
                imm_reg = {{20{inst[21]}}, inst[21:10]};
                op_res = `ADD;
                rf_wd_sel = 2;
                dmem_access_reg = 4'd4;
                br_type_reg = 4'd0;
            end
            {10'd166, temp0}: begin
                //ST.W
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[4:0];
                we = 0;
                sel0 = 0;//rj
                sel1 = 1;//imm
                imm_reg = {{20{inst[21]}}, inst[21:10]};
                op_res = `ADD;
                rf_wd_sel = 2;
                dmem_access_reg = 4'd7;
                br_type_reg = 4'd0;
            end
            {10'd168, temp0}: begin
                //LD.BU
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                we = 1;
                sel0 = 0;//rj
                sel1 = 1;//imm
                imm_reg = {{20{inst[21]}}, inst[21:10]};
                op_res = `ADD;
                rf_wd_sel = 2;
                dmem_access_reg = 4'd3;
                br_type_reg = 4'd0;
            end
            {10'd169, temp0}: begin
                //LD.HU
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                we = 1;
                sel0 = 0;//rj
                sel1 = 1;//imm
                imm_reg = {{20{inst[21]}}, inst[21:10]};
                op_res = `ADD;
                rf_wd_sel = 2;
                dmem_access_reg = 4'd2;
                br_type_reg = 4'd0;
            end
            default: begin
                rf_wa_reg = inst[4:0];
                rf_ra1_reg = inst[14:10];
                we = 1;
                sel0 = 0;//rj
                sel1 = 1;//imm
                imm_reg = {{20{inst[21]}}, inst[21:10]};
                op_res = `ADD;
                rf_wd_sel = 2;
                dmem_access_reg = 4'd3;
                br_type_reg = 4'd0;

            end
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