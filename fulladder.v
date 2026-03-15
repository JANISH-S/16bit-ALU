module fulladder(sum,c,a,b,cin);
output sum;
output c;
input  a,b;
input cin;
wire w1,w2,w3;
xor(w1,a,b);
xor(sum,w1,cin);
and(w2,a,b);
and(w3,w1,cin);
or(c,w3,w2);
endmodule
