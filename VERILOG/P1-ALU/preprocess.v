// Unidad de preprocesamiento

module preprocess(output wire [7:0] AMod, output wire [7:0] BMod, output wire add1, input wire [7:0] A,
input wire [7:0] B, input wire [2:0] Op);

    // Señales necesarias
    wire op1_A, op2_B, cpl;
    wire [7:0] output_mux1;

    // Instancia de los MUX
    mux2_8 mux1(output_mux1, A, B, op2_B);
    mux2_8 mux2(AMod, 8'b00000000, A, op1_A);

    // Instancia del complementador
    compl1 complemento_a_1(BMod, output_mux1, cpl);

    // Instancia de la nube roja
    nube_roja nube(add1, op1_A, op2_B, cpl, Op);

endmodule