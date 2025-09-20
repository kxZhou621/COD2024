module TOP(
    input                   [ 0 : 0]            clk,
    input                   [ 0 : 0]            rst,

    input                   [ 0 : 0]            enable,
    input                   [ 4 : 0]            in,
    input                   [ 1 : 0]            ctrl,

    output                  [ 3 : 0]            seg_data,
    output                  [ 2 : 0]            seg_an
);
    reg [31:0] res;
    wire [31:0] res_temp;
    reg [4:0] alu_op;
    reg [31:0] alu_src0, alu_src1;
    reg [31:0] output_data;
    always @(posedge clk) begin
        if (rst) begin
            res <= 32'd0;
            alu_src0 <= 32'd0;
            alu_src1 <= 32'd0;
            alu_op <= 5'd0;
            output_data <= 32'd0;
        end
        else begin
            res <= res_temp;
            if (enable) begin
                case (ctrl)
                    2'b00: alu_op <= in;
                    2'b01: alu_src0 <= {{27{in[4]}}, in};
                    2'b10: alu_src1 <= {{27{in[4]}}, in};
                    2'b11: output_data <= res;
                endcase
            end
        end
    end


    ALU alu(
        .alu_src0(alu_src0),
        .alu_src1(alu_src1),
        .alu_op(alu_op),
        .alu_res(res_temp)
    );

    Segment segment(
        .clk(clk),
        .rst(rst),
        .output_data(output_data),
        .seg_data(seg_data),
        .seg_an(seg_an)
    );
endmodule
