module SL_tb ();
    reg [31:0] addr, rd_in, wd_in;
    reg [3:0] dmem_access;
    wire [31:0] rd_out, wd_out;
    initial begin
        addr = 32'd5;
        dmem_access = 7'd0;
        rd_in = 32'h8888_8738;
        wd_in = 32'h9381_9999;
        #20;
        repeat(7) begin
            dmem_access = dmem_access + 1;
            #20;
        end
    end
    SLU slu(
        .addr(addr),
        .dmem_access(dmem_access),
        .rd_in(rd_in),
        .wd_in(wd_in),
        .rd_out(rd_out),
        .wd_out(wd_out)
    );
endmodule