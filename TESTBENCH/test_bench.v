module testbench;
reg clk=1'b0;
reg rst=1'b1;
topmodel tm(.clk(clk), .rst(rst));

always 
#5 clk=~clk;

initial begin
    #7 rst=1'b0;
    $dumpfile("testbench.vcd");
    $dumpvars(0,testbench);
end

endmodule