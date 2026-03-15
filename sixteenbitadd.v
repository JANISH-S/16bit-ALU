module sixteenbitadd(sum,c,a,b,cin);
output [15:0] sum;
output c;
input [15:0] a,b;
input cin;
wire c1,c2,c3;
fourbitfd fa0(sum[3:0],c1,a[3:0],b[3:0],cin);
fourbitfd fa1(sum[7:4],c2,a[7:4],b[7:4],c1);
fourbitfd fa2(sum[11:8],c3,a[11:8],b[11:8],c2);
fourbitfd fa3(sum[15:12],c,a[15:12],b[15:12],c3);
endmodule
