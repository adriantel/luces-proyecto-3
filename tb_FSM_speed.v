`timescale 1ns/100ps
module tb_FSM_speed ();
 localparam T = 20;
 
 parameter n = 5;
 // DUV instance
 
 reg CLK,RSTn,KEY_UP,KEY_DN;
 wire UP_DOWN, ENABLE;
 
 
 FSM_speed  duv (
 .CLK(CLK),
 .RSTn(RSTn),
 .KEY_UP(KEY_UP),
 .KEY_DN(KEY_DN),
 .UP_DOWN(UP_DOWN),
 .ENABLE(ENABLE)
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
 
 task UP_L;
 begin
	@(negedge CLK);
	KEY_UP = 1;
	KEY_DN = 0;
	repeat(10) @(negedge CLK);
	KEY_UP = 0;
	KEY_DN = 0;
 end
 endtask
 
 task DN_L;
 begin
	@(negedge CLK);
	KEY_UP = 0;
	KEY_DN = 1;
	repeat(10) @(negedge CLK);
	KEY_UP = 0;
	KEY_DN = 0;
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
 repeat(5) @(negedge CLK);
 UP();
 repeat(5) @(negedge CLK);
 DN();
 repeat(5) @(negedge CLK);
 DN();
 
 repeat(5) @(negedge CLK);
 UP_L();
 repeat(5) @(negedge CLK);
 UP_L();
 repeat(5) @(negedge CLK);
 DN_L();
 repeat(5) @(negedge CLK);
 DN_L();
 
  repeat(50) @(negedge CLK);
 $display("end simulation");
 $stop;
 end
 

 
endmodule 