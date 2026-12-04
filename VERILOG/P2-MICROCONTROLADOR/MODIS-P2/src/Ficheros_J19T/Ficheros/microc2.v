module microc2(output wire [5:0] Opcode, output wire z, input wire clk, reset, s_inc, s_inm, s_ret, s_rre, we3, wez, input wire [2:0] Op);
//Microcontrolador sin memoria de datos de un solo ciclo

 // 1. DECLARACION DE CABLES INTERNOS
    wire [9:0] PC_actual, PC_inc, Nuevo_PC;
    wire [15:0] Instruccion;
    wire [7:0] RD1, RD2, R_alu, WD3;
    wire zero_alu, sign_alu, carry_alu;

    // 2. ASIGNACION DIRECTA DEL OPCODE DESDE LA INSTRUCCION (6 bits)
    assign Opcode = Instruccion[15:10];

    // 3. INSTANCIAR COMPONENTES
    // 3.1. Registro PC (10 bits)
    registro #(10) pc_reg(PC_actual, clk, reset, out_mux_ret);

    // 3.2. Sumador PC + 1 (10 bits)
    sum sum_pc(PC_inc, PC_actual, 10'd1);

    // 3.3. MUX del PC (10 bits) -> 0 -> Dir_salto, 1 -> PC+1
    mux2 #(10) mux_pc(Nuevo_PC, Instruccion[9:0], PC_inc, s_inc);

    // 3.4. Memoria de programa (1024 x 16 bits) : (data, clk, direccion)
    memprog memoria_prog(Instruccion, clk, PC_actual);

    // 3.5. Banco de Registros (16 x 8b): (clk, we3, RA1, RA2, WA3, WD3, RD1, RD2)
    regfile banco_reg(RD1, RD2, clk, we3, Instruccion[11:8], Instruccion[7:4], Instruccion[3:0], WD3);

    // 3.6. MUX de datos hacia registros (8 bits): (entrada_0 [ALU], entrada_1 [Inm], selector, salida)
    mux2 #(8) mux_wd3(WD3, R_alu, Instruccion[11:4], s_inm);

    // 3.7. ALU de 8 bits (R, carry, zero, sign, A, B, Op)
    alu alu_8b(R_alu, carry_alu, zero_alu, sign_alu, RD1, RD2, Op);

    // 3.7. Flip-Flop Z 1 bit (clk, reset, d, carga, q)
    ffd ffzero(clk, reset, zero_alu, wez, z);




    // --- NUEVOS CAMBIOS MODIFICACION ---
    // Nuevos cables
    wire [9:0] out_rr, out_mux_ret;
   
    // Registro RR
    registro_en #(10) registro_rr(out_rr, clk, reset, s_rre, PC_inc);

    // MUX para el PC (RR o MUX)
    mux2 #(10) mux_ret(out_mux_ret, Nuevo_PC, out_rr, s_ret);


endmodule
