module vertex_mem(
    input clk,
    input [2:0] addr,
    output reg signed [23:0] vertex 
);
reg signed [23:0] mem [0:7];


initial begin
    mem[0]={8'sd-20,8'sd-20,8'sd-20};
    mem[1]={8'sd20,8'sd-20,8'sd-20};
    mem[2]={8'sd20,8'sd20,8'sd-20};
    mem[3]={8'sd-20,8'sd20,8'sd-20};
    mem[4]={8'sd-20,8'sd-20,8'sd20};
    mem[5]={8'sd20,8'sd-20,8'sd20};
    mem[6]={8'sd20,8'sd20,8'sd20};
    mem[7]={8'sd-20,8'sd20,8'sd20};
end
always@(posedge clk)
  vertex<=mem[addr];

endmodule