-------------------------------------------------------------------------
-- Grace Finger
-- CPR E 3810 - Spring 2025
-- Lab 2
-------------------------------------------------------------------------

-- tb_controlUnit.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains a testbench for the MIPS Processor control unit.
--
-- NOTES:
-- 03/10/25 - Created
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity tb_controlUnit is
    generic(gCLK_HPER   : time    := 10 ns;
            DATA_WIDTH  : integer := 32);
end tb_controlUnit;

architecture behavior of tb_controlUnit is
    -- Calculate the clock period as twice the half-period
  constant cCLK_PER  : time := gCLK_HPER * 2;

  component controlUnit
    port(i_opcode       : in std_logic_vector(5 downto 0);
         i_funct        : in std_logic_vector(5 downto 0);
         o_ALUControl   : out std_logic_vector(3 downto 0);
         o_ALUSrc       : out std_logic;
         o_MemtoReg     : out std_logic;
         o_DMemWrite    : out std_logic;
         o_DMemRead     : out std_logic;
         o_RegWrite     : out std_logic;
         o_RegDst       : out std_logic;
         o_Overflow     : out std_logic;
         o_ExtImm       : out std_logic;
         o_JumpAndLink  : out std_logic;
         o_Jump         : out std_logic;
         o_JumpReg      : out std_logic;
         o_Branch       : out std_logic;
         o_Halt         : out std_logic);
  end component;

  -- signals
  signal CLK, RST         : std_logic := '0';
  signal s_i_opcode       : std_logic_vector(5 downto 0);
  signal s_i_funct        : std_logic_vector(5 downto 0);
  signal s_o_ALUControl   : std_logic_vector(3 downto 0);
  signal s_o_ALUSrc       : std_logic;
  signal s_o_MemtoReg     : std_logic;
  signal s_o_DMemWrite    : std_logic;
  signal s_o_DMemRead     : std_logic;
  signal s_o_RegWrite     : std_logic;
  signal s_o_RegDst       : std_logic;
  signal s_o_Overflow     : std_logic;
  signal s_o_ExtImm       : std_logic;
  signal s_o_JumpAndLink  : std_logic;
  signal s_o_Jump         : std_logic;
  signal s_o_JumpReg      : std_logic;
  signal s_o_Branch       : std_logic;
  signal s_o_Halt         : std_logic;

begin

  DUT: controlUnit 
  port map(i_opcode      => s_i_opcode, 
           i_funct       => s_i_funct, 
           o_ALUControl  => s_o_ALUControl,
           o_ALUSrc      => s_o_ALUSrc,
           o_MemtoReg    => s_o_MemtoReg,
           o_DMemWrite   => s_o_DMemWrite,
           o_DMemRead    => s_o_DMemRead,
           o_RegWrite    => s_o_RegWrite,
           o_RegDst      => s_o_RegDst,
           o_Overflow    => s_o_Overflow,
           o_ExtImm      => s_o_ExtImm,
           o_JumpAndLink => s_o_JumpAndLink,
           o_Jump        => s_o_Jump,
           o_JumpReg     => s_o_JumpReg,
           o_Branch      => s_o_Branch,
           o_Halt        => s_o_Halt);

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

    -- Test Case 1: add
    s_i_opcode <= "000000";
    s_i_funct  <= "100000";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "0100")
    report "incorrect add ALU Control" severity error;
    assert(s_o_ALUSrc = '0')
    report "incorrect add ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect add MemtoReg" severity error;
    assert(s_o_DMemWrite = '0')
    report "incorrect add DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect add DMemRead" severity error;
    assert(s_o_RegWrite = '1')
    report "incorrect add RegWrite" severity error;
    assert(s_o_RegDst = '1')
    report "incorrect add RegDst" severity error;
    assert(s_o_Overflow = '1')
    report "incorrect add Overflow" severity error;
    assert(s_o_ExtImm = '0')
    report "incorrect add ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect add JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect add Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect add JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect add Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect add Branch" severity error;

    -- Test Case 2: addu
    s_i_opcode <= "000000";
    s_i_funct  <= "100001";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "0100")
    report "incorrect addu ALU Control" severity error;
    assert(s_o_ALUSrc = '0')
    report "incorrect addu ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect addu MemtoReg" severity error;
    assert(s_o_DMemWrite = '0')
    report "incorrect addu DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect addu DMemRead" severity error;
    assert(s_o_RegWrite = '1')
    report "incorrect addu RegWrite" severity error;
    assert(s_o_RegDst = '1')
    report "incorrect addu RegDst" severity error;
    assert(s_o_Overflow = '0')
    report "incorrect addu Overflow" severity error;
    assert(s_o_ExtImm = '0')
    report "incorrect addu ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect addu JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect addu Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect addu JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect addu Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect addu Branch" severity error;

    -- Test Case 3: and
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 4: nor
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 5: xor
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 6: or
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 7: slt
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 8: sll
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 9: srl
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 10: sra
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 12: sub
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 13: subu
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 14: jr
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 15: sllv
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 16: srlv
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 17: srav
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 18: addi
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 19: addiu
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 20: andi
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 21: lui
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 22: lw
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 23: xori
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 24: ori
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 25: slti
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 26: sw
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 27: beq
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 28: bne
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 29: jump
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 30: jal
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 31: lb
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 32: lh
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 33: lbu
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;

    -- Test Case 34: lhu
    s_i_opcode <= "";
    s_i_funct  <= "";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "")
    report "incorrect  ALU Control" severity error;
    assert(s_o_ALUSrc = '')
    report "incorrect  ALU Source" severity error;
    assert(s_o_MemtoReg = '')
    report "incorrect  MemtoReg" severity error;
    assert(s_o_DMemWrite = '')
    report "incorrect  DMemWrite" severity error;
    assert(s_o_DMemRead = '')
    report "incorrect  DMemRead" severity error;
    assert(s_o_RegWrite = '')
    report "incorrect  RegWrite" severity error;
    assert(s_o_RegDst = '')
    report "incorrect  RegDst" severity error;
    assert(s_o_Overflow = '')
    report "incorrect  Overflow" severity error;
    assert(s_o_ExtImm = '')
    report "incorrect  ExtImm" severity error;
    assert(s_o_JumpAndLink = '')
    report "incorrect  JumpAndLink" severity error;
    assert(s_o_Jump = '')
    report "incorrect  Jump" severity error;
    assert(s_o_JumpReg = '')
    report "incorrect  JumpReg" severity error;
    assert(s_o_Halt = '')
    report "incorrect  Halt" severity error;
    assert(s_o_Branch = '')
    report "incorrect  Branch" severity error;
    
    wait;
  end process;
  
end behavior;