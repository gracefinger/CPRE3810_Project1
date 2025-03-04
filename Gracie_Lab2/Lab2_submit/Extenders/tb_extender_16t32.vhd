-------------------------------------------------------------------------
-- Grace Finger
-- CPR E 3810 - Spring 2025
-- Lab 2
-------------------------------------------------------------------------

-- extender_16t32.vhd

-------------------------------------------------------------------------
-- DESCRIPTION: This file contains a test bench of a MIPS 16-bit 
-- to 32-bit extender with control for zero or sign extension.
--
-- NOTES:
-- 02/17/25 - Created
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity tb_extender_16t32 is
    generic(gCLK_HPER   : time    := 10 ns);
end tb_extender_16t32;

architecture behavior of tb_extender_16t32 is
    constant cCLK_PER  : time := gCLK_HPER * 2;

    component extender_16t32
        port(imm      : in std_logic_vector(15 downto 0);
             ctrl     : in std_logic;
             ext_imm  : out std_logic_vector(31 downto 0));
    end component;

    signal CLK          : std_logic := '0';
    signal s_imm        : std_logic_vector(15 downto 0);
    signal s_ctrl       : std_logic;
    signal s_ext_imm    : std_logic_vector(31 downto 0);

begin

    ext: extender_16t32
    port MAP(imm        => s_imm,
             ctrl       => s_ctrl,
             ext_imm    => s_ext_imm);

    P_CLK: process
    begin
      CLK <= '0';
      wait for gCLK_HPER;
      CLK <= '1';
      wait for gCLK_HPER;
    end process;

    P_TB: process
    begin

        s_imm   <= x"1234";
        s_ctrl  <= '0';
        wait for cCLK_PER;
        assert(s_ext_imm = x"00001234")
        report "failed zero extend leading 0" severity error;

        s_imm   <= x"1234";
        s_ctrl  <= '1';
        wait for cCLK_PER;
        assert(s_ext_imm = x"00001234")
        report "failed sign extend 0" severity error;

        s_imm   <= x"F000";
        s_ctrl  <= '0';
        wait for cCLK_PER;
        assert(s_ext_imm = x"0000F000")
        report "failed zero extend leading 1" severity error;

        s_imm   <= x"F000";
        s_ctrl  <= '1';
        wait for cCLK_PER;
        assert(s_ext_imm = x"FFFFF000")
        report "failed sign extend 1" severity error;

        wait;
  end process;
  
end behavior;