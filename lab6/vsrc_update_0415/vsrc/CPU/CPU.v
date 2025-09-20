//`include "./include/config.v"

module CPU (
    input                   [ 0 : 0]            clk,
    input                   [ 0 : 0]            rst,

    input                   [ 0 : 0]            global_en,

/* ------------------------------ Memory (inst) ----------------------------- */
    output                  [31 : 0]            imem_raddr,
    input                   [31 : 0]            imem_rdata,

/* ------------------------------ Memory (data) ----------------------------- */
    input                   [31 : 0]            dmem_rdata, 
    output                  [ 0 : 0]            dmem_we,    
    output                  [31 : 0]            dmem_addr,  
    output                  [31 : 0]            dmem_wdata, 

/* ---------------------------------- Debug --------------------------------- */
    output                  [ 0 : 0]            commit,
    output                  [31 : 0]            commit_pc,
    output                  [31 : 0]            commit_inst,
    output                  [ 0 : 0]            commit_halt,
    output                  [ 0 : 0]            commit_reg_we,
    output                  [ 4 : 0]            commit_reg_wa,
    output                  [31 : 0]            commit_reg_wd,
    output                  [ 0 : 0]            commit_dmem_we,
    output                  [31 : 0]            commit_dmem_wa,
    output                  [31 : 0]            commit_dmem_wd,

    input                   [ 4 : 0]            debug_reg_ra,
    output                  [31 : 0]            debug_reg_rd
);

wire stall_if_id,stall_id_ex,stall_ex_mem,stall_mem_wb, stall_pc;
reg flush_if_id,flush_id_ex,flush_ex_mem,flush_mem_wb, flush_pc; 

// TODO        

// IF阶段
//有效comm, pc, pcadd4, inst
wire [31:0] pcadd4_if;
wire [0:0] commit_if;
wire [31:0] pc_if, npc_ex;
PC my_pc (
    .clk    (clk        ),
    .rst    (rst        ),
    .en     (global_en  ),    // 当 global_en 为高电平时，PC 才会更新，CPU 才会执行指令。
    .npc    (npc_ex    ),
    .pc     (pc_if     ),
    .stall(stall_pc),
    .flush(flush_pc)
);


assign pcadd4_if = pc_if + 4;
assign imem_raddr = pc_if;
wire [31:0] inst_if;
assign inst_if = imem_rdata;

Seg_Reg IF_ID(
    .clk(clk),
    .rst(rst),
    .en(global_en),
    .stall(stall_if_id),
    .flush(flush_if_id),

    .commit_in(commit_if),
    .commit_out(commit_id),
    .inst_in(inst_if),
    .inst_out(inst_id),
    .pc_in(pc_if),
    .pc_out(pc_id),
    .pcadd4_in(pcadd4_if),
    .pcadd4_out(pcadd4_id),
    .dout_rk_in(0),
    .dout_rk_out(), //no care
    .dout_rj_in(0),
    .dout_rj_out(), 
    .rj_addr_in(0),
    .rj_addr_out(),
    .rk_addr_in(0),
    .rk_addr_out(),
    .alu_src0_sel_in(0),
    .alu_src0_sel_out(),
    .alu_src1_sel_in(0),
    .alu_src1_sel_out(),
    .imm_in(0),
    .imm_out(),
    .rf_wa_in(0),
    .rf_wa_out(),
    .rf_we_in(0),
    .rf_we_out(),
    .rf_wd_sel_in(0),
    .rf_wd_sel_out(),
    .dmem_wd_in_in(0),
    .dmem_wd_in_out(),
    .dmem_rd_out_in(0),
    .dmem_rd_out_out(),
    .dmem_access_in(0),
    .dmem_access_out(),
    .dmem_we_in(0),
    .dmem_we_out(),
    .alu_op_in(0),
    .alu_op_out(),
    .br_type_in(0),
    .br_type_out(),
    .alu_res_in(0),
    .alu_res_out() 
);

//  ID
//有效pcadd4, pc, dout_rk, dout_rj, imm, alu_src0_sel, alu_src1_sel, alu_op, dmem_access
// rf_wd_sel, brtype, inst, rf_wa
wire          [ 0 : 0]            commit_id;
wire          [31 : 0]            pcadd4_id;
wire          [31 : 0]            pc_id;
wire          [31 : 0]            inst_id;
wire          [ 4 : 0]            alu_op_id;
wire          [31 : 0]            imm_id;
wire          [ 4 : 0]            rka_id;
wire          [ 4 : 0]            rja_id;

wire          [ 4 : 0]            rf_wa_id;
wire          [ 0 : 0]            rf_we_id;
wire          [ 0 : 0]            alu_src0_sel_id;
wire          [ 0 : 0]            alu_src1_sel_id;
wire          [ 3 : 0]            dmem_access_id;
wire          [ 1 : 0]            rf_wd_sel_id;
wire          [ 3 : 0]            br_type_id;

wire          [31 : 0]            rf_wd_wb; //wb
wire          [31 : 0]            dout_rk_id;
wire          [31 : 0]            dout_rj_id;


DECODER decoder(
        .inst(inst_id),
        .alu_op(alu_op_id),
        .imm(imm_id),
        .rf_ra0(rja_id), //对应rj
        .rf_ra1(rka_id), //对应rk
        .rf_wa(rf_wa_id),
        .rf_we(rf_we_id),
        .alu_src0_sel(alu_src0_sel_id),
        .alu_src1_sel(alu_src1_sel_id),
        .dmem_access(dmem_access_id),
        .rf_wd_sel(rf_wd_sel_id),
        .br_type(br_type_id)
);

//寄存器文件
REG_FILE reg_file(
    .clk(clk),
    .ra1(rka_id),
    .ra2(rja_id),
    .wa(rf_wa_wb),
    .we(rf_we_wb),
    .din(rf_wd_wb),  //wb
    .dout1(dout_rk_id),
    .dout2(dout_rj_id),
    .debug_reg_ra(debug_reg_ra),
    .debug_reg_rd(debug_reg_rd)
);

Seg_Reg ID_EX(
    .clk(clk),
    .rst(rst),
    .en(global_en),
    .stall(stall_id_ex),
    .flush(flush_id_ex),

    .commit_in(commit_id),
    .commit_out(commit_ex),
    .inst_in(inst_id),
    .inst_out(inst_ex),
    .pc_in(pc_id),
    .pc_out(pc_ex),
    .pcadd4_in(pcadd4_id),
    .pcadd4_out(pcadd4_ex),
    .dout_rk_in(dout_rk_id),
    .dout_rk_out(dout_rk_ex), 
    .dout_rj_in(dout_rj_id),
    .dout_rj_out(dout_rj_ex), 
    .rj_addr_in(rja_id),
    .rj_addr_out(rj_addr_ex),
    .rk_addr_in(rka_id),
    .rk_addr_out(rk_addr_ex),
    .alu_src0_sel_in(alu_src0_sel_id),
    .alu_src0_sel_out(alu_src0_sel_ex),
    .alu_src1_sel_in(alu_src1_sel_id),
    .alu_src1_sel_out(alu_src1_sel_ex),
    .imm_in(imm_id),
    .imm_out(imm_ex),
    .rf_wa_in(rf_wa_id),
    .rf_wa_out(rf_wa_ex),
    .rf_we_in(rf_we_id),
    .rf_we_out(rf_we_ex),
    .rf_wd_sel_in(rf_wd_sel_id),
    .rf_wd_sel_out(rf_wd_sel_ex),
    .dmem_wd_in_in(0),
    .dmem_wd_in_out(),
    .dmem_rd_out_in(0),
    .dmem_rd_out_out(),
    .dmem_access_in(dmem_access_id),
    .dmem_access_out(dmem_access_ex),
    .dmem_we_in(0),
    .dmem_we_out(),
    .alu_op_in(alu_op_id),
    .alu_op_out(alu_op_ex),
    .br_type_in(br_type_id),
    .br_type_out(br_type_ex),
    .alu_res_in(0),
    .alu_res_out() 
);

//  EX
//有效alu_res, rf_wa, pcadd4, dout_rk, dmem_access, rf_wd_sel
//inst, pc
wire          [ 0 : 0]            commit_ex;
wire          [31 : 0]            pc_ex;
wire          [31 : 0]            inst_ex;
wire          [31 : 0]            pcadd4_ex;
wire          [31 : 0]            dout_rj_ex;
wire          [31 : 0]            dout_rk_ex;
wire          [31 : 0]            imm_ex;
wire          [ 0 : 0]            alu_src0_sel_ex;
wire          [ 0 : 0]            alu_src1_sel_ex;
wire          [ 3 : 0]            dmem_access_ex;
wire          [ 1 : 0]            rf_wd_sel_ex;
wire          [ 3 : 0]            br_type_ex;
wire          [ 4 : 0]            alu_op_ex;
wire          [31 : 0]            alu_res_ex;
wire          [ 1 : 0]            npc_sel_ex;

wire          [ 4 : 0]            rf_wa_ex;
wire          [ 0 : 0]            rf_we_ex;
wire          [ 4 : 0]            rj_addr_ex;
wire          [ 4 : 0]            rk_addr_ex;
//选择npc
NPC_MUX npc_mux(
    .pc_add4(pcadd4_if),
    .pc_offset(alu_res_ex),
    .npc_sel(npc_sel_ex[0]),
    .npc(npc_ex)
);

wire rf_rj_fe, rf_rk_fe;
wire [31:0] rf_rj_fd, rf_rk_fd;
//前递模块
Fowarding forwarding(
    .rf_we_mem(rf_we_mem),
    .rf_we_wb(rf_we_wb),
    .rf_wa_mem(rf_wa_mem),
    .rf_wa_wb(rf_wa_wb),
    .rf_wd_mem(alu_res_mem),
    .rf_wd_wb(rf_wd_wb),
    .rj_addr_ex(rj_addr_ex),
    .rk_addr_ex(rk_addr_ex),
    .rf_wd_sel_mem(rf_wd_sel_mem),
    .rf_rj_fe(rf_rj_fe),
    .rf_rk_fe(rf_rk_fe),
    .rf_rj_fd(rf_rj_fd),
    .rf_rk_fd(rf_rk_fd)
);

//二选一选择src0、src1
wire [31:0] alu_src0_ex, alu_src1_ex;
wire [31:0] alu_src0_temp, alu_src1_temp;
MUX1 mux_1(
    .src0(alu_src0_temp),
    .src1(pc_ex),
    .sel(alu_src0_sel_ex),
    .res(alu_src0_ex)
);
MUX1 mux_2(
    .src0(alu_src1_temp),
    .src1(imm_ex),
    .sel(alu_src1_sel_ex),
    .res(alu_src1_ex)
);

MUX1 mux_3(
    .src0(dout_rj_ex),
    .src1(rf_rj_fd),
    .sel(rf_rj_fe),
    .res(alu_src0_temp)
);

MUX1 mux_4(
    .src0(dout_rk_ex),
    .src1(rf_rk_fd),
    .sel(rf_rk_fe),
    .res(alu_src1_temp)
);

ALU alu(
    .alu_src0(alu_src0_ex),
    .alu_src1(alu_src1_ex),
    .alu_op(alu_op_ex),
    .alu_res(alu_res_ex)
);

//判断分支跳转
BRANCH branch(
    .br_type(br_type_ex),
    .br_src0(alu_src0_temp),
    .br_src1(alu_src1_temp),
    .npc_sel(npc_sel_ex)
);


wire flush_id_ex_wire, flush_if_id_wire;
SegCtrl segctrl(
    .rf_we_ex(rf_we_ex),
    .rf_wd_sel_ex(rf_wd_sel_ex),
    .rf_wa_ex(rf_wa_ex),
    .rf_rj_id(rja_id),
    .rf_rk_id(rka_id),
    .npc_sel_ex(npc_sel_ex),
    .stall_pc(stall_pc),
    .stall_if_id(stall_if_id),
    .flush_if_id(flush_if_id_wire),
    .flush_id_ex(flush_id_ex_wire)
);

always @(*) begin
    flush_if_id = flush_if_id_wire;
    flush_id_ex = flush_id_ex_wire;
end
always @(*) begin
    flush_ex_mem=0;
    flush_mem_wb=0;
    flush_pc=0;
end
assign stall_id_ex=0;
assign stall_ex_mem=0;
assign stall_mem_wb=0;

Seg_Reg EX_MEM(
    .clk(clk),
    .rst(rst),
    .en(global_en),
    .stall(stall_ex_mem),
    .flush(flush_ex_mem),

    .commit_in(commit_ex),
    .commit_out(commit_mem),
    .inst_in(inst_ex),
    .inst_out(inst_mem),
    .pc_in(pc_ex),
    .pc_out(pc_mem),
    .pcadd4_in(pcadd4_ex),
    .pcadd4_out(pcadd4_mem),
    .dout_rk_in(0),
    .dout_rk_out(), 
    .dout_rj_in(0),
    .dout_rj_out(), 
    .rj_addr_in(0),
    .rj_addr_out(),
    .rk_addr_in(0),
    .rk_addr_out(),
    .alu_src0_sel_in(0),
    .alu_src0_sel_out(),
    .alu_src1_sel_in(0),
    .alu_src1_sel_out(),
    .imm_in(0),
    .imm_out(),
    .rf_wa_in(rf_wa_ex),
    .rf_wa_out(rf_wa_mem),
    .rf_we_in(rf_we_ex),
    .rf_we_out(rf_we_mem),
    .rf_wd_sel_in(rf_wd_sel_ex),
    .rf_wd_sel_out(rf_wd_sel_mem),
    .dmem_wd_in_in(dout_rk_ex),
    .dmem_wd_in_out(dout_rk_mem),
    .dmem_rd_out_in(0),
    .dmem_rd_out_out(),
    .dmem_access_in(dmem_access_ex),
    .dmem_access_out(dmem_access_mem),
    .dmem_we_in(0),
    .dmem_we_out(),
    .alu_op_in(0),
    .alu_op_out(),
    .br_type_in(0),
    .br_type_out(),
    .alu_res_in(alu_res_ex),
    .alu_res_out(alu_res_mem) 
);

//  MEM
//有效alu_res, dmem_rd_out, pcadd4, rf_ra0/1, rf_wd_sel, pc, inst, dmem_wd
wire          [ 0 : 0]            commit_mem;
wire          [31 : 0]            pcadd4_mem;
wire          [31 : 0]            alu_res_mem;
wire          [31 : 0]            dmem_rd_out_mem;
wire          [31 : 0]            dout_rk_mem;
wire          [ 3 : 0]            dmem_access_mem;
wire          [ 1 : 0]            rf_wd_sel_mem;
wire          [31 : 0]            pc_mem;
wire          [31 : 0]            inst_mem;
wire          [ 4 : 0]            rf_wa_mem;
wire          [ 0 : 0]            rf_we_mem;
reg                               dmem_we_mem;


//访存单元
assign dmem_addr = alu_res_mem;
SLU slu(
    .addr(alu_res_mem),
    .dmem_access(dmem_access_mem),
    .wd_in(dout_rk_mem),
    .rd_in(dmem_rdata),
    .rd_out(dmem_rd_out_mem),
    .wd_out(dmem_wdata)
);

always @(*) begin
    if ((dmem_access_mem == 4'd4) || (dmem_access_mem == 4'd5) || (dmem_access_mem == 4'd7)) begin
        dmem_we_mem = 1;
    end
    else
        dmem_we_mem = 0;
end


Seg_Reg MEM_WB(
    .clk(clk),
    .rst(rst),
    .en(global_en),
    .stall(stall_mem_wb),
    .flush(flush_mem_wb),

    .commit_in(commit_mem),
    .commit_out(commit_wb),
    .inst_in(inst_mem),
    .inst_out(inst_wb),
    .pc_in(pc_mem),
    .pc_out(pc_wb),
    .pcadd4_in(pcadd4_mem),
    .pcadd4_out(pcadd4_wb),
    .dout_rk_in(0),
    .dout_rk_out(), 
    .dout_rj_in(0),
    .dout_rj_out(), 
    .rj_addr_in(0),
    .rj_addr_out(),
    .rk_addr_in(0),
    .rk_addr_out(),
    .alu_src0_sel_in(0),
    .alu_src0_sel_out(),
    .alu_src1_sel_in(0),
    .alu_src1_sel_out(),
    .imm_in(0),
    .imm_out(),
    .rf_wa_in(rf_wa_mem),
    .rf_wa_out(rf_wa_wb),
    .rf_we_in(rf_we_mem),
    .rf_we_out(rf_we_wb),
    .rf_wd_sel_in(rf_wd_sel_mem),
    .rf_wd_sel_out(rf_wd_sel_wb),
    .dmem_wd_in_in(dmem_wdata),
    .dmem_wd_in_out(dmem_wdata_wb), //借用wd_in，实则为wd_out
    .dmem_rd_out_in(dmem_rd_out_mem),
    .dmem_rd_out_out(dmem_rd_out_wb),
    .dmem_access_in(0),
    .dmem_access_out(),
    .dmem_we_in(dmem_we_mem),
    .dmem_we_out(dmem_we_wb_wire),
    .alu_op_in(0),
    .alu_op_out(),
    .br_type_in(0),
    .br_type_out(),
    .alu_res_in(alu_res_mem),
    .alu_res_out(alu_res_wb) 
);

//  WB
wire          [ 0 : 0]            commit_wb;
wire          [31 : 0]            pcadd4_wb;
wire          [31 : 0]            alu_res_wb; //dmem_addr_wb
wire          [31 : 0]            dmem_rd_out_wb;
wire          [ 1 : 0]            rf_wd_sel_wb;
wire          [31 : 0]            pc_wb;
wire          [31 : 0]            inst_wb;
wire          [ 4 : 0]            rf_wa_wb;
wire          [ 0 : 0]            rf_we_wb;
reg                               dmem_we_wb;
wire                              dmem_we_wb_wire;
wire          [31 : 0]            dmem_wdata_wb;

always @(*) begin
    dmem_we_wb = dmem_we_wb_wire;
end

//选择寄存器要存入的数据
MUX2 mux2(
    .src0(pcadd4_wb),
    .src1(alu_res_wb),
    .src2(dmem_rd_out_wb),
    .src3(32'd0),
    .sel(rf_wd_sel_wb),
    .res(rf_wd_wb)
);

assign dmem_we = dmem_we_mem;

/* -------------------------------------------------------------------------- */
/*                                    Commit                                  */
/* -------------------------------------------------------------------------- */

    assign commit_if = 1'H1;

    reg  [ 0 : 0]   commit_reg          ;
    reg  [31 : 0]   commit_pc_reg       ;
    reg  [31 : 0]   commit_inst_reg     ;
    reg  [ 0 : 0]   commit_halt_reg     ;
    reg  [ 0 : 0]   commit_reg_we_reg   ;
    reg  [ 4 : 0]   commit_reg_wa_reg   ;
    reg  [31 : 0]   commit_reg_wd_reg   ;
    reg  [ 0 : 0]   commit_dmem_we_reg  ;
    reg  [31 : 0]   commit_dmem_wa_reg  ;
    reg  [31 : 0]   commit_dmem_wd_reg  ;

    `define HALT_INST 32'h80000000;
    always @(posedge clk) begin
        if (rst) begin
            commit_reg          <= 1'H0;
            commit_pc_reg       <= 32'H0;
            commit_inst_reg     <= 32'H0;
            commit_halt_reg     <= 1'H0;
            commit_reg_we_reg   <= 1'H0;
            commit_reg_wa_reg   <= 5'H0;
            commit_reg_wd_reg   <= 32'H0;
            commit_dmem_we_reg  <= 1'H0;
            commit_dmem_wa_reg  <= 32'H0;
            commit_dmem_wd_reg  <= 32'H0;
        end
        //此时提交的状态为已经执行完的指令的该指令，执行这条指令时的pc等等，以及执行该指令时的寄存器与内存写状态
        else if (global_en) begin
            //一条指令执行完才会提交
            commit_reg          <= commit_wb;
            commit_pc_reg       <= pc_wb;       // TODO
            commit_inst_reg     <= inst_wb;       // TODO
            commit_halt_reg     <= (inst_wb == 32'h80000000);       // TODO
            commit_reg_we_reg   <= rf_we_wb;       // TODO
            commit_reg_wa_reg   <= rf_wa_wb;       // TODO
            commit_reg_wd_reg   <= rf_wd_wb;       // TODO
            commit_dmem_we_reg  <= dmem_we_wb;
            commit_dmem_wa_reg  <= alu_res_wb;
            commit_dmem_wd_reg  <= dmem_wdata_wb;
        end
    end

    assign commit               = commit_reg;
    assign commit_pc            = commit_pc_reg;
    assign commit_inst          = commit_inst_reg;
    assign commit_halt          = commit_halt_reg;
    assign commit_reg_we        = commit_reg_we_reg;
    assign commit_reg_wa        = commit_reg_wa_reg;
    assign commit_reg_wd        = commit_reg_wd_reg;
    assign commit_dmem_we       = commit_dmem_we_reg;
    assign commit_dmem_wa       = commit_dmem_wa_reg; //实际上就是dmem_addr传到wb的值
    assign commit_dmem_wd       = commit_dmem_wd_reg;



endmodule