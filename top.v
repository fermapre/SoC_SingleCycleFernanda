module top (clk, reset);
    input clk, reset;

    wire [31:0] pc_top, instr_top, pc_in, pc_plus_4, pc_branch;
    wire [31:0] rd1_top, rd2_top, imm_ex_top, alu_src_b, alu_result_top, mem_data_out_top, write_data_top;
    wire branch, MemRead, MemtoReg, MemWrite, ALUSrc, RegWrite, zero_top;
    wire [1:0] ALUOp;

program_counter pc(.clk(clk), .reset(reset), .pc_in(pc_in), .pc_out(pc_top));

pc4 pc_adder(.pc(pc_top), .pc_next(pc_plus_4));

instruction_memory inst_memory(.read_address(pc_top), .inst_out(instr_top));

control_unit control_unit(.instr(instr_top[6:0]), .branch(branch), .MemRead(MemRead), .MemtoReg(MemtoReg), .MemWrite(MemWrite), .ALUOp(ALUOp), .ALUSrc(ALUSrc), .RegWrite(RegWrite));

register_file register_file(.clk(clk), .reset(reset), .regwrite(RegWrite), .reg1(instr_top[19:15]), .reg2(instr_top[24:20]), .rd(instr_top[11:7]), .write_data(write_data_top), .rd1(rd1_top), .rd2(rd2_top));

immediate_generator immediate_generator(.op(instr_top[6:0]), .instr(instr_top), .imm_ex(imm_ex_top));

mux mux_alu(.sel1(ALUSrc), .A1(rd2_top), .B1(imm_ex_top), .mux_out(alu_src_b));

ALU_unit alu(.A(rd1_top), .B(alu_src_b), .Control_in({2'b00, ALUOp}), .ALU_Result(alu_result_top), .zero(zero_top));

data_memory data_memory(.clk(clk), .reset(reset), .MemWrite(MemWrite), .MemRead(MemRead), .read_address(alu_result_top), .Write_data(rd2_top), .MemData_out(mem_data_out_top));

mux mux_res(.sel1(MemtoReg), .A1(alu_result_top), .B1(mem_data_out_top), .mux_out(write_data_top));

assign pc_branch = pc_top + imm_ex_top;

mux mux_pc(.sel1(branch & zero_top), .A1(pc_plus_4), .B1(pc_branch), .mux_out(pc_in));

endmodule