module cpu_tb;

    reg clk;
    reg write_enable;
    reg use_imm;
    reg [2:0] write_reg, read_reg1, read_reg2;
    reg [3:0] opcode;
    reg [15:0] imm_value;

    wire [15:0] data_out1, data_out2;
    wire c_out, z_flag, n_flag, v_flag;

   mini_cpu uut (
        .clk(clk),
        .write_enable(write_enable),
        .use_imm(use_imm),
        .write_reg(write_reg),
        .read_reg1(read_reg1),
        .read_reg2(read_reg2),
        .opcode(opcode),
        .imm_value(imm_value),
        .data_out1(data_out1),
        .data_out2(data_out2),
        .c_out(c_out),
        .z_flag(z_flag),
        .n_flag(n_flag),
        .v_flag(v_flag)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin

        write_enable = 0;
        use_imm = 0;
        opcode = 4'b0000;

        @(posedge clk);
        use_imm = 1;
        write_reg = 0;
        imm_value = 16'd5;
        write_enable = 1;

        @(posedge clk);
        write_enable = 0;

        @(posedge clk);
        write_reg = 1;
        imm_value = 16'd3;
        write_enable = 1;

        @(posedge clk);
        write_enable = 0;
        use_imm = 0;

        @(posedge clk);
        read_reg1 = 0;
        read_reg2 = 1;
        opcode = 4'b0000;
        write_reg = 2;
        write_enable = 1;

        @(posedge clk);
        write_enable = 0;

        @(posedge clk);
        read_reg1 = 2;
        read_reg2 = 1;
        opcode = 4'b0001;
        write_reg = 3;
        write_enable = 1;

        @(posedge clk);
        write_enable = 0;

        @(posedge clk);
        read_reg1 = 0;
        read_reg2 = 1;
        $display("R0=%d, R1=%d", data_out1, data_out2);

        @(posedge clk);
        read_reg1 = 2;
        read_reg2 = 3;
        $display("R2=%d, R3=%d", data_out1, data_out2);

        #10 $finish;
    end

endmodule