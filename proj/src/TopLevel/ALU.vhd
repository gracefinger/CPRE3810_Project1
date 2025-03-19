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
        i_and : in std_logic;
        i_or : in std_logic;
        i_nor : in std_logic;
        i_xor : in std_logic;
        i_add : in std_logic;
        i_sub : in std_logic;
        i_sll : in std_logic;
        i_srl : in std_logic;
        i_sra : in std_logic;
        i_slt : in std_logic;
        i_be : in std_logic;
        i_bne : in std_logic;
        i_lui : in std_logic;
        --i_jr : in std_logic; --is this necessary? --its not
        --i_halt : in std_logic;
        i_default : in std_logic;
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

    component andg2_N is
        port(i_D0 : in std_logic_vector(31 downto 0);
             i_D1 : in std_logic_vector(31 downto 0);
             o_O : out std_logic_vector(31 downto 0));
    end component;

    component org2_N is
        port(i_D0 : in std_logic_vector(31 downto 0);
             i_D1 : in std_logic_vector(31 downto 0);
             o_O : out std_logic_vector(31 downto 0));
    end component;

    component xorg2_N is
        port(i_D0 : in std_logic_vector(31 downto 0);
             i_D1 : in std_logic_vector(31 downto 0);
             o_O : out std_logic_vector(31 downto 0));
    end component;

    component norg2_N is
        port(i_D0 : in std_logic_vector(31 downto 0);
             i_D1 : in std_logic_vector(31 downto 0);
             o_O : out std_logic_vector(31 downto 0));
    end component;
    
    component mux2t1_N is
      generic(N : integer);
      port(i_S          : in std_logic;
           i_D0         : in std_logic_vector;
           i_D1         : in std_logic_vector;
           o_O          : out std_logic_vector);
    end component;

    component 