`timescale 1ns/1ps

module rasterizer_tb;

reg clk;
reg reset;
reg start;
reg [5:0] x0,y0;
reg [5:0] x1,y1;
reg [5:0] x2,y2;

wire plot_en;
wire [5:0] plot_x;
wire [5:0] plot_y;
wire done;

wire we;
wire [5:0] fb_x;
wire [5:0] fb_y;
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
    .draw(plot_en),
    .x(plot_x),
    .y(plot_y),
    .we(we),
    .fb_x(fb_x),
    .fb_y(fb_y),
    .pixel(pixel)
);

rasterizer dut(
    .clk(clk),
    .reset(reset),
    .start(start),
    .x0(x0),
    .y0(y0),
    .x1(x1),
    .y1(y1),
    .x2(x2),
    .y2(y2),
    .plot_en(plot_en),
    .plot_x(plot_x),
    .plot_y(plot_y),
    .done(done)
);


always #5 clk = ~clk;

initial begin
    clk = 0;
    reset = 1;
    start = 0;
    x0=0; x1=0; y0=0; y1=0; x2=0; y2=0;
    x_read=0; y_read=0;
    #20;
    reset = 0;
    #20;

    // CCW-ish triangle
    x0 = 50; y0 = 10;
    x1 = 10; y1 = 10;
    x2 = 5; y2 = 40;

    #10;
    start = 1;
    #10;
    start = 0;

    wait(done);
    #20;

    file = $fopen("tri.ppm", "w");
    $fwrite(file, "P3\n");
    $fwrite(file, "64 64\n");
    $fwrite(file, "255\n");

    for(j=0;j<64;j=j+1) begin
        for(i=0;i<64;i=i+1) begin
            x_read = i;
            y_read = j;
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


endmodule