/**
 * Archivo: Compara4.v
 * Autor: Diego Alfaro Segura (diego.alfarosegura@ucr.ac.cr)
 * 
 * Módulo Compara4, recibe dos palabras de 4 bits y compara cual es mayor o si son iguales.
 * 
 * Versión: 1
 * Fecha: 2024-07-09
 * 
 * Copyright (c) 2024 Diego Alfaro Segura
 * MIT License
 */

// Se incluyen los archivos con los módulos a usar en el Compara4.
`include "Comparador.v"
`include "Extensor.v"

// +++++++ Módulo Compara4 +++++++

/* Entradas P y M, son palabras de 4 bits, se comparan usando un Comparador y tres Extensores.
   Se generan las salidas R y T de la siguiente manera;
   R=1, T=0, P>M
   R=0, T=1, P<M
   R=1, T=1, P=M */

module Compara4 (input [3:0] P,M,
                 output R, T);

// Se declaran los wires internos necesarios para conectar el comparador y los extensores entre sí.
wire R3, R2, R1;    // Conectan los R de los módulos. 
wire T3, T2, T1;    // Conectan los T de los módulos. 

/*  Se instancian los objetos y se conectan en el orden Comparador-Extensor-Extensor-Extensor.
    Un bit de las palabras entra a cada módulo, y se conectan las salidas R y T 
    del módulo previo a las entradas siguiente módulo */
Comparador Comparador1 (.Y(P[3]), .Z(M[3]), .R(R3), .T(T3));
Extensor Extensor3 (.Ri(R3), .Ti(T3), .Y(P[2]), .Z(M[2]), .Ro(R2), .To(T2));
Extensor Extensor2 (.Ri(R2), .Ti(T2), .Y(P[1]), .Z(M[1]), .Ro(R1), .To(T1));
Extensor Extensor1 (.Ri(R1), .Ti(T1), .Y(P[0]), .Z(M[0]), .Ro(R), .To(T));

endmodule