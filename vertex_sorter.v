module vertex_sorter(
    input [5:0] x0,
    input [5:0] y0,
    input [5:0] x1,
    input [5:0] y1,
    input [5:0] x2,
    input [5:0] y2,
    output reg [5:0] tx,
    output reg [5:0] ty,
    output reg [5:0] mx,
    output reg [5:0] my,
    output reg [5:0] bx,
    output reg [5:0] by
);

always @(*) begin
    if(y0<=y1&&y0<=y2) begin 
        tx=x0; ty=y0;
        if(y1<=y2) begin
            mx=x1; my=y1;
            bx = x2; by=y2;
        end
        else begin
            mx = x2; my = y2;
            bx = x1; by =y1;
        end
    end

   else if(y1<=y0&&y1<=y2) begin
        tx=x1; ty = y1;
        if(y0<=y2)begin
            mx=x0; my=y0;
            bx = x2; by = y2;
        end
        else begin
            mx=x2; my=y2;
            bx=x0; by=y0;
        end
    end

   else if(y2<=y0&&y2<=y1) begin
        tx=x2; ty=y2;
        if(y0<=y1) begin
            mx=x0; my=y0;
            bx=x1; by=y1;
        end
        else begin
            mx=x1; my=y1;
            bx = x0; by=y0;
        end
    end
end
endmodule


    




