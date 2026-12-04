`timescale 1 ns / 10 ps
module microc_tb;

// declaración de variables
reg clk, reset;
reg s_inm, s_inc, we3, wez;
reg [2:0] Op;
wire [5:0] Opcode;
wire z;

// instanciación del camino de datos
microc uut(Opcode, z, clk, reset, s_inc, s_inm, we3, wez, Op);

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

// Bloque simulación señales control por ciclo
initial
begin

  // Valores iniciales antes de la decodificacion de la primera instruccion( antes de ciclo 1 ) (t=0)
  s_inc = 1'b0; s_inm = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

  // Ciclo 1 (t = 10ns): PC = 0x0000 -> j Start (salta a 0x0005)
  #10;
  s_inc = 1'b0; s_inm = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

  // Ciclo 2 (t = 30ns): PC = 0x0005 -> li #0 R2 (R2 = 0)
  #20;
  s_inc = 1'b1; s_inm = 1'b1; we3= 1'b1; wez = 1'b0; Op = 3'b000;

  // Ciclo 3 (t = 50ns): PC = 0x0006 -> li #2 R1 (R1 = 2)
  #20;
  s_inc = 1'b1; s_inm = 1'b1; we3 = 1'b1; wez = 1'b0; Op = 3'b000;

  // Ciclo 4 (t = 70ns): PC = 0x0007 -> li #4 R3 (R3 = 4)
  #20;
  s_inc = 1'b1; s_inm = 1'b1; we3 = 1'b1; wez = 1'b0; Op = 3'b000;

  // Ciclo 5 (t= 90ns): PC = 0x0008 -> li #1 R4 (R4 = 1)
  #20;
  s_inc = 1'b1; s_inm = 1'b1; we3 = 1'b1; wez = 1'b0; Op = 3'b000;

  // Ciclo 6 (t = 110ns): PC = 0x0009 -> Iter: add R2 R3 R2 (R2 = R3+R2 -> R2 = 4 +0 = 4 -> R2 = 4, z = 0)
  #20;
  s_inc = 1'b1; s_inm = 1'b0; we3 = 1'b1; wez = 1'b1; Op = 3'b010;

  // Ciclo 7 (t = 130ns): PC = 0x000A -> sub R1 R4 R1 (R1 = R1 - R4 -> R1 = 2 - 1 = 1 -> R1 = 1, z = 0)
  #20;
  s_inc = 1'b1; s_inm = 1'b0; we3 = 1'b1; wez = 1'b1; Op = 3'b011;

  // Ciclo 8 (t = 150ns): PC = 0x000B -> jnz Iter (z=0 -> salta a 0x0009)
  #20;
  s_inc= 1'b0; s_inm = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

  // Ciclo 9 (t = 170ns): PC = 0x0009 -> add R2 R3 R2 (R2 = R3+R2 -> R2 = 4 + 4 = 8 -> R2 = 8, z = 0)
  #20;
  s_inc = 1'b1; s_inm = 1'b0; we3 = 1'b1; wez = 1'b1; Op = 3'b010;

  // Ciclo 10 (t = 190ns): PC = 0x000A -> sub R1 R4 R1 (R1 = R1 - R4 -> R1 = 1 - 1 = 0 -> R1 = 0, z = 1)
  #20;
  s_inc = 1'b1; s_inm = 1'b0; we3 = 1'b1; wez = 1'b1; Op = 3'b011;

  // Ciclo 11 (t = 210ns): PC = 0x000B -> jnz Iter (z=1 -> NO SALTA)
  #20;
  s_inc = 1'b1; s_inm = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

  // Ciclo 12 (t = 230ns): PC = 0x000C -> j Fin (bucle infinito)
  #20;
  s_inc = 1'b0; s_inm = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

  // Ciclo 13 (t = 250ns): PC = 0x000C -> j Fin (bucle infinito)
  #20;
  s_inc = 1'b0; s_inm = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

  // Ciclo 14 (t = 270ns): PC = 0x000C -> j Fin (bucle infinito)
  #20;
  s_inc = 1'b0; s_inm = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

  // Esperamos medio ciclo final para que se ejecute el flanco de subida del ciclo 14 (t = 280 ns)
  #10;

  $finish;
end

endmodule
