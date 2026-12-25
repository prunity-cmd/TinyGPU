`timescale 1ns/1ps
module plotter_tb;
reg clk;
reg draw;
reg [5:0] x;
reg [5:0] y;
wire [5:0] fb_x;
wire [5:0] fb_y;
wire we;
wire pixel;

plotter uut(
    .clk(clk),
    .draw(draw),
    .x(x),
    .y(y),
    .fb_x(fb_x),
    .fb_y(fb_y),
    .we(we),
    .pixel(pixel)
);

always #5 clk = ~clk;
initial begin
    clk = 0;

    draw = 1;
    x = 15;
    y = 30;

    #20;
    $display("we=%b X=%b Y=%b pixel=%b", we,fb_x,fb_y,pixel);
    $finish;
end
endmodule
