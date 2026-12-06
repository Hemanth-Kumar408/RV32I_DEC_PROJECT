module clkDivider(
input clk,
output reg clkOut
);
reg [25:0] count;//an internal register, just like a variable
always @(negedge clk)//responding to the positive edge of clock
begin
count <= count + 1;
if (count == 50000000)
begin
clkOut <=~ clkOut;//change of state of clock after every 0.5 sec
count <= 0;
end
end
endmodule