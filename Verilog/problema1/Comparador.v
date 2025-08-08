/**
 * Archivo: Comparador.v
 * Autor: Diego Alfaro Segura (diego.alfarosegura@ucr.ac.cr)
 * 
 * Módulo Comparador, recibe dos bits y compara cual de los bits es mayor, o si son iguales.
 * 
 * Versión: 1
 * Fecha: 2024-07-09
 * 
 * Copyright (c) 2024 Diego Alfaro Segura
 * MIT License
 */

// Se incluye el módulo del mux 4X1 a usar.
`include "MuX4X1_Case.v"

// +++++++ Módulo Comparador +++++++

/* Se comparan los bits de entrada Y y Z y se generan las salidas R y T; 
    R=1, T=0, Y>Z
    R=0, T=1, Y<Z
    R=1, T=1, Y=Z */
  
module Comparador (input Y,Z,
				   output R,T);

// Se asignan las terminales de selección a un mismo vector para conectarlo a S del Mux.
  wire [1:0] S;
  assign S = {Y,Z};

// Se asigna el valor de cada entrada de cada MUX para que cumplan las funciones lógicas.
// Se hace el vector con orden de bits {3, 2, 1, 0}.
  
  reg [3:0] IR = {1'b1, 1'b1, 1'b0, 1'b1}; // Y + ~Z (Mintérminos 0,2,3)
  reg [3:0] IT = {1'b1, 1'b0, 1'b1, 1'b1}; // Z + ~Y (Mintérminos 0,1,3)

// Se conectan las terminales con los objetos de cada MUX.
  Mux4X1_Case MuxR(.I(IR), .S(S), .Y(R));
  Mux4X1_Case MuxT(.I(IT), .S(S), .Y(T));

endmodule