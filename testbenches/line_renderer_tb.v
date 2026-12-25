`timescale 1ns/1ps

module line_renderer_tb;

reg clk;
reg start;
reg reset;
reg [5:0] x0;
reg [5:0] x1;
reg [5:0] y0;
reg [5:0] y1;

wire draw;
wire [5:0] x;
wire [5:0] y;
wire done;

wire we;
wire [5:0]fb_x;
wire [5:0]fb_y;
wire pixel;

reg [5:0] x_read;
reg [5:0] y_read;
wire pixel_out;

integer i;
integer j;
integer file;

framebuffer fb(
    .clk(clk),
    .we(we),
    .x_write(fb_x),
    .y_write(fb_y),
    .pixel_in(pixel),
    .x_read(x_read),
    .y_read(y_read),
    .pixel_out(pixel_out)
);

plotter plot(
    .clk(clk),
    .draw(draw),
    .x(x),
    .y(y),
    .we(we),
    .fb_x(fb_x),
    .fb_y(fb_y),
    .pixel(pixel)
);

line_renderer dut(
    .clk(clk),
    .reset(reset),
    .start(start),
    .x0(x0),
    .x1(x1),
    .y0(y0),
    .y1(y1),
    .draw(draw),
    .x(x),
    .y(y),
    .done(done)
);

always #5 clk = ~clk;

task draw_line;
input [5:0] tx0,ty0,tx1,ty1;
begin
    x0=tx0;
    x1=tx1;
    y0=ty0;
    y1=ty1;

    start=0;
    @(posedge clk);
    #1;
    start=1;

    @(posedge clk);
    #1;
    start =1;
    @(posedge clk);
    #1;
    start=0;

    @(posedge clk);
    while(!done)begin
        @(posedge clk);
    end
    #10;
end
endtask

initial
begin
    clk = 0;
    reset = 1;
    start = 0;
    x0=0; x1=0; y0=0; y1=0;
    x_read =0; y_read=0;
    #20;
    reset = 0;
    #20;

    draw_line(2,2,20,8);
    draw_line(20,8,2,2);
    draw_line(2,2,8,20);
    draw_line(2,20,20,2);
    draw_line(20,2,2,20);
    draw_line(20,20,2,2);
    draw_line(2,2,20,20);
    draw_line(10,2,10,20);
    draw_line(2,10,20,10);
    //start = 1;

    //#10;
    //start=0;

    //wait(done);
    #100;

    file = $fopen("output.ppm", "w");
    $fwrite(file, "P3\n");
    $fwrite(file,"64 64\n");
    $fwrite(file, "255\n");

    for(j=0;j<64;j=j+1) begin
        for(i=0;i<64;i=i+1)
    begin
        x_read=i;
        y_read=j;
        @(posedge clk);
        #1;
        if(pixel_out)
        $fwrite(file,"255 255 255 ");
        else 
        $fwrite(file,"0 0 0 ");
    end
    $fwrite(file,"\n");
end
$fclose(file);
$finish;
   
end
/*initial begin
    $monitor("t=%0t draw=%b x=%d y=%d done=%b we=%b", $time, draw, x,y,done,we);
    
end*/
endmodule



