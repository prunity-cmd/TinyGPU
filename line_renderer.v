module line_renderer(
    input clk,
    input start,
    input reset,
    input [5:0] x0,
    input [5:0] x1,
    input [5:0] y0,
    input [5:0] y1,

    output reg draw,
    output [5:0] x,
    output [5:0] y,
    output reg done
);

reg [1:0] state;
reg [5:0]current_x;
reg [5:0]current_y;
reg [6:0]next_x;
reg [6:0]next_y;
reg signed [7:0]err;
reg signed [8:0]e2;
reg signed [7:0]dx;
reg signed [7:0]dy;
reg signed [6:0]sx;
reg signed [6:0]sy;
reg signed [7:0]next_err; 


localparam IDLE = 2'd0;
localparam DRAW = 2'd1;
localparam DONE = 2'd2;

assign x = current_x;
assign y = current_y;

always @(posedge clk)
begin
    if(reset)
    begin
        state <=IDLE;
        draw<=0;
        done<=0;
        current_x<=0;
        current_y<=0;
        dx<=0;
        dy<=0;
        err<=0;
        next_x<=0;
        next_y<=0;
        next_err<=0;
        sx<=0;
        sy<=0;
        e2<=0;
        
    end
    else begin
    if(state == IDLE)
    begin
        draw <= 0;
        done <= 0;

        if(start)
        begin
            current_x <= x0;
            current_y <= y0;
            draw<=1;
            dx <= (x1>x0)?x1-x0:x0-x1;
            dy <= (y1>y0)?y1-y0:y0-y1;
            sx<= x0<x1?1:-1;
            sy<= y0<y1?1:-1;

            err <= ((x1>x0)?(x1-x0):(x0-x1))-((y1>y0)?(y1-y0):(y0-y1));

            state <= DRAW;           
        end
    end

    else if(state == DRAW)
    begin
        
        if(current_x == x1 && current_y == y1) begin
            draw<=0;
            state<=DONE;
        end
        else begin
            
            
            next_err=err;
            next_x=current_x;
            next_y=current_y;

            e2 = err<<<1;
            if(e2>-$signed(dy))begin
                next_err=next_err-dy;
                next_x=next_x+sx;
            end
            if(e2<dx)begin
                next_err=next_err+dx;
                next_y=next_y+sy;
            end
            err<= next_err;
            current_x<=next_x;
            current_y<=next_y;
            end
        
        end
    

    else if(state == DONE)
    begin
        done <= 1;
        draw<=0;
        state <= IDLE;
    end

    end
end

endmodule


 