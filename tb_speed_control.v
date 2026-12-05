`timescale 1ns/100ps
module tb_speed_control ();
 localparam T = 20;

 // DUV instance
 
 reg CLK,RSTn,KEY_UP,KEY_DN;
 wire [3:0] SPEED;
 
 
 speed_control  sc (
 .CLK(CLK),
 .RSTn(RSTn),
 .KEY_UP(KEY_UP),
 .KEY_DN(KEY_DN),
 .SPEED(SPEED)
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

 
 
task UP;
 begin
	@(negedge CLK);
	KEY_UP = 0;
	KEY_DN = 1;
	@(negedge CLK);
	KEY_UP = 1;
	KEY_DN = 1;
 end
 endtask
 
 
 task DN;
 begin
	@(negedge CLK);
	KEY_UP = 1;
	KEY_DN = 0;
	@(negedge CLK);
	KEY_UP = 1;
	KEY_DN = 1;
 end
 endtask
 
 
initial 
 begin
 
 RSTn = 0;
 KEY_UP = 1;
	 KEY_DN = 1;
 
 reset();
 
 repeat(5) @(negedge CLK);

 UP();
 repeat(10) @(negedge CLK);
  UP();
 repeat(10) @(negedge CLK);
  UP();
 repeat(10) @(negedge CLK);
  UP();
 repeat(10) @(negedge CLK);
  UP();
 repeat(10) @(negedge CLK);
 
 
 DN();
 repeat(10) @(negedge CLK);
  DN();
 repeat(10) @(negedge CLK);
  DN();
 repeat(10) @(negedge CLK);
  DN();
 repeat(10) @(negedge CLK);
  DN();
 repeat(10) @(negedge CLK);
 
 
 $display("end simulation");
 $stop;
 end
 

 
endmodule 