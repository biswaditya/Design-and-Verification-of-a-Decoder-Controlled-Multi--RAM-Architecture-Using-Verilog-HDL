`timescale 1ns / 1ps

module Multi_RAM_Controller(
input clock,
input reset,
input WE,
input RE,
input [7:0] data_in,
input [2:0] adress,
input [1:0] chip_select,
output reg [7:0] data_out
    );
reg cs0, cs1, cs2, cs3;
    
reg [7:0] data_out0;
reg [7:0] data_out1;
reg [7:0] data_out2;
reg [7:0] data_out3;


// Decoder Controller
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

RAM8x8 R1(clock,reset,cs0,data_in,WE,RE,adress,data_out0);
RAM8x8 R2(clock,reset,cs1,data_in,WE,RE,adress,data_out1);
RAM8x8 R3(clock,reset,cs2,data_in,WE,RE,adress,data_out2);
RAM8x8 R4(clock,reset,cs3,data_in,WE,RE,adress,data_out3);

always @(*)
begin
    case(chip_select)
        2'b00: data_out = data_out0;
        2'b01: data_out = data_out1;
        2'b10: data_out = data_out2;
        2'b11: data_out = data_out3;
    endcase
end

    
endmodule
