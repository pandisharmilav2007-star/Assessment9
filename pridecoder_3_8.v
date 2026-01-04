module priority_decoder_3to8 (
    input  [2:0] A,
    input        EN0, EN1, EN2,
    output reg [7:0] Y
);

always @(*) begin
    if (EN2) begin                  // Highest priority
        case (A)
            3'b000: Y = 8'b00000001;
            3'b001: Y = 8'b00000010;
            3'b010: Y = 8'b00000100;
            3'b011: Y = 8'b00001000;
            3'b100: Y = 8'b00010000;
            3'b101: Y = 8'b00100000;
            3'b110: Y = 8'b01000000;
            3'b111: Y = 8'b10000000;
        endcase
    end
    else if (EN1) begin              // Medium priority
        Y = 8'b00001111;
    end
    else if (EN0) begin              // Lowest priority
        Y = 8'b11110000;
    end
    else begin
        Y = 8'b00000000;
    end
end

endmodule
