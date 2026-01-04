module pri_decoder (
input [1:0] I,
output [3:0] O);
assign O[3] = 0;
assign O[2] = 0;
assign O[1] = I[1];
assign O[0] = ~I[1]&I[0];
endmodule

