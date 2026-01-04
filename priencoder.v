module pri_encoder (
input [3:0] I,
output [1:0] O);
assign O[1] = I[3] | I[2];
assign O[0] = I[3] | (I[1]&-I[2]);
endmodule