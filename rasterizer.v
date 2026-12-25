module rasterizer(
    input clk,
    input reset,
    input start,
    input [5:0] x0,
    input [5:0] y0,
    input [5:0] x1,
    input [5:0] y1,
    input [5:0] x2,
    input [5:0] y2,
    output [5:0] plot_x,
    output [5:0] plot_y,
    output reg plot_en,
    output reg done
);
localparam IDLE = 3'd0;
localparam INIT = 3'd1;
localparam TEST_PIXEL = 3'd2;
localparam NEXT_PIXEL = 3'd3;
localparam DONE_STATE = 3'd4;
reg [2:0] state;

reg signed [7:0] dx0,dy0;
reg signed [7:0] dx1, dy1;
reg signed [7:0] dx2, dy2;

wire [5:0] minX,maxX;
wire [5:0] minY,maxY;

    assign minX=(x0<=x1)? 
                        ((x0<=x2)? x0:x2):((x1<=x2)?x1:x2);
    assign maxX=(x0>=x1)?
                        ((x0>=x2)? x0:x2):((x1>=x2)?x1:x2);
    assign minY=(y0<=y1)?
                        ((y0<=y2)?y0:y2):((y1<=y2)?y1:y2);
    assign maxY=(y0>=y1)?
                        ((y0>=y2)?y0:y2):((y1>=y2)?y1:y2);

reg [5:0] current_x;
reg [5:0] current_y;
reg signed [15:0] E0,E1,E2;
reg signed [15:0] row_E0,row_E1,row_E2;
reg ccw;

wire signed [15:0] init_E0, init_E1, init_E2;
assign init_E0 = (($signed({1'b0,minX})-$signed({1'b0,x0}))*($signed({1'b0,y1})-$signed({1'b0,y0})))
                           - (($signed({1'b0,minY})-$signed({1'b0,y0}))*($signed({1'b0,x1})-$signed({1'b0,x0})));
assign init_E1 = (($signed({1'b0,minX})-$signed({1'b0,x1}))*($signed({1'b0,y2})-$signed({1'b0,y1})))
                           - (($signed({1'b0,minY})-$signed({1'b0,y1}))*($signed({1'b0,x2})-$signed({1'b0,x1})));
assign init_E2 = (($signed({1'b0,minX})-$signed({1'b0,x2}))*($signed({1'b0,y0})-$signed({1'b0,y2})))
                           - (($signed({1'b0,minY})-$signed({1'b0,y2}))*($signed({1'b0,x0})-$signed({1'b0,x2})));

wire signed [15:0] area;
assign area =  (($signed({1'b0,x1})-$signed({1'b0,x0}))*($signed({1'b0,y2})-$signed({1'b0,y0})))
                        - (($signed({1'b0,y1})-$signed({1'b0,y0}))*($signed({1'b0,x2})-$signed({1'b0,x0})));

wire inside;
assign inside = ccw?(E0<=0&&E1<=0&&E2<=0):(E0>=0&&E1>=0&&E2>=0);
assign plot_x = current_x;
assign plot_y = current_y;                                                     

always @(posedge clk) begin
    if(reset) begin
        state<=IDLE;
        done<=0;
        plot_en<=0;
        current_x<=0;
        current_y<=0;
    end

    else begin
    case(state)
    IDLE: begin
        done<=0;
        plot_en<=0;
        if(start) begin
            state<=INIT;
        end
    end

    INIT: begin
        dx0<=$signed({1'b0,x1})-$signed({1'b0,x0});
        dy0<=$signed({1'b0,y1})-$signed({1'b0,y0});
        dx1<=$signed({1'b0,x2})-$signed({1'b0,x1});
        dy1<=$signed({1'b0,y2})-$signed({1'b0,y1});
        dx2<=$signed({1'b0,x0})-$signed({1'b0,x2});
        dy2<=$signed({1'b0,y0})-$signed({1'b0,y2});

        
        current_x<=minX;
        current_y<=minY;
        E0 <= init_E0;
        row_E0<= init_E0;
        E1 <= init_E1;
        row_E1 <= init_E1;
        E2 <= init_E2;
        row_E2 <= init_E2;

        ccw  <= (area>0);
        state<= TEST_PIXEL;

        if(area==0) begin
            done<=1;
            state<=DONE_STATE;
        end

    end


    TEST_PIXEL: begin
        plot_en<=0;
        if(inside)
        begin
            plot_en<=1;
        end

        state<=NEXT_PIXEL;
    end

    NEXT_PIXEL: begin
        plot_en<=0;
        if(current_x<maxX) begin
            current_x<=current_x+1;
            E0<=E0+dy0;
            E1<=E1+dy1;
            E2<=E2+dy2;
            state<=TEST_PIXEL;
        end
        else if(current_y<maxY) begin
            current_x<=minX;
            current_y<=current_y+1;
            row_E0<=row_E0-dx0;
            row_E1<=row_E1-dx1;
            row_E2<=row_E2-dx2;
            E0<=row_E0-dx0;
            E1<=row_E1-dx1;
            E2<=row_E2-dx2;
            state<=TEST_PIXEL;
        end

        else begin
            done<=1;
            state<=DONE_STATE;
        end
    end

    DONE_STATE: begin
        done<=1;
        if(!start)
        state<=IDLE;
    end
    endcase
    end
end
endmodule

        

