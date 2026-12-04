`timescale 1 ns / 10 ps
module microc_tb;

// declaración de variables
reg clk, reset;
reg s_inm, s_inc, s_rre, s_ret, we3, wez;
reg [2:0] Op;
wire [5:0] Opcode;
wire z;

// instanciación del camino de datos
micro2 uut2(Opcode, z, clk, reset, s_inc, s_inm, s_ret, s_rre, we3, wez, Op);

// generación de reloj clk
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
  #5; // valor menor que #109
  reset = 1'b0;
end

// Bloque simulación señales control por ciclo
initial
begin

  // Ciclo 0 (t=0ns) -> Inicializacion de las variables
  s_inm = 1'b0; s_inc = 1'b0; s_rre = 1'b0; s_ret = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

  // Ciclo 1 (t=10ns) -> 0x0000 (li #2 R3) = R3 <- 2
  #10;
  s_inm = 1'b1; s_inc = 1'b1; s_rre = 1'b0; s_ret = 1'b0; we3 = 1'b1; wez = 1'b0; Op = 3'b000;

  // Ciclo 2 (t=30ns) -> 0x0001 (li #1 R2) = R2 <- 1
  #20;
  s_inm = 1'b1; s_inc = 1'b1; s_rre = 1'b0; s_ret = 1'b0; we3 = 1'b1; wez = 1'b0; Op = 3'b000;

  // Ciclo 3 (t=50ns) -> 0x0002 (add R0 R0 R4) => R4 = R0+R0 ; R4 <- 0 (z = 1)
  #20;
  s_inm = 1'b0; s_inc = 1'b1; s_rre = 1'b0; s_ret = 1'b0; we3 = 1'b1; wez = 1'b1; Op = 3'b010;

  // Ciclo 4 (t=70ns) -> 0x0003 (add R2 R4 R4) => R4 = R4+R2 = 0+1 = 1 --> R4 = 1;
  #20;
  s_inm = 1'b0; s_inc = 1'b1; s_rre = 1'b0; s_ret = 1'b0; we3 = 1'b1; wez = 1'b0; Op = 3'b010;

  // Ciclo 5 (t=90ns) -> 0x0004 (jal Subrt)
  #20;
  s_inm = 1'b0; s_inc = 1'b0; s_rre = 1'b1; s_ret = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

  // Ciclo 6 (t=110ns) -> 0x0009 (add R4 R3 R4) => R4 = R3+R4 = 2+1 = 3 --> R4 = 3;
  #20;
  s_inm = 1'b0; s_inc = 1'b1; s_rre = 1'b0; s_ret = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b010;

  // Ciclo 7 (t=130ns) -> 0x000A (ret) -> retorno de subrutina.
  #20;
  s_inm = 1'b0; s_inc = 1'b0; s_rre = 1'b0; s_ret = 1'b1; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

  // Ciclo 8 (t=150ns) -> 0x0005 (sub R3 R2 R3) => R3 = R3-R2 = 2-1 = 1 --> R3 = 1 (z=0);
  #20;
  s_inm = 1'b0; s_inc = 1'b1; s_rre = 1'b0; s_ret = 1'b0; we3 = 1'b1; wez = 1'b0; Op = 3'b011;

  // Ciclo 9 (t=170ns) -> 0x0006 (jz Fin ---> z = 0 entonces NO SALTA a Fin)
  #20;
  s_inm = 1'b0; s_inc = 1'b1; s_rre = 1'b0; s_ret = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

  // Ciclo 10 (t=190ns) -> 0x0007 (j Bucle ---> Saltamos a Bucle (volvemos a 0x0004))
  #20;
  s_inm = 1'b0; s_inc = 1'b0; s_rre = 1'b0; s_ret = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000; 

  // Ciclo 11 (t=210ns) -> 0x0004 (jal Subrt)
  #20;
  s_inm = 1'b0; s_inc = 1'b0; s_rre = 1'b1; s_ret = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

  // Ciclo 12 (t=230ns) -> 0x0009 (add R4 R3 R4) => R4 = R3+R4 = 3+3=6 --> R4= 6;
  #20;
  s_inm = 1'b0; s_inc = 1'b1; s_rre = 1'b0; s_ret = 1'b0; we3 = 1'b1; wez = 1'b0; Op = 3'b010;

  // Ciclo 13 (t=250ns) -> 0x000A (ret) -> retorno de subrutina.
  #20;
  s_inm = 1'b0; s_inc = 1'b0; s_rre = 1'b0; s_ret = 1'b1; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

  // Ciclo 14 (t=270ns) -> 0x0005 (sub R3 R2 R3) => R3 = R3-R2 = 1-1 = 0 --> R3=0 (z=1);
  #20;
  s_inm = 1'b0; s_inc = 1'b1; s_rre = 1'b0; s_ret = 1'b0; we3 = 1'b1; wez = 1'b1; Op = 3'b011;

  // Ciclo 15 (t=300ns) -> 0x0006 (jz Fin ---> z=1 entonces SI SALTA a Fin)
  #20;
  s_inm = 1'b0; s_inc = 1'b0; s_rre = 1'b0; s_ret = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

  // Ciclo 16 (t=320ns) -> 0x0008 (j Fin (bucle infinito))
  #20;
  s_inm = 1'b0; s_inc = 1'b0; s_rre = 1'b0; s_ret = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

  // Ciclo 17 (t=350ns) -> 0x0008 (bucle infinito)
  #20;
  s_inm = 1'b0; s_inc = 1'b1; s_rre = 1'b0; s_ret = 1'b0; we3 = 1'b0; wez = 1'b0; Op = 3'b000;

  // Dejamos medio ciclo para que se ejecute en el flanco de subida del ciclo 17 (t=360ns)
  #10;

  $finish;
end

endmodule
