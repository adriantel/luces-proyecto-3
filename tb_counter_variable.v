`timescale 1ns/100ps
module tb_counter_variable ();
 localparam T = 20;
 
 // DUV instance
 
 reg CLK, RSTn, ENABLE;
 reg [3:0] END_COUNT;
 
 wire [3:0] COUNT;
 wire TC;
 
 counter_variable  duv (
 .CLK(CLK),
 .RSTn(RSTn),
 .ENABLE(ENABLE),
 .END_COUNT(END_COUNT),
 .TC(TC),
 .COUNT(COUNT)
 );
 
 // Clock generation
 initial CLK = 0;
 always #(T/2) CLK = ~CLK;

 // tasks
 
 task reset;
 begin
	@(negedge CLK);
	RSTn = 0;
	ENABLE = 0;
	@(negedge CLK);
	@(negedge CLK);
	RSTn = 1;
	ENABLE = 1;
 end
 endtask

 
 
task general;
 begin
	@(negedge CLK);
	END_COUNT = $random;
	repeat(50)@(negedge CLK);
 end
 endtask
 
 
initial 
 begin
 
 RSTn = 0;
 ENABLE = 0;
 END_COUNT = 0;
 
 @(negedge CLK);
 reset();
 
 repeat(20) @(negedge CLK);

  repeat(10) general();
 
  repeat(500) @(negedge CLK);
 $display("end simulation");
 $stop;
 end
 

 
endmodule 