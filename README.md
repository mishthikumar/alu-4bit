# 4-bit ALU in SystemVerilog
 
A simple combinational 4-bit Arithmetic Logic Unit with a basic testbench that dumps a waveform for viewing in EPWave.
 
## Interface
 
| Signal   | Dir    | Width | Description         |
|----------|--------|-------|---------------------|
| `a`      | input  | 4     | Operand A           |
| `b`      | input  | 4     | Operand B           |
| `op`     | input  | 3     | Operation select    |
| `result` | output | 4     | Result (4-bit, wraps on overflow) |
 
## Operations
 
| `op`  | Operation | Expression        |
|-------|-----------|-------------------|
| `000` | ADD       | `a + b`           |
| `001` | SUB       | `a - b`           |
| `010` | AND       | `a & b`           |
| `011` | OR        | `a \| b`          |
| `100` | XOR       | `a ^ b`           |
| `101` | Shift left  | `a << b[1:0]`   |
| `110` | Shift right | `a >> b[1:0]`   |
| `111` | Undefined | `result = 4'bx`   |
 
## Repository layout
 
```
rtl/alu.sv      # design
tb/alu_tb.sv    # testbench
images/waveform.png
```
 
## How to run (EDA Playground)
 
1. Open [EDA Playground](https://www.edaplayground.com/).
2. Choose **SystemVerilog/Verilog** as the language and a simulator (e.g. Icarus Verilog).
3. Paste `rtl/alu.sv` into the **design** pane and `tb/alu_tb.sv` into the **testbench** pane.
4. Tick **Open EPWave after run** and click **Run**.
5. In EPWave, click **Get Signals** to view `a`, `b`, `op` and `result`.
 
## Test vectors
 
| a  | b  | op  | Expected result |
|----|----|-----|-----------------|
| 3  | 2  | ADD | 5               |
| 10 | 3  | SUB | 7               |
| 10 | 12 | AND | 8               |
| 10 | 12 | OR  | 14              |
| 10 | 12 | XOR | 6               |
| 3  | 1  | SHL | 6               |
| 12 | 1  | SHR | 6               |
| 10 | 3  | 111 | x               |
 
## Simulation result
 
Waveform from EDA Playground (values in hex; `result` matches the table above, and `x` appears for the undefined opcode):
 
![Waveform](images/waveform.png)
