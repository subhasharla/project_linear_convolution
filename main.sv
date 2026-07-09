`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.07.2026 13:53:16
// Design Name: 
// Module Name: main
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
`include "mux.v"
`include "demux.v"
`include "counter.v"
`include "booth_multiplier.v"
`include "adder_circuit.v"

module main(input [7:0][7:0]S,input [7:0][7:0]H,output [14:0][15:0]con_out,input clk,input rst

    );
    
  
    wire [2:0]counter_out1;
    wire [2:0]counter_out2;
    wire [5:0]counter_out3;
    wire [7:0]mux_out1;
    wire [7:0]mux_out2;
    wire [15:0]multi_out;
    wire [63:0][15:0]D1;
   
  
  counter1 c1(clk,rst,counter_out1);//instantiating counter 1
  counter2 c2(clk,rst,counter_out2); //instantiating counter2
  mux m1(S,counter_out2,mux_out1);//counter2 output as select lines
  mux m2(H,counter_out1,mux_out2);//counter1 output as select lines
  booth_multiplier b1(mux_out1,mux_out2,multi_out);//multiplication of signed samples of S and H S0H0,S0H1...
  counter3 c3(clk,rst,counter_out3);
  demux d1(multi_out,counter_out3,D1);
  adder1 a0(D1[0],16'b0000000000000000,con_out[0]);
  adder1 a1(D1[1],D1[8],con_out[1]);
  adder2 a2(D1[2],D1[9],D1[16],con_out[2]);
  adder3 a3(D1[3],D1[10],D1[17],D1[24],con_out[3]);
  adder4 a4(D1[4],D1[11],D1[18],D1[25],D1[32],con_out[4]);
  adder5 a5(D1[5],D1[12],D1[19],D1[26],D1[33],D1[40],con_out[5]);
  adder6 a6(D1[6],D1[13],D1[20],D1[27],D1[34],D1[41],D1[48],con_out[6]);
  adder7 a7(D1[7],D1[14],D1[21],D1[28],D1[35],D1[42],D1[49],D1[56],con_out[7]);
  adder6 a8(D1[15],D1[22],D1[29],D1[36],D1[43],D1[50],D1[57],con_out[8]);
  adder5 a9(D1[23],D1[30],D1[37],D1[44],D1[51],D1[58],con_out[9]); 
  adder4 a10(D1[31],D1[38],D1[45],D1[52],D1[59],con_out[10]);
  adder3 a11(D1[39],D1[46],D1[53],D1[60],con_out[11]);
  adder2 a12(D1[47],D1[54],D1[61],con_out[12]);
  adder1 a13(D1[55],D1[62],con_out[13]);
  adder1 a14(D1[63],16'b0000000000000000,con_out[14]);
endmodule

