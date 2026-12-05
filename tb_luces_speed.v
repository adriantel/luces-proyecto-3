`timescale 1ns/100ps
module tb_luces_speed ();
 localparam T = 20;

 // DUV instance
 parameter n_c5 = 5;
 
reg CLK,RSTn,ENABLE,KEY_UP,KEY_DN;
wire [7:0] LEDS;
wire [3:0] COUNT;
wire [3:0] SPEED;
 
 
 luces_speed #(.N_C5(n_c5)) ls (
 .CLK(CLK),
 .RSTn(RSTn),
 .ENABLE(ENABLE),
 .KEY_UP(KEY_UP),
 .KEY_DN(KEY_DN),
 .SPEED(SPEED),
 .COUNT(COUNT),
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
	ENABLE = 0;
	@(negedge CLK);
	@(negedge CLK);
	RSTn = 1;
	ENABLE = 1;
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
 ENABLE = 0;
 KEY_UP = 1;
 KEY_DN = 1;
 
 reset();
 
 repeat(5) @(negedge CLK);

 UP();
 repeat(5000) @(negedge CLK);
  UP();
 repeat(5000) @(negedge CLK);
  UP();
 repeat(5000) @(negedge CLK);
  UP();
 repeat(5000) @(negedge CLK);
  UP();
 repeat(5000) @(negedge CLK);
  UP();
 repeat(5000) @(negedge CLK);
  UP();
 repeat(5000) @(negedge CLK);
  UP();
 repeat(5000) @(negedge CLK);
  UP();
 repeat(5000) @(negedge CLK);
  UP();
 repeat(5000) @(negedge CLK);
  UP();
 repeat(5000) @(negedge CLK);
  UP();
 repeat(5000) @(negedge CLK);
  UP();
 repeat(5000) @(negedge CLK);
  UP();
 repeat(5000) @(negedge CLK);
  UP();
 repeat(5000) @(negedge CLK);
 
 
 DN();
 repeat(5000) @(negedge CLK);
  DN();
 repeat(5000) @(negedge CLK);
  DN();
 repeat(5000) @(negedge CLK);
  DN();
 repeat(5000) @(negedge CLK);
  DN();
 repeat(5000) @(negedge CLK);
  DN();
 repeat(5000) @(negedge CLK);
  DN();
 repeat(5000) @(negedge CLK);
  DN();
 repeat(5000) @(negedge CLK);
  DN();
 repeat(5000) @(negedge CLK);
  DN();
 repeat(5000) @(negedge CLK);
  DN();
 repeat(5000) @(negedge CLK);
  DN();
 repeat(5000) @(negedge CLK);
  DN();
 repeat(5000) @(negedge CLK);
  DN();
 repeat(5000) @(negedge CLK);
  DN();
 repeat(5000) @(negedge CLK);
 
 
 $display("end simulation");
 $stop;
 end
 

 
endmodule 