module alu_unit(
    input  [3:0]  aluop,
    input  [31:0] alur1,
    input  [31:0] alur2,
    output reg [31:0] alu
);
always @(*) begin
    case (aluop)
        4'b0000: alu = alur1 + alur2;                              // add //lw ,sw,auipc,jalr
        4'b0001: alu = alur1 - alur2;                              // sub
        4'b0010: alu = alur1 & alur2;                              // and
        4'b0011: alu = alur1 | alur2;                              // or
        4'b0100: alu = alur1 ^ alur2;                              // xor
        4'b0101: alu = alur1 << alur2[4:0];                        // sll
        4'b0110: alu = alur1 >> alur2[4:0];                        // srl
        4'b0111: alu = $signed(alur1) >>> alur2[4:0];              // sra
        4'b1000: alu = ($signed(alur1) < $signed(alur2));          // slt, blt
        4'b1001: alu = (alur1 < alur2);                            // sltu, bltu
        4'b1010: alu = (alur1 == alur2);                           // beq
        4'b1011: alu = (alur1 != alur2);                           // bne
        4'b1100: alu = ($signed(alur1) >= $signed(alur2));         // bge
        4'b1101: alu = (alur1 >= alur2);                           // bgeu
        default: alu = alur1 + alur2;   
    endcase
end
endmodule