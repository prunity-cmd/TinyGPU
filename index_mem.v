module index_mem(
    input clk,
    input [3:0] addr,
    output reg [2:0] i0,i1,i2
);
reg [8:0] mem [0:11];
initial begin
    //front
    mem[0] = {3'd0,3'd1,3'd2};
    mem[1] = {3'd0,3'd2,3'd3};
    //back
    mem[2] = {3'd4,3'd6,3'd5};
    mem[3] = {3'd4,3'd7,3'd6};
    //left
    mem[4] = {3'd0,3'd3,3'd7};
    mem[5] = {3'd0,3'd4,3'd7};
    //right
    mem[6] = {3'd1,3'd2,3'd5};
    mem[7] = {3'd2,3'd5,3'd6};
    //top
    mem[8] = {3'd3,3'd2,3'd6};
    mem[9] = {3'd3,3'd7,3'd6};
    //bottom
    mem[10] = {3'd0,3'd1,3'd5};
    mem[11] = {3'd0,3'd4,3'd5};
end
always @(posedge clk) begin
    {i0,i1,i2} <= mem[addr];
end
endmodule

