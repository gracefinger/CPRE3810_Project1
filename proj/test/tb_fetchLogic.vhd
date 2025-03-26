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

    component fetchLogic is
        port(
             pc_input : in STD_LOGIC_VECTOR(31 downto 0);
             imem_input : in STD_LOGIC_VECTOR(31 downto 0);
             rData_input : in STD_LOGIC_VECTOR (31 downto 0);
             jump_input : in STD_LOGIC;
             jumpR_input : in STD_LOGIC;
             jumpAL_input : in STD_LOGIC;
             branch_input : in STD_LOGIC;
             ALUZero_input : in STD_LOGIC;
             pc_output : out STD_LOGIC_VECTOR (31 downto 0);
             pc4_output : out STD_LOGIC_VECTOR (31 downto 0));
    end component;

    signal CLK, RST : STD_LOGIC := '0';
    signal s_pcIN : STD_LOGIC_VECTOR(31 downto 0);
    signal s_imemIN : STD_LOGIC_VECTOR(31 downto 0);
    signal s_rdataIN : STD_LOGIC_VECTOR(31 downto 0);
    signal s_jumpIN : STD_LOGIC;
    signal s_jumprIN : STD_LOGIC;
    signal s_jumpalIN : STD_LOGIC;
    signal s_branchIN : STD_LOGIC;
    signal s_aluIN : STD_LOGIC;
    signal s_pcOUT : STD_LOGIC_VECTOR(31 downto 0);
    signal s_pc4OUT :  STD_LOGIC_VECTOR(31 downto 0);

begin

  DUT: fetchLogic
  port map(
           pc_input => s_pcIN,
           imem_input => s_imemIN,
           rData_input => s_rdataIN,
           jump_input => s_jumpIN,
           jumpR_input => s_jumprIN,
           jumpAL_input => s_jumpalIN,
           branch_input => s_branchIN,
           ALUZero_input => s_aluIN,
           pc_output => s_pcOUT,
           pc4_output => s_pc4OUT);

  P_CLK: process
  begin
    CLK <= '0';
    wait for gCLK_HPER;
    CLK <= '1';
    wait for gCLK_HPER;
  end process;

  P_TB: process
  begin

    --Test 1: Basic next instruction, PCout should be PCin + 4
    s_pcIN <= x"10000000";
    s_imemIN <= x"00000002";
    s_rdataIN <= x"00000000";
    s_jumpIN <= '0';
    s_jumprIN <= '0';
    s_jumpalIN <= '0';
    s_branchIN <= '1';
    s_aluIN <= '1';
    wait for cCLK_PER;
    assert(s_pcOUT = x"10000004")
    report "Test 1 failed: pcOUT wrong" severity error;
    assert(s_pc4OUT = x"00000000")
    report "Test 1 failed: pc4OUT wrong" severity error;

    --Test 1: Basic next instruction, PCout should be PCin + 4
    --s_pcIN <= x"10000000";
    --s_imemIN <= x"00000000";
    --s_rdataIN <= x"00000000";
    --s_jumpIN <= '0';
    --s_jumprIN <= '0';
    --s_jumpalIN <= '0';
    --s_branchIN <= '0';
    --s_aluIN <= '0';
    --wait for cCLK_PER;
    --assert(s_pcOUT = x"10000004")
    --report "Test 1 failed: pcOUT wrong" severity error;
    --assert(s_pc4OUT = x"00000000")
    --report "Test 1 failed: pc4OUT wrong" severity error;

    --Test 2: Jump instruction
    --s_pcIN <= x"10000000"; --1 up front to check getting PC(31 downto 28)
    --s_imemIN <= x"00000010"; --jump ahead 16 instructions
    --s_rdataIN <= x"00000000";
    --s_jumpIN <= '1';
    --s_jumprIN <= '0';
    --s_jumpalIN <= '0';
    --s_branchIN <= '0';
    --s_aluIN <= '0';
    --wait for cCLK_PER;
    --assert(s_pcOUT = x"10000040")
    --report "Test 2 failed: pcOUT wrong" severity error;
    --assert(s_pc4OUT = x"00000000")
    --report "Test 2 failed: pc4OUT wrong" severity error;

    --Test 3: Jump Register instruction
    --s_pcIN <= x"10000000"; --1 up front to check getting PC(31 downto 28)
    --s_imemIN <= x"00000000";
    --s_rdataIN <= x"10000040"; --jump ahead 16 instructions
    --s_jumpIN <= '0';
    --s_jumprIN <= '1';
    --s_jumpalIN <= '0';
    --s_branchIN <= '0';
    --s_aluIN <= '0';
    --wait for cCLK_PER;
    --assert(s_pcOUT = x"10000040")
    --report "Test 3 failed: pcOUT wrong" severity error;
    --assert(s_pc4OUT = x"00000000")
    --report "Test 3 failed: pc4OUT wrong" severity error;

    --Test 4: Jump and Link instruction
    --s_pcIN <= x"10000000"; --1 up front to check getting PC(31 downto 28)
    --s_imemIN <= x"00000010"; --jump ahead 16 instructions
    --s_rdataIN <= x"00000000";
    --s_jumpIN <= '0';
    --s_jumprIN <= '0';
    --s_jumpalIN <= '1';
    --s_branchIN <= '0';
    --s_aluIN <= '0';
    --wait for cCLK_PER;
    --assert(s_pcOUT = x"10000040")
    --report "Test 4 failed: pcOUT wrong" severity error;
    --assert(s_pc4OUT = x"10000004")
    --report "Test 4 failed: pc4OUT wrong" severity error;

    --Test 5: Branch if Equal instruction (Branching)
    --s_pcIN <= x"10000000"; --1 up front to check getting PC(31 downto 28)
    --s_imemIN <= x"00000010"; --jump ahead 16 instructions
    --s_rdataIN <= x"00000000";
    --s_jumpIN <= '0';
    --s_jumprIN <= '0';
    --s_jumpalIN <= '0';
    --s_branchIN <= '1';
    --s_aluIN <= '1';
    --wait for cCLK_PER;
    --assert(s_pcOUT = x"10000044")
    --report "Test 5 failed: pcOUT wrong" severity error;
    --assert(s_pc4OUT = x"00000000")
    --report "Test 5 failed: pc4OUT wrong" severity error;

    --Test 6: Branch if Equal instruction (Not branching)
    --s_pcIN <= x"10000000"; --1 up front to check getting PC(31 downto 28)
    --s_imemIN <= x"00000010"; --jump ahead 16 instructions
    --s_rdataIN <= x"00000000";
    --s_jumpIN <= '0';
    --s_jumprIN <= '0';
    --s_jumpalIN <= '0';
    --s_branchIN <= '1';
    --s_aluIN <= '0';
    --wait for cCLK_PER;
    --assert(s_pcOUT = x"10000004")
    --report "Test 6 failed: pcOUT wrong" severity error;
    --assert(s_pc4OUT = x"00000000")
    --report "Test 6 failed: pc4OUT wrong" severity error;

    --Test 7: Branch if Not Equal instruction (Branching)
    --s_pcIN <= x"10000000"; --1 up front to check getting PC(31 downto 28)
    --s_imemIN <= x"00000010"; --jump ahead 16 instructions
    --s_rdataIN <= x"00000000";
    --s_jumpIN <= '0';
    --s_jumprIN <= '0';
    --s_jumpalIN <= '0';
    --s_branchIN <= '1';
    --s_aluIN <= '1';
    --wait for cCLK_PER;
    --assert(s_pcOUT = x"10000044")
    --report "Test 7 failed: pcOUT wrong" severity error;
    --assert(s_pc4OUT = x"00000000")
    --report "Test 7 failed: pc4OUT wrong" severity error;

    --Test 8: Branch if Not Equal instruction (Not branching)
    --s_pcIN <= x"10000000"; --1 up front to check getting PC(31 downto 28)
    --s_imemIN <= x"00000010"; --jump ahead 16 instructions
    --s_rdataIN <= x"00000000";
    --s_jumpIN <= '0';
    --s_jumprIN <= '0';
    --s_jumpalIN <= '0';
    --s_branchIN <= '1';
    --s_aluIN <= '0';
    --wait for cCLK_PER;
    --assert(s_pcOUT = x"10000004")
    --report "Test 8 failed: pcOUT wrong" severity error;
    --assert(s_pc4OUT = x"00000000")
    --report "Test 8 failed: pc4OUT wrong" severity error;

    wait;
  end process;

end behavior;
