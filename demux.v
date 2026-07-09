module demux (
    input  [15:0] data_in,
    input  [5:0]  sel,
    output reg [63:0][15:0] out
);

integer i;

always @(*) begin
    for (i = 0; i < 64; i = i + 1)
        out[i] = 16'b0;

    out[sel] = data_in;
end

endmodule