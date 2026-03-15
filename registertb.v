module tb_register_file;

reg clk = 0;
reg write_enable;
reg [2:0] write_reg, read_reg1, read_reg2;
reg [15:0] data_in;
wire [15:0] data_out1, data_out2;

register_file rf(.clk(clk),.write_enable(write_enable),.write_reg(write_reg),.read_reg1(read_reg1),.read_reg2(read_reg2),.data_in(data_in),.data_out1(data_out1),.data_out2(data_out2));

always #5 clk = ~clk;

initial begin
write_enable = 0;
write_reg = 0;
read_reg1 = 0;
read_reg2 = 1;
data_in = 0;

#10 write_enable = 1; write_reg = 0; data_in = 16'd5;
#10 write_enable = 0;

#10 write_enable = 1; write_reg = 1; data_in = 16'd3;
#10 write_enable = 0;

#10 read_reg1 = 0; read_reg2 = 1;
#10 $display("R0=%d, R1=%d", data_out1, data_out2);

#10 write_enable = 1; write_reg = 2; data_in = data_out1 + data_out2;
#10 write_enable = 0;

#10 read_reg1 = 2; read_reg2 = 2;
#10 $display("R2=%d", data_out1);

#10 $finish;
end

endmodule