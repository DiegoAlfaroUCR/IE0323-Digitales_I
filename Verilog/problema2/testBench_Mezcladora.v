/**
 * Archivo: testBench_Mezcladora.v
 * Autor: Diego Alfaro Segura (diego.alfarosegura@ucr.ac.cr)
 * 
 * Módulo de prueba testBench_Mezcladora, permite comprobar el
 * funcionamiento del módulo Mezcladora y generar un archivo .vcd
 * con los resultados.
 * 
 * Versión: 1
 * Fecha: 2024-07-09
 * 
 * Copyright (c) 2024 Diego Alfaro Segura
 * MIT License
 */

`timescale 1ns/1ns // Escala de tiempo a usar.


// +++++++ Módulo testBench_Mezcladora +++++++

/* Módulo de prueba, genera entradas Clk, Reset, IN, P1, P2, TOK
   y guarda valores de salidas V1, V2, V3, M, B, S, T al aplicar las
   entradas al módulo bajo prueba Mezcladora. */

module testBench_Mezcladora;

//+++++++++ Declaración de las entradas y salidas +++++++++
reg Clk, Reset;
reg IN, P1, P2, TOK;
wire V1, V2, V3, M, B, S, T;

// Parámetro para definir cantidad de vectores a emplear.
parameter cantidadCiclos = 20;
integer vectornum;

// Vectores de prueba con 4 entradas.
reg [3:0] testvectors [cantidadCiclos:0];

//+++++++++ Instanciación del módulo bajo prueba +++++++++
Mezcladora uut (
    .Clk(Clk), .Reset(Reset),
    .IN(IN), .P1(P1), .P2(P2), .TOK(TOK),
    .V1(V1), .V2(V2), .V3(V3), .M(M), .B(B), .S(S), .T(T)
);

//+++++++++ Generación de las señales de prueba ++++++++++
    initial
        begin

// 1. Generación de las secuencias de entradas IN, P1, P2, TOK
    testvectors[0] = 4'b0000;  // Estado inicial
    testvectors[1] = 4'b1000;  // Se aplica IN
    testvectors[2] = 4'b0000;  // Se espera un ciclo
    testvectors[3] = 4'b0010;  // Se activa P2
    testvectors[4] = 4'b0110;  // Se activan P1 y P2
    testvectors[5] = 4'b0110;  // Se espera un ciclo, P1 y P2 se mantienen
    testvectors[6] = 4'b0111;  // Termina T1
    testvectors[7] = 4'b0110;  // Se espera un ciclo
    testvectors[8] = 4'b0111;  // Termina T2
    testvectors[9] = 4'b0110;  // Se espera un ciclo
    testvectors[10] = 4'b0000; // Se espera un ciclo con tanque vacío
    testvectors[11] = 4'b0000; // Se espera en estado inicial
    testvectors[12] = 4'b1000; // Se aplica IN
    testvectors[13] = 4'b0100;  // Se activa P1
    testvectors[14] = 4'b0100;  // Se espera un ciclo
    testvectors[15] = 4'b0111;  // Termina T1
    testvectors[16] = 4'b0100;  // Se espera un ciclo
    testvectors[17] = 4'b0000;  // Se espera un ciclo
    testvectors[18] = 4'b1000;  // Se aplica IN
    testvectors[19] = 4'b0110;  // Se activa P1 y P2 simultáneamente
    testvectors[20] = 4'b0110;  // Se espera un ciclo

// 2. Inicia puntero de vectores de prueba
    vectornum = 0;

// 3. Aplica Reset a los flip-flops (estado de partida)
    Reset = 1;
    #3 Reset = 0;

// 4. Crea los archivos value change dump para formas de onda en gtkwave
    $dumpfile("Mezcladora.vcd");
    $dumpvars(0,testBench_Mezcladora);
        end

// 5. Generación cíclica del Clk
    always
        begin
            Clk= 1; #5; Clk = 0; #5;
        end

// ++++++++++++++++++++ Aplicación de los vectores de prueba ++++++++++++++++++++

    // Cambios de flanco decreciente (inactivo).
always @ (negedge Clk)
    begin
        // Se aplica la lectura de entradas.
        {IN, P1, P2, TOK} = testvectors [vectornum];
        $display; // Display para mostrar los cambios en las entradas 
        $display ("Las entradas son IN=%b P1=%b P2=%b TOK=%b",IN,P1,P2,TOK) ;
    end

// Cambios de flanco creciente (activo).
always @ (posedge Clk)
    #1 if (!Reset)
        begin
            // Display para mostrar los cambios en las salidas
            $display ("La salidas son: V1 = %b, V2 = %b, V3 = %b, M = %b, B = %b, S = %b, T = %b", V1, V2, V3, M, B, S, T);
            
            // Cambio de vector de prueba, es el último se termina.
            vectornum = vectornum + 1;
            if (vectornum == cantidadCiclos+1)
                $finish;
            else if (vectornum == 17)
            // Se genera un pulso de reloj adicional para volver a estado a.
                begin
                    Reset = 1;
                    #3 Reset = 0;
                end
        end

endmodule