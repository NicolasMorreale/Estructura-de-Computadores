// 5.1. Une todos los componentes como aparecía en la figura de la primera página de acuerdo con el
// siguiente prototipo
// Directivas `include` para que iverilog cargue automáticamente todos los bloques[cite: 6, 9]

module alu(output wire [7:0] R, output wire carry, output wire zero, output wire sign,
input wire [7:0] A, input wire [7:0] B, input wire [2:0] Op);

    // Declaracion de cables internos
    wire [7:0] AMod, BMod;
    wire add1;
    wire [7:0] out_ul4, out_sum4;
    wire c_out;
    
    // Instancia del modulo preprocess
    preprocess ppcss(AMod, BMod, add1, A, B, Op);

    // Instancia de la unidad logica
    ul8 ul(out_ul4, AMod, BMod, Op[1:0]);

    // Instancia del sumador de 4 bits
    sum8 sum(out_sum4, c_out, AMod, BMod, add1);

    // Instancia del MUX
    mux2_8 mux(R, out_sum4, out_ul4, Op[2]);

    // Instancia del flags
    flags flag(carry, zero, sign, R, c_out);

endmodule