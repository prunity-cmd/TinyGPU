module vertex_fetch(
     input clk,
     input rst,
     input start,
     input [3:0] triangle_addr,
     output reg [3:0] index_addr,
     input [2:0] i0,
     input [2:0] i1,
     input [2:0] i2,
     output reg [2:0] vertex_addr,
     input signed [23:0] vertex,
     output reg signed [23:0] v0,v1,v2,
     output reg done
);

reg [2:0] idx0,idx1,idx2;

localparam 
IDLE = 0,
READ_INDEX = 1,
FETCH_V0 = 2,
FETCH_V1 = 3,
FETCH_V2 = 4,
DONE_STATE = 5;

reg [2:0] state;

always @(posedge clk) begin
    if(rst) begin
        state <= IDLE;
        done<=0;
    end
    else begin
        case(state) 
        IDLE: begin
            done<=0;
            if(start) begin
                index_addr<=triangle_addr;
                state<=READ_INDEX;
            end
        end
        READ_INDEX: begin
            idx0 <= i0;
            idx1 <= i1;
            idx2 <= i2;
            vertex_addr <= i0;
            state <= FETCH_V0;
        end
     
        FETCH_V0: begin
            v0 <= vertex;
            vertex_addr<=idx1;
            state<=FETCH_V1;
        end

        FETCH_V1: begin
            v1<= vertex;
            vertex_addr<=idx2;
            state<=FETCH_V2;
        end

        FETCH_V2: begin
            v2<=vertex;
            state<=DONE_STATE;
        end
        DONE_STATE: begin
            done<=1;
            state<=IDLE;
        end
        endcase
    end
end
endmodule


