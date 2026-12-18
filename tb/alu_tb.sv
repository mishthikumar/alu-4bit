`timescale 1ns/1ps
module alu_tb();
  logic [3:0]a,b;
  logic [2:0]op;
  logic [3:0]result;

alu dut(.a(a),.b(b),.op(op),.result(result));
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0,alu_tb);
    a=3; b=2; op=3'b000;
    #10;
    a=10; b=3; op=3'b001;
    #10;
    a=10; b=12; op=3'b010;
    #10;
    a=10; b=12; op=3'b011;
    #10;
    a=10; b=12; op=3'b100;
    #10;
    a=3; b=1; op=3'b101;
    #10;
    a=12; b=1; op=3'b110;
    #10;
    a=10; b=3; op=3'b111;
    #10;
    $finish;
  end
endmodule
