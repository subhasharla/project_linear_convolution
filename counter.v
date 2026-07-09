`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.07.2026 11:28:46
// Design Name: 
// Module Name: counter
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


module counter1(
    input clk,
    input rst,
    output reg [2:0]out
    );
    initial
    begin
    out<=0;//initialize counter count to 0
    end
    
    always@(posedge clk)
    begin
    if(!rst)//active low reset
    begin
    out<=0;
    end
    else 
    begin
    out<=out+1;
    end
 end
    
    
endmodule

module counter2(input clk,input rst,output reg[2:0]out);

reg [2:0]temp;
initial begin
  temp<=0;
  out<=0;
end
always @(posedge clk) begin
  if(!rst) begin
    temp<=0;
    out<=0;
  end
  else begin
    temp<=temp+1;
    if(temp==3'b111) begin
      out<=out+1;
    end
  end
end

endmodule
module counter3(input clk,input rst,output reg[5:0]out);

initial out<=0;

always @(posedge clk) begin
  if(!rst) begin
    out<=0;
  end
  else begin
    out<=out+1;
  end
end

endmodule

