module SegCtrl (
    input rf_we_ex,
    input [1:0] rf_wd_sel_ex,
    input [4:0] rf_wa_ex,
    input [4:0] rf_rj_id,
    input [4:0] rf_rk_id,
    input [1:0] npc_sel_ex,

    output reg stall_pc,
    output reg stall_if_id,
    output reg flush_if_id,
    output reg flush_id_ex
);
    always @(*) begin
        //load-use
        if ((rf_we_ex == 1) && (rf_wd_sel_ex == 2'd2) && ((rf_rj_id == rf_wa_ex) || (rf_rk_id == rf_wa_ex)) && (npc_sel_ex == 0)) begin
            flush_if_id = 0;
            stall_if_id = 1;
            flush_id_ex = 1;
            stall_pc = 1;
        end
        else if (npc_sel_ex == 1) begin
            flush_if_id = 1;
            stall_if_id = 0;
            flush_id_ex = 1;
            stall_pc = 0;
        end
        else begin
            flush_if_id = 0;
            stall_if_id = 0;
            flush_id_ex = 0;
            stall_pc = 0;
        end

    end

endmodule