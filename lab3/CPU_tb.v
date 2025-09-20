module CPU_tb ();
    reg clk;
    always #10 clk = ~clk;
    reg [31:0] imem_cpu_rdata;
    initial begin
        imem_cpu_rdata = 32'h0391a000;
        #100 imem_cpu_rdata = 32'h00182044;
    end
CPU cpu (
    .clk                    (clk              )   ,
    .rst                    (0                    )   ,
    .global_en              (1        )   ,

// Memory (inst)
    .imem_raddr             (cpu_imem_raddr         )   ,
    .imem_rdata             (imem_cpu_rdata         )   ,

// Memory (data)
    .dmem_rdata             (         )   ,
    .dmem_we                (cpu_dmem_we            )   ,
    .dmem_addr              (cpu_dmem_addr          )   ,
    .dmem_wdata             (cpu_dmem_wdata         )   ,

// Debug
    .commit                 (cpu_commit_en          )   ,
    .commit_pc              (cpu_commit_pc          )   ,
    .commit_inst            (cpu_commit_inst        )   ,
    .commit_halt            (cpu_commit_halt        )   ,
    .commit_reg_we          (                       )   ,
    .commit_reg_wa          (                       )   ,
    .commit_reg_wd          (                       )   ,
    .commit_dmem_we         (                       )   ,
    .commit_dmem_wa         (                       )   ,
    .commit_dmem_wd         (                       )   ,

    .debug_reg_ra           (5'd0            )   ,
    .debug_reg_rd           (rf_pdu_data            )   
);
endmodule