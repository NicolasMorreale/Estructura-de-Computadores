// 1.1 implementa un multiplexor de 4 entradas y una salida de un bit con el siguiente prototipo:

module mux4_1(output reg out, input wire a, b, c, d, input wire [1:0] S);

    // como la salida es de tipo reg, tenemos que usar lista de sensibilidad
    always @(*) 
    begin
        case(S)
            2'b00: out = a;
            2'b01: out = b;
            2'b10: out = c;
            2'b11: out = d;
            default: out = 1'bx; // valor indeterminado por seguridad
        endcase
    end
    
endmodule