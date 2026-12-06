module instructionmem(input [31:0]pcnext , output [31:0]instruction);

reg[31:0] imem[0:19];
initial begin
$readmemh("/home/rajolihemanth/rv32i/im1.hex",imem);
end
assign instruction=imem[pcnext[31:2]];
endmodule