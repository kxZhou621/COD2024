module Fowarding (
    input rf_we_mem,
    input rf_we_wb,

    input [4:0] rf_wa_mem,
    input [4:0] rf_wa_wb,

    input [31:0] rf_wd_mem,
    input [31:0] rf_wd_wb,

    input [4:0] rj_addr_ex,
    input [4:0] rk_addr_ex,

    input [1:0] rf_wd_sel_mem,

    output reg rf_rj_fe,
    output reg rf_rk_fe,

    output reg [31:0] rf_rj_fd,
    output reg [31:0] rf_rk_fd
);

    always @(*) begin
        if (((rf_we_mem == 1) && (rf_wa_mem != 5'd0) && (rj_addr_ex == rf_wa_mem) && (rf_wd_sel_mem != 2'd2)) && ((rf_we_wb == 1) && (rf_wa_wb != 5'd0) && (rj_addr_ex == rf_wa_wb))) begin
            rf_rj_fe = 1;
            rf_rj_fd = rf_wd_mem;
        end
        else if (!((rf_we_mem == 1) && (rf_wa_mem != 5'd0) && (rj_addr_ex == rf_wa_mem) && (rf_wd_sel_mem != 2'd2)) && ((rf_we_wb == 1) && (rf_wa_wb != 5'd0) && (rj_addr_ex == rf_wa_wb))) begin
            rf_rj_fe = 1;
            rf_rj_fd = rf_wd_wb;
        end
        else if (((rf_we_mem == 1) && (rf_wa_mem != 5'd0) && (rj_addr_ex == rf_wa_mem) && (rf_wd_sel_mem != 2'd2)) && !((rf_we_wb == 1) && (rf_wa_wb != 5'd0) && (rj_addr_ex == rf_wa_wb))) begin
            rf_rj_fe = 1;
            rf_rj_fd = rf_wd_mem;
        end
        else begin
            rf_rj_fe = 0;
            rf_rj_fd = 32'd0;
        end
    end

    always @(*) begin
        if (((rf_we_mem == 1) && (rf_wa_mem != 5'd0) && (rk_addr_ex == rf_wa_mem) && (rf_wd_sel_mem != 2'd2)) && ((rf_we_wb == 1) && (rf_wa_wb != 5'd0) && (rk_addr_ex == rf_wa_wb))) begin
            rf_rk_fe = 1;
            rf_rk_fd = rf_wd_mem;
        end
        else if (!((rf_we_mem == 1) && (rf_wa_mem != 5'd0) && (rk_addr_ex == rf_wa_mem) && (rf_wd_sel_mem != 2'd2)) && ((rf_we_wb == 1) && (rf_wa_wb != 5'd0) && (rk_addr_ex == rf_wa_wb))) begin
            rf_rk_fe = 1;
            rf_rk_fd = rf_wd_wb;
        end
        else if (((rf_we_mem == 1) && (rf_wa_mem != 5'd0) && (rk_addr_ex == rf_wa_mem) && (rf_wd_sel_mem != 2'd2)) && !((rf_we_wb == 1) && (rf_wa_wb != 5'd0) && (rk_addr_ex == rf_wa_wb))) begin
            rf_rk_fe = 1;
            rf_rk_fd = rf_wd_mem;
        end
        else begin
            rf_rk_fe = 0;
            rf_rk_fd = 32'd0;
        end
    end

    // always @(*) begin
    //     //首先判断mem，优先级更高
    //     if ((rf_we_mem == 1) && (rf_wa_mem != 5'd0) && ((rj_addr_ex == rf_wa_mem) || (rk_addr_ex == rf_wa_mem)) && (rf_wd_sel_mem != 2'd2)) begin
    //         if ((rj_addr_ex == rf_wa_mem) && (rk_addr_ex == rf_wa_mem)) begin
    //             rf_rj_fe = 1;
    //             rf_rj_fd = rf_wd_mem;
    //             rf_rk_fe = 1;
    //             rf_rk_fd = rf_wd_mem;
    //         end
    //         else if ((rj_addr_ex == rf_wa_mem) && !(rk_addr_ex == rf_wa_mem)) begin
    //             rf_rk_fe = 0;
    //             rf_rk_fd = rf_wd_mem;
    //             rf_rj_fe = 1;
    //             rf_rj_fd = rf_wd_mem;
    //         end
    //         else if (!(rj_addr_ex == rf_wa_mem) && (rk_addr_ex == rf_wa_mem)) begin
    //             rf_rk_fe = 1;
    //             rf_rk_fd = rf_wd_mem;
    //             rf_rj_fe = 0;
    //             rf_rj_fd = rf_wd_mem;
    //         end
    //         else begin
    //             rf_rj_fe = 0;
    //             rf_rj_fd = rf_wd_mem;
    //             rf_rk_fe = 0;
    //             rf_rk_fd = rf_wd_mem;
    //         end
    //     end
    //     if ((rf_we_wb == 1) && (rf_wa_wb != 5'd0) && ((rj_addr_ex == rf_wa_wb) || (rk_addr_ex == rf_wa_wb))) begin
    //         if ((rj_addr_ex == rf_wa_wb) && (rk_addr_ex == rf_wa_wb)) begin
    //             rf_rj_fe = 1;
    //             rf_rj_fd = rf_wd_wb;
    //             rf_rk_fe = 1;
    //             rf_rk_fd = rf_wd_wb;
    //         end
    //         else if ((rj_addr_ex == rf_wa_wb) && !(rk_addr_ex == rf_wa_wb)) begin
    //             rf_rk_fe = 0;
    //             rf_rk_fd = rf_wd_wb;
    //             rf_rj_fe = 1;
    //             rf_rj_fd = rf_wd_wb;
    //         end
    //         else if (!(rj_addr_ex == rf_wa_wb) && (rk_addr_ex == rf_wa_wb)) begin
    //             rf_rk_fe = 1;
    //             rf_rk_fd = rf_wd_wb;
    //             rf_rj_fe = 0;
    //             rf_rj_fd = rf_wd_wb;
    //         end
    //         else begin
    //             rf_rj_fe = 0;
    //             rf_rj_fd = rf_wd_wb;
    //             rf_rk_fe = 0;
    //             rf_rk_fd = rf_wd_wb;
    //         end
    //     end
    //     else begin
    //         rf_rj_fe = 0;
    //         rf_rj_fd = rf_wd_mem;
    //         rf_rk_fe = 0;
    //         rf_rk_fd = rf_wd_mem;
    //     end
    // end

endmodule