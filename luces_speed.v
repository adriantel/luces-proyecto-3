// --------------------------------------------------------------------
// Universitat Politècnica de València
// Escuela Técnica Superior de Ingenieros de Telecomunicación
// --------------------------------------------------------------------
// Sistemas Digitales Programables
// Curso 2025-26
// --------------------------------------------------------------------
// Nombre del archivo: luces_speed.v
//
// Descripción: Sistema de control de un patrón de LEDs con velocidad ajustable mediante botones.
// 
// ------Entradas------
// CLK: Reloj, activo por flanco de subida.
// RSTn: Reset síncrono, activo a nivel bajo.
// ENABLE: Enable activo a nivel alto.
// 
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


module luces_speed (CLK,RSTn,ENABLE,LEDS,KEY_UP,KEY_DN,COUNT,SPEED);

input CLK,RSTn,ENABLE,KEY_UP,KEY_DN;
output [7:0] LEDS;
output [3:0] COUNT;
output [3:0] SPEED;

wire TC_C5_ENABLE_CV;
wire TC_CV_ENABLE_FSL_L;
wire ENABLE_FSM_S_ENABLE_C16;
wire UP_DOWN_FSM_S_UP_DOWN_C16;

parameter N_C5 = 5000000;
parameter N_C16 = 16;

counter #(.modulus(N_C5)) c5 (
 .CLK(CLK),
 .RSTn(RSTn),
 .ENABLE(ENABLE),
 .TC(TC_C5_ENABLE_CV),
 .UP_DOWN(1'b1)
 );
 
 counter #(.modulus(N_C16)) c16 (
 .CLK(CLK),
 .RSTn(RSTn),
 .ENABLE(ENABLE_FSM_S_ENABLE_C16),
 .UP_DOWN(UP_DOWN_FSM_S_UP_DOWN_C16),
 .COUNT(SPEED)
 );
 
counter_variable cv (
 .CLK(CLK),
 .RSTn(RSTn),
 .ENABLE(TC_C5_ENABLE_CV),
 .COUNT(COUNT),
 .END_COUNT(SPEED),
 .TC(TC_CV_ENABLE_FSL_L)
 );
 
 FSM_light moore (
 .CLK(CLK),
 .RSTn(RSTn),
 .ENABLE(TC_CV_ENABLE_FSL_L),
 .LEDS(LEDS)
 );
 
  FSM_speed mealy (
 .CLK(CLK),
 .RSTn(RSTn),
 .ENABLE(ENABLE_FSM_S_ENABLE_C16),
 .KEY_UP(KEY_UP),
 .KEY_DN(KEY_DN),
 .UP_DOWN(UP_DOWN_FSM_S_UP_DOWN_C16)
 );
 
 
 endmodule
 