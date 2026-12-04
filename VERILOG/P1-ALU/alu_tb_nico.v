
`timescale 1 ns/ 10 ps

module alu_tb_simple;
    // 1. Declaracion de señales : las entradas al modulo se declaran como "reg" para poder asignarles valor en la simulacion
    reg [3:0] test_A, test_B;
    reg [2:0] test_Op;

    // las salidas del modulo se declaran como "wire"
    wire [3:0] test_R;
    wire test_carry, test_zero, test_sign;

    // 2. Instanciamos el modulo de alu
    alu uut(test_R, test_carry, test_zero, test_sign, test_A, test_B, test_Op);

    // 3. Bloque de estimulos
    initial begin
        
        // Ficheros para volcar las formas de ondas y verlas en GTKWave
        $dumpfile("alu_simple.vcd");
        $dumpvars(0, alu_tb_simple);


        // Monitor para imprimir automaticamente por pantalla cada vez que cambien los valores de las señales
        $monitor("Tiempo=%0t | Op=%b | A=%d, B=%d | R=%d (bin: %b) | Carry=%b, Zero=%b, Signo=%b", 
        $time, test_Op, test_A, test_B, test_R, test_R, test_carry, test_zero, test_sign);

        // Prueba 1: Identidad de A (Op = 000)
        test_Op = 3'b000; test_A = 4'b0101; test_B = 4'b1111; 
        #10; // Esperamos 10 unidades de tiempo

        // Prueba 2: Suma de A y B (Op = 010) -> 5 + 3 = 8[cite: 7, 12]
        test_Op = 3'b010; test_A = 4'd5; test_B = 4'd3;
        #10;

        // Prueba 3: Resta de A y B (Op = 011) -> 4 - 6 = -2[cite: 7, 12]
        // R debería ser 1110 en complemento a 2, y el flag de signo = 1
        test_Op = 3'b011; test_A = 4'd4; test_B = 4'd6;
        #10;

        // Prueba 4: Y bit a bit entre A y B (Op = 101)[cite: 7, 12]
        test_Op = 3'b101; test_A = 4'b1100; test_B = 4'b1010;
        #10;

        // Prueba 5: Operación que active el zero flag (Ej: A xor A)[cite: 7, 9, 12]
        test_Op = 3'b111; test_A = 4'b1010; test_B = 4'b1010;
        #10;

        $display("Simulacion manual finalizada.");
        $finish;
    end

endmodule