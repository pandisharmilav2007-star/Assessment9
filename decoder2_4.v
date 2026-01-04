module decoder_2_4 (
input [1:0] Y,
output [3:0] D);
assign D[0] = ~Y[1]&-Y[0];
assign D[1] = ~Y[1]&Y[0];
assign D[2] = Y[1] & Y[0];
assign D[3] = Y[1] & Y[0];
endmodule
