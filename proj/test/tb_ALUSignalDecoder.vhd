-------------------------------------------------------------------------
-- Grace Finger
-- CPR E 3810 - Spring 2025
-- Project 1
-------------------------------------------------------------------------

-- tb_ALUSignalDecoder.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains a testbench for the ALU signal decoder.
--
-- NOTES:
-- 03/18/25 - Created
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity tb_ALUSignalDecoder is
  generic(gCLK_HPER   : time    := 10 ns;
          DATA_WIDTH  : integer := 32);
end tb_ALUSignalDecoder;

architecture behavior of tb_ALUSignalDecoder is
  
  -- Calculate the clock period as twice the half-period
  constant cCLK_PER  : time := gCLK_HPER * 2;

  component ALUSignalDecoder
    port(i_ALUControl   : in std_logic_vector(3 downto 0);
         o_AND          : out std_logic;
         o_OR           : out std_logic;
         o_NOR          : out std_logic;
         o_XOR          : out std_logic;
         o_Add          : out std_logic;
         o_Sub          : out std_logic;
         o_sll          : out std_logic;
         o_srl          : out std_logic;
         o_sra          : out std_logic;
         o_slt          : out std_logic;
         o_beq          : out std_logic;
         o_bne          : out std_logic;
         o_lui          : out std_logic;
         o_lb           : out std_logic;
         o_lh           : out std_logic;
         o_default      : out std_logic);
  end component;

  -- signals
  signal CLK, reset     : std_logic := '0';
  signal s_i_ALUControl : std_logic_vector(3 downto 0);
  signal s_o_AND        : std_logic;
  signal s_o_OR         : std_logic;
  signal s_o_NOR        : std_logic;
  signal s_o_XOR        : std_logic;
  signal s_o_Add        : std_logic;
  signal s_o_Sub        : std_logic;
  signal s_o_sll        : std_logic;
  signal s_o_srl        : std_logic;
  signal s_o_sra        : std_logic;
  signal s_o_slt        : std_logic;
  signal s_o_beq        : std_logic;
  signal s_o_bne        : std_logic;
  signal s_o_lui        : std_logic;
  signal s_o_lb         : std_logic;
  signal s_o_lh         : std_logic;
  signal s_o_default    : std_logic;

begin

  DUT: ALUSignalDecoder 
  port map(i_ALUControl => s_i_ALUControl,
           o_AND        => s_o_AND,
           o_OR         => s_o_OR,
           o_NOR        => s_o_NOR,
           o_XOR        => s_o_XOR,
           o_Add        => s_o_Add,
           o_Sub        => s_o_Sub,
           o_sll        => s_o_sll,
           o_srl        => s_o_srl,
           o_sra        => s_o_sra,
           o_slt        => s_o_slt,
           o_beq        => s_o_beq,
           o_bne        => s_o_bne,
           o_lui        => s_o_lui,
           o_lb         => s_o_lb,
           o_lh         => s_o_lh,
           o_default    => s_o_default );

  -- This process sets the clock value (low for gCLK_HPER, then high
  -- for gCLK_HPER). Absent a "wait" command, processes restart 
  -- at the beginning once they have reached the final statement.
  P_CLK: process
  begin
    CLK <= '0';
    wait for gCLK_HPER;
    CLK <= '1';
    wait for gCLK_HPER;
  end process;
  
  -- Testbench process  
  P_TB: process
  begin

    -- Test 1:
    s_i_ALUControl <= "0000";
    wait for cCLK_PER;
    assert(s_o_AND = '1')
    report "failed AND" severity error;

    -- Test 2:
    s_i_ALUControl <= "0001";
    wait for cCLK_PER;
    assert(s_o_OR = '1')
    report "failed OR" severity error;

    -- Test 3:
    s_i_ALUControl <= "0010";
    wait for cCLK_PER;
    assert(s_o_NOR = '1')
    report "failed NOR" severity error;

    -- Test 4:
    s_i_ALUControl <= "0011";
    wait for cCLK_PER;
    assert(s_o_XOR = '1')
    report "failed XOR" severity error;

    -- Test 5:
    s_i_ALUControl <= "0100";
    wait for cCLK_PER;
    assert(s_o_Add = '1')
    report "failed Add" severity error;

    -- Test 6:
    s_i_ALUControl <= "0101";
    wait for cCLK_PER;
    assert(s_o_Sub = '1')
    report "failed Sub" severity error;

    -- Test 7:
    s_i_ALUControl <= "0110";
    wait for cCLK_PER;
    assert(s_o_sll = '1')
    report "failed sll" severity error;

    -- Test 8:
    s_i_ALUControl <= "0111";
    wait for cCLK_PER;
    assert(s_o_srl = '1')
    report "failed srl" severity error;

    -- Test 9:
    s_i_ALUControl <= "1000";
    wait for cCLK_PER;
    assert(s_o_sra = '1')
    report "failed sra" severity error;

    -- Test 10:
    s_i_ALUControl <= "1001";
    wait for cCLK_PER;
    assert(s_o_slt = '1')
    report "failed slt" severity error;

    -- Test 11:
    s_i_ALUControl <= "1010";
    wait for cCLK_PER;
    assert(s_o_beq = '1')
    report "failed beq" severity error;

    -- Test 12:
    s_i_ALUControl <= "1011";
    wait for cCLK_PER;
    assert(s_o_bne = '1')
    report "failed bne" severity error;

    -- Test 13:
    s_i_ALUControl <= "1100";
    wait for cCLK_PER;
    assert(s_o_lui = '1')
    report "failed lui" severity error;

    -- Test 14:
    s_i_ALUControl <= "1101";
    wait for cCLK_PER;
    assert(s_o_lb = '1')
    report "failed lb" severity error;

    -- Test 15:
    s_i_ALUControl <= "1110";
    wait for cCLK_PER;
    assert(s_o_lh = '1')
    report "failed lh" severity error;

    -- Test 16:
    s_i_ALUControl <= "1111";
    wait for cCLK_PER;
    assert(s_o_default = '1')
    report "failed default" severity error;

    wait;
  end process;
  
end behavior;
