-------------------------------------------------------------------------
-- Grace Finger
-- CPR E 3810 - Spring 2025
-- Project 1
-------------------------------------------------------------------------

-- tb_mux4t1_32.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains a testbench for a 32-bit 4 to 1 mux.
--
-- NOTES:
-- 03/22/25 - Created
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity tb_mux4t1_32 is
    generic(gCLK_HPER   : time    := 10 ns;
            DATA_WIDTH  : integer := 32);
end tb_mux4t1_32;

architecture behavior of tb_mux4t1_32 is
    -- Calculate the clock period as twice the half-period
  constant cCLK_PER  : time := gCLK_HPER * 2;

  component mux4t1_32
    port(i_D0     : in std_logic_vector(31 downto 0);
         i_D1     : in std_logic_vector(31 downto 0);
         i_D2     : in std_logic_vector(31 downto 0);
         i_D3     : in std_logic_vector(31 downto 0);
         i_S      : in std_logic_vector(1 downto 0);
         o_O      : out std_logic_vector(31 downto 0));
  end component;

  -- signals
  signal CLK, RST  : std_logic := '0';
  signal s_i_D0      : std_logic_vector(31 downto 0);
  signal s_i_D1      : std_logic_vector(31 downto 0);
  signal s_i_D2      : std_logic_vector(31 downto 0);
  signal s_i_D3      : std_logic_vector(31 downto 0);
  signal s_i_S       : std_logic_vector(1 downto 0);
  signal s_o_O       : std_logic_vector(31 downto 0);
  

begin

  DUT: mux4t1_32 
  port map(i_D0   =>  s_i_D0, 
           i_D1   =>  s_i_D1, 
           i_D2   =>  s_i_D2, 
           i_D3   =>  s_i_D3, 
           i_S    =>  s_i_S,  
           o_O    =>  s_o_O);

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

    -- Test Case 1:
    s_i_D0     <= x"00000000";
    s_i_D1     <= x"00000001";
    s_i_D2     <= x"00000002";
    s_i_D3     <= x"00000003";
    s_i_S      <= "00";
    wait for cCLK_PER;
    assert(s_o_O = x"00000000")
    report "Failed Test Case 1" severity error;
    
    -- Test Case 2:
    s_i_D0     <= x"00000000";
    s_i_D1     <= x"00000001";
    s_i_D2     <= x"00000002";
    s_i_D3     <= x"00000003";
    s_i_S      <= "01";
    wait for cCLK_PER;
    assert(s_o_O = x"00000001")
    report "Failed Test Case 2" severity error;

    -- Test Case 3:
    s_i_D0     <= x"00000000";
    s_i_D1     <= x"00000001";
    s_i_D2     <= x"00000002";
    s_i_D3     <= x"00000003";
    s_i_S      <= "10";
    wait for cCLK_PER;
    assert(s_o_O = x"00000002")
    report "Failed Test Case 3" severity error;

    -- Test Case 4:
    s_i_D0     <= x"00000000";
    s_i_D1     <= x"00000001";
    s_i_D2     <= x"00000002";
    s_i_D3     <= x"00000003";
    s_i_S      <= "11";
    wait for cCLK_PER;
    assert(s_o_O = x"00000003")
    report "Failed Test Case 4" severity error;

    wait;
  end process;
  
end behavior;