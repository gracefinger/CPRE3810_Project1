-------------------------------------------------------------------------
-- Grace Finger
-- CPR E 3810 - Spring 2025
-- Lab 2
-------------------------------------------------------------------------

-- tb_decoder5t32.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains a testbench for a dataflow 5 to 32
-- decoder.
--
-- NOTES:
-- 02/06/25 - Created
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity tb_decoder5t32 is
  generic(gCLK_HPER   : time    := 10 ns;
          DATA_WIDTH  : integer := 32);
end tb_decoder5t32;

architecture behavior of tb_decoder5t32 is
  
  -- Calculate the clock period as twice the half-period
  constant cCLK_PER  : time := gCLK_HPER * 2;

  component decoder5t32
    port(D_IN       : in std_logic_vector(4 downto 0);
         i_w_en     : in std_logic;
         F_OUT      : out std_logic_vector(31 downto 0));
  end component;

  -- signals
  signal CLK, reset : std_logic := '0';
  signal s_D_IN     : std_logic_vector(4 downto 0);
  signal s_F_OUT    : std_logic_vector(31 downto 0);
  signal s_i_we     : std_logic;

begin

  DUT: decoder5t32 
  port map(D_IN   => s_D_IN,
           i_w_en => s_i_we,
           F_OUT  => s_F_OUT);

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
    s_D_IN <= "00000";
    s_i_we <= '0';
    wait for cCLK_PER;
    assert(s_F_OUT = x"00000000")
    report "failed 0b00000" severity error;

    -- Test 1:
    s_D_IN <= "00001";
    s_i_we <= '1';
    wait for cCLK_PER;
    assert(s_F_OUT = x"00000002")
    report "failed 0b00001" severity error;

    -- Test 3:
    s_D_IN <= "00010";
    s_i_we <= '1';
    wait for cCLK_PER;
    assert(s_F_OUT = x"00000004")
    report "failed 0b00010" severity error;

    -- Test 4:
    s_D_IN <= "00100";
    s_i_we <= '1';
    wait for cCLK_PER;
    assert(s_F_OUT = x"00000010")
    report "failed 0b00100" severity error;

    -- Test 5:
    s_D_IN <= "01000";
    s_i_we <= '1';
    wait for cCLK_PER;
    assert(s_F_OUT = x"00000100")
    report "failed 0b01000" severity error;

    -- Test 6:
    s_D_IN <= "10000";
    s_i_we <= '1';
    wait for cCLK_PER;
    assert(s_F_OUT = x"00010000")
    report "failed 0b10000" severity error;

    -- Test 7:
    s_D_IN <= "11111";
    s_i_we <= '1';
    wait for cCLK_PER;
    assert(s_F_OUT = x"80000000")
    report "failed 0b11111" severity error;

    wait;
  end process;
  
end behavior;
