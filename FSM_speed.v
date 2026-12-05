// --------------------------------------------------------------------
// Universitat Politècnica de València
// Escuela Técnica Superior de Ingenieros de Telecomunicación
// --------------------------------------------------------------------
// Sistemas Digitales Programables
// Curso 2025-26
// --------------------------------------------------------------------
// Nombre del archivo: FMS_speed.v
//
// Descripción: Generador de señal de enable y up_down para counter.
// 
// ------Entradas------
// CLK: Reloj, activo por flanco de subida.
// RSTn: Reset síncrono, activo a nivel bajo.
// KEY_UP: Activa a nivel bajo, ENABLE= 1 Y UP_DOWN= 1. 
// KEY_DN: Activa a nivel bajo, ENABLE=1 y UP_DOWN= 0.  
// 
//
// ------Salidas------
// ENABLE: Salida de excitacion para counter.
// UP_DOWN: Salida de excitacion para counter.
//
// --------------------------------------------------------------------
// Versión: v1.0 | Fecha Modificación: 05/04/2026
//
// Autor: Diego Alonso Romera y Adrian Rubio Hervas
//
// --------------------------------------------------------------------

module FSM_speed (CLK, RSTn, KEY_UP, KEY_DN, ENABLE, UP_DOWN);

input CLK, RSTn, KEY_UP, KEY_DN;
output reg UP_DOWN, ENABLE;

reg state, next_state;

localparam s0 = 1'b0;
localparam s1 = 1'b1;

// Registro de estado
// Reset asíncrono activo a nivel bajo
always @(posedge CLK or negedge RSTn)
    if (!RSTn)
        state <= s0;
    else
        state <= next_state;

// Lógica de transición
always @(*) begin
    case (state)

        s0: begin
            if ((KEY_UP == 1'b0 && KEY_DN == 1'b1) ||
                (KEY_UP == 1'b1 && KEY_DN == 1'b0))
                next_state = s1;
            else
                next_state = s0;
        end

        s1: begin
            if (KEY_UP == 1'b1 && KEY_DN == 1'b1)
                next_state = s0;
            else
                next_state = s1;
        end

        default: next_state = s0;

    endcase
end

// Lógica de salida (Mealy)
always @(*) begin

    // Valores por defecto
    ENABLE = 1'b0;
    UP_DOWN = 1'b0;

    case (state)

        s0: begin
            if (KEY_UP == 1'b0 && KEY_DN == 1'b1) begin
                ENABLE = 1'b1;
                UP_DOWN = 1'b1;
            end

            else if (KEY_UP == 1'b1 && KEY_DN == 1'b0) begin
                ENABLE = 1'b1;
                UP_DOWN = 1'b0;
            end
        end

        s1: begin
            ENABLE = 1'b0;
            UP_DOWN = 1'b0;
        end

        default: begin
            ENABLE = 1'b0;
            UP_DOWN = 1'b0;
        end

    endcase
end

endmodule

