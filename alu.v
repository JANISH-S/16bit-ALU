module alu16(result, c_out,z_flag,n_flag, v_flag,a, b, opcode, cin);

output [15:0] result;
output c_out;
output z_flag;
output n_flag;
output v_flag;

input [15:0] a, b;
input [3:0] opcode;
input cin;

wire [15:0] addsub_result;
wire addsub_c;

addsub16 adder(.sum(addsub_result),.c(addsub_c),.a(a),.b(b),.cin(cin),.mode(opcode[0]));

assign result = (opcode==4'b0000) ? addsub_result :
                (opcode==4'b0001) ? addsub_result :
                (opcode==4'b0010) ? (a & b) :
                (opcode==4'b0011) ? (a | b) :
                (opcode==4'b0100) ? (a ^ b) :
                (opcode==4'b0101) ? ~(a & b) :
                (opcode==4'b0110) ? ~(a | b) :
                (opcode==4'b0111) ? ~(a ^ b) :
                (opcode==4'b1000) ? (a + 1) :
                (opcode==4'b1001) ? (b - 1) :
                (opcode==4'b1010) ? ~a :
                (opcode==4'b1011) ? ~b :
                (opcode==4'b1100) ? (a << b[3:0]) :
                (opcode==4'b1101) ? (a >> b[3:0]) :
                16'b0;

assign c_out = (opcode==4'b0000 || opcode==4'b0001) ? addsub_c : 1'b0;

assign z_flag = (result == 16'b0);

assign n_flag = result[15];

assign v_flag = (opcode==4'b0000) ?
                ((a[15] == b[15]) && (result[15] != a[15])) :
                (opcode==4'b0001) ?
                ((a[15] != b[15]) && (result[15] != a[15])) :
                1'b0;

endmodule