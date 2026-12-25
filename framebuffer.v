module framebuffer(
    input clk,

    //write
    input we,
    input [5:0] x_write,
    input [5:0] y_write,
    input pixel_in,

    //read
    input [5:0] x_read,
    input [5:0] y_read,
    output wire pixel_out

);

integer i;

reg mem [0:4095];
wire [11:0] write_addr;
wire [11:0] read_addr;

assign write_addr = (y_write<<6)+x_write;
assign read_addr = (y_read<<6)+x_read;

initial begin // solves the problem of uninitialised mem 
    for(i=0;i<4096;i=i+1)
    begin
        mem[i]=1'b0;
    end
end

always @(posedge clk) begin
    if(we)
    mem[write_addr]<= pixel_in;
end

assign pixel_out = mem[read_addr];
endmodule   