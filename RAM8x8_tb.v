`timescale 1ns / 1ps

module RAM8x8_tb;

reg clock;
reg reset;
reg chip_select;
reg [7:0] data_in;
reg WE;
reg RE;
reg [2:0] address;

wire [7:0] data_out;

RAM8x8 DUT (
    .clock(clock),
    .reset(reset),
    .chip_select(chip_select),
    .data_in(data_in),
    .WE(WE),
    .RE(RE),
    .address(address),
    .data_out(data_out)
);

always #2 clock = ~clock;

initial
begin
    clock = 0;
    reset = 1;
    chip_select = 0;
    WE = 0;
    RE = 0;
    data_in = 8'h00;
    address = 3'b000;

    #20;
    reset = 0;
    chip_select = 1;

    WE = 1;
    RE = 0;
    address = 3'd0;
    data_in = 8'hAA;
    #10;

    address = 3'd3;
    data_in = 8'h55;
    #10;

    address = 3'd5;
    data_in = 8'hF0;
    #10;

    WE = 0;
    RE = 1;

    address = 3'd0;
    #10;

    address = 3'd3;
    #10;

    address = 3'd5;
    #10;
    WE = 1;
    RE = 1;
    address = 3'd7;
    data_in = 8'hAB;
    #10;
    WE = 0;
    RE = 1;
    address = 3'd7;
    #10;    
    $stop;
end

endmodule