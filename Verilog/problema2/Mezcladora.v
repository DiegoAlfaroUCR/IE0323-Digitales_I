/**
 * Archivo: Mezcladora.v
 * Autor: Diego Alfaro Segura (diego.alfarosegura@ucr.ac.cr)
 * 
 * Módulo Mezcladora, describe una máquina de estados que permite el
 * proceso de mezclar 3 productos en un tanque. El módulo describe 
 * la Unidad de Control Digital que controla las válvulas, bomba, motor, etc del proceso. 
 * 
 * Versión: 1
 * Fecha: 2024-07-09
 * 
 * Copyright (c) 2024 Diego Alfaro Segura
 * MIT License
 */

// +++++++ Módulo Mezcladora +++++++

/* El módulo recibe las señales de reloj Clk y de reset Reset de la máquina de estados.
   Se tienen entradas IN (botón de inicio), P1 Y P2 (señales de sensores de peso) y TOK (señal de tiempos).
   Según las especificaciones de la máquina, se activan las salidas V1, V2, V3 (apertura de válvulas),
   M (encendido de motor), y las señales de control del Relé Temporizador (R y T). */

module Mezcladora (input Clk, Reset,
                    input IN,P1,P2,TOK,
                    output V1, V2, V3, M, B, S, T);

// Se declaran los vectores de estado presente y de próximo estado.
reg [2:0] EstPres, ProxEstado;

/* Asignación de estados
   Se asignan los estados según el diagrama ASM de la máquina. */
parameter a = 3'b000;
parameter b = 3'b001;
parameter c = 3'b010;
parameter d = 3'b011;
parameter e = 3'b100;
parameter f = 3'b101;
parameter g = 3'b110;

/* Memoria de estados 
   Se define el flanco creciente de reloj como el flanco activo de reloj y reset sincrónico. */ 
always @(posedge Clk, posedge Reset)
    if (Reset)  EstPres <= a;
    else        EstPres <= ProxEstado;

// Lógica de cálculo de próximo estados según diagrama ASM.
always @(*)
    case (EstPres)
    a   : if(IN)        ProxEstado = b;
          else          ProxEstado = a;
    b   : if (P1)       ProxEstado = c;
          else          ProxEstado = b;
    c   :               ProxEstado = d;
    d   : if (TOK)      ProxEstado = e;
          else          ProxEstado = d;
    e   :               ProxEstado = f;
    f   : if (TOK)      ProxEstado = g;
          else          ProxEstado = f;
    g   : if ({P1,P2} == 2'b00) ProxEstado = a;
          else          ProxEstado = g;
    endcase

// Lógica de cálculo de salidas según diagrama ASM.
assign V1 = (!P1 & EstPres == b);
assign V2 = (!P2 & EstPres == b | !P2 & EstPres == c | !P2 & EstPres == d);
assign V3 = (TOK & EstPres == d | EstPres == e | EstPres == f);
assign M  = (EstPres == c | EstPres == d | EstPres == e | EstPres == f);
assign B  = (P1 & EstPres == g | P2 & EstPres == g);

// Se agrega Clk debido al acondicionamiento dado a la salida S.
assign S  = (Clk & EstPres == c | Clk & EstPres == e);
assign T  = (EstPres == e | EstPres == f);

endmodule