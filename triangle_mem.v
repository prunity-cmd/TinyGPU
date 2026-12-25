module triangle_mem(
    input clk,
    input [3:0] addr,
    output reg [35:0] triangle
);
reg [35:0] mem [0:15];
initial begin

    mem[0] = {6'd10,6'd10,
              6'd50,6'd20, 
              6'd20,6'd30};
    
    mem[1] = {6'd40,6'd25,
              6'd50,6'd15,
              6'd55,6'd45};
end
always @(posedge clk)begin
    triangle<=mem[addr];
end
endmodule