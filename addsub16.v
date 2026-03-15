module addsub16(sum,c,a,b,cin,mode);
output [15:0] sum;
output c;
input [15:0] a,b;
input cin;
input mode;
wire [15:0] b_in;
wire c_in;
assign b_in = b ^ {16{mode}};
assign c_in = cin | mode;  // cin = 0 usually, mode=1 adds +1 for subtraction


sixteenbitadd adder(.sum(sum),.c(c),.a(a),.b(b_in),.cin(c_in));
endmodule