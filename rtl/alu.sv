`timescale 1ns/1ps
module alu(
  input logic [3:0]a,b,
  input logic [2:0]op,
  output logic [3:0]result
);
  always_comb
    begin
      case(op)
        3'b000:result = a+b;
        3'b001:result = a-b;
        3'b010:result = a&b;
        3'b011:result = a|b;
        3'b100:result = a^b;
        3'b101:result = a[3:0]<<b[1:0];
        3'b110:result = a[3:0]>>b[1:0];
        default:result = 4'bx;
      endcase
    end
endmodule
 
