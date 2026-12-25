`timescale 1ns/1ps
module render_ctrl_tb;
reg clk;
reg reset;
reg start;

wire [3:0] mem_addr;
wire [35:0] triangle_data;

wire rast_start;
wire rast_done;

wire done;

wire [5:0] x0,y0,x1,y1,x2,y2;

render_ctrl #(
    .NUM_TRIANGLES(2)
) dut (

    .clk(clk),
    .reset(reset),
    .start(start),

    .mem_addr(mem_addr),
    .triangle_data(triangle_data),

    .rast_start(rast_start),
    .rast_done(rast_done),

    .x0(x0),
    .y0(y0),
    .x1(x1),
    .y1(y1),
    .x2(x2),
    .y2(y2),

    .done(done)
);

triangle_mem mem(

    .clk(clk),
    .addr(mem_addr),
    .triangle(triangle_data)

);

fake rast(

    .clk(clk),
    .reset(reset),
    .start(rast_start),
    .done(rast_done)

);

always #5 clk = ~clk;

initial begin

    clk = 0;
    reset = 1;
    start = 0;

    #20;

    reset = 0;

    #20;

    start = 1;

    wait(done);

    #20;

    start = 0;

    #50;

    $finish;

end
always @(posedge clk) begin
    if(rast_start)
        $display("[%0t] Starting Triangle %0d", $time, mem_addr);

    if(rast_done)
        $display("[%0t] Triangle %0d Finished", $time, mem_addr);

    if(done)
        $display("[%0t] Scene Complete", $time);
end

endmodule