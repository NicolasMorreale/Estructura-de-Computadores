// Nube roja realizada con tablas de verdad y simplificando las expresiones logicas.

module nube_roja(output wire add1, output wire op1_A, output wire op2_B, output wire cpl, input wire [2:0] Op);
    // arreglar la logica con X en la not A
    assign add1 = Op[0];
    assign cpl = ~Op[2] & Op[0];
    assign op1_A = Op[2] | Op[1]; 
    assign op2_B = Op[2] | Op[1];

endmodule



/*
TABLA DE VERDAD
==============================================
            | Op  | add1 | op1_A | op2_B | cpl
Identidad A | 000 |  0   |   0   |   0   |  0
Negacion -A | 001 |  1   |   0   |   0   |  1
Suma A+B    | 010 |  0   |   1   |   1   |  0
Resta A-B   | 011 |  1   |   1   |   1   |  1
============|=================================
Not ~A      | 100 |  X   |   1   |   X   |  X
And A&B     | 101 |  X   |   1   |   1   |  0
Or A|B      | 110 |  X   |   1   |   1   |  0
XOR AxorB   | 111 |  X   |   1   |   1   |  0
==============================================
*/