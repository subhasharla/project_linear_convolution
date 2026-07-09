`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.07.2026 10:56:14
// Design Name: 
// Module Name: mux
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module mux(
    input [7:0][7:0]data,
    input [2:0] select,
    output reg [7:0]out
    );
    //combinational logic
    always@(*)
    begin
    case(select)
    3'b000:out=data[0];
    3'b001:out=data[1];
    3'b010:out=data[2];
    3'b011:out=data[3];
    3'b100:out=data[4];
    3'b101:out=data[5];
    3'b110:out=data[6];
    3'b111:out=data[7];
    endcase
    end
endmodule
