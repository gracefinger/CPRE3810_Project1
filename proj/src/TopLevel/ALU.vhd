------------------------------------------------------------------------
-- Emmett Cortese
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------
-- ALU.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains the strucutural vhdl of the ALU
--
-- 03/18/2025::Design created.
-------------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;

entity ALU is
    port(
        i_inputA : in std_logic_vector(31 downto 0);
        i_inputB : in std_logic_vector(31 downto 0);
        i_and : std_logic;
        i_or : std_logic;
        i_nor : std_logic;
        i_xor : std_logic;
        i_add : std_logic;
        i_sub : std_logic;
        i_sll : std_logic;
        i_srl : std_logic;
        i_sra : std_logic;
        i_slt : std_logic;
        i_be : std_logic;
        i_bne : std_logic;
        i_lui : std_logic;
        --i_jr : std_logic; --is this necessary? --its not
        i_halt : std_logic;
        i_default : std_logic;
        o_zeroFlag : out std_logic;
        o_output : out std_logic_vector(31 downto 0)
    );
end ALU;

architecture structual of ALU is

    component andg2 is
      port(i_A          : in std_logic;
           i_B          : in std_logic;
           o_F          : out std_logic);
    
    end component;
    
    component mux2t1_N is
      generic(N : integer);
      port(i_S          : in std_logic;
           i_D0         : in std_logic_vector;
           i_D1         : in std_logic_vector;
           o_O          : out std_logic_vector);
    
    end component;