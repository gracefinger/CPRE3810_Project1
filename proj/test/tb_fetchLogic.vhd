-------------------------------------------------------------------------
-- Emmett Cortese
-- CPR E 3810 - Spring 2025
-------------------------------------------------------------------------

-- tb_fetchLogic.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains a testbench for fetch logic.
--
-- NOTES:
-- 03/09/25 - Created
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
--use work.mux_bus.all;

entity tb_fetchLogic is
    generic(gCLK_HPER : time := 10 ns;
            DATA_WIDTH : integer := 32);
end tb_fetchLogic;

architecture behavior of  tb_fetchLogic is
    constant cCLK_PER : time := gCLK_HPER * 2;

    component gracieFetch is
        port(
          i_PC        : in std_logic_vector(31 downto 0);
          i_j         : in std_logic;
          i_jal       : in std_logic;
          i_jr        : in std_logic;
          i_branch    : in std_logic;
          i_ALUBranch : in std_logic;
          i_rs        : in std_logic_vector(31 downto 0);
          i_instr     : in std_logic_vector(31 downto 0);
          i_ext_imm   : in std_logic_vector(31 downto 0);
          o_nextPC    : out std_logic_vector(31 downto 0);
          o_PCplus4   : out std_logic_vector(31 downto 0));
    end component;

    signal CLK, RST : STD_LOGIC := '0';
    signal s_pcIN : STD_LOGIC_VECTOR(31 downto 0);
    signal s_imemIN : STD_LOGIC_VECTOR(31 downto 0);
    signal s_rdataIN : STD_LOGIC_VECTOR(31 downto 0);
    signal s_extImmIN : STD_LOGIC_VECTOR(31 downto 0);
    signal s_jumpIN : STD_LOGIC;
    signal s_jumprIN : STD_LOGIC;
    signal s_jumpalIN : STD_LOGIC;
    signal s_branchIN : STD_LOGIC;
    signal s_aluIN : STD_LOGIC;
    signal s_pcOUT : STD_LOGIC_VECTOR(31 downto 0);
    signal s_pc4OUT :  STD_LOGIC_VECTOR(31 downto 0);

begin

  DUT: gracieFetch
  port map(
    i_PC => s_pcIN,
    i_instr => s_imemIN,
    i_ext_imm => s_extImmIN,
    i_rs => s_rdataIN,
    i_j => s_jumpIN,
    i_jr => s_jumprIN,
    i_jal => s_jumpalIN,
    i_branch => s_branchIN,
    i_ALUBranch => s_aluIN,
    o_nextPC => s_pcOUT,
    o_PCplus4 => s_pc4OUT);

  P_CLK: process
  begin
    CLK <= '0';
    wait for gCLK_HPER;
    CLK <= '1';
    wait for gCLK_HPER;
  end process;

  P_TB: process
  begin

    --Test 0: branch instruction that branches 2 instructions forward
    s_pcIN <= x"10000000";
    s_imemIN <= x"00000002";
    s_rdataIN <= x"00000000";
    s_extImmIN <= x"00000002";
    s_jumpIN <= '0';
    s_jumprIN <= '0';
    s_jumpalIN <= '0';
    s_branchIN <= '1';
    s_aluIN <= '1';
    wait for cCLK_PER;
    assert(s_pcOUT = x"1000000C")
    report "Test 0 failed: pcOUT wrong" severity error;
    assert(s_pc4OUT = x"10000004")
    report "Test 0 failed: pc4OUT wrong" severity error;

    --Test 1: branch instruction that does not branch and goes to PC+4
    s_pcIN <= x"10000000";
    s_imemIN <= x"00000002";
    s_rdataIN <= x"00000000";
    s_extImmIN <= x"00000002";
    s_jumpIN <= '0';
    s_jumprIN <= '0';
    s_jumpalIN <= '0';
    s_branchIN <= '1';
    s_aluIN <= '0';
    wait for cCLK_PER;
    assert(s_pcOUT = x"10000004")
    report "Test 1 failed: pcOUT wrong" severity error;
    assert(s_pc4OUT = x"10000004")
    report "Test 1 failed: pc4OUT wrong" severity error;

    --Test 2: branch instruction that branches 2 instructions backwards
    s_pcIN <= x"1000000C";
    s_imemIN <= x"00000000";
    s_rdataIN <= x"00000000";
    s_extImmIN <= x"FFFFFFFE"; -- negative 2 in binary
    s_jumpIN <= '0';
    s_jumprIN <= '0';
    s_jumpalIN <= '0';
    s_branchIN <= '1';
    s_aluIN <= '1';
    wait for cCLK_PER;
    assert(s_pcOUT = x"10000008")
    report "Test 2 failed: pcOUT wrong" severity error;
    assert(s_pc4OUT = x"10000010")
    report "Test 2 failed: pc4OUT wrong" severity error;

    --Test 3: jump instruction that jumps 2 instructions forwards
    s_pcIN <= x"10000000";
    s_imemIN <= x"00000002";
    s_rdataIN <= x"00000000";
    s_extImmIN <= x"00000000";
    s_jumpIN <= '1';
    s_jumprIN <= '0';
    s_jumpalIN <= '0';
    s_branchIN <= '0';
    s_aluIN <= '0';
    wait for cCLK_PER;
    assert(s_pcOUT = x"10000008")
    report "Test 3 failed: pcOUT wrong" severity error;
    assert(s_pc4OUT = x"10000004")
    report "Test 3 failed: pc4OUT wrong" severity error;

    --Test 4: jump instruction that jumps 2 instructions backwards
    s_pcIN <= x"10000008";
    s_imemIN <= x"10000000";
    s_rdataIN <= x"00000000";
    s_extImmIN <= x"00000000";
    s_jumpIN <= '1';
    s_jumprIN <= '0';
    s_jumpalIN <= '0';
    s_branchIN <= '0';
    s_aluIN <= '0';
    wait for cCLK_PER;
    assert(s_pcOUT = x"10000000")
    report "Test 4 failed: pcOUT wrong" severity error;
    assert(s_pc4OUT = x"1000000C")
    report "Test 4 failed: pc4OUT wrong" severity error;

    --Test 5: jump register that jumps 2 instructions forwards from register mem
    s_pcIN <= x"10000000";
    s_imemIN <= x"00000000";
    s_rdataIN <= x"10000008";
    s_extImmIN <= x"00000000";
    s_jumpIN <= '0';
    s_jumprIN <= '1';
    s_jumpalIN <= '0';
    s_branchIN <= '0';
    s_aluIN <= '0';
    wait for cCLK_PER;
    assert(s_pcOUT = x"10000008")
    report "Test 5 failed: pcOUT wrong" severity error;
    assert(s_pc4OUT = x"10000004")
    report "Test 5 failed: pc4OUT wrong" severity error;

    --Test 6: jump register that jumps 2 instructions backwards from register mem
    s_pcIN <= x"10000008";
    s_imemIN <= x"00000000";
    s_rdataIN <= x"10000000";
    s_extImmIN <= x"00000000";
    s_jumpIN <= '0';
    s_jumprIN <= '1';
    s_jumpalIN <= '0';
    s_branchIN <= '0';
    s_aluIN <= '0';
    wait for cCLK_PER;
    assert(s_pcOUT = x"10000000")
    report "Test 6 failed: pcOUT wrong" severity error;
    assert(s_pc4OUT = x"1000000C")
    report "Test 6 failed: pc4OUT wrong" severity error;

    --Test 7: jump and link instruction that jumps forward 2 instructions and stores PC+4 address into register 31
    s_pcIN <= x"10000000";
    s_imemIN <= x"00000002";
    s_rdataIN <= x"00000000";
    s_extImmIN <= x"00000000";
    s_jumpIN <= '0';
    s_jumprIN <= '0';
    s_jumpalIN <= '1';
    s_branchIN <= '0';
    s_aluIN <= '0';
    wait for cCLK_PER;
    assert(s_pcOUT = x"10000008")
    report "Test 7 failed: pcOUT wrong" severity error;
    assert(s_pc4OUT = x"10000004")
    report "Test 7 failed: pc4OUT wrong" severity error;

    --Test 8: jump and link instruction that jumps backward 2 instructions and stores PC+4 address into register 31
    s_pcIN <= x"10000008";
    s_imemIN <= x"10000000";
    s_rdataIN <= x"00000000";
    s_extImmIN <= x"00000000";
    s_jumpIN <= '1';
    s_jumprIN <= '0';
    s_jumpalIN <= '0';
    s_branchIN <= '0';
    s_aluIN <= '0';
    wait for cCLK_PER;
    assert(s_pcOUT = x"10000000")
    report "Test 8 failed: pcOUT wrong" severity error;
    assert(s_pc4OUT = x"1000000C")
    report "Test 8 failed: pc4OUT wrong" severity error;

    --Test 9: normal instruction that proceeds to PC+4
    s_pcIN <= x"10000000";
    s_imemIN <= x"00000000";
    s_rdataIN <= x"00000000";
    s_extImmIN <= x"00000000";
    s_jumpIN <= '0';
    s_jumprIN <= '0';
    s_jumpalIN <= '0';
    s_branchIN <= '0';
    s_aluIN <= '0';
    wait for cCLK_PER;
    assert(s_pcOUT = x"10000004")
    report "Test 9 failed: pcOUT wrong" severity error;
    assert(s_pc4OUT = x"10000004")
    report "Test 9 failed: pc4OUT wrong" severity error;

    wait;
  end process;

end behavior;
