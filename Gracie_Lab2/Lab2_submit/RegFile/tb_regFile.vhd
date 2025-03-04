-------------------------------------------------------------------------
-- Grace Finger
-- CPR E 3810 - Spring 2025
-- Lab 2
-------------------------------------------------------------------------

-- tb_regFile.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains a testbench for a MIPS register with  
-- 32 registers, each with a width of 32 bits.
--
-- NOTES:
-- 02/13/25 - Created
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.mux_bus.all;

entity tb_regFile is
    generic(gCLK_HPER   : time    := 10 ns;
            DATA_WIDTH  : integer := 32);
end tb_regFile;

architecture behavior of tb_regFile is
    -- Calculate the clock period as twice the half-period
  constant cCLK_PER  : time := gCLK_HPER * 2;

  component regFile
    port(i_data : in std_logic_vector(31 downto 0);
         rd     : in std_logic_vector(4 downto 0);
         rs     : in std_logic_vector(4 downto 0);
         rt     : in std_logic_vector(4 downto 0);
         w_en   : in std_logic;
         RST    : in std_logic;
         CLK    : in std_logic;
         out_1  : out std_logic_vector(31 downto 0);
         out_2  : out std_logic_vector(31 downto 0));
  end component;

  -- signals
  signal CLK, RST : std_logic := '0';
  signal s_i_data : std_logic_vector(31 downto 0);
  signal s_rd     : std_logic_vector(4 downto 0);
  signal s_rs     : std_logic_vector(4 downto 0);
  signal s_rt     : std_logic_vector(4 downto 0);
  signal s_w_en   : std_logic;
  signal s_out_1  : std_logic_vector(31 downto 0);
  signal s_out_2  : std_logic_vector(31 downto 0);

begin

  DUT: regFile 
  port map(i_data => s_i_data,
           rd     => s_rd,
           rs     => s_rs,
           rt     => s_rt,
           w_en   => s_w_en,
           RST    => RST,
           CLK    => CLK,
           out_1  => s_out_1,
           out_2  => s_out_2);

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

    -- Initialize everything
    RST      <= '1';
    s_i_data <= x"00000000";
    s_rd     <= "00000";
    s_rs     <= "00000";
    s_rt     <= "00000";
    s_w_en   <= '0';
    wait for cCLK_PER;
    assert(s_out_1 = x"00000000" and s_out_2 = x"00000000")
    report "failed reset" severity error;

    -- Test 1: writing to $0 does not change its value of 0x00000000
    RST      <= '0';
    s_i_data <= x"DEADBEEF";
    s_rd     <= "00000";
    s_rs     <= "00000";
    s_rt     <= "00000";
    s_w_en   <= '1';
    wait for cCLK_PER;
    assert(s_out_1 = x"00000000" and s_out_2 = x"00000000")
    report "failed write to $zero" severity error;

    -- Test 2: writing to a register with w_en on writes to it as expected
    RST      <= '0';
    s_i_data <= x"DEADBEEF";
    s_rd     <= "00001";
    s_rs     <= "00001";
    s_rt     <= "00000";
    s_w_en   <= '1';
    wait for cCLK_PER;
    assert(s_out_1 = x"DEADBEEF" and s_out_2 = x"00000000")
    report "failed write to $1" severity error;

    -- Test 3: writing to a register and reading a previously edited one
    RST      <= '0';
    s_i_data <= x"12345678";
    s_rd     <= "00010";
    s_rs     <= "00010";
    s_rt     <= "00001";
    s_w_en   <= '1';
    wait for cCLK_PER;
    assert(s_out_1 = x"12345678" and s_out_2 = x"DEADBEEF")
    report "failed to store previous data" severity error;

    -- Test 4: writing to a register with write enable off
    RST      <= '0';
    s_i_data <= x"C0FFEEEE";
    s_rd     <= "00010";
    s_rs     <= "00010";
    s_rt     <= "00001";
    s_w_en   <= '0';
    wait for cCLK_PER;
    assert(s_out_1 = x"12345678" and s_out_2 = x"DEADBEEF")
    report "failed to prevent write with write enable" severity error;

    wait;
  end process;
  
end behavior;
