// 2.1. Implementa un “Full-Adder” usando asignación continua y el operador concatenación ‘{…}’, con el prototipo
module fa(output wire c_out, sum, input wire a, b, c_in);

    assign {c_out,sum} = a + b + c_in;
    
endmodule

