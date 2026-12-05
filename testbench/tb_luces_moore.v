`timescale 1ns/100ps
module tb_luces_moore ();
 localparam T = 20;
 
 parameter n = 5;
 // DUV instance
 
 reg CLK, RSTn, ENABLE;
 wire [7:0] LEDS;
 
 luces_moore #(.N(n)) duv (
 .CLK(CLK),
 .RSTn(RSTn),
 .ENABLE(ENABLE),
 .LEDS(LEDS)
 );
 
 // Clock generation
 initial CLK = 0;
 always #(T/2) CLK = ~CLK;

 // tasks
 
 task reset;
 begin
	@(negedge CLK);
	RSTn = 0;
	@(negedge CLK);
	@(negedge CLK);
	RSTn = 1;
 end
 endtask
 
 task enable;
 begin
	@(negedge CLK);
	ENABLE = 0;
	@(negedge CLK);
	@(negedge CLK);
	ENABLE = 1;
 end
 endtask
 
 
task general;
 begin
	@(negedge CLK);
	ENABLE = 0;
	RSTn = 0;
	@(negedge CLK);
	@(negedge CLK);
	ENABLE = 1;
	RSTn = 1;
 end
 endtask
 
 
initial 
 begin
 
 RSTn = 0;
 ENABLE = 0;
 
 reset();
 enable();
 
 repeat(5) @(negedge CLK);

 general();
 
  repeat(500) @(negedge CLK);
 $display("end simulation");
 $stop;
 end
 

 
endmodule 