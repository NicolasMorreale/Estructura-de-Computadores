// Universidad de La Laguna

module microc4(output wire [5:0] Opcode, output wire z, input wire clk, reset, s_inc, s_inm, we3, wez, input wire [2:0] Op);

    // 1. DECLARACION DE CABLES INTERNOS
    wire [9:0] PC_actual, PC_inc, Nuevo_PC;
    wire [15:0] Instruccion;
    wire [7:0] RD1, RD2, R_alu, WD3;
    wire zero_alu, sign_alu, carry_alu;

    // 2. ASIGNACION DIRECTA DEL OPCODE DESDE LA INSTRUCCION (6 bits)
    assign Opcode = Instruccion[15:10];

    // 3. INSTANCIAR COMPONENTES
    // 3.1. Registro PC (10 bits)
    registro #(10) pc_reg(PC_actual, clk, reset, Nuevo_PC);

    // 3.2. Sumador PC + 1 (10 bits)
    sum sum_pc(PC_inc, PC_actual, 10'd1);

    // 3.3. MUX del PC (10 bits) -> 0 -> Dir_salto, 1 -> PC+1
    mux2 #(10) mux_pc(Nuevo_PC, Instruccion[9:0], PC_inc, s_inc);

    // 3.4. Memoria de programa (1024 x 16 bits) : (data, clk, direccion)
    memprog memoria_prog(Instruccion, clk, PC_actual);

    // 3.5. Banco de Registros (16 x 8b): (clk, we3, RA1, RA2, WA3, WD3, RD1, RD2)
    regfile banco_reg(RD1, RD2, clk, we3, Instruccion[11:8], out_mux_br, Instruccion[3:0], WD3);


    // -- NUEVOS COMPONENTES MODIFICACION --

    // MUX pre-BR
    wire [3:0] out_mux_br;
    wire [7:0] out_mux_pre_alu;
    mux2 #(4) mux_br(out_mux_br, Instruccion[7:4], Instruccion[3:0], s_inm);
    mux2 #(8) mux_pre_alu(out_mux_pre_alu, RD1, Instruccion[11:4], s_inm);

    // 3.7. ALU de 8 bits (R, carry, zero, sign, A, B, Op)
    alu alu_8b(WD3, carry_alu, zero_alu, sign_alu, out_mux_pre_alu, RD2, Op);

endmodule