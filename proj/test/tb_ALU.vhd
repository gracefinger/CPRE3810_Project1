-------------------------------------------------------------------------
-- Grace Finger
-- CPR E 3810 - Spring 2025
-- Project 1
-------------------------------------------------------------------------

-- tb_ALU.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains a testbench for the ALU for project 1.
--
-- NOTES:
-- 03/20/25 - Created
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity tb_ALU is
  generic(gCLK_HPER   : time    := 10 ns;
          DATA_WIDTH  : integer := 32);
end tb_ALU;

architecture behavior of tb_ALU is
  
  -- Calculate the clock period as twice the half-period
  constant cCLK_PER  : time := gCLK_HPER * 2;

  component ALU
    port(i_inputA       : in std_logic_vector(31 downto 0);
         i_inputB       : in std_logic_vector(31 downto 0);
         i_and          : in std_logic; 
         i_or           : in std_logic; 
         i_nor          : in std_logic; 
         i_xor          : in std_logic; 
         i_add          : in std_logic; 
         i_sub          : in std_logic; 
         i_sll          : in std_logic; 
         i_srl          : in std_logic; 
         i_sra          : in std_logic; 
         i_slt          : in std_logic; 
         i_beq          : in std_logic; 
         i_bne          : in std_logic; 
         i_lui          : in std_logic;
         i_lh           : in std_logic;
         i_lb           : in std_logic;
         --i_jr         : in std_logic; --is this necessary? --its not --great point, emmett
         --i_halt       : in std_logic;
         i_default      : in std_logic;
         i_shamt        : in std_logic_vector(4 downto 0);
         i_overflow     : in std_logic;
         o_branch       : out std_logic;
         o_output       : out std_logic_vector(31 downto 0);
         o_overflowOut  : out std_logic);
  end component;

  -- signals
  signal CLK, reset        : std_logic := '0';
  signal s_i_inputA        : std_logic_vector(31 downto 0);
  signal s_i_inputB        : std_logic_vector(31 downto 0);
  signal s_i_and           : std_logic;
  signal s_i_or            : std_logic;
  signal s_i_nor           : std_logic;
  signal s_i_xor           : std_logic;
  signal s_i_add           : std_logic;
  signal s_i_sub           : std_logic;
  signal s_i_sll           : std_logic;
  signal s_i_srl           : std_logic;
  signal s_i_sra           : std_logic;
  signal s_i_slt           : std_logic;
  signal s_i_beq           : std_logic;
  signal s_i_bne           : std_logic;
  signal s_i_lui           : std_logic;
  signal s_i_lh            : std_logic;
  signal s_i_lb            : std_logic;
  signal s_i_default       : std_logic;
  signal s_i_shamt         : std_logic_vector(4 downto 0);
  signal s_i_overflow      : std_logic;
  signal s_o_branch        : std_logic;
  signal s_o_output        : std_logic_vector(31 downto 0);
  signal s_o_overflowOut   : std_logic;

begin

  DUT: ALU 
  port map(i_inputA     => s_i_inputA,
           i_inputB     => s_i_inputB,
           i_and        => s_i_and,
           i_or         => s_i_or,
           i_nor        => s_i_nor,
           i_xor        => s_i_xor,
           i_add        => s_i_add,
           i_sub        => s_i_sub,
           i_sll        => s_i_sll,
           i_srl        => s_i_srl,
           i_sra        => s_i_sra,
           i_slt        => s_i_slt,
           i_beq        => s_i_beq,
           i_bne        => s_i_bne,
           i_lui        => s_i_lui,
           i_lh         => s_i_lh, 
           i_lb         => s_i_lb, 
           i_default    => s_i_default,
           i_shamt      => s_i_shamt,
           i_overflow   => s_i_overflow,
           o_branch     => s_o_branch,
           o_output     => s_o_output,
           o_overflowOut=> s_o_overflowOut);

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

    -- Test 1: AND
    s_i_inputA      <= x"F0F0F0F0";
    s_i_inputB      <= x"FFFF0000";
    s_i_and         <= '1';
    s_i_or          <= '0';
    s_i_nor         <= '0';
    s_i_xor         <= '0';
    s_i_add         <= '0';
    s_i_sub         <= '0';
    s_i_sll         <= '0';
    s_i_srl         <= '0';
    s_i_sra         <= '0';
    s_i_slt         <= '0';
    s_i_beq         <= '0';
    s_i_bne         <= '0';
    s_i_lui         <= '0';
    s_i_default     <= '0';
    s_i_shamt       <= "00000";
    s_i_overflow    <= '0';
    wait for cCLK_PER;
    assert(s_o_branch   = '0')
    report "failed AND Branch Flag" severity error;
    assert(s_o_overflowOut = '0')
    report "failed AND Overflow Flag" severity error;
    assert(s_o_output = x"F0F00000")
    report "failed AND Output" severity error;
    
    -- Test 2: OR
    s_i_inputA      <= x"FFFF0000";
    s_i_inputB      <= x"0000FFF0";
    s_i_and         <= '0';
    s_i_or          <= '1';
    s_i_nor         <= '0';
    s_i_xor         <= '0';
    s_i_add         <= '0';
    s_i_sub         <= '0';
    s_i_sll         <= '0';
    s_i_srl         <= '0';
    s_i_sra         <= '0';
    s_i_slt         <= '0';
    s_i_beq         <= '0';
    s_i_bne         <= '0';
    s_i_lui         <= '0';
    s_i_default     <= '0';
    s_i_shamt       <= "00000";
    s_i_overflow    <= '0';
    wait for cCLK_PER;
    assert(s_o_branch   = '0')
    report "failed OR Branch Flag" severity error;
    assert(s_o_overflowOut = '0')
    report "failed OR Overflow Flag" severity error;
    assert(s_o_output = x"FFFFFFF0")
    report "failed OR Output" severity error;

    -- Test 3: NOR
    s_i_inputA      <= x"F0F0F0F0";
    s_i_inputB      <= x"0F0F0000";
    s_i_and         <= '0';
    s_i_or          <= '0';
    s_i_nor         <= '1';
    s_i_xor         <= '0';
    s_i_add         <= '0';
    s_i_sub         <= '0';
    s_i_sll         <= '0';
    s_i_srl         <= '0';
    s_i_sra         <= '0';
    s_i_slt         <= '0';
    s_i_beq         <= '0';
    s_i_bne         <= '0';
    s_i_lui         <= '0';
    s_i_default     <= '0';
    s_i_shamt       <= "00000";
    s_i_overflow    <= '0';
    wait for cCLK_PER;
    assert(s_o_branch   = '0')
    report "failed NOR Branch Flag" severity error;
    assert(s_o_overflowOut = '0')
    report "failed NOR Overflow Flag" severity error;
    assert(s_o_output = x"00000F0F")
    report "failed NOR Output" severity error;

    -- Test 4: XOR
    s_i_inputA      <= x"FFFF0000";
    s_i_inputB      <= x"F0F0F0F0";
    s_i_and         <= '0';
    s_i_or          <= '0';
    s_i_nor         <= '0';
    s_i_xor         <= '1';
    s_i_add         <= '0';
    s_i_sub         <= '0';
    s_i_sll         <= '0';
    s_i_srl         <= '0';
    s_i_sra         <= '0';
    s_i_slt         <= '0';
    s_i_beq         <= '0';
    s_i_bne         <= '0';
    s_i_lui         <= '0';
    s_i_default     <= '0';
    s_i_shamt       <= "00000";
    s_i_overflow    <= '0';
    wait for cCLK_PER;
    assert(s_o_branch   = '0')
    report "failed XOR Branch Flag" severity error;
    assert(s_o_overflowOut = '0')
    report "failed XOR Overflow Flag" severity error;
    assert(s_o_output = x"0F0FF0F0")
    report "failed XOR Output" severity error;

    -- Test 5-1: Add With Overflow Detection - no overflow detected.
    s_i_inputA      <= x"00000001";
    s_i_inputB      <= x"00000002";
    s_i_and         <= '0';
    s_i_or          <= '0';
    s_i_nor         <= '0';
    s_i_xor         <= '0';
    s_i_add         <= '1';
    s_i_sub         <= '0';
    s_i_sll         <= '0';
    s_i_srl         <= '0';
    s_i_sra         <= '0';
    s_i_slt         <= '0';
    s_i_beq         <= '0';
    s_i_bne         <= '0';
    s_i_lui         <= '0';
    s_i_default     <= '0';
    s_i_shamt       <= "00000";
    s_i_overflow    <= '1';
    wait for cCLK_PER;
    assert(s_o_branch   = '0')
    report "failed Add detect ovfl No Ovfl Branch Flag" severity error;
    assert(s_o_overflowOut = '0')
    report "failed Add detect ovfl No Ovfl Overflow Flag" severity error;
    assert(s_o_output = x"00000003")
    report "failed Add detect ovfl No Ovfl Output" severity error;

    -- Test 5-2: Add With Overflow Detection - overflow detected.
    s_i_inputA      <= x"7FFFFFFF";
    s_i_inputB      <= x"00000001";
    s_i_and         <= '0';
    s_i_or          <= '0';
    s_i_nor         <= '0';
    s_i_xor         <= '0';
    s_i_add         <= '1';
    s_i_sub         <= '0';
    s_i_sll         <= '0';
    s_i_srl         <= '0';
    s_i_sra         <= '0';
    s_i_slt         <= '0';
    s_i_beq         <= '0';
    s_i_bne         <= '0';
    s_i_lui         <= '0';
    s_i_default     <= '0';
    s_i_shamt       <= "00000";
    s_i_overflow    <= '1';
    wait for cCLK_PER;
    assert(s_o_branch   = '0')
    report "failed Add detect ovfl w Ovfl Branch Flag" severity error;
    assert(s_o_overflowOut = '1')
    report "failed Add detect ovfl w Ovfl Overflow Flag" severity error;
    assert(s_o_output = x"80000000")
    report "failed Add detect ovfl w Ovfl Output" severity error;

    -- Test 5-3: Add Without Overflow Detection - overflow occurs but not detected.
    s_i_inputA      <= x"7FFFFFFF";
    s_i_inputB      <= x"00000001";
    s_i_and         <= '0';
    s_i_or          <= '0';
    s_i_nor         <= '0';
    s_i_xor         <= '0';
    s_i_add         <= '1';
    s_i_sub         <= '0';
    s_i_sll         <= '0';
    s_i_srl         <= '0';
    s_i_sra         <= '0';
    s_i_slt         <= '0';
    s_i_beq         <= '0';
    s_i_bne         <= '0';
    s_i_lui         <= '0';
    s_i_default     <= '0';
    s_i_shamt       <= "00000";
    s_i_overflow    <= '0';
    wait for cCLK_PER;
    assert(s_o_branch   = '0')
    report "failed Add no detect ovfl w Ovfl Branch Flag" severity error;
    assert(s_o_overflowOut = '0')
    report "failed Add no detect ovfl w Ovfl Overflow Flag" severity error;
    assert(s_o_output = x"80000000")
    report "failed Add no detect ovfl w Ovfl Output" severity error;

    -- Test 6-1: Sub With Overflow Detection - no overflow detected
    s_i_inputA      <= x"00000005";
    s_i_inputB      <= x"00000003";
    s_i_and         <= '0';
    s_i_or          <= '0';
    s_i_nor         <= '0';
    s_i_xor         <= '0';
    s_i_add         <= '0';
    s_i_sub         <= '1';
    s_i_sll         <= '0';
    s_i_srl         <= '0';
    s_i_sra         <= '0';
    s_i_slt         <= '0';
    s_i_beq         <= '0';
    s_i_bne         <= '0';
    s_i_lui         <= '0';
    s_i_default     <= '0';
    s_i_shamt       <= "00000";
    s_i_overflow    <= '1';
    wait for cCLK_PER;
    assert(s_o_branch   = '0')
    report "failed Sub detect ovfl No Ovfl Branch Flag" severity error;
    assert(s_o_overflowOut = '0')
    report "failed Sub detect ovfl No Ovfl Overflow Flag" severity error;
    assert(s_o_output = x"00000002")
    report "failed Sub detect ovfl No Ovfl Output" severity error;

    -- Test 6-2: Sub With Overflow Detection - overflow detected
    s_i_inputA      <= x"80000000";
    s_i_inputB      <= x"00000001";
    s_i_and         <= '0';
    s_i_or          <= '0';
    s_i_nor         <= '0';
    s_i_xor         <= '0';
    s_i_add         <= '0';
    s_i_sub         <= '1';
    s_i_sll         <= '0';
    s_i_srl         <= '0';
    s_i_sra         <= '0';
    s_i_slt         <= '0';
    s_i_beq         <= '0';
    s_i_bne         <= '0';
    s_i_lui         <= '0';
    s_i_default     <= '0';
    s_i_shamt       <= "00000";
    s_i_overflow    <= '1';
    wait for cCLK_PER;
    assert(s_o_branch   = '0')
    report "failed Sub detect ovfl Ovfl Branch Flag" severity error;
    assert(s_o_overflowOut = '1')
    report "failed Sub detect ovfl Ovfl Overflow Flag" severity error;
    assert(s_o_output = x"7FFFFFFF")
    report "failed Sub detect ovfl Ovfl Output" severity error;

    -- Test 6-3: Sub Without Overflow Detection - overflow occurs but not detected.
    s_i_inputA      <= x"80000000";
    s_i_inputB      <= x"00000001";
    s_i_and         <= '0';
    s_i_or          <= '0';
    s_i_nor         <= '0';
    s_i_xor         <= '0';
    s_i_add         <= '0';
    s_i_sub         <= '1';
    s_i_sll         <= '0';
    s_i_srl         <= '0';
    s_i_sra         <= '0';
    s_i_slt         <= '0';
    s_i_beq         <= '0';
    s_i_bne         <= '0';
    s_i_lui         <= '0';
    s_i_default     <= '0';
    s_i_shamt       <= "00000";
    s_i_overflow    <= '0';
    wait for cCLK_PER;
    assert(s_o_branch   = '0')
    report "failed Sub no detect ovfl Ovfl Branch Flag" severity error;
    assert(s_o_overflowOut = '0')
    report "failed Sub no detect ovfl Ovfl Overflow Flag" severity error;
    assert(s_o_output = x"7FFFFFFF")
    report "failed Sub no detect ovfl Ovfl Output" severity error;

    -- Test 7: sll
    s_i_inputA      <= x"00000001";
    s_i_inputB      <= x"00000000";
    s_i_and         <= '0';
    s_i_or          <= '0';
    s_i_nor         <= '0';
    s_i_xor         <= '0';
    s_i_add         <= '0';
    s_i_sub         <= '0';
    s_i_sll         <= '1';
    s_i_srl         <= '0';
    s_i_sra         <= '0';
    s_i_slt         <= '0';
    s_i_beq         <= '0';
    s_i_bne         <= '0';
    s_i_lui         <= '0';
    s_i_default     <= '0';
    s_i_shamt       <= "00100";
    s_i_overflow    <= '0';
    wait for cCLK_PER;
    assert(s_o_branch   = '0')
    report "failed sll Branch Flag" severity error;
    assert(s_o_overflowOut = '0')
    report "failed sll Overflow Flag" severity error;
    assert(s_o_output = x"00000010")
    report "failed sll Output" severity error;

    -- Test 8: srl
    s_i_inputA      <= x"10000000";
    s_i_inputB      <= x"00000000";
    s_i_and         <= '0';
    s_i_or          <= '0';
    s_i_nor         <= '0';
    s_i_xor         <= '0';
    s_i_add         <= '0';
    s_i_sub         <= '0';
    s_i_sll         <= '0';
    s_i_srl         <= '1';
    s_i_sra         <= '0';
    s_i_slt         <= '0';
    s_i_beq         <= '0';
    s_i_bne         <= '0';
    s_i_lui         <= '0';
    s_i_default     <= '0';
    s_i_shamt       <= "00100";
    s_i_overflow    <= '0';
    wait for cCLK_PER;
    assert(s_o_branch   = '0')
    report "failed srl Branch Flag" severity error;
    assert(s_o_overflowOut = '0')
    report "failed srl Overflow Flag" severity error;
    assert(s_o_output = x"01000000")
    report "failed srl Output" severity error;

    -- Test 9-1: sra sign bit is 1
    s_i_inputA      <= x"80000000";
    s_i_inputB      <= x"00000000";
    s_i_and         <= '0';
    s_i_or          <= '0';
    s_i_nor         <= '0';
    s_i_xor         <= '0';
    s_i_add         <= '0';
    s_i_sub         <= '0';
    s_i_sll         <= '0';
    s_i_srl         <= '0';
    s_i_sra         <= '1';
    s_i_slt         <= '0';
    s_i_beq         <= '0';
    s_i_bne         <= '0';
    s_i_lui         <= '0';
    s_i_default     <= '0';
    s_i_shamt       <= "00100";
    s_i_overflow    <= '0';
    wait for cCLK_PER;
    assert(s_o_branch   = '0')
    report "failed sra sign bit 1 Branch Flag" severity error;
    assert(s_o_overflowOut = '0')
    report "failed sra sign bit 1 Overflow Flag" severity error;
    assert(s_o_output = x"F8000000")
    report "failed sra sign bit 1 Output" severity error;

    -- Test 9-2: sra sign bit is 0
    s_i_inputA      <= x"00000008";
    s_i_inputB      <= x"00000000";
    s_i_and         <= '0';
    s_i_or          <= '0';
    s_i_nor         <= '0';
    s_i_xor         <= '0';
    s_i_add         <= '0';
    s_i_sub         <= '0';
    s_i_sll         <= '0';
    s_i_srl         <= '0';
    s_i_sra         <= '1';
    s_i_slt         <= '0';
    s_i_beq         <= '0';
    s_i_bne         <= '0';
    s_i_lui         <= '0';
    s_i_default     <= '0';
    s_i_shamt       <= "00100";
    s_i_overflow    <= '0';
    wait for cCLK_PER;
    assert(s_o_branch   = '0')
    report "failed sra sign bit 1 Branch Flag" severity error;
    assert(s_o_overflowOut = '0')
    report "failed sra sign bit 1 Overflow Flag" severity error;
    assert(s_o_output = x"00000000")
    report "failed sra sign bit 1 Output" severity error;

    -- Test 10-1: slt when true
    s_i_inputA      <= x"00000000";
    s_i_inputB      <= x"0000000A";
    s_i_and         <= '0';
    s_i_or          <= '0';
    s_i_nor         <= '0';
    s_i_xor         <= '0';
    s_i_add         <= '0';
    s_i_sub         <= '0';
    s_i_sll         <= '0';
    s_i_srl         <= '0';
    s_i_sra         <= '0';
    s_i_slt         <= '1';
    s_i_beq         <= '0';
    s_i_bne         <= '0';
    s_i_lui         <= '0';
    s_i_default     <= '0';
    s_i_shamt       <= "00000";
    s_i_overflow    <= '0';
    wait for cCLK_PER;
    assert(s_o_branch   = '0')
    report "failed slt true Branch Flag" severity error;
    assert(s_o_overflowOut = '0')
    report "failed slt true Overflow Flag" severity error;
    assert(s_o_output = x"00000001")
    report "failed slt true Output" severity error;

    -- Test 10-2: slt when false
    s_i_inputA      <= x"0000000A";
    s_i_inputB      <= x"00000000";
    s_i_and         <= '0';
    s_i_or          <= '0';
    s_i_nor         <= '0';
    s_i_xor         <= '0';
    s_i_add         <= '0';
    s_i_sub         <= '0';
    s_i_sll         <= '0';
    s_i_srl         <= '0';
    s_i_sra         <= '0';
    s_i_slt         <= '1';
    s_i_beq         <= '0';
    s_i_bne         <= '0';
    s_i_lui         <= '0';
    s_i_default     <= '0';
    s_i_shamt       <= "00000";
    s_i_overflow    <= '0';
    wait for cCLK_PER;
    assert(s_o_branch   = '0')
    report "failed slt false Branch Flag" severity error;
    assert(s_o_overflowOut = '0')
    report "failed slt false Overflow Flag" severity error;
    assert(s_o_output = x"00000000")
    report "failed slt false Output" severity error;

    -- Test 11-1: beq when equal
    s_i_inputA      <= x"0000000A";
    s_i_inputB      <= x"0000000A";
    s_i_and         <= '0';
    s_i_or          <= '0';
    s_i_nor         <= '0';
    s_i_xor         <= '0';
    s_i_add         <= '0';
    s_i_sub         <= '0';
    s_i_sll         <= '0';
    s_i_srl         <= '0';
    s_i_sra         <= '0';
    s_i_slt         <= '0';
    s_i_beq         <= '1';
    s_i_bne         <= '0';
    s_i_lui         <= '0';
    s_i_default     <= '0';
    s_i_shamt       <= "00000";
    s_i_overflow    <= '0';
    wait for cCLK_PER;
    assert(s_o_branch   = '1')
    report "failed beq when equal Branch Flag" severity error;
    assert(s_o_overflowOut = '0')
    report "failed beq when equal Overflow Flag" severity error;
    assert(s_o_output = x"00000000")
    report "failed beq when equal Output" severity error;

    -- Test 11-2: beq when unequal
    s_i_inputA      <= x"0000000A";
    s_i_inputB      <= x"00000005";
    s_i_and         <= '0';
    s_i_or          <= '0';
    s_i_nor         <= '0';
    s_i_xor         <= '0';
    s_i_add         <= '0';
    s_i_sub         <= '0';
    s_i_sll         <= '0';
    s_i_srl         <= '0';
    s_i_sra         <= '0';
    s_i_slt         <= '0';
    s_i_beq         <= '1';
    s_i_bne         <= '0';
    s_i_lui         <= '0';
    s_i_default     <= '0';
    s_i_shamt       <= "00000";
    s_i_overflow    <= '0';
    wait for cCLK_PER;
    assert(s_o_branch   = '0')
    report "failed beq when unequal Branch Flag" severity error;
    assert(s_o_overflowOut = '0')
    report "failed beq when unequal Overflow Flag" severity error;
    assert(s_o_output = x"00000005")
    report "failed beq when unequal Output" severity error;

    -- Test 12-1: bne when equal
    s_i_inputA      <= x"0000000A";
    s_i_inputB      <= x"0000000A";
    s_i_and         <= '0';
    s_i_or          <= '0';
    s_i_nor         <= '0';
    s_i_xor         <= '0';
    s_i_add         <= '0';
    s_i_sub         <= '0';
    s_i_sll         <= '0';
    s_i_srl         <= '0';
    s_i_sra         <= '0';
    s_i_slt         <= '0';
    s_i_beq         <= '0';
    s_i_bne         <= '1';
    s_i_lui         <= '0';
    s_i_default     <= '0';
    s_i_shamt       <= "00000";
    s_i_overflow    <= '0';
    wait for cCLK_PER;
    assert(s_o_branch   = '0')
    report "failed bne when equal Branch Flag" severity error;
    assert(s_o_overflowOut = '0')
    report "failed bne when equal Overflow Flag" severity error;
    assert(s_o_output = x"00000000")
    report "failed bne when equal Output" severity error;

    -- Test 12-2: bne when unequal
    s_i_inputA      <= x"0000000A";
    s_i_inputB      <= x"00000005";
    s_i_and         <= '0';
    s_i_or          <= '0';
    s_i_nor         <= '0';
    s_i_xor         <= '0';
    s_i_add         <= '0';
    s_i_sub         <= '0';
    s_i_sll         <= '0';
    s_i_srl         <= '0';
    s_i_sra         <= '0';
    s_i_slt         <= '0';
    s_i_beq         <= '0';
    s_i_bne         <= '1';
    s_i_lui         <= '0';
    s_i_default     <= '0';
    s_i_shamt       <= "00000";
    s_i_overflow    <= '0';
    wait for cCLK_PER;
    assert(s_o_branch   = '1')
    report "failed bne when unequal Branch Flag" severity error;
    assert(s_o_overflowOut = '0')
    report "failed bne when unequal Overflow Flag" severity error;
    assert(s_o_output = x"00000005")
    report "failed bne when unequal Output" severity error;

    -- Test 13: lui
    s_i_inputA      <= x"00000000"; --don't care
    s_i_inputB      <= x"00001001";
    s_i_and         <= '0';
    s_i_or          <= '0';
    s_i_nor         <= '0';
    s_i_xor         <= '0';
    s_i_add         <= '0';
    s_i_sub         <= '0';
    s_i_sll         <= '0';
    s_i_srl         <= '0';
    s_i_sra         <= '0';
    s_i_slt         <= '0';
    s_i_beq         <= '0';
    s_i_bne         <= '0';
    s_i_lui         <= '1';
    s_i_default     <= '0';
    s_i_shamt       <= "00000"; --don't care
    s_i_overflow    <= '0';
    wait for cCLK_PER;
    assert(s_o_branch   = '0')
    report "failed lui Branch Flag" severity error;
    assert(s_o_overflowOut = '0')
    report "failed lui Overflow Flag" severity error;
    assert(s_o_output = x"10010000")
    report "failed lui Output" severity error;

    -- Test 14: default
    s_i_inputA      <= x"12345678";
    s_i_inputB      <= x"87654321";
    s_i_and         <= '0';
    s_i_or          <= '0';
    s_i_nor         <= '0';
    s_i_xor         <= '0';
    s_i_add         <= '0';
    s_i_sub         <= '0';
    s_i_sll         <= '0';
    s_i_srl         <= '0';
    s_i_sra         <= '0';
    s_i_slt         <= '0';
    s_i_beq         <= '0';
    s_i_bne         <= '0';
    s_i_lui         <= '0';
    s_i_default     <= '1';
    s_i_shamt       <= "00000";
    s_i_overflow    <= '0';
    wait for cCLK_PER;
    assert(s_o_branch   = '0')
    report "failed default Branch Flag" severity error;
    assert(s_o_overflowOut = '0')
    report "failed default Overflow Flag" severity error;
    assert(s_o_output = x"00000000")
    report "failed default Output" severity error;

    wait;
  end process;
  
end behavior;
