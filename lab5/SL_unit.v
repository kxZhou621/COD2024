module SLU (
    input                   [31 : 0]                addr,
    input                   [ 3 : 0]                dmem_access,

    input                   [31 : 0]                rd_in,
    input                   [31 : 0]                wd_in,

    output      reg         [31 : 0]                rd_out,
    output      reg         [31 : 0]                wd_out
);
//需要知道的是，dmem[addr]此时表示的是一个32位，即一个字节的数据
//所以实际上表示的是addr~addr+3的数据的拼接（字节寻址）

//需要处理的访存类型有：加载半字4'd0，加载字节4'd1，无符号加载半字4'd2
//无符号加载字节4'd3，存储半字4'd4，存储字节4'd5
//加载字4'd6，存储字4'd7
always @(*) begin
    case (dmem_access)
        4'd0: begin
            if (addr[1:0] == 2'd0) begin
                rd_out = {{16{rd_in[15]}}, rd_in[15:0]};
            end
            else
                rd_out = {{16{rd_in[31]}}, rd_in[31:16]};
            wd_out = wd_in;//防止出现latch
        end
        4'd1: begin
            if (addr[1:0] == 2'd0) begin
                rd_out = {{24{rd_in[7]}}, rd_in[7:0]};
            end
            else if (addr[1:0] == 2'd1) begin
                rd_out = {{24{rd_in[15]}}, rd_in[15:8]};
            end
            else if (addr[1:0] == 2'd2) begin
                rd_out = {{24{rd_in[23]}}, rd_in[23:16]};
            end
            else
                rd_out = {{24{rd_in[31]}}, rd_in[31:24]};
            wd_out = wd_in;
        end
        4'd2: begin
            if (addr[1:0] == 2'd0) begin
                rd_out = {16'd0, rd_in[15:0]};
            end
            else
                rd_out = {16'd0, rd_in[31:16]};
            wd_out = wd_in;//防止出现latch
        end
        4'd3: begin
            if (addr[1:0] == 2'd0) begin
                rd_out = {24'd0, rd_in[7:0]};
            end
            else if (addr[1:0] == 2'd1) begin
                rd_out = {24'd0, rd_in[15:8]};
            end
            else if (addr[1:0] == 2'd2) begin
                rd_out = {24'd0, rd_in[23:16]};
            end
            else
                rd_out = {24'd0, rd_in[31:24]};
            wd_out = wd_in;
        end
        4'd4: begin
            if (addr[1:0] == 2'd0) begin
                wd_out = {rd_in[31:16], wd_in[15:0]};
            end
            else
                wd_out = {wd_in[15:0], rd_in[15:0]};
            rd_out = rd_in;//防止出现latch
        end
        4'd5: begin
            if (addr[1:0] == 2'd0) begin
                wd_out = {rd_in[31:8], wd_in[7:0]};
            end
            else if (addr[1:0] == 2'd1) begin
                wd_out = {rd_in[31:16], wd_in[7:0], rd_in[7:0]};
            end
            else if (addr[1:0] == 2'd2) begin
                wd_out = {rd_in[31:24], wd_in[7:0], rd_in[15:0]};
            end
            else
                wd_out = {wd_in[7:0], rd_in[23:0]};
            rd_out = rd_in;
        end
        4'd6: begin
            rd_out = rd_in;
            wd_out = wd_in;
        end
        4'd7: begin
            wd_out = wd_in;
            rd_out = rd_in;
        end
        default: begin
            rd_out = rd_in;
            wd_out = wd_in;//实际上不会出现default情况
        end
    endcase
end

endmodule