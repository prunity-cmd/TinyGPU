module vertex_sorter_tb;
reg [5:0] x0,y0;
reg [5:0] x1,y1;
reg [5:0] x2,y2;

wire [5:0] tx,ty,mx,my,bx,by;

vertex_sorter dut(
    .x0(x0),
    .y0(y0),
    .x1(x1),
    .y1(y1),
    .x2(x2),
    .y2(y2),
    .tx(tx),
    .ty(ty),
    .mx(mx),
    .my(my),
    .bx(bx),
    .by(by)
);

initial begin
    x0 = 30; y0 = 40;
    x1 = 10; y1 = 10;
    x2 = 50; y2= 20;
    #10;
    $display("top = (%d,%d)",tx,ty);
    $display("middle = (%d,%d)",mx,my);
    $display("bottm = (%d,%d)",bx,by);
    #10;
    $finish;
end
endmodule