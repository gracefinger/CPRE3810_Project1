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
    s_muxD0 <= input_data;
    s_muxD1 <= input_data;
    mux0_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD0 <= s_muxOutput;
    s_muxD1 <= input_data;
    mux0_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(0));

    --mux1, shift 1 bit
    s_muxD0 <= "0" & input(31 downto 1);                                 --srl
    s_muxD1 <= input(30 downto 0) & "0";                                 --sll
    mux1_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD0 <= s_muxOutput;                                              --sra when 0 is MSB (same as srl)
    s_muxD1 <= "1" & input(31 downto 1);                                 --sra when 1 is MSB
    mux1_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(1));

    --mux2, shift 2 bits
    s_muxD0 <= "00" & input(31 downto 2);
    s_muxD1 <= input(29 downto 0) & "00";
    mux2_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD0 <= s_muxOutput;
    s_muxD1 <= "11" & input(31 downto 2);
    mux2_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(2));

    --mux3, shift 3 bits
    s_muxD0 <= "000" & input(31 downto 3);
    s_muxD1 <= input(28 downto 0) & "000";
    mux3_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD0 <= s_muxOutput;
    s_muxD1 <= "111" & input(31 downto 3);
    mux3_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(3));

    --mux4, shift 4 bits
    s_muxD0 <= "0000" & input(31 downto 4);
    s_muxD1 <= input(27 downto 0) & "0000";
    mux4_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD0 <= s_muxOutput;
    s_muxD1 <= "1111" & input(31 downto 4);
    mux4_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(4));

    --mux5, shift 5 bits
    s_muxD0 <= "00000" & input(31 downto 5);
    s_muxD1 <= input(26 downto 0) & "00000";
    mux5_1: mux2t1_N port map(s_muxD0, s_muxD1, sllInput, s_muxOutput);

    s_muxD0 <= s_muxOutput;
    s_muxD1 <= "11111" & input(31 downto 5);
    mux5_2: mux2t1_N port map(s_muxD0, s_muxD1, s_sra, output(5));


    

    mux32: mux32t1_32 port map(output, shift_amount, s_output);

    shifted_data <= s_output;

  end Structural;