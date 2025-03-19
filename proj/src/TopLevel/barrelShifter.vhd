------------------------------------------------------------------------
-- Emmett Cortese
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- barrelShifter.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains the strucutural vhdl of the barrel
-- shifter for the ALU
--
-- 03/04/2025::Design created.
-------------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity barrelShifter is
    Port ( input_data : in  STD_LOGIC_VECTOR (31 downto 0);  -- 32-bit input
           shift_amount : in  STD_LOGIC_VECTOR (4 downto 0); -- 5-bit shift amount
           shift_dir : in  STD_LOGIC;                        -- 0 for left, 1 for right
           shifted_data : out  STD_LOGIC_VECTOR (31 downto 0)-- 32-bit output
         );
end barrelShifter;

architecture Structural of barrelShifter is

    signal output : STD_LOGIC_VECTOR(31 downto 0); --output vector
    
    -- Declare multiplexers for each bit shift, gonna need 32 of these, 0 for left, 1 for right in Sel line
    component Mux2to1 is
        Port ( 
               A : in  STD_LOGIC_VECTOR(31 downto 0);     --left shifted value
               B : in  STD_LOGIC_VECTOR(31 downto 0);     --right shifted value
               Sel : in  STD_LOGIC;                       --select line from decoder, 0 for left, 1 for right
               MuxOut : out STD_LOGIC_VECTOR(31 downto 0) --32-bit shifted output to be sent to output line
             );
    end component;

  begin

  end Structural;