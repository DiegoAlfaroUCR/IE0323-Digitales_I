/**
 * Archivo: Extensor.v
 * Autor: Diego Alfaro Segura (diego.alfarosegura@ucr.ac.cr)
 * 
 * Módulo Extensor, extiende la comparación del Comparador o de otro extensor
 * por un bit.
 * 
 * Versión: 1
 * Fecha: 2024-07-09
 * 
 * Copyright (c) 2024 Diego Alfaro Segura
 * MIT License
 */

// +++++++ Módulo Extensor +++++++

/* Entradas Ri, Ti son salidas de un Comparador o de otro Extensor, si ya
    determinaron cual palabra es mayor se repite el resultado, sino se generan
    las salidas Ro To al comparar los bits Y y Z de la misma manera que el Comparador;
    Ro=1, To=0, Y>Z
    Ro=0, To=1, Y<Z
    Ro=1, To=1, Y=Z */

module Extensor (input Ri, Ti, Y, Z,
                 output Ro, To);

// Funciones lógicas que determinan las salidas Ro y To según las entradas.
// Determinadas a través del mapa de Karnaugh de cada salida.
assign Ro = (~Ti)|(Ri & ~Z)|(Ri & Y);
assign To = (~Ri)|(Ti & ~Y)|(Ti & Z);

endmodule