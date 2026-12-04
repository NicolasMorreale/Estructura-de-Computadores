// Modulo de MUX de 2 entradas de 4 bits

module mux2_8(output wire [7:0] Out, input wire [7:0] A, input wire [7:0] B, input wire s);

    assign Out = s ? B : A;
    
endmodule