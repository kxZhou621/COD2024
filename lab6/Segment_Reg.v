module Seg_Reg (
    input clk,
    input rst,
    input en,
    input stall,
    input flush,

    input commit_in,
    output reg commit_out,
///////////////////////////////////////////
    input [31:0] inst_in,
    output reg [31:0] inst_out,

    input [31:0] pc_in,
    output reg [31:0] pc_out,

    input [31:0] pcadd4_in,
    output reg [31:0] pcadd4_out,
///////////////////////////////////////////
    input [31:0] dout_rk_in,
    output reg [31:0] dout_rk_out,

    input [31:0] dout_rj_in,
    output reg [31:0] dout_rj_out,

    input [4:0] rj_addr_in,
    output reg [4:0] rj_addr_out,

    input [4:0] rk_addr_in,
    output reg [4:0] rk_addr_out,

    input alu_src0_sel_in,
    output reg alu_src0_sel_out,

    input alu_src1_sel_in,
    output reg alu_src1_sel_out,

    input [31:0] imm_in,
    output reg [31:0] imm_out,

    input [4:0] rf_wa_in,
    output reg [4:0] rf_wa_out,

    input rf_we_in,
    output reg rf_we_out,
    
    input [1:0] rf_wd_sel_in,
    output reg [1:0] rf_wd_sel_out,

    input [31:0] dmem_wd_in_in, //dout_rk_mem
    output reg [31:0] dmem_wd_in_out,   

    input [31:0] dmem_rd_out_in,
    output reg [31:0] dmem_rd_out_out, 

    input [3:0] dmem_access_in,
    output reg [3:0] dmem_access_out,

    input dmem_we_in,
    output reg dmem_we_out,

    input [4:0] alu_op_in,
    output reg [4:0] alu_op_out,

    input [3:0] br_type_in,
    output reg [3:0] br_type_out,
/////////////////////////////////////////////
    input [31:0] alu_res_in,
    output reg [31:0] alu_res_out
);

always @(posedge clk) begin
    if (rst) begin
        // rst 操作的逻辑
        commit_out<=0;
        inst_out<=0;
        pc_out<=0;
        pcadd4_out<=0;
        dout_rj_out<=0;
        dout_rk_out<=0;
        alu_src0_sel_out<=0;
        alu_src1_sel_out<=0;
        imm_out<=0;
        rj_addr_out<=0;
        rk_addr_out<=0;
        rf_wa_out<=0;
        rf_we_out<=0;
        rf_wd_sel_out<=0;
        dmem_wd_in_out<=0;
        dmem_rd_out_out<=0;
        dmem_access_out<=0;
        dmem_we_out<=0;
        alu_op_out<=0;
        br_type_out<=0;
        alu_res_out<=0;
    end
    else if (en) begin
        if(flush) begin 
            //nop视为addi r0 r0 0
            commit_out<=0;
            inst_out<=32'h0280_0000;
            pc_out<=pc_in; 
            pcadd4_out<=pcadd4_in;
            dout_rj_out<=0;
            dout_rk_out<=0;
            alu_src0_sel_out<=0;
            alu_src1_sel_out<=0;
            imm_out<=0;
            rf_wa_out<=0;
            rf_we_out<=0;
            rk_addr_out<=0;
            rj_addr_out<=0;
            rf_wd_sel_out<=0;
            dmem_wd_in_out<=0;
            dmem_rd_out_out<=0;
            dmem_access_out<=0;
            dmem_we_out<=0;
            alu_op_out<=0;
            br_type_out<=0;
            alu_res_out<=0;
        end
        else if(stall) begin
            ;
        end
        else begin
            commit_out<=commit_in;
            inst_out<=inst_in;
            pc_out<=pc_in;
            pcadd4_out<=pcadd4_in;
            dout_rj_out<=dout_rj_in;
            dout_rk_out<=dout_rk_in;
            alu_src0_sel_out<=alu_src0_sel_in;
            alu_src1_sel_out<=alu_src1_sel_in;
            imm_out<=imm_in;
            rf_wa_out<=rf_wa_in;
            rf_we_out<=rf_we_in;
            rj_addr_out<=rj_addr_in;
            rk_addr_out<=rk_addr_in;
            rf_wd_sel_out<=rf_wd_sel_in;
            dmem_wd_in_out<=dmem_wd_in_in;
            dmem_rd_out_out<=dmem_rd_out_in;
            dmem_access_out<=dmem_access_in;
            dmem_we_out<=dmem_we_in;
            alu_op_out<=alu_op_in;
            br_type_out<=br_type_in;
            alu_res_out<=alu_res_in;
        end
    end
end

endmodule