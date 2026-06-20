`timescale 1ns / 1ps

module Decoder2x4(
    input  [1:0] chip_select,
    output reg cs0,
    output reg cs1,
    output reg cs2,
    output reg cs3
);

always @(*)
begin
    cs0 = 1'b0;
    cs1 = 1'b0;
    cs2 = 1'b0;
    cs3 = 1'b0;

    case(chip_select)
        2'b00: cs0 = 1'b1;
        2'b01: cs1 = 1'b1;
        2'b10: cs2 = 1'b1;
        2'b11: cs3 = 1'b1;
    endcase
end

endmodule