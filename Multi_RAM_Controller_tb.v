`timescale 1ns / 1ps

module Multi_RAM_Controller_tb;

reg clock;
reg reset;
reg WE;
reg RE;
reg [7:0] data_in;
reg [2:0] adress;
reg [1:0] chip_select;

wire [7:0] data_out;

Multi_RAM_Controller DUT(
    .clock(clock),
    .reset(reset),
    .WE(WE),
    .RE(RE),
    .data_in(data_in),
    .adress(adress),
    .chip_select(chip_select),
    .data_out(data_out)
);

always #1 clock = ~clock;

initial
begin
    clock = 0;
    reset = 1;
    WE = 0;
    RE = 0;
    data_in = 8'h00;
    adress = 3'b000;
    chip_select = 2'b00;

    #20;
    reset = 0;

    // Write to RAM0
    chip_select = 2'b00;
    WE = 1;
    RE = 0;
    adress = 3'd2;
    data_in = 8'hAA;
    #10;

    // Write to RAM1
    chip_select = 2'b01;
    adress = 3'd2;
    data_in = 8'h55;
    #10;

    // Write to RAM2
    chip_select = 2'b10;
    adress = 3'd2;
    data_in = 8'hCC;
    #10;

    // Write to RAM3
    chip_select = 2'b11;
    adress = 3'd2;
    data_in = 8'hF0;
    #10;

    WE = 0;
    RE = 1;

    // Read RAM0
    chip_select = 2'b00;
    adress = 3'd2;
    #10;

    // Read RAM1
    chip_select = 2'b01;
    adress = 3'd2;
    #10;

    // Read RAM2
    chip_select = 2'b10;
    adress = 3'd2;
    #10;

    // Read RAM3
    chip_select = 2'b11;
    adress = 3'd2;
    #10;

    $stop;
end

endmodule