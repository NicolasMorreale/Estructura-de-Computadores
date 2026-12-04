// Componente FLAGS que muestra la salida de las señales carry, zero y sign

module flags(output wire carry, zero, sign, input wire [7:0] R, input wire c_out);

    assign carry = c_out;
    assign sign = R[7];
    assign zero = (R == 8'b00000000) ? 1'b1 : 1'b0;
    
endmodule