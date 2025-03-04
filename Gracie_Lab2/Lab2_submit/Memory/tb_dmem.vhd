-------------------------------------------------------------------------
-- Grace Finger
-- CPR E 3810 - Spring 2025
-- Lab 2
-------------------------------------------------------------------------

-- tb_dmem.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains a testbench for data memory.
--
-- NOTES:
-- 02/16/25 - Created
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity tb_dmem is
    generic(gCLK_HPER   : time    := 10 ns;
            DATA_WIDTH  : integer := 32);
end tb_dmem;

architecture behavior of tb_dmem is
    -- Calculate the clock period as twice the half-period
  constant cCLK_PER  : time := gCLK_HPER * 2;

  component mem
    generic 
        (
            DATA_WIDTH : natural := 32;
            ADDR_WIDTH : natural := 10
        );
    
        port 
        (
            clk		: in std_logic;
            addr	: in std_logic_vector((ADDR_WIDTH-1) downto 0);
            data	: in std_logic_vector((DATA_WIDTH-1) downto 0);
            we		: in std_logic := '1';
            q		  : out std_logic_vector((DATA_WIDTH -1) downto 0)
        );
  end component;

  -- signals
  signal CLK	      : std_logic := '0';
  signal s_addr     : std_logic_vector((10-1) downto 0);
  signal s_data     : std_logic_vector((DATA_WIDTH-1) downto 0);
  signal s_we	      : std_logic := '1';
  signal s_q	      : std_logic_vector((DATA_WIDTH -1) downto 0);

begin

  dmem: mem 
  port map(clk	   => CLK, 
           addr    => s_addr,
           data    => s_data,
           we	     => s_we, 
           q       => s_q);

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

    -- Read initial ten values in memory
    -- Store said values to memory starting at 0x100 consecutively

    -- Mem Location 0 ---------------------------------
    -- load
    s_addr  <= "0000000000";
    s_data  <= x"00000000";
    s_we    <= '0';
    wait for cCLK_PER;
    assert(s_q = x"FFFFFFFF")
    report "failed read addr 0000000000" severity error;

    -- store
    s_addr  <= "0100000000";
    s_data  <= s_q;
    s_we    <= '1';
    wait for cCLK_PER;
    assert(s_q = x"FFFFFFFF")
    report "failed write addr 0100000000" severity error;

    -- Mem Location 1 ---------------------------------
    -- load
    s_addr  <= "0000000001";
    s_data  <= x"00000000";
    s_we    <= '0';
    wait for cCLK_PER;
    assert(s_q = x"00000002")
    report "failed read addr 0000000001" severity error;

    -- store
    s_addr  <= "0100000001";
    s_data  <= s_q;
    s_we    <= '1';
    wait for cCLK_PER;
    assert(s_q = x"00000002")
    report "failed write addr 0100000001" severity error;

    -- Mem Location 2 ---------------------------------
    -- load
    s_addr  <= "0000000010";  -- new address
    s_data  <= x"00000000";
    s_we    <= '0';
    wait for cCLK_PER;
    assert(s_q = x"FFFFFFFD") -- new value
    report "failed read addr 0000000010" severity error;

    -- store
    s_addr  <= "0100000010";  -- new address
    s_data  <= s_q;
    s_we    <= '1';
    wait for cCLK_PER;
    assert(s_q = x"FFFFFFFD") -- new value
    report "failed write addr 0100000010" severity error;

    -- Mem Location 3 ---------------------------------
    -- load
    s_addr  <= "0000000011";  -- new address
    s_data  <= x"00000000";
    s_we    <= '0';
    wait for cCLK_PER;
    assert(s_q = x"00000004") -- new value
    report "failed read addr 0000000011" severity error; 

    -- store
    s_addr  <= "0100000011";  -- new address
    s_data  <= s_q;
    s_we    <= '1';
    wait for cCLK_PER;
    assert(s_q = x"00000004") -- new value
    report "failed write addr 0100000011" severity error;

    -- Mem Location 4 ---------------------------------
    -- load
    s_addr  <= "0000000100";  -- new address
    s_data  <= x"00000000";
    s_we    <= '0';
    wait for cCLK_PER;
    assert(s_q = x"00000005") -- new value
    report "failed read addr 0000000100" severity error; 

    -- store
    s_addr  <= "0100000100";  -- new address
    s_data  <= s_q;
    s_we    <= '1';
    wait for cCLK_PER;
    assert(s_q = x"00000005") -- new value
    report "failed write addr 0100000100" severity error;

    -- Mem Location 5 ---------------------------------
    -- load
    s_addr  <= "0000000101";  -- new address
    s_data  <= x"00000000";
    s_we    <= '0';
    wait for cCLK_PER;
    assert(s_q = x"00000006") -- new value
    report "failed read addr 0000000101" severity error; 

    -- store
    s_addr  <= "0100000101";  -- new address
    s_data  <= s_q;
    s_we    <= '1';
    wait for cCLK_PER;
    assert(s_q = x"00000006") -- new value
    report "failed write addr 0100000101" severity error;

    -- Mem Location 6 ---------------------------------
    -- load
    s_addr  <= "0000000110";  -- new address
    s_data  <= x"00000000";
    s_we    <= '0';
    wait for cCLK_PER;
    assert(s_q = x"FFFFFFF9") -- new value
    report "failed read addr 0000000110" severity error; 

    -- store
    s_addr  <= "0100000110";  -- new address
    s_data  <= s_q;
    s_we    <= '1';
    wait for cCLK_PER;
    assert(s_q = x"FFFFFFF9") -- new value
    report "failed write addr 0100000110" severity error;

    -- Mem Location 7 ---------------------------------
    -- load
    s_addr  <= "0000000111";  -- new address
    s_data  <= x"00000000";
    s_we    <= '0';
    wait for cCLK_PER;
    assert(s_q = x"FFFFFFF8") -- new value
    report "failed read addr 0000000111" severity error; 

    -- store
    s_addr  <= "0100000111";  -- new address
    s_data  <= s_q;
    s_we    <= '1';
    wait for cCLK_PER;
    assert(s_q = x"FFFFFFF8") -- new value
    report "failed write addr 0100000111" severity error;

    -- Mem Location 8 ---------------------------------
    -- load
    s_addr  <= "0000001000";  -- new address
    s_data  <= x"00000000";
    s_we    <= '0';
    wait for cCLK_PER;
    assert(s_q = x"00000009") -- new value
    report "failed read addr 0000001000" severity error; 

    -- store
    s_addr  <= "0100001000";  -- new address
    s_data  <= s_q;
    s_we    <= '1';
    wait for cCLK_PER;
    assert(s_q = x"00000009") -- new value
    report "failed write addr 0100001000" severity error;

    -- Mem Location 9 ---------------------------------
    -- load
    s_addr  <= "0000001001";  -- new address
    s_data  <= x"00000000";
    s_we    <= '0';
    wait for cCLK_PER;
    assert(s_q = x"FFFFFFF6") -- new value
    report "failed read addr 0000001001" severity error; 

    -- store
    s_addr  <= "0100001001";  -- new address
    s_data  <= s_q;
    s_we    <= '1';
    wait for cCLK_PER;
    assert(s_q = x"FFFFFFF6") -- new value
    report "failed write addr 0100001001" severity error;

    -- Reads those new values back

    -- Location 0x100
    s_addr  <= "0100000000";  -- new address
    s_data  <= x"00000000";
    s_we    <= '0';
    wait for cCLK_PER;
    assert(s_q = x"FFFFFFFF") -- new value
    report "failed read addr 0100000000" severity error; 

    -- Location 0x101
    s_addr  <= "0100000001";  -- new address
    s_data  <= x"00000000";
    s_we    <= '0';
    wait for cCLK_PER;
    assert(s_q = x"00000002") -- new value
    report "failed read addr 0100000001" severity error; 

    -- Location 0x102
    s_addr  <= "0100000010";  -- new address
    s_data  <= x"00000000";
    s_we    <= '0';
    wait for cCLK_PER;
    assert(s_q = x"FFFFFFFD") -- new value
    report "failed read addr 0100000010" severity error; 

    -- Location 0x103
    s_addr  <= "0100000011";  -- new address
    s_data  <= x"00000000";
    s_we    <= '0';
    wait for cCLK_PER;
    assert(s_q = x"00000004") -- new value
    report "failed read addr 0100000011" severity error; 

    -- Location 0x104
    s_addr  <= "0100000100";  -- new address
    s_data  <= x"00000000";
    s_we    <= '0';
    wait for cCLK_PER;
    assert(s_q = x"00000005") -- new value
    report "failed read addr 0100000100" severity error; 

    -- Location 0x105
    s_addr  <= "0100000101";  -- new address
    s_data  <= x"00000000";
    s_we    <= '0';
    wait for cCLK_PER;
    assert(s_q = x"00000006") -- new value
    report "failed read addr 0100000101" severity error; 

    -- Location 0x106
    s_addr  <= "0100000110";  -- new address
    s_data  <= x"00000000";
    s_we    <= '0';
    wait for cCLK_PER;
    assert(s_q = x"FFFFFFF9") -- new value
    report "failed read addr 0100000110" severity error; 

    -- Location 0x107
    s_addr  <= "0100000111";  -- new address
    s_data  <= x"00000000";
    s_we    <= '0';
    wait for cCLK_PER;
    assert(s_q = x"FFFFFFF8") -- new value
    report "failed read addr 0100000111" severity error; 

    -- Location 0x108
    s_addr  <= "0100001000";  -- new address
    s_data  <= x"00000000";
    s_we    <= '0';
    wait for cCLK_PER;
    assert(s_q = x"00000009") -- new value
    report "failed read addr 0100001000" severity error; 

    -- Location 0x109
    s_addr  <= "0100001001";  -- new address
    s_data  <= x"00000000";
    s_we    <= '0';
    wait for cCLK_PER;
    assert(s_q = x"FFFFFFF6") -- new value
    report "failed read addr 0100001001" severity error; 

    wait;
  end process;
  
end behavior;