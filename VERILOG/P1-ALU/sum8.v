// 2.2. Implementa un sumador completo de 4 bits de forma estructural utilizando los “Full -Adder” descritos en el objetivo anterior. 
// El prototipo sería el siguiente:

module sum8(output wire [7:0] S, output wire c_out, input wire [7:0] A, input wire [7:0] B, input wire c_in);

    wire c0,c1,c2,c3,c4,c5,c6;
    fa fa0(c0, S[0], A[0], B[0], c_in);
    fa fa1(c1, S[1], A[1], B[1], c0);
    fa fa2(c2, S[2], A[2], B[2], c1);
    fa fa3(c3, S[3], A[3], B[3], c2);
    fa fa4(c4, S[4], A[4], B[4], c3);
    fa fa5(c5, S[5], A[5], B[5], c4);
    fa fa6(c6, S[6], A[6], B[6], c5);
    fa fa7(c_out, S[7], A[7], B[7], c6);

endmodule 
