module REG_FILE (
    input                       clk,          // 时钟信号
    input           [4:0]       ra1,          // 读端口 1 地址
    input           [4:0]       ra2,          // 读端口 2 地址
    input           [4:0]       wa,           // 写端口地址
    input                       we,           // 写使能信号
    input           [31:0]      din,          // 写数据
    input                   [ 4 : 0]            debug_reg_ra,
    output            reg      [31 : 0]            debug_reg_rd,
    output     reg     [31:0]      dout1,        // 读端口 1 数据输出
    output     reg     [31:0]      dout2         // 读端口 2 数据输出
);
// Write your code here
reg [31:0] reg_file [31:0]; // 32 个 32 位寄存器，规模为 32×32 bits

integer i;
initial begin
    for (i = 0; i < 32; i = i + 1)
        reg_file[i] = 0;
end

always @(*) begin
    if(ra1==0) dout1=0;
    else if (we && ra1==wa) begin
        dout1 = din;
    end 
    else dout1 = reg_file[ra1];

    if(ra2==0) dout2=0;
    else if (we && ra2==wa) begin
        dout2 = din;
    end 
    else dout2=reg_file[ra2];
end

always @(*) begin
    if(debug_reg_ra==0) debug_reg_rd=0;
    else 
        debug_reg_rd=reg_file[debug_reg_ra];
end

// 写端口
always @(posedge clk) begin
    if (we && wa!=0) begin
        reg_file[wa] <= din;
    end
    else if (we && wa==0) reg_file[0]<=32'b0;
end
// End of your code
endmodule