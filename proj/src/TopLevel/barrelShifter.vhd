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
    signal s_muxD19 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD20 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD21 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD22 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD23 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD24 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD25 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD26 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD27 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD28 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD29 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD30 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD31 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD32 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD33 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD34 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD35 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD36 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD37 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD38 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD39 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD40 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD41 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD42 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD43 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD44 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD45 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD46 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD47 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD48 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD49 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD50 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD51 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD52 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD53 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD54 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD55 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD56 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD57 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD58 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD59 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD60 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD61 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD62 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD63 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD64 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD65 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD66 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD67 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD68 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD69 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD70 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD71 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD72 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD73 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD74 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD75 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD76 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD77 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD78 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD79 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD80 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD81 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD82 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD83 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD84 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD85 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD86 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD87 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD88 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD89 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD90 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD91 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD92 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD93 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD94 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD95 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD96 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD97 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD98 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD99 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD100 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD101 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD102 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD103 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD104 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD105 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD106 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD107 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD108 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD109 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD110 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD111 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD112 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD113 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD114 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD115 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD116 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD117 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD118 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD119 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD120 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD121 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD122 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD123 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD124 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD125 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD126 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxD127 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput0 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput1 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput2 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput3 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput4 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput5 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput6 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput7 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput8 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput9 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput10 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput11 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput12 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput13 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput14 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput15 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput16 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput17 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput18 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput19 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput20 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput21 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput22 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput23 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput24 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput25 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput26 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput27 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput28 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput29 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput30 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_muxOutput31 : STD_LOGIC_VECTOR(31 downto 0);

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
      port map(s_muxD0, s_muxD1, sllInput, s_muxOutput0);

    s_muxD2 <= s_muxOutput0;
    s_muxD3 <= input;
    mux0_2: mux2t1_N port map(s_muxD2, s_muxD3, s_sra, output(0));

    --mux1, shift 1 bit
    s_muxD4 <= "0" & input(31 downto 1);                                 --srl
    s_muxD5 <= input(30 downto 0) & "0";                                 --sll
    mux1_1: mux2t1_N port map(s_muxD4, s_muxD5, sllInput, s_muxOutput1);

    s_muxD6 <= s_muxOutput1;                                              --sra when 0 is MSB (same as srl)
    s_muxD7 <= "1" & input(31 downto 1);                                 --sra when 1 is MSB
    mux1_2: mux2t1_N port map(s_muxD6, s_muxD7, s_sra, output(1));

    --mux2, shift 2 bits
    s_muxD8 <= "00" & input(31 downto 2);
    s_muxD9 <= input(29 downto 0) & "00";
    mux2_1: mux2t1_N port map(s_muxD8, s_muxD9, sllInput, s_muxOutput2);

    s_muxD10 <= s_muxOutput2;
    s_muxD11 <= "11" & input(31 downto 2);
    mux2_2: mux2t1_N port map(s_muxD10, s_muxD11, s_sra, output(2));

    --mux3, shift 3 bits
    s_muxD12 <= "000" & input(31 downto 3);
    s_muxD13 <= input(28 downto 0) & "000";
    mux3_1: mux2t1_N port map(s_muxD12, s_muxD13, sllInput, s_muxOutput3);

    s_muxD14 <= s_muxOutput3;
    s_muxD15 <= "111" & input(31 downto 3);
    mux3_2: mux2t1_N port map(s_muxD14, s_muxD15, s_sra, output(3));

    --mux4, shift 4 bits
    s_muxD16 <= "0000" & input(31 downto 4);
    s_muxD17 <= input(27 downto 0) & "0000";
    mux4_1: mux2t1_N port map(s_muxD16, s_muxD17, sllInput, s_muxOutput4);

    s_muxD18 <= s_muxOutput4;
    s_muxD19 <= "1111" & input(31 downto 4);
    mux4_2: mux2t1_N port map(s_muxD18, s_muxD19, s_sra, output(4));

    --mux5, shift 5 bits
    s_muxD20 <= "00000" & input(31 downto 5);
    s_muxD21 <= input(26 downto 0) & "00000";
    mux5_1: mux2t1_N port map(s_muxD20, s_muxD21, sllInput, s_muxOutput5);

    s_muxD22 <= s_muxOutput5;
    s_muxD23 <= "11111" & input(31 downto 5);
    mux5_2: mux2t1_N port map(s_muxD22, s_muxD23, s_sra, output(5));

    --mux6, shift 6 bits
    s_muxD24 <= "000000" & input(31 downto 6);
    s_muxD25 <= input(25 downto 0) & "000000";
    mux6_1: mux2t1_N port map(s_muxD24, s_muxD25, sllInput, s_muxOutput6);

    s_muxD26 <= s_muxOutput6;
    s_muxD27 <= "111111" & input(31 downto 6);
    mux6_2: mux2t1_N port map(s_muxD26, s_muxD27, s_sra, output(6));

    --mux7, shift 7 bits
    s_muxD28 <= "0000000" & input(31 downto 7);
    s_muxD29 <= input(24 downto 0) & "0000000";
    mux7_1: mux2t1_N port map(s_muxD28, s_muxD29, sllInput, s_muxOutput7);

    s_muxD30 <= s_muxOutput7;
    s_muxD31 <= "1111111" & input(31 downto 7);
    mux7_2: mux2t1_N port map(s_muxD30, s_muxD31, s_sra, output(7));

    --mux8, shift 8 bits
    s_muxD32 <= "00000000" & input(31 downto 8);
    s_muxD33 <= input(23 downto 0) & "00000000";
    mux8_1: mux2t1_N port map(s_muxD32, s_muxD33, sllInput, s_muxOutput8);

    s_muxD34 <= s_muxOutput8;
    s_muxD35 <= "11111111" & input(31 downto 8);
    mux8_2: mux2t1_N port map(s_muxD34, s_muxD35, s_sra, output(8));

    --mux9, shift 9 bits
    s_muxD36 <= "000000000" & input(31 downto 9);
    s_muxD37 <= input(22 downto 0) & "000000000";
    mux9_1: mux2t1_N port map(s_muxD36, s_muxD37, sllInput, s_muxOutput9);

    s_muxD38 <= s_muxOutput9;
    s_muxD39 <= "111111111" & input(31 downto 9);
    mux9_2: mux2t1_N port map(s_muxD38, s_muxD39, s_sra, output(9));

    --mux10, shift 10 bits
    s_muxD40 <= "0000000000" & input(31 downto 10);
    s_muxD41 <= input(21 downto 0) & "0000000000";
    mux10_1: mux2t1_N port map(s_muxD40, s_muxD41, sllInput, s_muxOutput10);

    s_muxD42 <= s_muxOutput10;
    s_muxD43 <= "1111111111" & input(31 downto 10);
    mux10_2: mux2t1_N port map(s_muxD42, s_muxD43, s_sra, output(10));

    --mux11, shift 11 bits
    s_muxD44 <= "00000000000" & input(31 downto 11);
    s_muxD45 <= input(20 downto 0) & "00000000000";
    mux11_1: mux2t1_N port map(s_muxD44, s_muxD45, sllInput, s_muxOutput11);

    s_muxD46 <= s_muxOutput11;
    s_muxD47 <= "11111111111" & input(31 downto 11);
    mux11_2: mux2t1_N port map(s_muxD46, s_muxD47, s_sra, output(11));

    --mux12, shift 12 bits
    s_muxD48 <= "000000000000" & input(31 downto 12);
    s_muxD49 <= input(19 downto 0) & "000000000000";
    mux12_1: mux2t1_N port map(s_muxD48, s_muxD49, sllInput, s_muxOutput12);

    s_muxD50 <= s_muxOutput12;
    s_muxD51 <= "111111111111" & input(31 downto 12);
    mux12_2: mux2t1_N port map(s_muxD50, s_muxD51, s_sra, output(12));

    --mux13, shift 13 bits
    s_muxD52 <= "0000000000000" & input(31 downto 13);
    s_muxD53 <= input(18 downto 0) & "0000000000000";
    mux13_1: mux2t1_N port map(s_muxD52, s_muxD53, sllInput, s_muxOutput13);

    s_muxD54 <= s_muxOutput13;
    s_muxD55 <= "1111111111111" & input(31 downto 13);
    mux13_2: mux2t1_N port map(s_muxD54, s_muxD55, s_sra, output(13));

    --mux14, shift 14 bits
    s_muxD56 <= "00000000000000" & input(31 downto 14);
    s_muxD57 <= input(17 downto 0) & "00000000000000";
    mux14_1: mux2t1_N port map(s_muxD56, s_muxD57, sllInput, s_muxOutput14);

    s_muxD58 <= s_muxOutput14;
    s_muxD59 <= "11111111111111" & input(31 downto 14);
    mux14_2: mux2t1_N port map(s_muxD58, s_muxD59, s_sra, output(14));

    --mux15, shift 15 bits
    s_muxD60 <= "000000000000000" & input(31 downto 15);
    s_muxD61 <= input(16 downto 0) & "000000000000000";
    mux15_1: mux2t1_N port map(s_muxD60, s_muxD61, sllInput, s_muxOutput15);

    s_muxD62 <= s_muxOutput15;
    s_muxD63 <= "111111111111111" & input(31 downto 15);
    mux15_2: mux2t1_N port map(s_muxD62, s_muxD63, s_sra, output(15));

    --mux16, shift 16 bits
    s_muxD64 <= "0000000000000000" & input(31 downto 16);
    s_muxD65 <= input(15 downto 0) & "0000000000000000";
    mux16_1: mux2t1_N port map(s_muxD64, s_muxD65, sllInput, s_muxOutput16);

    s_muxD66 <= s_muxOutput16;
    s_muxD67 <= "1111111111111111" & input(31 downto 16);
    mux16_2: mux2t1_N port map(s_muxD66, s_muxD67, s_sra, output(16));

    --mux17, shift 17 bits
    s_muxD68 <= "00000000000000000" & input(31 downto 17);
    s_muxD69 <= input(14 downto 0) & "00000000000000000";
    mux17_1: mux2t1_N port map(s_muxD68, s_muxD69, sllInput, s_muxOutput17);

    s_muxD70 <= s_muxOutput17;
    s_muxD71 <= "11111111111111111" & input(31 downto 17);
    mux17_2: mux2t1_N port map(s_muxD70, s_muxD71, s_sra, output(17));

    --mux18, shift 18 bits
    s_muxD72 <= "000000000000000000" & input(31 downto 18);
    s_muxD73 <= input(13 downto 0) & "000000000000000000";
    mux18_1: mux2t1_N port map(s_muxD72, s_muxD73, sllInput, s_muxOutput18);

    s_muxD74 <= s_muxOutput18;
    s_muxD75 <= "111111111111111111" & input(31 downto 18);
    mux18_2: mux2t1_N port map(s_muxD74, s_muxD75, s_sra, output(18));

    --mux19, shift 19 bits
    s_muxD76 <= "0000000000000000000" & input(31 downto 19);
    s_muxD77 <= input(12 downto 0) & "0000000000000000000";
    mux19_1: mux2t1_N port map(s_muxD76, s_muxD77, sllInput, s_muxOutput19);

    s_muxD78 <= s_muxOutput19;
    s_muxD79 <= "1111111111111111111" & input(31 downto 19);
    mux19_2: mux2t1_N port map(s_muxD78, s_muxD79, s_sra, output(19));

    --mux20, shift 20 bits
    s_muxD80 <= "00000000000000000000" & input(31 downto 20);
    s_muxD81 <= input(11 downto 0) & "00000000000000000000";
    mux20_1: mux2t1_N port map(s_muxD80, s_muxD81, sllInput, s_muxOutput20);

    s_muxD82 <= s_muxOutput20;
    s_muxD83 <= "11111111111111111111" & input(31 downto 20);
    mux20_2: mux2t1_N port map(s_muxD82, s_muxD83, s_sra, output(20));

    --mux21, shift 21 bits
    s_muxD84 <= "000000000000000000000" & input(31 downto 21);
    s_muxD85 <= input(10 downto 0) & "000000000000000000000";
    mux21_1: mux2t1_N port map(s_muxD84, s_muxD85, sllInput, s_muxOutput21);

    s_muxD86 <= s_muxOutput21;
    s_muxD87 <= "111111111111111111111" & input(31 downto 21);
    mux21_2: mux2t1_N port map(s_muxD86, s_muxD87, s_sra, output(21));

    --mux22, shift 22 bits
    s_muxD88 <= "0000000000000000000000" & input(31 downto 22);
    s_muxD89 <= input(9 downto 0) & "0000000000000000000000";
    mux22_1: mux2t1_N port map(s_muxD88, s_muxD89, sllInput, s_muxOutput22);

    s_muxD90 <= s_muxOutput22;
    s_muxD91 <= "1111111111111111111111" & input(31 downto 22);
    mux22_2: mux2t1_N port map(s_muxD90, s_muxD91, s_sra, output(22));

    --mux23, shift 23 bits
    s_muxD92 <= "00000000000000000000000" & input(31 downto 23);
    s_muxD93 <= input(8 downto 0) & "00000000000000000000000";
    mux23_1: mux2t1_N port map(s_muxD92, s_muxD93, sllInput, s_muxOutput23);

    s_muxD94 <= s_muxOutput23;
    s_muxD95 <= "11111111111111111111111" & input(31 downto 23);
    mux23_2: mux2t1_N port map(s_muxD94, s_muxD95, s_sra, output(23));

    --mux24, shift 24 bits
    s_muxD96 <= "000000000000000000000000" & input(31 downto 24);
    s_muxD97 <= input(7 downto 0) & "000000000000000000000000";
    mux24_1: mux2t1_N port map(s_muxD96, s_muxD97, sllInput, s_muxOutput24);

    s_muxD98 <= s_muxOutput24;
    s_muxD99 <= "111111111111111111111111" & input(31 downto 24);
    mux24_2: mux2t1_N port map(s_muxD98, s_muxD99, s_sra, output(24));

    --mux25, shift 25 bits
    s_muxD100 <= "0000000000000000000000000" & input(31 downto 25);
    s_muxD101 <= input(6 downto 0) & "0000000000000000000000000";
    mux25_1: mux2t1_N port map(s_muxD100, s_muxD101, sllInput, s_muxOutput25);

    s_muxD102 <= s_muxOutput25;
    s_muxD103 <= "1111111111111111111111111" & input(31 downto 25);
    mux25_2: mux2t1_N port map(s_muxD102, s_muxD103, s_sra, output(25));

    --mux26, shift 26 bits
    s_muxD104 <= "00000000000000000000000000" & input(31 downto 26);
    s_muxD105 <= input(5 downto 0) & "00000000000000000000000000";
    mux26_1: mux2t1_N port map(s_muxD104, s_muxD105, sllInput, s_muxOutput26);

    s_muxD106 <= s_muxOutput26;
    s_muxD107 <= "11111111111111111111111111" & input(31 downto 26);
    mux26_2: mux2t1_N port map(s_muxD106, s_muxD107, s_sra, output(26));

    --mux27, shift 27 bits
    s_muxD108 <= "000000000000000000000000000" & input(31 downto 27);
    s_muxD109 <= input(4 downto 0) & "000000000000000000000000000";
    mux27_1: mux2t1_N port map(s_muxD108, s_muxD109, sllInput, s_muxOutput27);

    s_muxD110 <= s_muxOutput27;
    s_muxD111 <= "111111111111111111111111111" & input(31 downto 27);
    mux27_2: mux2t1_N port map(s_muxD110, s_muxD111, s_sra, output(27));

    --mux28, shift 28 bits
    s_muxD112 <= "0000000000000000000000000000" & input(31 downto 28);
    s_muxD113 <= input(3 downto 0) & "0000000000000000000000000000";
    mux28_1: mux2t1_N port map(s_muxD112, s_muxD113, sllInput, s_muxOutput28);

    s_muxD114 <= s_muxOutput28;
    s_muxD115 <= "1111111111111111111111111111" & input(31 downto 28);
    mux28_2: mux2t1_N port map(s_muxD114, s_muxD115, s_sra, output(28));

    --mux29, shift 29 bits
    s_muxD116 <= "00000000000000000000000000000" & input(31 downto 29);
    s_muxD117 <= input(2 downto 0) & "00000000000000000000000000000";
    mux29_1: mux2t1_N port map(s_muxD116, s_muxD117, sllInput, s_muxOutput29);

    s_muxD118 <= s_muxOutput29;
    s_muxD119 <= "11111111111111111111111111111" & input(31 downto 29);
    mux29_2: mux2t1_N port map(s_muxD118, s_muxD119, s_sra, output(29));

    --mux30, shift 30 bits
    s_muxD120 <= "000000000000000000000000000000" & input(31 downto 30);
    s_muxD121 <= input(1 downto 0) & "000000000000000000000000000000";
    mux30_1: mux2t1_N port map(s_muxD120, s_muxD121, sllInput, s_muxOutput30);

    s_muxD122 <= s_muxOutput30;
    s_muxD123 <= "111111111111111111111111111111" & input(31 downto 30);
    mux30_2: mux2t1_N port map(s_muxD122, s_muxD123, s_sra, output(30));

    --mux31, shift 31 bits
    s_muxD124 <= "0000000000000000000000000000000" & input(31);
    s_muxD125 <= input(0) & "0000000000000000000000000000000";
    mux31_1: mux2t1_N port map(s_muxD124, s_muxD125, sllInput, s_muxOutput31);

    s_muxD126 <= s_muxOutput31;
    s_muxD127 <= "1111111111111111111111111111111" & input(31);
    mux31_2: mux2t1_N port map(s_muxD126, s_muxD127, s_sra, output(31));

    

    mux32: mux32t1_32 port map(output, shift_amount, s_output);

    shifted_data <= s_output;

  end Structural;