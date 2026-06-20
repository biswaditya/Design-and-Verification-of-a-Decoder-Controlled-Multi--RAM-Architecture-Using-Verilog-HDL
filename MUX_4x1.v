`timescale 1ns / 1ps

module MUX_4x1(
input [7:0]a,
input [7:0]b,
input [7:0]c,
input [7:0]d,
input [1:0]s,
output reg [7:0]out
);

always @(*)
begin
    case(s)
        2'b00: out = a;
        2'b01: out = b;
        2'b10: out = c;
        2'b11: out = d;
    endcase
end
endmodule
