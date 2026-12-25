module render_ctrl #(parameter NUM_TRIANGLES =2 )(
    input clk,
    input start,
    input reset,
    output reg [3:0] mem_addr,
    input [35:0] triangle_data,

    output reg rast_start,
    output reg [5:0] x0,
    output reg [5:0] y0,
    output reg [5:0] x1,
    output reg [5:0] y1,
    output reg [5:0] x2,
    output reg [5:0] y2,
    input rast_done,
    output reg done
    );
    localparam IDLE = 3'd0;
    localparam LOAD = 3'd1;
    localparam START_RAST = 3'd2;
    localparam WAIT_RAST = 3'd3;
    localparam NEXT = 3'd4;
    localparam FINISH = 3'd5;

reg [2:0] state;
always @(posedge clk) begin
    if(reset) begin
        state<=IDLE;
        mem_addr<=0;
        rast_start<=0;
        done<=0;
    end
    else begin
        case(state)
        IDLE: begin
            done<=0;
            rast_start<=0;
            mem_addr<=0;
            if(start)
            state<=LOAD;
        end
        LOAD:
        begin
            state<=START_RAST;
        end
        START_RAST: begin
            x0<=triangle_data[35:30];
            y0<=triangle_data[29:24];
            x1<=triangle_data[23:18];
            y1<=triangle_data[17:12];
            x2<=triangle_data[11:6];
            y2<=triangle_data[5:0];
            rast_start<=1;
            state<=WAIT_RAST;
        end

        WAIT_RAST:begin
            rast_start<=0;
            if(rast_done)
            state<=NEXT;
        end
        
        NEXT:begin
            if(mem_addr==NUM_TRIANGLES-1)begin
                done<=1;
                state<=FINISH;
            end

            else begin
                mem_addr<=mem_addr+1;
                state<=LOAD;
            end
        end

        FINISH: begin
            done<=1;
            if(!start)
            state<=IDLE;
        end
        endcase
    end
end
endmodule





