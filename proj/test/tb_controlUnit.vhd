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
         o_DMemWr       : out std_logic;
         o_DMemRead     : out std_logic;
         o_RegWr        : out std_logic;
         o_RegDst       : out std_logic;
         o_Overflow     : out std_logic;
         o_ExtImm       : out std_logic;
         o_JumpAndLink  : out std_logic;
         o_Jump         : out std_logic;
         o_JumpReg      : out std_logic;
         o_Branch       : out std_logic;
         o_Halt         : out std_logic;
         o_ShiftVar     : out std_logic;
         o_Shift        : out std_logic;
         o_Signed       : out std_logic;
         o_lb           : out std_logic;
         o_lh           : out std_logic);
  end component;

  -- signals
  signal CLK, RST         : std_logic := '0';
  signal s_i_opcode       : std_logic_vector(5 downto 0);
  signal s_i_funct        : std_logic_vector(5 downto 0);
  signal s_o_ALUControl   : std_logic_vector(3 downto 0);
  signal s_o_ALUSrc       : std_logic;
  signal s_o_MemtoReg     : std_logic;
  signal s_o_DMemWr       : std_logic;
  signal s_o_DMemRead     : std_logic;
  signal s_o_RegWr        : std_logic;
  signal s_o_RegDst       : std_logic;
  signal s_o_Overflow     : std_logic;
  signal s_o_ExtImm       : std_logic;
  signal s_o_JumpAndLink  : std_logic;
  signal s_o_Jump         : std_logic;
  signal s_o_JumpReg      : std_logic;
  signal s_o_Branch       : std_logic;
  signal s_o_Halt         : std_logic;
  signal s_o_ShiftVar     : std_logic;
  signal s_o_Shift        : std_logic;
  signal s_o_Signed       : std_logic;
  signal s_o_lb           : std_logic;
  signal s_o_lh           : std_logic;

begin

  DUT: controlUnit 
  port map(i_opcode      => s_i_opcode, 
           i_funct       => s_i_funct, 
           o_ALUControl  => s_o_ALUControl,
           o_ALUSrc      => s_o_ALUSrc,
           o_MemtoReg    => s_o_MemtoReg,
           o_DMemWr      => s_o_DMemWr   ,
           o_DMemRead    => s_o_DMemRead,
           o_RegWr       => s_o_RegWr   ,
           o_RegDst      => s_o_RegDst,
           o_Overflow    => s_o_Overflow,
           o_ExtImm      => s_o_ExtImm,
           o_JumpAndLink => s_o_JumpAndLink,
           o_Jump        => s_o_Jump,
           o_JumpReg     => s_o_JumpReg,
           o_Branch      => s_o_Branch,
           o_Halt        => s_o_Halt,
           o_Shift       => s_o_Shift,
           o_ShiftVar    => s_o_ShiftVar,
           o_Signed      => s_o_Signed,
           o_lb          => s_o_lb,
           o_lh          => s_o_lh);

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
    assert(s_o_DMemWr    = '0')
    report "incorrect add DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect add DMemRead" severity error;
    assert(s_o_RegWr    = '1')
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
    assert(s_o_Shift = '0')
    report "incorrect add Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect add ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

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
    assert(s_o_DMemWr    = '0')
    report "incorrect addu DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect addu DMemRead" severity error;
    assert(s_o_RegWr    = '1')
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
    assert(s_o_Shift = '0')
    report "incorrect add Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect add ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 3: and
    s_i_opcode <= "000000";
    s_i_funct  <= "100100";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "0000")
    report "incorrect and ALU Control" severity error;
    assert(s_o_ALUSrc = '0')
    report "incorrect and ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect and MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect and DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect and DMemRead" severity error;
    assert(s_o_RegWr    = '1')
    report "incorrect and RegWrite" severity error;
    assert(s_o_RegDst = '1')
    report "incorrect and RegDst" severity error;
    assert(s_o_Overflow =  '0')
    report "incorrect and Overflow" severity error;
    assert(s_o_ExtImm = '0')
    report "incorrect and ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect and JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect and Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect and JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect and Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect and Branch" severity error;
    assert(s_o_Shift = '0')
    report "incorrect add Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect add ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 4: nor
    s_i_opcode <= "000000";
    s_i_funct  <= "100111";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "0010")
    report "incorrect nor ALU Control" severity error;
    assert(s_o_ALUSrc = '0')
    report "incorrect nor ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect nor MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect nor DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect nor DMemRead" severity error;
    assert(s_o_RegWr    = '1')
    report "incorrect nor RegWrite" severity error;
    assert(s_o_RegDst = '1')
    report "incorrect nor RegDst" severity error;
    assert(s_o_Overflow =  '0')
    report "incorrect nor Overflow" severity error;
    assert(s_o_ExtImm = '0')
    report "incorrect nor ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect nor JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect nor Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect nor JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect nor Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect nor Branch" severity error;
    assert(s_o_Shift = '0')
    report "incorrect add Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect add ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 5: xor
    s_i_opcode <= "000000";
    s_i_funct  <= "100110";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "0011")
    report "incorrect xor ALU Control" severity error;
    assert(s_o_ALUSrc = '0')
    report "incorrect xor ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect xor MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect xor DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect xor DMemRead" severity error;
    assert(s_o_RegWr    = '1')
    report "incorrect xor RegWrite" severity error;
    assert(s_o_RegDst = '1')
    report "incorrect xor RegDst" severity error;
    assert(s_o_Overflow =  '0')
    report "incorrect xor Overflow" severity error;
    assert(s_o_ExtImm = '0')
    report "incorrect xor ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect xor JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect xor Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect xor JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect xor Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect xor Branch" severity error;
    assert(s_o_Shift = '0')
    report "incorrect add Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect add ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 6: or
    s_i_opcode <= "000000";
    s_i_funct  <= "100101";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "0001")
    report "incorrect or ALU Control" severity error;
    assert(s_o_ALUSrc = '0')
    report "incorrect or ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect or MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect or DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect or DMemRead" severity error;
    assert(s_o_RegWr    = '1')
    report "incorrect or RegWrite" severity error;
    assert(s_o_RegDst = '1')
    report "incorrect or RegDst" severity error;
    assert(s_o_Overflow  = '0')
    report "incorrect or Overflow" severity error;
    assert(s_o_ExtImm = '0')
    report "incorrect or ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect or JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect or Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect or JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect or Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect or Branch" severity error;
    assert(s_o_Shift = '0')
    report "incorrect add Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect add ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 7: slt
    s_i_opcode <= "000000";
    s_i_funct  <= "101010";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "1001")
    report "incorrect slt ALU Control" severity error;
    assert(s_o_ALUSrc = '0')
    report "incorrect slt ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect slt MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect slt DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect slt DMemRead" severity error;
    assert(s_o_RegWr    = '1')
    report "incorrect slt RegWrite" severity error;
    assert(s_o_RegDst = '1')
    report "incorrect slt RegDst" severity error;
    assert(s_o_Overflow  = '0')
    report "incorrect slt Overflow" severity error;
    assert(s_o_ExtImm = '0')
    report "incorrect slt ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect slt JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect slt Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect slt JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect slt Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect slt Branch" severity error;
    assert(s_o_Shift = '0')
    report "incorrect add Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect add ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 8: sll
    s_i_opcode <= "000000";
    s_i_funct  <= "000000";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "0110")
    report "incorrect sll ALU Control" severity error;
    assert(s_o_ALUSrc = '0')
    report "incorrect sll ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect sll MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect sll DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect sll DMemRead" severity error;
    assert(s_o_RegWr    = '1')
    report "incorrect sll RegWrite" severity error;
    assert(s_o_RegDst = '1')
    report "incorrect sll RegDst" severity error;
    assert(s_o_Overflow  = '0')
    report "incorrect sll Overflow" severity error;
    assert(s_o_ExtImm = '0')
    report "incorrect sll ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect sll JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect sll Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect sll JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect sll Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect sll Branch" severity error;
    assert(s_o_Shift = '1')
    report "incorrect add Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect add ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 9: srl
    s_i_opcode <= "000000";
    s_i_funct  <= "000010";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "0111")
    report "incorrect srl ALU Control" severity error;
    assert(s_o_ALUSrc = '0')
    report "incorrect srl ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect srl MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect srl DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect srl DMemRead" severity error;
    assert(s_o_RegWr    = '1')
    report "incorrect srl RegWrite" severity error;
    assert(s_o_RegDst = '1')
    report "incorrect srl RegDst" severity error;
    assert(s_o_Overflow =  '0')
    report "incorrect srl Overflow" severity error;
    assert(s_o_ExtImm = '0')
    report "incorrect srl ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect srl JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect srl Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect srl JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect srl Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect srl Branch" severity error;
    assert(s_o_Shift = '1')
    report "incorrect add Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect add ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 10: sra
    s_i_opcode <= "000000";
    s_i_funct  <= "000011";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "1000")
    report "incorrect sra ALU Control" severity error;
    assert(s_o_ALUSrc = '0')
    report "incorrect sra ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect sra MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect sra DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect sra DMemRead" severity error;
    assert(s_o_RegWr    = '1')
    report "incorrect sra RegWrite" severity error;
    assert(s_o_RegDst = '1')
    report "incorrect sra RegDst" severity error;
    assert(s_o_Overflow =  '0')
    report "incorrect sra Overflow" severity error;
    assert(s_o_ExtImm = '0')
    report "incorrect sra ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect sra JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect sra Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect sra JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect sra Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect sra Branch" severity error;
    assert(s_o_Shift = '1')
    report "incorrect add Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect add ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 12: sub
    s_i_opcode <= "000000";
    s_i_funct  <= "100010";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "0101")
    report "incorrect sub ALU Control" severity error;
    assert(s_o_ALUSrc = '0')
    report "incorrect sub ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect sub MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect sub DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect sub DMemRead" severity error;
    assert(s_o_RegWr    = '1')
    report "incorrect sub RegWrite" severity error;
    assert(s_o_RegDst = '1')
    report "incorrect sub RegDst" severity error;
    assert(s_o_Overflow =  '1')
    report "incorrect sub Overflow" severity error;
    assert(s_o_ExtImm = '0')
    report "incorrect sub ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect sub JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect sub Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect sub JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect sub Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect sub Branch" severity error;
    assert(s_o_Shift = '0')
    report "incorrect add Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect add ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 13: subu
    s_i_opcode <= "000000";
    s_i_funct  <= "100011";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "0101")
    report "incorrect subu ALU Control" severity error;
    assert(s_o_ALUSrc = '0')
    report "incorrect subu ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect subu MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect subu DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect subu DMemRead" severity error;
    assert(s_o_RegWr    = '1')
    report "incorrect subu RegWrite" severity error;
    assert(s_o_RegDst = '1')
    report "incorrect subu RegDst" severity error;
    assert(s_o_Overflow =  '0')
    report "incorrect subu Overflow" severity error;
    assert(s_o_ExtImm = '0')
    report "incorrect subu ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect subu JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect subu Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect subu JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect subu Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect subu Branch" severity error;
    assert(s_o_Shift = '0')
    report "incorrect add Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect add ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 14: jr
    s_i_opcode <= "000000";
    s_i_funct  <= "001000";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "1111")
    report "incorrect jr ALU Control" severity error;
    assert(s_o_ALUSrc = '0')
    report "incorrect jr ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect jr MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect jr DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect jr DMemRead" severity error;
    assert(s_o_RegWr    = '0')
    report "incorrect jr RegWrite" severity error;
    assert(s_o_RegDst = '0')
    report "incorrect jr RegDst" severity error;
    assert(s_o_Overflow =  '0')
    report "incorrect jr Overflow" severity error;
    assert(s_o_ExtImm = '0')
    report "incorrect jr ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect jr JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect jr Jump" severity error;
    assert(s_o_JumpReg = '1')
    report "incorrect jr JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect jr Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect jr Branch" severity error;
    assert(s_o_Shift = '0')
    report "incorrect add Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect add ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 15: sllv
    s_i_opcode <= "000000";
    s_i_funct  <= "000100";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "0110")
    report "incorrect sllv ALU Control" severity error;
    assert(s_o_ALUSrc = '0')
    report "incorrect sllv ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect sllv MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect sllv DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect sllv DMemRead" severity error;
    assert(s_o_RegWr    = '1')
    report "incorrect sllv RegWrite" severity error;
    assert(s_o_RegDst = '1')
    report "incorrect sllv RegDst" severity error;
    assert(s_o_Overflow  = '0')
    report "incorrect sllv Overflow" severity error;
    assert(s_o_ExtImm = '0')
    report "incorrect sllv ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect sllv JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect sllv Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect sllv JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect sllv Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect sllv Branch" severity error;
    assert(s_o_Shift = '1')
    report "incorrect add Shift" severity error;
    assert(s_o_ShiftVar = '1')
    report "incorrect add ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 16: srlv
    s_i_opcode <= "000000";
    s_i_funct  <= "000110";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "0111")
    report "incorrect srlv ALU Control" severity error;
    assert(s_o_ALUSrc = '0')
    report "incorrect srlv ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect srlv MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect srlv DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect srlv DMemRead" severity error;
    assert(s_o_RegWr    = '1')
    report "incorrect srlv RegWrite" severity error;
    assert(s_o_RegDst = '1')
    report "incorrect srlv RegDst" severity error;
    assert(s_o_Overflow  = '0')
    report "incorrect srlv Overflow" severity error;
    assert(s_o_ExtImm = '0')
    report "incorrect srlv ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect srlv JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect srlv Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect srlv JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect srlv Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect srlv Branch" severity error;
    assert(s_o_Shift = '1')
    report "incorrect add Shift" severity error;
    assert(s_o_ShiftVar = '1')
    report "incorrect add ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 17: srav
    s_i_opcode <= "000000";
    s_i_funct  <= "000111";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "1000")
    report "incorrect srav ALU Control" severity error;
    assert(s_o_ALUSrc = '0')
    report "incorrect srav ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect srav MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect srav DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect srav DMemRead" severity error;
    assert(s_o_RegWr    = '1')
    report "incorrect srav RegWrite" severity error;
    assert(s_o_RegDst = '1')
    report "incorrect srav RegDst" severity error;
    assert(s_o_Overflow =  '0')
    report "incorrect srav Overflow" severity error;
    assert(s_o_ExtImm = '0')
    report "incorrect srav ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect srav JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect srav Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect srav JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect srav Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect srav Branch" severity error;
    assert(s_o_Shift = '1')
    report "incorrect add Shift" severity error;
    assert(s_o_ShiftVar = '1')
    report "incorrect add ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 18: addi
    s_i_opcode <= "001000";
    s_i_funct  <= "000000";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "0100")
    report "incorrect addi ALU Control" severity error;
    assert(s_o_ALUSrc = '1')
    report "incorrect addi ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect addi MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect addi DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect addi DMemRead" severity error;
    assert(s_o_RegWr    = '1')
    report "incorrect addi RegWrite" severity error;
    assert(s_o_RegDst = '0')
    report "incorrect addi RegDst" severity error;
    assert(s_o_Overflow =  '1')
    report "incorrect addi Overflow" severity error;
    assert(s_o_ExtImm = '1')
    report "incorrect addi ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect addi JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect addi Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect addi JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect addi Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect addi Branch" severity error;
    assert(s_o_Shift = '0')
    report "incorrect add Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect add ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 19: addiu
    s_i_opcode <= "001001";
    s_i_funct  <= "000000";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "0100")
    report "incorrect addiu ALU Control" severity error;
    assert(s_o_ALUSrc = '1')
    report "incorrect addiu ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect addiu MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect addiu DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect addiu DMemRead" severity error;
    assert(s_o_RegWr    = '1')
    report "incorrect addiu RegWrite" severity error;
    assert(s_o_RegDst = '0')
    report "incorrect addiu RegDst" severity error;
    assert(s_o_Overflow =  '0')
    report "incorrect addiu Overflow" severity error;
    assert(s_o_ExtImm = '1')
    report "incorrect addiu ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect addiu JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect addiu Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect addiu JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect addiu Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect addiu Branch" severity error;
    assert(s_o_Shift = '0')
    report "incorrect addiu Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect addiu ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 20: andi
    s_i_opcode <= "001100";
    s_i_funct  <= "000000";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "0000")
    report "incorrect andi ALU Control" severity error;
    assert(s_o_ALUSrc = '1')
    report "incorrect andi ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect andi MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect andi DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect andi DMemRead" severity error;
    assert(s_o_RegWr    = '1')
    report "incorrect andi RegWrite" severity error;
    assert(s_o_RegDst = '0')
    report "incorrect andi RegDst" severity error;
    assert(s_o_Overflow =  '0')
    report "incorrect andi Overflow" severity error;
    assert(s_o_ExtImm = '0')
    report "incorrect andi ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect andi JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect andi Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect andi JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect andi Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect andi Branch" severity error;
    assert(s_o_Shift = '0')
    report "incorrect andi Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect andi ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 21: lui
    s_i_opcode <= "001111";
    s_i_funct  <= "000000";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "1100")
    report "incorrect lui ALU Control" severity error;
    assert(s_o_ALUSrc = '1')
    report "incorrect lui ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect lui MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect lui DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect lui DMemRead" severity error;
    assert(s_o_RegWr    = '1')
    report "incorrect lui RegWrite" severity error;
    assert(s_o_RegDst = '0')
    report "incorrect lui RegDst" severity error;
    assert(s_o_Overflow  = '0')
    report "incorrect lui Overflow" severity error;
    assert(s_o_ExtImm = '0')
    report "incorrect lui ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect lui JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect lui Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect lui JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect lui Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect lui Branch" severity error;
    assert(s_o_Shift = '0')
    report "incorrect lui Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect lui ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 22: lw
    s_i_opcode <= "100011";
    s_i_funct  <= "000000";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "0100")
    report "incorrect lw ALU Control" severity error;
    assert(s_o_ALUSrc = '1')
    report "incorrect lw ALU Source" severity error;
    assert(s_o_MemtoReg = '1')
    report "incorrect lw MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect lw DMemWrite" severity error;
    assert(s_o_DMemRead = '1')
    report "incorrect lw DMemRead" severity error;
    assert(s_o_RegWr    = '1')
    report "incorrect lw RegWrite" severity error;
    assert(s_o_RegDst = '0')
    report "incorrect lw RegDst" severity error;
    assert(s_o_Overflow    = '0')
    report "incorrect lw Overflow" severity error;
    assert(s_o_ExtImm = '1')
    report "incorrect lw ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect lw JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect lw Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect lw JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect lw Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect lw Branch" severity error;
    assert(s_o_Shift = '0')
    report "incorrect lw Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect lw ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 23: xori
    s_i_opcode <= "001110";
    s_i_funct  <= "000000";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "0011")
    report "incorrect xori ALU Control" severity error;
    assert(s_o_ALUSrc = '1')
    report "incorrect xori ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect xori MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect xori DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect xori DMemRead" severity error;
    assert(s_o_RegWr    = '1')
    report "incorrect xori RegWrite" severity error;
    assert(s_o_RegDst = '0')
    report "incorrect xori RegDst" severity error;
    assert(s_o_Overflow  = '0')
    report "incorrect xori Overflow" severity error;
    assert(s_o_ExtImm = '0')
    report "incorrect xori ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect xori JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect xori Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect xori JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect xori Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect xori Branch" severity error;
    assert(s_o_Shift = '0')
    report "incorrect xori Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect xori ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 24: ori
    s_i_opcode <= "001101";
    s_i_funct  <= "000000";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "0001")
    report "incorrect ori ALU Control" severity error;
    assert(s_o_ALUSrc = '1')
    report "incorrect ori ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect ori MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect ori DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect ori DMemRead" severity error;
    assert(s_o_RegWr    = '1')
    report "incorrect ori RegWrite" severity error;
    assert(s_o_RegDst = '0')
    report "incorrect ori RegDst" severity error;
    assert(s_o_Overflow =  '0')
    report "incorrect ori Overflow" severity error;
    assert(s_o_ExtImm = '0')
    report "incorrect ori ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect ori JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect ori Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect ori JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect ori Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect ori Branch" severity error;
    assert(s_o_Shift = '0')
    report "incorrect ori Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect ori ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 25: slti
    s_i_opcode <= "001010";
    s_i_funct  <= "000000";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "1001")
    report "incorrect slti ALU Control" severity error;
    assert(s_o_ALUSrc = '1')
    report "incorrect slti ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect slti MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect slti DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect slti DMemRead" severity error;
    assert(s_o_RegWr    = '1')
    report "incorrect slti RegWrite" severity error;
    assert(s_o_RegDst = '0')
    report "incorrect slti RegDst" severity error;
    assert(s_o_Overflow =  '0')
    report "incorrect slti Overflow" severity error;
    assert(s_o_ExtImm = '1')
    report "incorrect slti ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect slti JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect slti Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect slti JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect slti Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect slti Branch" severity error;
    assert(s_o_Shift = '0')
    report "incorrect slti Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect slti ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 26: sw
    s_i_opcode <= "101011";
    s_i_funct  <= "000000";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "0100")
    report "incorrect sw ALU Control" severity error;
    assert(s_o_ALUSrc = '1')
    report "incorrect sw ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect sw MemtoReg" severity error;
    assert(s_o_DMemWr    = '1')
    report "incorrect sw DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect sw DMemRead" severity error;
    assert(s_o_RegWr    = '0')
    report "incorrect sw RegWrite" severity error;
    assert(s_o_RegDst = '0')
    report "incorrect sw RegDst" severity error;
    assert(s_o_Overflow   = '0')
    report "incorrect sw Overflow" severity error;
    assert(s_o_ExtImm = '1')
    report "incorrect sw ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect sw JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect sw Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect sw JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect sw Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect sw Branch" severity error;
    assert(s_o_Shift = '0')
    report "incorrect sw Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect sw ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 27: beq
    s_i_opcode <= "000100";
    s_i_funct  <= "000000";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "1010")
    report "incorrect beq ALU Control" severity error;
    assert(s_o_ALUSrc = '0')
    report "incorrect beq ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect beq MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect beq DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect beq DMemRead" severity error;
    assert(s_o_RegWr    = '0')
    report "incorrect beq RegWrite" severity error;
    assert(s_o_RegDst = '0')
    report "incorrect beq RegDst" severity error;
    assert(s_o_Overflow =  '0')
    report "incorrect beq Overflow" severity error;
    assert(s_o_ExtImm = '1')
    report "incorrect beq ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect beq JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect beq Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect beq JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect beq Halt" severity error;
    assert(s_o_Branch = '1')
    report "incorrect beq Branch" severity error;
    assert(s_o_Shift = '0')
    report "incorrect beq Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect beq ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 28: bne
    s_i_opcode <= "000101";
    s_i_funct  <= "000000";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "1011")
    report "incorrect bne ALU Control" severity error;
    assert(s_o_ALUSrc = '0')
    report "incorrect bne ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect bne MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect bne DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect bne DMemRead" severity error;
    assert(s_o_RegWr    = '0')
    report "incorrect bne RegWrite" severity error;
    assert(s_o_RegDst = '0')
    report "incorrect bne RegDst" severity error;
    assert(s_o_Overflow =  '0')
    report "incorrect bne Overflow" severity error;
    assert(s_o_ExtImm = '1')
    report "incorrect bne ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect bne JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect bne Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect bne JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect bne Halt" severity error;
    assert(s_o_Branch = '1')
    report "incorrect bne Branch" severity error;
    assert(s_o_Shift = '0')
    report "incorrect bne Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect bne ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 29: jump
    s_i_opcode <= "000010";
    s_i_funct  <= "000000";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "1111")
    report "incorrect jump ALU Control" severity error;
    assert(s_o_ALUSrc = '0')
    report "incorrect jump ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect jump MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect jump DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect jump DMemRead" severity error;
    assert(s_o_RegWr    = '0')
    report "incorrect jump RegWrite" severity error;
    assert(s_o_RegDst = '0')
    report "incorrect jump RegDst" severity error;
    assert(s_o_Overflow  = '0')
    report "incorrect jump Overflow" severity error;
    assert(s_o_ExtImm = '0')
    report "incorrect jump ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect jump JumpAndLink" severity error;
    assert(s_o_Jump = '1')
    report "incorrect jump Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect jump JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect jump Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect jump Branch" severity error;
    assert(s_o_Shift = '0')
    report "incorrect jump Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect jump ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 30: jal
    s_i_opcode <= "000011";
    s_i_funct  <= "000000";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "1111")
    report "incorrect jal ALU Control" severity error;
    assert(s_o_ALUSrc = '0')
    report "incorrect jal ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect jal MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect jal DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect jal DMemRead" severity error;
    assert(s_o_RegWr    = '1')
    report "incorrect jal RegWrite" severity error;
    assert(s_o_RegDst = '0')
    report "incorrect jal RegDst" severity error;
    assert(s_o_Overflow =  '0')
    report "incorrect jal Overflow" severity error;
    assert(s_o_ExtImm = '0')
    report "incorrect jal ExtImm" severity error;
    assert(s_o_JumpAndLink = '1')
    report "incorrect jal JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect jal Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect jal JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect jal Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect jal Branch" severity error;
    assert(s_o_Shift = '0')
    report "incorrect jal Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect jal ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 31: lb
    s_i_opcode <= "100000";
    s_i_funct  <= "000000";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "0100")
    report "incorrect lb ALU Control" severity error;
    assert(s_o_ALUSrc = '1')
    report "incorrect lb ALU Source" severity error;
    assert(s_o_MemtoReg = '1')
    report "incorrect lb MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect lb DMemWrite" severity error;
    assert(s_o_DMemRead = '1')
    report "incorrect lb DMemRead" severity error;
    assert(s_o_RegWr    = '1')
    report "incorrect lb RegWrite" severity error;
    assert(s_o_RegDst = '0')
    report "incorrect lb RegDst" severity error;
    assert(s_o_Overflow =  '0')
    report "incorrect lb Overflow" severity error;
    assert(s_o_ExtImm = '1')
    report "incorrect lb ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect lb JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect lb Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect lb JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect lb Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect lb Branch" severity error;
    assert(s_o_Shift = '0')
    report "incorrect lb Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect lb ShiftVar" severity error;
    assert(s_o_Signed = '1')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '1')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 32: lh
    s_i_opcode <= "100001";
    s_i_funct  <= "000000";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "0100")
    report "incorrect lh ALU Control" severity error;
    assert(s_o_ALUSrc = '1')
    report "incorrect lh ALU Source" severity error;
    assert(s_o_MemtoReg = '1')
    report "incorrect lh MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect lh DMemWrite" severity error;
    assert(s_o_DMemRead = '1')
    report "incorrect lh DMemRead" severity error;
    assert(s_o_RegWr    = '1')
    report "incorrect lh RegWrite" severity error;
    assert(s_o_RegDst = '0')
    report "incorrect lh RegDst" severity error;
    assert(s_o_Overflow  = '0')
    report "incorrect lh Overflow" severity error;
    assert(s_o_ExtImm = '1')
    report "incorrect lh ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect lh JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect lh Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect lh JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect lh Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect lh Branch" severity error;
    assert(s_o_Shift = '0')
    report "incorrect lh Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect lh ShiftVar" severity error;
    assert(s_o_Signed = '1')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '1')
    report "incorrect add lh" severity error;

    -- Test Case 33: lbu
    s_i_opcode <= "100100";
    s_i_funct  <= "000000";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "0100")
    report "incorrect lbu ALU Control" severity error;
    assert(s_o_ALUSrc = '1')
    report "incorrect lbu ALU Source" severity error;
    assert(s_o_MemtoReg = '1')
    report "incorrect lbu MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect lbu DMemWrite" severity error;
    assert(s_o_DMemRead = '1')
    report "incorrect lbu DMemRead" severity error;
    assert(s_o_RegWr    = '1')
    report "incorrect lbu RegWrite" severity error;
    assert(s_o_RegDst = '0')
    report "incorrect lbu RegDst" severity error;
    assert(s_o_Overflow =  '0')
    report "incorrect lbu Overflow" severity error;
    assert(s_o_ExtImm = '1')
    report "incorrect lbu ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect lbu JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect lbu Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect lbu JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect lbu Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect lbu Branch" severity error;
    assert(s_o_Shift = '0')
    report "incorrect lbu Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect lbu ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '1')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;

    -- Test Case 34: lhu
    s_i_opcode <= "100101";
    s_i_funct  <= "000000";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "0100")
    report "incorrect lhu ALU Control" severity error;
    assert(s_o_ALUSrc = '1')
    report "incorrect lhu ALU Source" severity error;
    assert(s_o_MemtoReg = '1')
    report "incorrect lhu MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect lhu DMemWrite" severity error;
    assert(s_o_DMemRead = '1')
    report "incorrect lhu DMemRead" severity error;
    assert(s_o_RegWr    = '1')
    report "incorrect lhu RegWrite" severity error;
    assert(s_o_RegDst = '0')
    report "incorrect lhu RegDst" severity error;
    assert(s_o_Overflow  = '0')
    report "incorrect lhu Overflow" severity error;
    assert(s_o_ExtImm = '1')
    report "incorrect lhu ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect lhu JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect lhu Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect lhu JumpReg" severity error;
    assert(s_o_Halt = '0')
    report "incorrect lhu Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect lhu Branch" severity error;
    assert(s_o_Shift = '0')
    report "incorrect lhu Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect lhu ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '1')
    report "incorrect add lh" severity error;

    -- Test Case 35: halt
    s_i_opcode <= "010100";
    s_i_funct  <= "000000";
    wait for cCLK_PER;
    assert(s_o_ALUControl = "1111")
    report "incorrect halt ALU Control" severity error;
    assert(s_o_ALUSrc = '0')
    report "incorrect halt ALU Source" severity error;
    assert(s_o_MemtoReg = '0')
    report "incorrect halt MemtoReg" severity error;
    assert(s_o_DMemWr    = '0')
    report "incorrect halt DMemWrite" severity error;
    assert(s_o_DMemRead = '0')
    report "incorrect halt DMemRead" severity error;
    assert(s_o_RegWr    = '0')
    report "incorrect halt RegWrite" severity error;
    assert(s_o_RegDst = '0')
    report "incorrect halt RegDst" severity error;
    assert(s_o_Overflow  = '0')
    report "incorrect halt Overflow" severity error;
    assert(s_o_ExtImm = '0')
    report "incorrect halt ExtImm" severity error;
    assert(s_o_JumpAndLink = '0')
    report "incorrect halt JumpAndLink" severity error;
    assert(s_o_Jump = '0')
    report "incorrect halt Jump" severity error;
    assert(s_o_JumpReg = '0')
    report "incorrect halt JumpReg" severity error;
    assert(s_o_Halt = '1')
    report "incorrect halt Halt" severity error;
    assert(s_o_Branch = '0')
    report "incorrect halt Branch" severity error;
    assert(s_o_Shift = '0')
    report "incorrect halt Shift" severity error;
    assert(s_o_ShiftVar = '0')
    report "incorrect halt ShiftVar" severity error;
    assert(s_o_Signed = '0')
    report "incorrect add Signed" severity error;
    assert(s_o_lb = '0')
    report "incorrect add lb" severity error;
    assert(s_o_lh = '0')
    report "incorrect add lh" severity error;
    
    wait;
  end process;
  
end behavior;