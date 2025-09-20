module BRANCH(
    input                   [ 3 : 0]            br_type,

    input                   [31 : 0]            br_src0,
    input                   [31 : 0]            br_src1,

    output      reg         [ 1 : 0]            npc_sel
);
    //约定br_type:4'd0选择PC+4，4'd1PC=label，选择offset
    //4'd2beq, 4'd3bne, 4'd4blt, 4'd5bge, 4'd6bltu, 4'd7bgeu
    //npc_sel为0选择pc+4，为1选择pcoffset
    always @(*) begin
        case (br_type)
            4'd0: npc_sel = 2'd0;
            4'd1: npc_sel = 2'd1;
            4'd2: begin
                if (br_src0 == br_src1) begin
                    npc_sel = 2'd1;
                end
                else
                    npc_sel = 2'd0;
            end
            4'd3: begin
                if (br_src0 != br_src1) begin
                    npc_sel = 2'd1;
                end
                else
                    npc_sel = 2'd0;
            end
            4'd4: begin
                if ($signed(br_src0) < $signed(br_src1)) begin
                    npc_sel = 2'd1;
                end
                else
                    npc_sel = 2'd0;
            end
            4'd5: begin
                if ($signed(br_src0) >= $signed(br_src1)) begin
                    npc_sel = 2'd1;
                end
                else
                    npc_sel = 2'd0;
            end
            4'd6: begin
                if (br_src0 < br_src1) begin
                    npc_sel = 2'd1;
                end
                else
                    npc_sel = 2'd0;
            end
            4'd7: begin
                if (br_src0 >= br_src1) begin
                    npc_sel = 2'd1;
                end
                else
                    npc_sel = 2'd0;
            end
            default: npc_sel = 2'd2;
        endcase
    end
endmodule