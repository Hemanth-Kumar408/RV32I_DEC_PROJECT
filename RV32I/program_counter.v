module program_counter (
    output reg  [31:0] pcnext,    // Current PC (feeds Instruction Memory)
    output wire [31:0] pcactual,  // Always PC + 4 (return address for jal/jalr)
    input              clk,
    input              rst,
    input       [6:0]  opcode,
    input       [31:0] immgen_value,
    input       [1:0]  jump,
    input       [31:0] alu
);

    // Always provides current PC + 4 in the same cycle for jal/jalr write
    assign pcactual = pcnext + 32'd4;

    always @(posedge clk) begin
        if (rst) begin
            pcnext <= 32'h0;
        end
        else begin
            // Conditional Branch (currently handles BEQ when alu == 1)
            if ((opcode == 7'b1100011) && (alu == 32'd1)) begin
                pcnext <= pcnext + immgen_value;
            end
            // Unconditional Jump: JAL
            else if (jump == 2'b01) begin
                pcnext <= pcnext + immgen_value;
            end
            // Unconditional Jump: JALR (clear LSB per RISC-V spec)
            else if (jump == 2'b10) begin
                pcnext <= alu & ~32'd1;
            end
            // Normal sequential execution
            else begin
                pcnext <= pcactual; // Reuses pcnext + 4
            end
        end
    end

endmodule