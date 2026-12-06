module data_mem(
 input clk,write_en,rst,
 input [31:0] A,
 input [31:0] WD,
 output [31:0] RD
);
 reg [31:0] Mem [15:0];
// write
 always @(posedge clk)
 begin
 if (write_en)
 begin
 Mem[A[31:2]] <= WD;
 end
 end
// read
assign RD = (rst) ? 32'd0 : Mem[A[31:2]];
endmodule