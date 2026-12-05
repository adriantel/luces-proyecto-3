module luces_moore (CLK,RSTn,ENABLE,LEDS);

input CLK,RSTn,ENABLE;
output [7:0] LEDS;

wire TC;

parameter N = 5000000;

counter #(.modulus(N)) c1 (
 .CLK(CLK),
 .RSTn(RSTn),
 .ENABLE(ENABLE),
 .TC(TC),
 .UP_DOWN(1)
 );
 
 FSM_light moore (
 .CLK(CLK),
 .RSTn(RSTn),
 .ENABLE(TC),
 .LEDS(LEDS)
 );
 
 endmodule
 