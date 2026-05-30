module alu_control (op, func7, func3, control_out);
    input func7;
    input [2:0] func3;
    input [1:0] op;
    output reg [3:0] control_out;

always @(*)
    begin
        case({op, func7, func3})
        6'b00_0_000: control_out <= 4'b0010;
        6'b01_0_000: control_out <= 4'b0110;
        6'b10_0_000: control_out <= 4'b0010;
        6'b10_1_000: control_out <= 4'b0110;
        6'b10_0_000: control_out <= 4'b0000;
        6'b10_0_110: control_out <= 4'b0001;
        endcase
    end

endmodule