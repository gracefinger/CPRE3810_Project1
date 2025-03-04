-------------------------------------------------------------------------
-- Grace Finger
-- CPR E 3810 - Spring 2025
-- Lab 2
-------------------------------------------------------------------------

-- tb_mux32t1_32.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains a testbench for a dataflow 32-bit 
-- 32:1 mux.
--
-- NOTES:
-- 02/13/25 - Created
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use work.mux_bus.all;

entity tb_mux32t1_32 is
    generic(gCLK_HPER   : time    := 10 ns;
            DATA_WIDTH  : integer := 32);
  end tb_mux32t1_32;
  
  architecture behavior of tb_mux32t1_32 is
    
    -- Calculate the clock period as twice the half-period
    constant cCLK_PER  : time := gCLK_HPER * 2;
  
  
    component mux32t1_32
      port(i_D      : in t_bus_32x32;
           i_S      : in std_logic_vector(4 downto 0);
           o_O      : out std_logic_vector(31 downto 0));
    end component;
  
    -- signals
    signal CLK        : std_logic := '0';
    signal s_i_D      : t_bus_32x32;
    signal s_i_S      : std_logic_vector(4 downto 0);
    signal s_o_O      : std_logic_vector(31 downto 0);
  
  begin
  
    DUT: mux32t1_32 
    port map(i_D  => s_i_D,
             i_S  => s_i_S,
             o_O  => s_o_O);
  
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
  
        --Test Case 1:
        s_i_D(0) <= x"FFFFFFFF";
        s_i_S    <= "00000";
        wait for cCLK_PER;
        assert(s_o_O = x"FFFFFFFF")
        report "failed test case 1" severity error;
        
        --Test Case 2:
        s_i_D(2) <= x"DEADBEEF";
        s_i_S    <= "00010";
        wait for cCLK_PER;
        assert(s_o_O = x"DEADBEEF")
        report "failed test case 2" severity error;

        --Test Case 3:
        s_i_D(31) <= x"C0FFEEEE";
        s_i_S    <= "11111";
        wait for cCLK_PER;
        assert(s_o_O = x"C0FFEEEE")
        report "failed test case 3" severity error;

      wait;
    end process;
    
  end behavior;
  