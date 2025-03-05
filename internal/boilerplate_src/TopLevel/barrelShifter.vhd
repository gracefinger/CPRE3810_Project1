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
use work.mux_bus.all;

entity BarrelShifter is
    Port ( input_data : in  STD_LOGIC_VECTOR (31 downto 0);  -- 32-bit input
           shift_amount : in  STD_LOGIC_VECTOR (4 downto 0); -- 5-bit shift amount
           shift_dir : in  STD_LOGIC;                        -- 0 for left, 1 for right
           shifted_data : out  STD_LOGIC_VECTOR (31 downto 0)-- 32-bit output
         );
end BarrelShifter;

architecture Structural of BarrelShifter is

    signal output : STD_LOGIC_VECTOR(31 downto 0); --output vector
    
    -- Declare multiplexers for each bit shift, gonna need 32 of these
    component mux2t1_N is
        Port ( 
               i_D0 : in  STD_LOGIC_VECTOR(31 downto 0);     -- left shifted value
               i_D1 : in  STD_LOGIC_VECTOR(31 downto 0);     -- right shifted value
               i_S : in  STD_LOGIC;                          -- select line from decoder, 0 for left, 1 for right
               o_O : out STD_LOGIC_VECTOR(31 downto 0)       -- 32-bit shifted output to be sent to output line
             );
    end component;

    component mux32t1_32 is
        Port (
              i_D      : in t_bus_32x32;
              i_S      : in std_logic_vector(4 downto 0);
              o_O      : out std_logic_vector(31 downto 0)
            );

  begin
    mux0: mux2t1_N port map(input_data, input_data(30 downto 0) & "0", shift_dir, output(31));
    
    mux1: mux2t1_N port map(input_data(31 downto 1) & "0", input_data(30 downto 0) & "0", shift_dir, output(30));

    mux2: mux2t1_N port map(input_data(31 downto 2) & "00", input_data(30 downto 0) & "00", shift_dir, output(29));

    mux3: mux2t1_N port map(input_data(31 downto 3) & "000", input_data(30 downto 0) & "000", shift_dir, output(28));

    mux4: mux2t1_N port map(input_data(31 downto 4) & "0000", input_data(30 downto 0) & "0000", shift_dir, output(27));

    mux5: mux2t1_N port map(input_data(31 downto 5) & "00000", input_data(30 downto 0) & "00000", shift_dir, output(26));

    mux6: mux2t1_N port map(input_data(31 downto 6) & "000000", input_data(30 downto 0) & "000000", shift_dir, output(25));

    mux7: mux2t1_N port map(input_data(31 downto 7) & "0000000", input_data(30 downto 0) & "0000000", shift_dir, output(24));

    mux8: mux2t1_N port map(input_data(31 downto 8) & "00000000", input_data(30 downto 0) & "00000000", shift_dir, output(23));

    mux9: mux2t1_N port map(input_data(31 downto 9) & "000000000", input_data(30 downto 0) & "000000000", shift_dir, output(22));

    mux10: mux2t1_N port map(input_data(31 downto 10) & "0000000000", input_data(30 downto 0) & "0000000000", shift_dir, output(21));

    mux11: mux2t1_N port map(input_data(31 downto 11) & "00000000000", input_data(30 downto 0) & "00000000000", shift_dir, output(20));

    mux12: mux2t1_N port map(input_data(31 downto 12) & "000000000000", input_data(30 downto 0) & "000000000000", shift_dir, output(19));

    mux13: mux2t1_N port map(input_data(31 downto 13) & "0000000000000", input_data(30 downto 0) & "0000000000000", shift_dir, output(18));

    mux14: mux2t1_N port map(input_data(31 downto 14) & "00000000000000", input_data(30 downto 0) & "00000000000000", shift_dir, output(17));

    mux15: mux2t1_N port map(input_data(31 downto 15) & "000000000000000", input_data(30 downto 0) & "000000000000000", shift_dir, output(16));

    mux16: mux2t1_N port map(input_data(31 downto 16) & "0000000000000000", input_data(30 downto 0) & "0000000000000000", shift_dir, output(15));

    mux17: mux2t1_N port map(input_data(31 downto 17) & "00000000000000000", input_data(30 downto 0) & "00000000000000000", shift_dir, output(14));

    mux18: mux2t1_N port map(input_data(31 downto 18) & "000000000000000000", input_data(30 downto 0) & "000000000000000000", shift_dir, output(13));

    mux19: mux2t1_N port map(input_data(31 downto 19) & "0000000000000000000", input_data(30 downto 0) & "0000000000000000000", shift_dir, output(12));

    mux20: mux2t1_N port map(input_data(31 downto 20) & "00000000000000000000", input_data(30 downto 0) & "00000000000000000000", shift_dir, output(11));

    mux21: mux2t1_N port map(input_data(31 downto 21) & "000000000000000000000", input_data(30 downto 0) & "000000000000000000000", shift_dir, output(10));

    mux22: mux2t1_N port map(input_data(31 downto 22) & "0000000000000000000000", input_data(30 downto 0) & "0000000000000000000000", shift_dir, output(9));

    mux23: mux2t1_N port map(input_data(31 downto 23) & "00000000000000000000000", input_data(30 downto 0) & "00000000000000000000000", shift_dir, output(8));

    mux24: mux2t1_N port map(input_data(31 downto 24) & "000000000000000000000000", input_data(30 downto 0) & "000000000000000000000000", shift_dir, output(7));

    mux25: mux2t1_N port map(input_data(31 downto 25) & "0000000000000000000000000", input_data(30 downto 0) & "0000000000000000000000000", shift_dir, output(6));

    mux26: mux2t1_N port map(input_data(31 downto 26) & "00000000000000000000000000", input_data(30 downto 0) & "00000000000000000000000000", shift_dir, output(5));

    mux27: mux2t1_N port map(input_data(31 downto 27) & "000000000000000000000000000", input_data(30 downto 0) & "000000000000000000000000000", shift_dir, output(4));

    mux28: mux2t1_N port map(input_data(31 downto 28) & "0000000000000000000000000000", input_data(30 downto 0) & "0000000000000000000000000000", shift_dir, output(3));
    
    mux29: mux2t1_N port map(input_data(31 downto 29) & "00000000000000000000000000000", input_data(30 downto 0) & "00000000000000000000000000000", shift_dir, output(2));

    mux30: mux2t1_N port map(input_data(31 downto 30) & "000000000000000000000000000000", input_data(30 downto 0) & "000000000000000000000000000000", shift_dir, output(1));

    mux31: mux2t1_N port map(input_data(31 downto 31) & "0000000000000000000000000000000", input_data(30 downto 0) & "0000000000000000000000000000000", shift_dir, output(0));

    shifted_data <= output;

  end Structural;