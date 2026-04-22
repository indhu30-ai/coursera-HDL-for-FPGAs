--@file A1M1C2
--@brief honors assignment 1-001 Example code with errors to be found 
--Target FPGA: Intel Altera MAX10
--Tools used :( quartus prime 22.1) for editing and synthesis 
--             (modeltech ModelSIM student version) for simulation
-- File description : This file consists of the VHDL ehich describes the FPGA implementation of 1-bit full adder.
--                    The inputs are A,B and Cin which are single bits and ouputs are Sum and Cout which are the Sum and Carry Out.
--Heirarchy : one level in this simple design.
--Designed for : Cousera--> hardware description languages for FPGA design.
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;

entity Fulladd is 
port (A,B,Cin: in std_logic;
      Sum,Cout: out std_logic);
end Fulladd;

architecture beh of Fulladd is 
  signal temp1,temp2,temp3,temp4,temp5;
  begin 
--sum'
temp1<=A xor B;
Sum<=temp1 xor Cin;
-- carry
temp2<=A and B;
temp3<=A and Cin;
temp4<=B and Cin;
temp5<= temp2 or temp3;
Cout<= temp4 or temp5;
end beh;
