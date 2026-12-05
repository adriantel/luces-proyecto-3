module speed_control (CLK,RSTn,KEY_UP,KEY_DN,SPEED);

input CLK,RSTn,KEY_UP,KEY_DN;
output [3:0] SPEED;

wire ENABLE_FSM_S_ENABLE_C16;
wire UP_DOWN_FSM_S_UP_DOWN_C16;

parameter N = 16;

counter #(.modulus(N)) c16 (
 .CLK(CLK),
 .RSTn(RSTn),
 .ENABLE(ENABLE_FSM_S_ENABLE_C16),
 .COUNT(SPEED),
 .UP_DOWN(UP_DOWN_FSM_S_UP_DOWN_C16)
 );
 
 FSM_speed  duv (
 .CLK(CLK),
 .RSTn(RSTn),
 .KEY_UP(KEY_UP),
 .KEY_DN(KEY_DN),
 .UP_DOWN(UP_DOWN_FSM_S_UP_DOWN_C16),
 .ENABLE(ENABLE_FSM_S_ENABLE_C16)
 );
 
 endmodule
 