`timescale 1 ns / 10 ps
module microc_tb;

// declaración de variables
reg clk, reset;
reg s_inm, s_inc, s_abs, we3, wez;
reg [2:0] Op;
wire [5:0] Opcode;
wire z;

// instanciación del camino de datos
microc3 uut(Opcode, z, clk, reset, s_abs, s_inc, s_inm, we3, wez, Op);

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
  s_abs = 1'b0; s_inc = 1'b0; s_inm = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

  // Ciclo 1 (t=10ns) -> 0x0000 (j start --> salto absoluto a start, sin ejecutar el nop)
  #10;
  s_abs = 1'b1; s_inc = 1'b0; s_inm = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

  // Ciclo 2 (t=30ns) -> 0x0002 (start: li #2 R7) -> R7 = 2
  #20;
  s_abs = 1'b0; s_inc = 1'b1; s_inm = 1'b1; we3 = 1'b1; wez = 1'b0; Op = 3'b000;

  // Ciclo 3 (t=50ns) -> 0x0003 (li #1 R5) -> R5 = 1
  #20;
  s_abs = 1'b0; s_inc = 1'b1; s_inm = 1'b1; we3 = 1'b1; wez = 1'b0; Op = 3'b000;

  // Ciclo 4 (t=70ns) -> 0x0004 (and R0 R0 R9) -> R9 = 0;
  #20;
  s_abs = 1'b0; s_inc = 1'b1; s_inm = 1'b0; we3 = 1'b1; wez = 1'b1; Op = 3'b010;

  // Ciclo 5 (t=70ns) -> 0x0005 (add R7 R5 R3) -> R3 = R7+R5 = 2+1 = 3 -> R3 = 3 (z=0)
  #20;
  s_abs = 1'b0; s_inc = 1'b1; s_inm = 1'b0; we3 = 1'b1; wez = 1'b0; Op = 3'b010;

  // Ciclo 6 (t=90ns) -> 0x0006 (bucle: sub R3 R5 R3) -> R3 = R3-R5 = 3-1 = 2 -> R3 = 2 (z=0)
  #20;
  s_abs = 1'b0; s_inc = 1'b1; s_inm = 1'b0; we3 = 1'b1; wez = 1'b0; Op = 3'b011;

  // Ciclo 7 (t=110ns) -> 0x0007 (jrz Fin) -> salto relativo a Fin si es cero (z=0) -> NO SALTA
  #20;
  s_abs = 1'b0; s_inc = 1'b1; s_inm = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

  // Ciclo 8 (t=130ns) -> 0x0008 (add R9 R7 R9) -> R9 = R9+R7 = 0+2 = 2 -> R9 = 2 (z=0)
  #20;
  s_abs = 1'b0; s_inc = 1'b1; s_inm = 1'b0; we3 = 1'b1; wez = 1'b0; Op = 3'b010;

  // Ciclo 9 (t=150ns) -> 0x0009 (jr bucle) -> salto relativo a bucle
  #20;
  s_abs = 1'b0; s_inc = 1'b0; s_inm = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

  // Ciclo 10 (t=170ns) -> 0x0006 (bucle: sub R3 R5 R3) -> R3 = R3-R5 = 2-1 = 1 -> R3 = 1 (z=0)
  #20;
  s_abs = 1'b0; s_inc = 1'b1; s_inm = 1'b0; we3 = 1'b1; wez = 1'b0; Op = 3'b011;

  // Ciclo 11 (t=190ns) -> 0x0007 (jrz Fin) -> salto relativo a Fin si es cero (z=0) -> NO SALTA
  #20;
  s_abs = 1'b0; s_inc = 1'b1; s_inm = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

  // Ciclo 12 (t=210ns) -> 0x0008 (add R9 R7 R9) -> R9 = R9+R7 = 2+2 = 4 -> R9=4 (z=0)
  #20;
  s_abs = 1'b0; s_inc = 1'b1; s_inm = 1'b0; we3 = 1'b1; wez = 1'b0; Op = 3'b010;

  // Ciclo 13 (t=230ns) -> 0x0009 (jr bucle) -> salto relativo a bucle
  #20;
  s_abs = 1'b0; s_inc = 1'b0; s_inm = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

  // Ciclo 14 (t=250ns) -> 0x0006 (bucle: sub R3 R5 R3) -> R3 = R3-R5 = 1-1 = 0 -> R3 = 0 (z=1) !!!
  #20;
  s_abs = 1'b0; s_inc = 1'b1; s_inm = 1'b0; we3 = 1'b1; wez = 1'b1; Op = 3'b011;

  // Ciclo 15 (t=270ns) -> 0x0007 (jrz Fin) -> salto relativo a Fin si es cero (z=1) -> SI SALTA 
  #20;
  s_abs = 1'b0; s_inc = 1'b0; s_inm = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

  // Ciclo 16 (t=290ns) -> 0x000A (fin : j fin) -> bucle infinito
  #20;
  s_abs = 1'b1; s_inc = 1'b0; s_inm = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

  // Ciclo 17 (t=310ns) -> 0x000A (fin : j fin) -> bucle infinito
  #20;
  s_abs = 1'b1; s_inc = 1'b0; s_inm = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

  // Dejamos medio ciclo para que se ejecute el flanco de subida del ultimo ciclo (t=320ns)
  #10

  $finish;
end

endmodule
