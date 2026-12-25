module plotter(
    input  clk,
    input  draw,
    input  [5:0] x,
    input  [5:0] y,

    output reg we,
    output reg [5:0] fb_x,
    output reg [5:0] fb_y,
    output reg pixel
);

always @(posedge clk) begin
    if(draw) begin
        we<=1;
        fb_x<=x;
        fb_y<=y;
        pixel<=1;
    end
    else begin
        we<=0;
        pixel<=0;
    end
end
endmodule