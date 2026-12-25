module edge_function(
    input signed [6:0] x0,
    input signed [6:0] y0,
    input signed [6:0] x1,
    input signed [6:0] y1,
    input signed [6:0] px,
    input signed [6:0] py,

    output signed [15:0] edge
);

wire signed [7:0] dx1,dy1;
wire signed [7:0] dxp, dyp;
assign dx1 = x1-x0;
assign dy1 = y1-y0;
assign dxp = px-x0;
assign dyp = py - y0;
assign edge = (dxp*dy1)-(dyp*dx1);
endmodule



