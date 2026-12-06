module RFU(input [4:0]addrs1, input [4:0]addrs2, input [4:0]addrsd,input write_en, input [31:0]write_data, input clk, rst, output [31:0]read_data1, output [31:0]read_data2);

reg[31:0] regfile[31:0];

assign read_data1=(rst) ? 32'h0 : regfile[addrs1];
assign read_data2=(rst) ? 32'h0 : regfile[addrs2];

//write
always @(posedge clk) begin
    if((write_en && addrsd)!=0)
    regfile[addrsd]<=write_data;
end

//x0
initial begin
    regfile[0]=32'h0;
end

endmodule;