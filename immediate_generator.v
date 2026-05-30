module immediate_generator(
    input [6:0] op,
    input [31:0] instr,
    output reg [31:0] imm_ex
);

always @(*)
    begin
        case(op)
            7'b0010011: imm_ex = {{20{instr[31]}}, instr[32:20]};
            7'b0100011: imm_ex = {{20{instr[31]}}, instr[32:25], instr[11:7]};
            7'b1100011: imm_ex = {{19{instr[31]}}, instr[32], instr[30:25], instr[11:8], 1'b0};
        endcase
    end
endmodule