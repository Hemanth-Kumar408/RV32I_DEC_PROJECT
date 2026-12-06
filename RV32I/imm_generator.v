module immgen(input  [2:0]immgen_src , input [31:0]instruction,  output reg [31:0]immgen_value);
always @(*) begin
    case(immgen_src)
    3'b000 : immgen_value= { {20{instruction[31]}} , instruction[31:20]};// itype and jalr and lw
    3'b001: immgen_value= { {20{instruction[31]}} , instruction[31:25] , instruction[11:7]};// s-type
    3'b010: immgen_value= { {19{instruction[31]}} , instruction[31], instruction[7],instruction[30:25] , instruction[11:8] , 1'b0};// b-type and last bit should be 0 because the memory add is even
    3'b011:immgen_value= { instruction[31:12] , 12'b0}; // upper imm 
    3'b100 : immgen_value= { {11{instruction[31]}} , instruction[31] , instruction[19:12] , instruction[20] , instruction[30:21] , 1'b0};//jal
    default: immgen_value=32'd0;
    endcase
end
endmodule