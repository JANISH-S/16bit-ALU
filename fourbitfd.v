module fourbitfd(sum,c,a,b,cin);
output [3:0] sum;
output c;
input [3:0] a,b;
input cin;
wire c1,c2,c3;
fulladder fa0(sum[0],c1,a[0],b[0],cin);
fulladder fa1(sum[1],c2,a[1],b[1],c1);
fulladder fa2(sum[2],c3,a[2],b[2],c2);
fulladder fa3(sum[3],c,a[3],b[3],c3);
endmodule
