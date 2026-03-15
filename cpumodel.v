module mini_cpu(
    input clk,
    input write_enable,
    input use_imm,
    input [2:0] write_reg,
    input [2:0] read_reg1,
    input [2:0] read_reg2,
    input [3:0] opcode,
    input [15:0] imm_value,

    output [15:0] data_out1,
    output [15:0] data_out2,
    output c_out,
    output z_flag,
    output n_flag,
    output v_flag
);

    wire [15:0] alu_result;
    wire [15:0] data_in;

    assign data_in = (use_imm) ? imm_value : alu_result;

    alu16 a0(
        .a(data_out1),
        .b(data_out2),
        .opcode(opcode),
        .cin(1'b0),
        .result(alu_result),
        .c_out(c_out),
        .z_flag(z_flag),
        .n_flag(n_flag),
        .v_flag(v_flag)
    );

    register_file rf(
        .clk(clk),
        .write_enable(write_enable),
        .write_reg(write_reg),
        .read_reg1(read_reg1),
        .read_reg2(read_reg2),
        .data_in(data_in),
        .data_out1(data_out1),
        .data_out2(data_out2)
    );

endmodule