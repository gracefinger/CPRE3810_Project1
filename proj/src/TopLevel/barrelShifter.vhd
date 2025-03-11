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
           sllInput : in STD_LOGIC;
           srlInput : in STD_LOGIC;
           sraInput : in STD_LOGIC;
           shifted_data : out  STD_LOGIC_VECTOR (31 downto 0)-- 32-bit output
         );
end BarrelShifter;

architecture Structural of BarrelShifter is

    signal s_output : STD_LOGIC_VECTOR(31 downto 0) :=x"00000000"; --output vector
    signal s_muxD0 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD1 : STD_LOGIC_VECTOR(31 downto 0);
    signal output : t_bus_32x32;
    
    -- Declare multiplexers for each bit shift, gonna need 32 of these
    component mux2t1_N is
        generic(N : integer := 32);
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
    end component;

  begin

    s_muxD0 <= input_data;
    s_muxD1 <= input_data;
    mux0: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(0));

    s_muxD0 <= input_data(31 downto 1) & "0";
    s_muxD1 <= input_data(29 downto 0) & "00";
    mux1: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(30));

    s_muxD0 <= input_data(31 downto 2) & "00";
    s_muxD1 <= input_data(28 downto 0) & "000";
    mux2: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(29));

    s_muxD0 <= input_data(31 downto 3) & "000";
    s_muxD1 <= input_data(27 downto 0) & "0000";
    mux3: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(28));

    s_muxD0 <= input_data(31 downto 4) & "0000";
    s_muxD1 <= input_data(26 downto 0) & "00000";
    mux4: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(27));

    s_muxD0 <= input_data(31 downto 5) & "00000";
    s_muxD1 <= input_data(25 downto 0) & "000000";
    mux5: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(26));

    s_muxD0 <= input_data(31 downto 6) & "000000";
    s_muxD1 <= input_data(24 downto 0) & "0000000";
    mux6: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(25));

    s_muxD0 <= input_data(31 downto 7) & "0000000";
    s_muxD1 <= input_data(23 downto 0) & "00000000";
    mux7: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(24));

    s_muxD0 <= input_data(31 downto 8) & "00000000";
    s_muxD1 <= input_data(22 downto 0) & "000000000";
    mux8: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(23));

    s_muxD0 <= input_data(31 downto 9) & "000000000";
    s_muxD1 <= input_data(21 downto 0) & "0000000000";
    mux9: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(22));

    s_muxD0 <= input_data(31 downto 10) & "0000000000";
    s_muxD1 <= input_data(20 downto 0) & "00000000000";
    mux10: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(21));

    s_muxD0 <= input_data(31 downto 11) & "00000000000";
    s_muxD1 <= input_data(19 downto 0) & "000000000000";
    mux11: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(20));

    s_muxD0 <= input_data(31 downto 12) & "000000000000";
    s_muxD1 <= input_data(18 downto 0) & "0000000000000";
    mux12: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(19));

    s_muxD0 <= input_data(31 downto 13) & "0000000000000";
    s_muxD1 <= input_data(17 downto 0) & "00000000000000";
    mux13: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(18));

    s_muxD0 <= input_data(31 downto 14) & "00000000000000";
    s_muxD1 <= input_data(16 downto 0) & "000000000000000";
    mux14: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(17));

    s_muxD0 <= input_data(31 downto 15) & "000000000000000";
    s_muxD1 <= input_data(15 downto 0) & "0000000000000000";
    mux15: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(16));

    s_muxD0 <= input_data(31 downto 16) & "0000000000000000";
    s_muxD1 <= input_data(14 downto 0) & "00000000000000000";
    mux16: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(15));

    s_muxD0 <= input_data(31 downto 17) & "00000000000000000";
    s_muxD1 <= input_data(13 downto 0) & "000000000000000000";
    mux17: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(14));

    s_muxD0 <= input_data(31 downto 18) & "000000000000000000";
    s_muxD1 <= input_data(12 downto 0) & "0000000000000000000";
    mux18: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(13));

    s_muxD0 <= input_data(31 downto 19) & "0000000000000000000";
    s_muxD1 <= input_data(11 downto 0) & "00000000000000000000";
    mux19: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(12));

    s_muxD0 <= input_data(31 downto 20) & "00000000000000000000";
    s_muxD1 <= input_data(10 downto 0) & "000000000000000000000";
    mux20: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(11));

    s_muxD0 <= input_data(31 downto 21) & "000000000000000000000";
    s_muxD1 <= input_data(9 downto 0) & "0000000000000000000000";
    mux21: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(10));

    s_muxD0 <= input_data(31 downto 22) & "0000000000000000000000";
    s_muxD1 <= input_data(8 downto 0) & "00000000000000000000000";
    mux22: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(9));

    s_muxD0 <= input_data(31 downto 23) & "00000000000000000000000";
    s_muxD1 <= input_data(7 downto 0) & "000000000000000000000000";
    mux23: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(8));

    s_muxD0 <= input_data(31 downto 24) & "000000000000000000000000";
    s_muxD1 <= input_data(6 downto 0) & "0000000000000000000000000";
    mux24: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(7));

    s_muxD0 <= input_data(31 downto 25) & "0000000000000000000000000";
    s_muxD1 <= input_data(5 downto 0) & "00000000000000000000000000";
    mux25: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(6));

    s_muxD0 <= input_data(31 downto 26) & "00000000000000000000000000";
    s_muxD1 <= input_data(4 downto 0) & "000000000000000000000000000";
    mux26: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(5));

    s_muxD0 <= input_data(31 downto 27) & "000000000000000000000000000";
    s_muxD1 <= input_data(3 downto 0) & "0000000000000000000000000000";
    mux27: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(4));

    s_muxD0 <= input_data(31 downto 28) & "0000000000000000000000000000";
    s_muxD1 <= input_data(2 downto 0) & "00000000000000000000000000000";
    mux28: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(3));
    
    s_muxD0 <= input_data(31 downto 29) & "00000000000000000000000000000";
    s_muxD1 <= input_data(1 downto 0) & "000000000000000000000000000000";
    mux29: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(2));

    s_muxD0 <= input_data(31 downto 30) & "000000000000000000000000000000";
    s_muxD1 <= input_data(0) & "0000000000000000000000000000000";
    mux30: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(1));

    s_muxD0 <= input_data(31 downto 31) & "0000000000000000000000000000000";
    s_muxD1 <= "00000000000000000000000000000000";
    mux31: mux2t1_N port map(s_muxD0, s_muxD1, shift_dir, output(0));

    mux32: mux32t1_32 port map(output, shift_amount, s_output);

    shifted_data <= s_output;

  end Structural;