`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.07.2026 12:53:03
// Design Name: 
// Module Name: booth_multiplier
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


module booth_multiplier (
    input  signed [7:0] A,
    input  signed [7:0] B,
    output reg signed [15:0] P
);

integer i;
reg signed [15:0] multiplicand;
reg signed [16:0] product;

always @(*) begin
    multiplicand = { {8{A[7]}}, A };   // Sign extend A
    product = 17'd0;

    // Load multiplier and extra bit
    product[8:1] = B;
    product[0] = 1'b0;

    for (i = 0; i < 8; i = i + 1) begin

        case (product[1:0])
            2'b01: product[16:1] = product[16:1] + multiplicand;
            2'b10: product[16:1] = product[16:1] - multiplicand;
            default: ;
        endcase

        // Arithmetic right shift
        product = {product[16], product[16:1]};
    end

    P = product[16:1];

end

endmodule