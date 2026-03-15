module alu16_tb;

reg [15:0] a, b;
reg [3:0] opcode;
reg cin;

wire [15:0] result;
wire c_out;
wire z_flag;
wire n_flag;
wire v_flag;

alu16 u1 (result, c_out, z_flag, n_flag, v_flag, a, b, opcode, cin);

initial begin
$monitor("a=%h b=%h opcode=%b result=%h c=%b z=%b n=%b v=%b",
          a,b,opcode,result,c_out,z_flag,n_flag,v_flag);

a=16'h0005; b=16'h0003; cin=0; opcode=4'b0000;
#10 opcode=4'b0001;
#10 opcode=4'b0010;
#10 opcode=4'b0011;
#10 opcode=4'b0101;
#10 opcode=4'b0110;
#10 opcode=4'b0111;
#10 opcode=4'b1000;
#10 opcode=4'b1001;
#10 opcode=4'b1010;
#10 opcode=4'b1011;
#10 opcode=4'b1100;
#10 opcode=4'b1101;
#10 cin=1; opcode=4'b0000;

#10 a=16'h7FFF; b=16'h0001; opcode=4'b0000; cin=0;
#10 a=16'h8000; b=16'h8000; opcode=4'b0000; cin=0;
#10 a=16'h0001; b=16'h0001; opcode=4'b0001;

#10 $finish;
end

initial begin
$dumpfile("alu_wave.vcd");
$dumpvars(0, alu16_tb);
end

endmodule