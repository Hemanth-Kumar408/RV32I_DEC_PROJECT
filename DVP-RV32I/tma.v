module topmodel(input clk,rst, input  enter, input  [14:0]pin ,output reg [2:0]y, output [3:0]an, output [6:0]led
 );

wire clk1Hz;
clkDivider cd1(.clk(clk) , .clkOut(clk1Hz));

// Inside topmodel.v:
wire clk1Hz;

`ifdef SIMULATION
    assign clk1Hz = clk;   // Fast direct clock for simulation!
`else
    clkDivider cd1(.clk(clk), .clkOut(clk1Hz)); // 1 MHz clock for Basys 3 board!
`endif

wire [31:0] pcnext, pcactual;
wire [31:0] instruction;
wire [31:0] immgen_value;
wire [31:0] alu;
wire [31:0] read_data1, read_data2;
wire [31:0] mem_rd;
wire [31:0] alur1, alur2;
reg  [31:0] result;

wire [6:0] opcode = instruction[6:0];
wire [2:0] fun3   = instruction[14:12];
wire [6:0] fun7   = instruction[31:25];

wire [3:0] aluop;
wire       alusrc1, alusrc2;
wire [1:0] resultsrc;
wire       write_reg, write_mem;
wire [2:0] immgen_src;
wire [1:0] jump;
wire  [1:0]attempt ; wire  resulta;


//pc
program_counter pc1(.pcnext(pcnext) , .pcactual(pcactual),
.clk(clk1Hz) ,.rst(rst), .opcode(instruction[6:0]) ,.immgen_value(immgen_value) ,.jump(jump), .alu(alu));
//instr mem
instructionmem im1(
    .pcnext(pcnext), .instruction(instruction)
);
//immgen
immgen ig(.immgen_src(immgen_src) , .instruction(instruction), .immgen_value(immgen_value));
//control unit
control_unit cu1(
    .fun3(fun3), .fun7(fun7), .opcode(opcode),
    .aluop(aluop), .alusrc1(alusrc1), .alusrc2(alusrc2),
    .resultsrc(resultsrc), .write_reg(write_reg), .write_mem(write_mem),
    .immgen_src(immgen_src), .jump(jump)
);
//rfu including resultsrc mux
always @(*) begin
    case (resultsrc)
        2'b00:   result = alu;
        2'b01:   result = mem_rd;
        2'b10:   result = pcactual;
        2'b11:   result = immgen_value;
        default: result = alu;
    endcase
end
RFU rf1(
    .addrs1(instruction[19:15]), .addrs2(instruction[24:20]),
    .addrsd(instruction[11:7]),  .write_en(write_reg),
    .write_data(result), .clk(clk1Hz), .rst(rst),
    .read_data1(read_data1), .read_data2(read_data2)
);
//alu including mux
assign alur1 = alusrc1 ? read_data1 : pcnext;
assign alur2 = alusrc2 ? read_data2 : immgen_value;
alu_unit alu1(
    .aluop(aluop), .alur1(alur1), .alur2(alur2), .alu(alu)
);
//dta mem
data_mem dm1(.enter(enter), .pin(pin), .result(resulta) , .attempt(attempt),
    .clk(clk1Hz), .write_en(write_mem), .rst(rst),
    .A(alu), .WD(read_data2), .RD(mem_rd)
);

always @(*) begin
    case (attempt)
    2'b01 : y=3'b111;
    2'b10 : y=3'b011;
    2'b11 : y=3'b001;
    default : y=3'b000;
endcase
end

led_display ld1(.clk(clk) , .rst(rst) , .resulta(resulta) , .an(an), .led(led));

endmodule

