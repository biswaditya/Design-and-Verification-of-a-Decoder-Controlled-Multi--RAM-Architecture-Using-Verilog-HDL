`timescale 1ns / 1ps

module Multi_RAM_Controller(
input clock,
input reset,
input WE,
input RE,
input [7:0] data_in,
input [2:0] adress,
input [1:0] chip_select,
output [7:0] data_out
    );
wire cs0, cs1, cs2, cs3;
    
wire [7:0] data_out0;
wire [7:0] data_out1;
wire [7:0] data_out2;
wire [7:0] data_out3;

Decoder2x4 D1(chip_select,cs0,cs1,cs2,cs3);

RAM8x8 R1(clock,reset,cs0,data_in,WE,RE,adress,data_out0);
RAM8x8 R2(clock,reset,cs1,data_in,WE,RE,adress,data_out1);
RAM8x8 R3(clock,reset,cs2,data_in,WE,RE,adress,data_out2);
RAM8x8 R4(clock,reset,cs3,data_in,WE,RE,adress,data_out3);

MUX_4x1 M1(data_out0,data_out1,data_out2,data_out3,chip_select,data_out);

    
endmodule
