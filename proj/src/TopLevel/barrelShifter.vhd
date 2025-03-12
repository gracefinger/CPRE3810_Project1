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
    Port ( input : in  STD_LOGIC_VECTOR (31 downto 0);  -- 32-bit input
           shift_amount : in  STD_LOGIC_VECTOR (4 downto 0); -- 5-bit shift amount
           sllInput : in STD_LOGIC;
           srlInput : in STD_LOGIC;
           sraInput : in STD_LOGIC;
           shifted_data : out  STD_LOGIC_VECTOR (31 downto 0) := x"00000000"-- 32-bit output
         );
end BarrelShifter;

architecture Structural of BarrelShifter is

    signal s_output : STD_LOGIC_VECTOR(31 downto 0); --output vector
    signal s_muxD0 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD1 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD2 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD3 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD4 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD5 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD6 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD7 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD8 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD9 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD10 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD11 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD12 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD13 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD14 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD15 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD16 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD17 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD18 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput : STD_LOGIC_VECTOR(31 downto 0);
    signal output : t_bus_32x32;
    signal MSB1 : STD_LOGIC;
    signal s_sra : STD_LOGIC;
    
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

    s_sra <= input(31) and sraInput; -- when MSB of input is 1, make sra using "1", else make sra using "0"

    --mux0, shift 0 bits for no-op
    s_muxD0 <= input;
    s_muxD1 <= input;
    mux0_1: mux2t1_N
      generic MAP(N => 32)
      port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD2 <= s_muxOutput;
    s_muxD3 <= input;
    mux0_2: mux2t1_N port map(s_muxD2, s_muxD3, s_sra, output(0));

    --mux1, shift 1 bit
    s_muxD4 <= "0" & input(31 downto 1);                                 --srl
    s_muxD5 <= input(30 downto 0) & "0";                                 --sll
    mux1_1: mux2t1_N port map(s_muxD4, s_muxD5, sllInput, s_muxOutput);

    s_muxD6 <= s_muxOutput;                                              --sra when 0 is MSB (same as srl)
    s_muxD7 <= "1" & input(31 downto 1);                                 --sra when 1 is MSB
    mux1_2: mux2t1_N port map(s_muxD6, s_muxD7, s_sra, output(1));

    --mux2, shift 2 bits
    s_muxD8 <= "00" & input(31 downto 2);
    s_muxD9 <= input(29 downto 0) & "00";
    mux2_1: mux2t1_N port map(s_muxD8, s_muxD9, sllInput, s_muxOutput);

    s_muxD10 <= s_muxOutput;
    s_muxD11 <= "11" & input(31 downto 2);
    mux2_2: mux2t1_N port map(s_muxD10, s_muxD11, s_sra, output(2));

    --mux3, shift 3 bits
    s_muxD12 <= "000" & input(31 downto 3);
    s_muxD13 <= input(28 downto 0) & "000";
    mux3_1: mux2t1_N port map(s_muxD12, s_muxD13, sllInput, s_muxOutput);

    s_muxD14 <= s_muxOutput;
    s_muxD15 <= "111" & input(31 downto 3);
    mux3_2: mux2t1_N port map(s_muxD14, s_muxD15, s_sra, output(3));

    --mux4, shift 4 bits
    s_muxD16 <= "0000" & input(31 downto 4);
    s_muxD17 <= input(27 downto 0) & "0000";
    mux4_1: mux2t1_N port map(s_muxD16, s_muxD17, sllInput, s_muxOutput);

    s_muxD18 <= s_muxOutput;
    s_muxD19 <= "1111" & input(31 downto 4);
    mux4_2: mux2t1_N port map(s_muxD18, s_muxD19, s_sra, output(4));

    --mux5, shift 5 bits
    s_muxD20 <= "00000" & input(31 downto 5);
    s_muxD21 <= input(26 downto 0) & "00000";
    mux5_1: mux2t1_N port map(s_muxD20, s_muxD21, sllInput, s_muxOutput);

    s_muxD4 <= s_muxOutput;
    s_muxD4 <= "11111" & input(31 downto 5);
    mux5_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(5));

    --mux6, shift 6 bits
    s_muxD4 <= "000000" & input(31 downto 6);
    s_muxD4 <= input(25 downto 0) & "000000";
    mux6_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD4 <= s_muxOutput;
    s_muxD4 <= "111111" & input(31 downto 6);
    mux6_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(6));

    --mux7, shift 7 bits
    s_muxD4 <= "0000000" & input(31 downto 7);
    s_muxD4 <= input(24 downto 0) & "0000000";
    mux7_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD4 <= s_muxOutput;
    s_muxD4 <= "1111111" & input(31 downto 7);
    mux7_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(7));

    --mux8, shift 8 bits
    s_muxD4 <= "00000000" & input(31 downto 8);
    s_muxD4 <= input(23 downto 0) & "00000000";
    mux8_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD4 <= s_muxOutput;
    s_muxD4 <= "11111111" & input(31 downto 8);
    mux8_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(8));

    --mux9, shift 9 bits
    s_muxD4 <= "000000000" & input(31 downto 9);
    s_muxD4 <= input(22 downto 0) & "000000000";
    mux9_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD4 <= s_muxOutput;
    s_muxD4 <= "111111111" & input(31 downto 9);
    mux9_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(9));

    --mux10, shift 10 bits
    s_muxD4 <= "0000000000" & input(31 downto 10);
    s_muxD4 <= input(21 downto 0) & "0000000000";
    mux10_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD4 <= s_muxOutput;
    s_muxD4 <= "1111111111" & input(31 downto 10);
    mux10_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(10));

    --mux11, shift 11 bits
    s_muxD4 <= "00000000000" & input(31 downto 11);
    s_muxD4 <= input(20 downto 0) & "00000000000";
    mux11_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD4 <= s_muxOutput;
    s_muxD4 <= "11111111111" & input(31 downto 11);
    mux11_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(11));

    --mux12, shift 12 bits
    s_muxD4 <= "000000000000" & input(31 downto 12);
    s_muxD4 <= input(19 downto 0) & "000000000000";
    mux12_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD4 <= s_muxOutput;
    s_muxD4 <= "111111111111" & input(31 downto 12);
    mux12_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(12));

    --mux13, shift 13 bits
    s_muxD4 <= "0000000000000" & input(31 downto 13);
    s_muxD4 <= input(18 downto 0) & "0000000000000";
    mux13_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD4 <= s_muxOutput;
    s_muxD4 <= "1111111111111" & input(31 downto 13);
    mux13_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(13));

    --mux14, shift 14 bits
    s_muxD4 <= "00000000000000" & input(31 downto 14);
    s_muxD4 <= input(17 downto 0) & "00000000000000";
    mux14_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD4 <= s_muxOutput;
    s_muxD4 <= "11111111111111" & input(31 downto 14);
    mux14_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(14));

    --mux15, shift 15 bits
    s_muxD4 <= "000000000000000" & input(31 downto 15);
    s_muxD4 <= input(16 downto 0) & "000000000000000";
    mux15_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD4 <= s_muxOutput;
    s_muxD4 <= "111111111111111" & input(31 downto 15);
    mux15_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(15));

    --mux16, shift 16 bits
    s_muxD4 <= "0000000000000000" & input(31 downto 16);
    s_muxD4 <= input(15 downto 0) & "0000000000000000";
    mux16_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD4 <= s_muxOutput;
    s_muxD4 <= "1111111111111111" & input(31 downto 16);
    mux16_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(16));

    --mux17, shift 17 bits
    s_muxD4 <= "00000000000000000" & input(31 downto 17);
    s_muxD4 <= input(14 downto 0) & "00000000000000000";
    mux17_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD4 <= s_muxOutput;
    s_muxD4 <= "11111111111111111" & input(31 downto 17);
    mux17_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(17));

    --mux18, shift 18 bits
    s_muxD4 <= "000000000000000000" & input(31 downto 18);
    s_muxD4 <= input(13 downto 0) & "000000000000000000";
    mux18_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD4 <= s_muxOutput;
    s_muxD4 <= "111111111111111111" & input(31 downto 18);
    mux18_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(18));

    --mux19, shift 19 bits
    s_muxD4 <= "0000000000000000000" & input(31 downto 19);
    s_muxD4 <= input(12 downto 0) & "0000000000000000000";
    mux19_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD4 <= s_muxOutput;
    s_muxD4 <= "1111111111111111111" & input(31 downto 19);
    mux19_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(19));

    --mux20, shift 20 bits
    s_muxD4 <= "00000000000000000000" & input(31 downto 20);
    s_muxD4 <= input(11 downto 0) & "00000000000000000000";
    mux20_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD4 <= s_muxOutput;
    s_muxD4 <= "11111111111111111111" & input(31 downto 20);
    mux20_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(20));

    --mux21, shift 21 bits
    s_muxD4 <= "000000000000000000000" & input(31 downto 21);
    s_muxD4 <= input(10 downto 0) & "000000000000000000000";
    mux21_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD4 <= s_muxOutput;
    s_muxD4 <= "111111111111111111111" & input(31 downto 21);
    mux21_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(21));

    --mux22, shift 22 bits
    s_muxD4 <= "0000000000000000000000" & input(31 downto 22);
    s_muxD4 <= input(9 downto 0) & "0000000000000000000000";
    mux22_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD4 <= s_muxOutput;
    s_muxD4 <= "1111111111111111111111" & input(31 downto 22);
    mux22_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(22));

    --mux23, shift 23 bits
    s_muxD4 <= "00000000000000000000000" & input(31 downto 23);
    s_muxD4 <= input(8 downto 0) & "00000000000000000000000";
    mux23_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD4 <= s_muxOutput;
    s_muxD4 <= "11111111111111111111111" & input(31 downto 23);
    mux23_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(23));

    --mux24, shift 24 bits
    s_muxD4 <= "000000000000000000000000" & input(31 downto 24);
    s_muxD4 <= input(7 downto 0) & "000000000000000000000000";
    mux24_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD4 <= s_muxOutput;
    s_muxD4 <= "111111111111111111111111" & input(31 downto 24);
    mux24_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(24));

    --mux25, shift 25 bits
    s_muxD4 <= "0000000000000000000000000" & input(31 downto 25);
    s_muxD4 <= input(6 downto 0) & "0000000000000000000000000";
    mux25_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD4 <= s_muxOutput;
    s_muxD4 <= "1111111111111111111111111" & input(31 downto 25);
    mux25_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(25));

    --mux26, shift 26 bits
    s_muxD4 <= "00000000000000000000000000" & input(31 downto 26);
    s_muxD4 <= input(5 downto 0) & "00000000000000000000000000";
    mux26_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD4 <= s_muxOutput;
    s_muxD4 <= "11111111111111111111111111" & input(31 downto 26);
    mux26_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(26));

    --mux27, shift 27 bits
    s_muxD4 <= "000000000000000000000000000" & input(31 downto 27);
    s_muxD4 <= input(4 downto 0) & "000000000000000000000000000";
    mux27_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD4 <= s_muxOutput;
    s_muxD4 <= "111111111111111111111111111" & input(31 downto 27);
    mux27_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(27));

    --mux28, shift 28 bits
    s_muxD4 <= "0000000000000000000000000000" & input(31 downto 28);
    s_muxD4 <= input(3 downto 0) & "0000000000000000000000000000";
    mux28_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD4 <= s_muxOutput;
    s_muxD4 <= "1111111111111111111111111111" & input(31 downto 28);
    mux28_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(28));

    --mux29, shift 29 bits
    s_muxD4 <= "00000000000000000000000000000" & input(31 downto 29);
    s_muxD4 <= input(2 downto 0) & "00000000000000000000000000000";
    mux29_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD4 <= s_muxOutput;
    s_muxD4 <= "11111111111111111111111111111" & input(31 downto 29);
    mux29_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(29));

    --mux30, shift 30 bits
    s_muxD4 <= "000000000000000000000000000000" & input(31 downto 30);
    s_muxD4 <= input(1 downto 0) & "000000000000000000000000000000";
    mux30_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD4 <= s_muxOutput;
    s_muxD4 <= "111111111111111111111111111111" & input(31 downto 30);
    mux30_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(30));

    --mux31, shift 31 bits
    s_muxD4 <= "0000000000000000000000000000000" & input(31);
    s_muxD4 <= input(0) & "0000000000000000000000000000000";
    mux31_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD4 <= s_muxOutput;
    s_muxD4 <= "1111111111111111111111111111111" & input(31);
    mux31_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(31));

    

    mux32: mux32t1_32 port map(output, shift_amount, s_output);

    shifted_data <= s_output;

  end Structural;