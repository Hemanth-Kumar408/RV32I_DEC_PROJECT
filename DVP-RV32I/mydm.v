module data_mem(
 input clk,write_en,rst,
 input [31:0] A,
 input [31:0] WD,
 output [31:0] RD,
 input  enter, input  [14:0]pin,
 output  [1:0]attempt , output  result
);
 reg [31:0] Mem [15:0];
// write
 always @(posedge clk)
 begin

Mem[1]<= {31'd0,enter};
Mem[2]<={17'd0,pin};

 if (write_en)
 begin
 Mem[A[31:2]] <= WD;
 end
 end
// read
assign RD = (rst) ? 32'd0 : Mem[A[31:2]];
//my ans
assign result= Mem[3][0];
assign attempt =Mem[0] [1:0];
endmodule
