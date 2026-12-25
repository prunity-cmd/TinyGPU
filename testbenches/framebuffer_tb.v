`timescale 1ns/1ps
module framebuffer_tb;

reg clk;
reg we;
reg [5:0] x_write;
reg [5:0] y_write;
reg pixel_in;

reg [5:0] x_read;
reg [5:0] y_read;
wire pixel_out;

framebuffer uut(
    .clk(clk),
    .we(we),
    .x_write(x_write),
    .y_write(y_write),
    .pixel_in(pixel_in),
    .x_read(x_read),
    .y_read(y_read),
    .pixel_out(pixel_out)
);

always #5 clk = ~clk;
initial begin
    clk = 0;
    we =0 ;
    //pixel at (10,20)
    @(posedge clk);
    we = 1;
    x_write = 10;
    y_write = 20;
    pixel_in =1;
    
    @(posedge clk);
    we = 0;

x_read = 10;
y_read = 20;

#1;
$display("pixel = %b",pixel_out);
if(pixel_out==1)
$display("pass");
else
$display("fail");

$finish;
end

initial begin
    $dumpfile("framebuffer.vcd");
    $dumpvars(0, framebuffer_tb);
end
endmodule
