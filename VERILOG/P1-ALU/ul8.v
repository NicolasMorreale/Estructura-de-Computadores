// 1.3. Implementa una “unidad lógica de 4 bits” de forma estructural, utilizando las celdas lógicas descritas en el objetivo 1.2
module ul8(output wire [7:0] Out, input wire [7:0] A, input wire [7:0] B, input wire [1:0] S);
    
    cl celda_logica0(Out[0], A[0], B[0], S);
    cl celda_logica1(Out[1], A[1], B[1], S);
    cl celda_logica2(Out[2], A[2], B[2], S);
    cl celda_logica3(Out[3], A[3], B[3], S);
    cl celda_logica4(Out[4], A[4], B[4], S);
    cl celda_logica5(Out[5], A[5], B[5], S);
    cl celda_logica6(Out[6], A[6], B[6], S);
    cl celda_logica7(Out[7], A[7], B[7], S);
    
endmodule