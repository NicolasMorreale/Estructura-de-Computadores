// 1.2 implementa una “celda lógica” con el prototipo siguiente
// Dicha celda lógica calculará sobre los bits a y b las operaciones lógicas inversión del bit a, and, or y xor
// cuando el vector de dos bits S vale 00, 01, 10 y 11 respectivamente.

module cl(output wire out, input wire a, b, input [1:0] S);

    // Declaramos los cables para pasarle la salida de las puertas al mux
    wire out_not, out_and, out_or, out_xor;
    
    // Instanciamos las puertas
    not not1(out_not, a);
    and and1(out_and, a, b);
    or or1(out_or, a, b);
    xor xor1(out_xor, a, b);

    // Instanciamos el multiplexor que dara la salida
    mux4_1 mux1(out, out_not, out_and, out_or, out_xor, S);

endmodule