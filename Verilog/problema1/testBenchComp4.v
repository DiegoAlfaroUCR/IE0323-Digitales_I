`timescale 1ns/1ps

module TestBenchComp4;

// Definición de los data types.
    // Entradas
    reg [3:0] P,M;

    // Salidas
    wire R,T;


// Test module.
Compara4 uut (
    .P(P),
    .M(M),
    .R(R),
    .T(T)
);


// Stimulus
initial begin
    P = {1'b0, 1'b0, 1'b0, 1'b0}; M = {1'b0, 1'b0, 1'b0, 1'b0};
    #20 P = {1'b0, 1'b1, 1'b0, 1'b0}; M = {1'b0, 1'b0, 1'b0, 1'b0};
    #20 P = {1'b0, 1'b0, 1'b0, 1'b0}; M = {1'b0, 1'b0, 1'b1, 1'b0};
    #20 P = {1'b1, 1'b1, 1'b1, 1'b1}; M = {1'b1, 1'b1, 1'b1, 1'b1};
    #20 P = {1'b1, 1'b1, 1'b0, 1'b1}; M = {1'b1, 1'b1, 1'b1, 1'b1};
    #20 P = {1'b1, 1'b1, 1'b1, 1'b1}; M = {1'b1, 1'b0, 1'b0, 1'b1};
    #20 P = {1'b0, 1'b0, 1'b0, 1'b1}; M = {1'b1, 1'b1, 1'b1, 1'b1};
    #20 P = {1'b1, 1'b1, 1'b1, 1'b0}; M = {1'b1, 1'b1, 1'b1, 1'b0};
    #20 P = {1'b1, 1'b1, 1'b1, 1'b1}; M = {1'b1, 1'b1, 1'b1, 1'b0};
end

// Print
initial begin
    $monitor("P = %d%d%d%d, M = %d%d%d%d, R = %d, T = %d", P[3], P[2], P[1], P[0], M[3], M[2], M[1], M[0], R, T);
end

endmodule