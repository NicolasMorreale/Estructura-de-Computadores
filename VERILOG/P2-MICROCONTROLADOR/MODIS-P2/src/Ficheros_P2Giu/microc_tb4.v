`timescale 1 ns / 10 ps
module microc_tb;

// declaración de variables
reg clk, reset;
reg s_inm, s_inc, we3, wez;
reg [2:0] Op;
wire [5:0] Opcode;
wire z;

// instanciación del camino de datos
microc4 uut4(Opcode, z, clk, reset, s_inc, s_inm, we3, wez, Op);

// generación de reloj clk (bloque que se repite en bucle durante toda la simulacion, generando flancos de subida y de bajada)
always 
begin
  clk = 1'b1;
  #10;
  clk = 1'b0;
  #10;
end

// Reseteo y configuración de salidas del testbench
initial
begin
  $dumpfile("microc_tb.vcd");
  $dumpvars;
  // ... señal de reset
  reset = 1'b1;
  #5; // (le damos un valor menor que #10)
  reset = 1'b0;
end

initial 
begin

    // Valores iniciales antes de la decodificacion de la primera instruccion( antes de ciclo 1 ) (t=0)
    s_inc = 1'b0; s_inm = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

    // Ciclo 1(t=10ns) 0x0000 (j Start)
    #10;
    s_inc = 1'b0; s_inm = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

    // Ciclo 2 (t=30ns) 0x0003 (Start: li #0 R1 = R1 <-0)
    #20;
    s_inc = 1'b1; s_inm = 1'b1; we3 = 1'b1; wez = 1'b0; Op = 3'b000;

    // Ciclo 3 (t=50ns) 0x0004 (li #2 R2 = R2 <- 2)
    #20;
    s_inc = 1'b1; s_inm = 1'b1; we3 = 1'b1; wez = 1'b0; Op = 3'b000;

    // Ciclo 4 (t=70ns) 0x0005 (li #4 R3 = R3 <- 4)
    #20;
    s_inc = 1'b1; s_inm = 1'b1; we3 = 1'b1; wez = 1'b0; Op = 3'b000;

    // Ciclo 5 (t=90ns) 0x0006 (Test: sub R2 R1 R4 = R4 <- R2 - R1 = 2 - 0 = 2 -> R4=2) (z=0)
    #20;
    s_inc = 1'b1; s_inm = 1'b0; we3 = 1'b1; wez = 1'b0; Op = 3'b011;

    // Ciclo 6 (t=110ns) 0x0007 (jz Fin -> salta a Fin si es cero (wez=0) -> NO SALTA)
    #20;
    s_inc = 1'b0; s_inm = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

    // Ciclo 7 (t=130ns) 0x0008 (add R3 R3 R3 = R3 <- R3+R3 = 4+4 = 8 -> R3=8) (z=0)
    #20;
    s_inc = 1'b1; s_inm = 1'b0; we3 = 1'b1; wez = 1'b0; Op = 3'b010;

    // Ciclo 8 (t=150ns) 0x0009 (add #1 R1 = R1 <- R1+1 = 0+1 = 1 -> R1=1) (z=0)
    #20;
    s_inc = 1'b1; s_inm = 1'b1; we3 = 1'b1; wez = 1'b0; Op = 3'b010;

    // Ciclo 9 (t=170ns) 0x000B (j Test -> salto incondicional a Test)
    #20;
    s_inc = 1'b0; s_inm = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

    // Ciclo 10 (t=190ns) 0x0006 (Test: sub R2 R1 R4 = R4 <- R2 - R1 = 2 - 1 = 1 -> R4=1) (z=0)
    #20;
    s_inc = 1'b1; s_inm = 1'b0; we3 = 1'b1; wez = 1'b0; Op = 3'b011;

    // Ciclo 11 (t=210ns) 0x0007 (jz Fin)
    #20;
    s_inc = 1'b0; s_inm = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

    // Ciclo 12 (t=230ns) 0x0008 (add R3 R3 R3 = R3 <- R3+R3 = 8+8 = 16 -> R3=16)
    #20;
    s_inc = 1'b1; s_inm = 1'b0; we3 = 1'b1; wez = 1'b0; Op = 3'b010;

    // Ciclo 13 (t=250ns) 0x0009 (add #1 R1 = R1 <- R1+1 = 1+1 = 2 -> R1=2) (z=0)
    #20;
    s_inc = 1'b1; s_inm = 1'b1; we3 = 1'b1; wez = 1'b0; Op = 3'b010;

    // Ciclo 14 (t=270ns) 0x000B (j Test)
    #20;
    s_inc = 1'b0; s_inm = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

    // Ciclo 15 (t=290ns) 0x0006 (sub R2 R1 R4 = R4 <- R2 - R1 = 2 - 2 = 0 -> R4=0 !!!) (z=1)
    #20;
    s_inc = 1'b1; s_inm = 1'b0; we3 = 1'b1; wez = 1'b1; Op = 3'b011;

    // Ciclo 16 (t=310ns) 0x0007 (jz Fin)
    #20;
    s_inc = 1'b0; s_inm = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

    // Ciclo 17 (t=330ns) 0x000C (j Fin (bucle infinito))
    #20;
    s_inc = 1'b0; s_inm = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

    // Ciclo 18 (t=350ns) 0x000C (bucle infinito)
    #20;
    s_inc = 1'b0; s_inm = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

    #10;
 
    $finish
end

endmodule