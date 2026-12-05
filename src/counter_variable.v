// --------------------------------------------------------------------
// Universitat Politècnica de València
// Escuela Técnica Superior de Ingenieros de Telecomunicación
// --------------------------------------------------------------------
// Sistemas Digitales Programables
// Curso 2025-26
// --------------------------------------------------------------------
// Nombre del archivo: counter_variable.v
//
// Descripción: Contador de modulo variable de 4 bits.
// 
// ------Entradas------
// CLK: Reloj, activo por flanco de subida.
// RSTn: Reset síncrono, activo a nivel bajo.
// ENABLE: Enable activo a nivel alto.
// END_COUNT: Marca el final de la cuenta. 
// 
//
// ------Salidas------
// COUNT: Salida con el valor de la cuenta.
// TC: Activo caundo fin de cuenta.
//
// --------------------------------------------------------------------
// Versión: v1.0 | Fecha Modificación: 05/04/2026
//
// Autor: Diego Alonso Romera y Adrian Rubio Hervas
//
// --------------------------------------------------------------------


module counter_variable (CLK, RSTn, ENABLE, COUNT, TC, END_COUNT);

input CLK, RSTn, ENABLE;
input [3:0] END_COUNT;

output reg [3:0] COUNT;
output TC;

// Reset asíncrono activo a nivel bajo
always @(posedge CLK or negedge RSTn) begin

    if (!RSTn)
        COUNT <= 4'd0;

    else if (ENABLE) begin

        if (COUNT >= END_COUNT)
            COUNT <= 4'd0;
        else
            COUNT <= COUNT + 4'd1;

    end

end

// Terminal Count
assign TC = ENABLE && (COUNT == 4'd0);

endmodule
