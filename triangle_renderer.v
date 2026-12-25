module triangle_renderer(
    input clk,
    input reset,
    input start,

    input [5:0]x0,
    input [5:0]y0,
    input [5:0]x1,
    input [5:0]y1,
    input [5:0]x2,
    input [5:0]y2,

    output draw,
    output [5:0] pixel_x,
    output [5:0] pixel_y,
    output reg done
);

reg line_start;
reg [5:0] lx0;
reg [5:0] ly0;
reg [5:0] lx1;
reg [5:0] ly1;

wire line_done;
line_renderer line(
    .clk(clk),
    .reset(reset),
    .start(line_start),
    .x0(lx0),
    .y0(ly0),
    .x1(lx1),
    .y1(ly1),
    .draw(draw),
    .x(pixel_x),
    .y(pixel_y),
    .done(line_done)
);

localparam IDLE = 0;
localparam START_L1 = 1;
localparam WAIT_L1 = 2;
localparam START_L2 = 3;
localparam WAIT_L2 = 4;
localparam START_L3 = 5;
localparam WAIT_L3 = 6;
localparam FINISH = 7;

reg [2:0] state;
always@(posedge clk) begin
    if(reset) begin
        state<=IDLE;
        line_start <=0;
        done<=0;
    end
    else begin
        line_start<=0;
        case(state)
        IDLE : 
        begin
            done<=0;
            if(start) begin
                lx0<=x0;
                ly0<=y0;
                lx1<=x1;
                ly1<=y1;

                state<=START_L1;
            end
        end
        START_L1 : 
        begin
            line_start<=1;
            state<=WAIT_L1;
        end

        WAIT_L1:
        begin
            if(line_done) begin
                lx0<=x1;
                ly0<=y1;
                lx1<=x2;
                ly1<=y2;
                state<=START_L2;
            end
        end

        START_L2:
        begin
            line_start<=1;
            state<=WAIT_L2;
        end

        WAIT_L2:
        begin
            if(line_done) begin
                lx0<=x2;
                ly0<=y2;
                lx1<=x0;
                ly1<=y0;
                state<=START_L3;
            end
        end

        START_L3:
        begin
            line_start<=1;
            state<=WAIT_L3;
        end

        WAIT_L3:
        begin
            if(line_done)
                state<=FINISH;
        end

        FINISH:
        begin
            done<=1;
            if(!start)
            state<=IDLE;
        end
        endcase
    end
end
endmodule





            


