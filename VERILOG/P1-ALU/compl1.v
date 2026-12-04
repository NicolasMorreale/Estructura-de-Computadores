// 4.1. Crea un módulo capaz de cambiar el signo de un número en complemento a 1. El módulo debe incluir
// una señal de control cpl, de manera que podamos elegir entre dejar pasar el dato sin modificar o calcular
// el número cambiado de signo.

module compl1(output wire [7:0] Out, input wire [7:0] Inp, input wire cpl);

    assign Out = cpl ? ~Inp : Inp;
    
endmodule