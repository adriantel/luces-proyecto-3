// --------------------------------------------------------------------
// Universitat Politècnica de València
// Escuela Técnica Superior de Ingenieros de Telecomunicación
// --------------------------------------------------------------------
// Sistemas Digitales Programables
// Curso 2025-26
// --------------------------------------------------------------------
// Nombre del archivo: FMS_light.v
//
// Descripción: Contador Johnson usando maquina de 14 estados Moore.
// 
// ------Entradas------
// CLK: Reloj, activo por flanco de subida.
// RSTn: Reset síncrono, activo a nivel bajo.
// ENABLE: Enable activo a nivel alto.
// 
//
// ------Salidas------
// LEDS: Salida de excitacion de los 8 leds  
//
// --------------------------------------------------------------------
// Versión: v1.0 | Fecha Modificación: 05/04/2026
//
// Autor: Diego Alonso Romera y Adrian Rubio Hervas
//
// --------------------------------------------------------------------

module FSM_light (CLK,RSTn,ENABLE,LEDS);

input CLK,RSTn,ENABLE;
output reg [7:0] LEDS;

reg [3:0] state, next_state;

localparam s0 = 4'b0000;
localparam s1 = 4'b0001;
localparam s2 = 4'b0010;
localparam s3 = 4'b0011;
localparam s4 = 4'b0100;
localparam s5 = 4'b0101;
localparam s6 = 4'b0110;
localparam s7 = 4'b0111;
localparam s8 = 4'b1000;
localparam s9 = 4'b1001;
localparam s10 = 4'b1010;
localparam s11 = 4'b1011;
localparam s12 = 4'b1100;
localparam s13 = 4'b1101;

always @(posedge CLK or negedge RSTn)
if (~RSTn)
	state <= s0;
else
	state <= next_state;
	

always @(state or ENABLE)
case(state)
	s0: if(ENABLE==1) next_state = s1; else next_state = s0;
	s1: if(ENABLE==1) next_state = s2; else next_state = s1;
	s2: if(ENABLE==1) next_state = s3; else next_state = s2;
	s3: if(ENABLE==1) next_state = s4; else next_state = s3;
	s4: if(ENABLE==1) next_state = s5; else next_state = s4;
	s5: if(ENABLE==1) next_state = s6; else next_state = s5;
	s6: if(ENABLE==1) next_state = s7; else next_state = s6;
	s7: if(ENABLE==1) next_state = s8; else next_state = s7;
	s8: if(ENABLE==1) next_state = s9; else next_state = s8;
	s9: if(ENABLE==1) next_state = s10; else next_state = s9;
	s10: if(ENABLE==1) next_state = s11; else next_state = s10;
	s11: if(ENABLE==1) next_state = s12; else next_state = s11;
	s12: if(ENABLE==1) next_state = s13; else next_state = s12;
	s13: if(ENABLE==1) next_state = s0; else next_state = s13;
	default: next_state =s0;
	
endcase 

always @(state)
case (state)
	s0: LEDS = 8'b10000000;
	s1: LEDS = 8'b01000000;
	s2: LEDS = 8'b00100000;
	s3: LEDS = 8'b00010000;
	s4: LEDS = 8'b00001000;
	s5: LEDS = 8'b00000100;
	s6: LEDS = 8'b00000010;
	s7: LEDS = 8'b00000001;
	s8: LEDS = 8'b00000010;
	s9: LEDS = 8'b00000100;
	s10: LEDS = 8'b00001000;
	s11: LEDS = 8'b00010000;
	s12: LEDS = 8'b00100000;
	s13: LEDS = 8'b01000000;
	default: LEDS = 8'b00000000;
endcase

endmodule
	