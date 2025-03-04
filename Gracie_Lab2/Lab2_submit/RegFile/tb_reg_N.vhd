-------------------------------------------------------------------------
-- Grace Finger
-- CPR E 3810 - Spring 2025
-- Lab 2
-------------------------------------------------------------------------

-- tb_reg_N.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains a testbench for a structural 
-- implementation of an N-bit register utilizing N D Flip Flops 
-- with parallel access and reset signals.
--
-- NOTES:
-- 02/06/25 - Created
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity tb_reg_N is
  generic(gCLK_HPER   : time    := 50 ns;
          DATA_WIDTH  : integer := 32);
end tb_reg_N;

architecture behavior of tb_reg_N is
  
  -- Calculate the clock period as twice the half-period
  constant cCLK_PER  : time := gCLK_HPER * 2;


  component reg_N
    generic(N : integer := 32);
    port(i_w_en        : in std_logic;                        -- write enable input
         i_reset       : in std_logic;                        -- reset input
         i_clock       : in std_logic;                        -- clock signal
         i_Data        : in std_logic_vector(N-1 downto 0);   -- data vector input
         o_out         : out std_logic_vector(N-1 downto 0)); -- data vector output
  end component;

  -- signals
  signal s_i_clock, s_i_reset, s_i_w_en  : std_logic;
  signal s_i_Data, s_o_out : std_logic_vector(DATA_WIDTH-1 downto 0);

begin

  DUT: reg_N 
  port map(i_clock => s_i_clock, 
           i_reset => s_i_reset,
           i_w_en  => s_i_w_en,
           i_Data  => s_i_Data,
           o_out   => s_o_out);

  -- This process sets the clock value (low for gCLK_HPER, then high
  -- for gCLK_HPER). Absent a "wait" command, processes restart 
  -- at the beginning once they have reached the final statement.
  P_CLK: process
  begin
    s_i_clock <= '0';
    wait for gCLK_HPER;
    s_i_clock <= '1';
    wait for gCLK_HPER;
  end process;
  
  -- Testbench process  
  P_TB: process
  begin

    -- Reset register
    s_i_reset <= '1';
    s_i_w_en  <= '0';
    s_i_Data   <= x"00000000";
    wait for cCLK_PER;
    assert(s_o_out = x"00000000")
    report "failed reset register" severity error;

    -- Store 0xDEADBEEF
    s_i_reset <= '0';
    s_i_w_en  <= '1';
    s_i_Data   <= x"DEADBEEF";
    wait for cCLK_PER;
    assert(s_o_out = x"DEADBEEF")
    report "failed store 0xDEADBEEF" severity error;

    -- Keep 0xDEADBEEF
    s_i_reset <= '0';
    s_i_w_en  <= '0';
    s_i_Data   <= x"00000000";
    wait for cCLK_PER;
    assert(s_o_out = x"DEADBEEF")
    report "failed keep 0xDEADBEEF" severity error;

    -- Store 0x00000000
    s_i_reset <= '0';
    s_i_w_en  <= '1';
    s_i_Data   <= x"00000000";
    wait for cCLK_PER;
    assert(s_o_out = x"00000000")
    report "failed store 0x00000000" severity error;

    -- Keep 0x00000000
    s_i_reset <= '0';
    s_i_w_en  <= '0';
    s_i_Data   <= x"FFFFFFFF";
    wait for cCLK_PER;
    assert(s_o_out = x"00000000")
    report "failed keep 0x00000000" severity error;

    wait;
  end process;
  
end behavior;
