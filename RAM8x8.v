`timescale 1ns / 1ps

module RAM8x8(
input clock,
input reset,
input chip_select,
input [7:0]data_in,
input WE,
input RE,
input [2:0]address,
output reg [7:0]data_out
);

reg [7:0]memory[0:7];
integer i;
wire [1:0]state_WR;

assign state_WR={WE,RE};

always@(posedge clock)
begin
     if(reset)
     begin
          for(i=0;i<=7;i=i+1)
          begin
          memory[i]<=8'bx;
          end
          data_out <= 8'bx;
     end
     else
     if(chip_select) 
     begin
     casex(state_WR)
     2'b1x : begin
             memory[address] <= data_in;
             end
     2'b01 : begin
             data_out <= memory[address]; 
             end            
   default : begin 
             end        
     endcase
     end             
end

endmodule
