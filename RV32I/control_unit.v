module control_unit(
    input  [2:0] fun3,
    input  [6:0] fun7,
    input  [6:0] opcode,
    output reg [3:0] aluop,
    output reg       alusrc1,
    output reg       alusrc2,
    output reg [1:0] resultsrc,
    output reg       write_reg,
    output reg       write_mem,
    output reg [2:0] immgen_src,
    output reg [1:0] jump
);
//alu
always @(*) begin
    aluop = 4'b0000; alusrc1 = 1; alusrc2 = 0; resultsrc = 2'b00;            // default
    write_reg = 0; write_mem = 0; immgen_src = 3'b000; jump = 2'b00;
    if (opcode == 7'b0110011) begin
        // R-type
        alusrc1=1 ; alusrc2=1 ; resultsrc= 2'b00; write_reg=1 ; write_mem=0; immgen_src=3'b111 ;jump=2'b00;
        case ({fun7, fun3})
            {7'b0000000, 3'b000}: aluop = 4'b0000; // add
            {7'b0100000, 3'b000}: aluop = 4'b0001; // sub
            {7'b0000000, 3'b111}: aluop = 4'b0010; // and
            {7'b0000000, 3'b110}: aluop = 4'b0011; // or
            {7'b0000000, 3'b100}: aluop = 4'b0100; // xor
            {7'b0000000, 3'b001}: aluop = 4'b0101; // sll
            {7'b0000000, 3'b101}: aluop = 4'b0110; // srl
            {7'b0100000, 3'b101}: aluop = 4'b0111; // sra
            {7'b0000000, 3'b010}: aluop = 4'b1000; // slt
            {7'b0000000, 3'b011}: aluop = 4'b1001; // sltu
            default:              aluop = 4'b0000;
        endcase
    end

    else if (opcode == 7'b0010011) begin //i type
        alusrc1=1 ; alusrc2=0 ; resultsrc= 2'b00; write_reg=1 ; write_mem=0; immgen_src=3'b000 ;jump=2'b00;
        case (fun3)
            3'b000 : aluop = 4'b0000;//addi
            3'b100 : aluop = 4'b0100;//xori
            3'b110 : aluop = 4'b0011;//ori
            3'b111 : aluop = 4'b0010;//andi
            3'b001 : aluop = 4'b0101;//slli
            3'b101 : aluop = (fun7 == 7'b0100000) ? 4'b0111   // srai
                                                  : 4'b0110;  // srli
            3'b010 : aluop = 4'b1000;   // slti
            3'b011 : aluop = 4'b1001;   // sltiu
            default: aluop = 4'b0000;
        endcase
    end

    else if (opcode == 7'b0000011) begin // lw
        alusrc1=1 ; alusrc2=0 ; resultsrc= 2'b01; write_reg=1 ; write_mem=0; immgen_src=3'b000 ;jump=2'b00;
        aluop = 4'b0000;//add for lw
    end

    else if (opcode == 7'b0100011) begin //s-type sw
        alusrc1=1 ; alusrc2=0 ; resultsrc= 2'b00; write_reg=0 ; write_mem=1; immgen_src=3'b001 ;jump=2'b00;
        aluop = 4'b0000;//add for sw
    end

    else if (opcode == 7'b1100011) begin   // B-type
        alusrc1=1 ; alusrc2=1 ; resultsrc= 2'b00; write_reg=0; write_mem=0; immgen_src=3'b010 ;jump=2'b00;
        case (fun3)
            3'b000 : aluop = 4'b1010;      // beq
            3'b001 : aluop = 4'b1011;      // bne
            3'b100 : aluop = 4'b1000;      // blt
            3'b101 : aluop = 4'b1100;      // bge
            3'b110 : aluop = 4'b1001;      // bltu
            3'b111 : aluop = 4'b1101;      // bgeu
            default: aluop = 4'b0000;
        endcase
    end

    else if (opcode == 7'b0110111) begin //LUI
        alusrc1=1 ; alusrc2=1 ; resultsrc= 2'b11; write_reg=1 ; write_mem=0; immgen_src=3'b011 ;jump=2'b00;
        aluop = 4'b0000;
    end

    else if (opcode == 7'b0010111) begin //AUIPC
        alusrc1=0 ; alusrc2=0 ; resultsrc= 2'b00; write_reg=1 ; write_mem=0; immgen_src=3'b011 ;jump=2'b00;
        aluop = 4'b0000;
    end

    else if (opcode == 7'b1101111) begin //JAL
        alusrc1=0 ; alusrc2=0 ; resultsrc= 2'b10; write_reg=1 ; write_mem=0; immgen_src=3'b100 ;jump=2'b01;
        aluop = 4'b0000;
    end

    else if (opcode == 7'b1100111) begin //JALR
        alusrc1=1 ; alusrc2=0 ; resultsrc= 2'b10; write_reg=1 ; write_mem=0; immgen_src=3'b000 ;jump=2'b10;
        aluop = 4'b0000;
    end

end
endmodule


// alusrc=1-rfu ,0-pc  ; alusrc2=1-rfu,0-immediate
//resultsrc= 00-alu,01-data mem,10-pc,11-immgen
