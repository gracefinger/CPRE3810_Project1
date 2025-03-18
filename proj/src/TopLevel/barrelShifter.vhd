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

entity barrelShifter is
    port(
        i_shamt : in std_logic_vector(4 downto 0); --amount to shift by
        i_nLeftRight : in std_logic; --0 => shift left, 1 => shift i_right
        i_nLogicalArithmetic : in std_logic; -- 0 => logical, 1 => arithmetic
        i_data : in std_logic_vector(31 downto 0); --input data
        o_data : out std_logic_vector(31 downto 0) :=x"00000000"); --data shifted
end barrelShifter;

architecture structual of barrelShifter is

component andg2 is

  port(i_A          : in std_logic;
       i_B          : in std_logic;
       o_F          : out std_logic);

end component;

component mux2t1_N is
  generic(N : integer); -- Generic of type integer for input/output data width. Default value is 32.
  port(i_S          : in std_logic;
       i_D0         : in std_logic_vector;
       i_D1         : in std_logic_vector;
       o_O          : out std_logic_vector);

end component;

signal extBit : std_logic; --the extention bit for srl and sra

signal DataIn0 : std_logic_vector(31 downto 0);
signal DataIn1 : std_logic_vector(31 downto 0);
signal DataIn2 : std_logic_vector(31 downto 0);
signal DataIn3 : std_logic_vector(31 downto 0);

signal shift0 : std_logic_vector(31 downto 0);
signal shift1 : std_logic_vector(31 downto 0);
signal shift2 : std_logic_vector(31 downto 0);
signal shift3 : std_logic_vector(31 downto 0);
signal shift4 : std_logic_vector(31 downto 0);

signal temp0 : std_logic_vector(31 downto 0);
signal temp1 : std_logic_vector(31 downto 0);
signal temp2 : std_logic_vector(31 downto 0);
signal temp3 : std_logic_vector(31 downto 0);
signal temp4 : std_logic_vector(31 downto 0);
signal temp5 : std_logic_vector(31 downto 0);
signal temp6 : std_logic_vector(31 downto 0);
signal temp7 : std_logic_vector(31 downto 0);
signal temp8 : std_logic_vector(31 downto 0);
signal temp9 : std_logic_vector(31 downto 0);



begin

--assign ext bit appropriate value
and0 : andg2
	port map(
		i_A => i_data(31),
		i_B => i_nLogicalArithmetic,
		o_F => extBit);

--decides what shift value is

temp0 <= i_data(30 downto 0) & '0';
temp1 <= extBit & i_data(31 downto 1);

mux0shift : mux2t1_N
	generic map(N => 32)
	port map(
		i_S => i_nLeftRight,
		i_D0 => temp0,
		i_D1 => temp1,
		o_O => shift0);

--mux 0 r => mux shifts 2^0, if we shift
mux0 : mux2t1_N
	generic map(N => 32)
	port map(
		i_S => i_shamt(0),
		i_D0 => i_data,
		i_D1 => shift0,
		o_O => DataIn0);

--temp signals
temp2 <= DataIn0(29 downto 0) & "00";
temp3 <= extBit & extBit & DataIn0(31 downto 2);

mux1shift : mux2t1_N
	generic map(N => 32)
	port map(
		i_S => i_nLeftRight,
		i_D0 => temp2,
		i_D1 => temp3,
		o_O => shift1);

--mux 1 r => mux shifts 2^1
mux1 : mux2t1_N
	generic map(N => 32)
	port map(
		i_S => i_shamt(1),
		i_D0 => DataIn0,
		i_D1 => shift1,
		o_O => DataIn1);


temp4 <= DataIn1(27 downto 0) & "0000";
temp5 <= extBit & extBit & extBit & extBit & DataIn1(31 downto 4);

mux2shift : mux2t1_N
	generic map(N => 32)
	port map(
		i_S => i_nLeftRight,
		i_D0 => temp4,
		i_D1 => temp5,
		o_O => shift2);

--mux 2 r => mux shifts 2^2
mux2 : mux2t1_N
	generic map(N => 32)
	port map(
		i_S => i_shamt(2),
		i_D0 => DataIn1,
		i_D1 => shift2,
		o_O => DataIn2);


temp6 <= DataIn2(23 downto 0) & "00000000";
temp7 <= extBit & extBit & extBit & extBit & extBit & extBit & extBit & extBit & DataIn2(31 downto 8);

mux3shift : mux2t1_N
	generic map(N => 32)
	port map(
		i_S => i_nLeftRight,
		i_D0 => temp6,
		i_D1 => temp7,
		o_O => shift3);

--mux 3 r => mux shifts 2^3
mux3 : mux2t1_N
	generic map(N => 32)
	port map(
		i_S => i_shamt(3),
		i_D0 => DataIn2,
		i_D1 => shift3,
		o_O => DataIn3);


temp8 <= DataIn3(15 downto 0) & "0000000000000000";
temp9 <= extBit & extBit & extBit & extBit & extBit & extBit & extBit & extBit & extBit & extBit & extBit & extBit & extBit & extBit & extBit & extBit & DataIn3(31 downto 16);

mux4shift : mux2t1_N
	generic map(N => 32)
	port map(
		i_S => i_nLeftRight,
		i_D0 => temp8,
		i_D1 => temp9,
		o_O => shift4);

mux4 : mux2t1_N
	generic map(N => 32)
	port map(
		i_S => i_shamt(4),
		i_D0 => DataIn3,
		i_D1 => shift4,
		o_O => o_data);
end structual;