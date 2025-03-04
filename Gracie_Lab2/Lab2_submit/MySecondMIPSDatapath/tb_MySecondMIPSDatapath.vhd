-------------------------------------------------------------------------
-- Grace Finger
-- CPR E 3810 - Spring 2025
-- Lab 2
-------------------------------------------------------------------------

-- tb_MySecondMIPSDatapath.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains a testbench for another MIPS datapath
-- which supports store, load, and arithmetic instructions.
--
-- NOTES:
-- 02/18/25 - Created
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.mux_bus.all;

entity tb_MySecondMIPSDatapath is
    generic(gCLK_HPER   : time    := 10 ns;
            DATA_WIDTH  : integer := 32);
end tb_MySecondMIPSDatapath;

architecture behavior of tb_MySecondMIPSDatapath is
    -- Calculate the clock period as twice the half-period
  constant cCLK_PER  : time := gCLK_HPER * 2;

  component MySecondMIPSDatapath
    port(rd         : in std_logic_vector(4 downto 0);
         rs         : in std_logic_vector(4 downto 0);
         rt         : in std_logic_vector(4 downto 0);
         w_reg      : in std_logic;
         imm        : in std_logic_vector(15 downto 0);
         nAdd_Sub   : in std_logic;
         ALUSrc     : in std_logic;
         MemtoReg   : in std_logic;
         MemWrite   : in std_logic;
         ext_ctrl   : in std_logic;
         RST        : in std_logic;
         CLK        : in std_logic);
  end component;

  -- signals
  signal CLK, RST     : std_logic := '0';
  signal s_rd         : std_logic_vector(4 downto 0);
  signal s_rs         : std_logic_vector(4 downto 0);
  signal s_rt         : std_logic_vector(4 downto 0);
  signal s_w_reg      : std_logic;
  signal s_imm        : std_logic_vector(15 downto 0);
  signal s_nAdd_Sub   : std_logic;
  signal s_ALUSrc     : std_logic;
  signal s_MemtoReg   : std_logic;
  signal s_MemWrite   : std_logic;
  signal s_ext_ctrl   : std_logic;

begin

  DUT: MySecondMIPSDatapath 
  port map(rd        => s_rd,
           rs        => s_rs,
           rt        => s_rt,
           w_reg     => s_w_reg,
           imm       => s_imm,
           nAdd_Sub  => s_nAdd_Sub,
           ALUSrc    => s_ALUSrc,
           MemtoReg  => s_MemtoReg,
           MemWrite  => s_MemWrite,
           ext_ctrl  => s_ext_ctrl,
           RST       => RST,
           CLK       => CLK);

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

    -- addi $25, $0, 0 # Load &A into $25
    s_rd         <= "11001";
    s_rs         <= "00000";
    s_rt         <= "00000";
    s_w_reg      <= '1';
    s_imm        <= x"0000";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '1';
    s_MemtoReg   <= '0';
    s_MemWrite   <= '0';
    s_ext_ctrl   <= '1';
    wait for cCLK_PER;
    report "Expect $25 to hold 0x00000000";

    -- addi $26, $0, 256 # Load &B into $26
    s_rd         <= "11010";
    s_rs         <= "00000";
    s_rt         <= "00000";
    s_w_reg      <= '1';
    s_imm        <= x"0100";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '1';
    s_MemtoReg   <= '0';
    s_MemWrite   <= '0';
    s_ext_ctrl   <= '1';
    wait for cCLK_PER;
    report "Expect $26 to hold 0x00000100";

    -- lw $1, 0($25) # Load A[0] into $1
    s_rd         <= "00001";
    s_rs         <= "11001";
    s_rt         <= "00001";
    s_w_reg      <= '1';
    s_imm        <= x"0000";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '1';
    s_MemtoReg   <= '1';
    s_MemWrite   <= '0';
    s_ext_ctrl   <= '1';
    wait for cCLK_PER;
    report "Expect $1 to hold 0xFFFFFFFF";

    -- lw $2, 4($25) # Load A[1] into $2
    s_rd         <= "00010";
    s_rs         <= "11001";
    s_rt         <= "00010";
    s_w_reg      <= '1';
    s_imm        <= x"0001";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '1';
    s_MemtoReg   <= '1';
    s_MemWrite   <= '0';
    s_ext_ctrl   <= '1';
    wait for cCLK_PER;
    report "Expect $2 to hold 0x00000002";

    -- add $1, $1, $2 # $1 = $1 + $2
    s_rd         <= "00001";
    s_rs         <= "00001";
    s_rt         <= "00010";
    s_w_reg      <= '1';
    s_imm        <= x"0000";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '0';
    s_MemtoReg   <= '0';
    s_MemWrite   <= '0';
    s_ext_ctrl   <= '1';
    wait for cCLK_PER;
    report "Expect $1 to hold 0x00000001";

    -- sw $1, 0($26) # Store $1 into B[0]
    s_rd         <= "00000";
    s_rs         <= "11010";
    s_rt         <= "00001";
    s_w_reg      <= '0';
    s_imm        <= x"0000";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '1';
    s_MemtoReg   <= '0';
    s_MemWrite   <= '1';
    s_ext_ctrl   <= '1';
    wait for cCLK_PER;
    report "Expect mem location 0x00000100 to hold 0x00000001";

    -- lw $2, 8($25) # Load A[2] into $2
    s_rd         <= "00010";
    s_rs         <= "11001";
    s_rt         <= "00010";
    s_w_reg      <= '1';
    s_imm        <= x"0002";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '1';
    s_MemtoReg   <= '1';
    s_MemWrite   <= '0';
    s_ext_ctrl   <= '1';
    wait for cCLK_PER;
    report "Expect $2 to hold 0xFFFFFFFD";

    -- add $1, $1, $2 # $1 = $1 + $2
    s_rd         <= "00001";
    s_rs         <= "00001";
    s_rt         <= "00010";
    s_w_reg      <= '1';
    s_imm        <= x"0000";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '0';
    s_MemtoReg   <= '0';
    s_MemWrite   <= '0';
    s_ext_ctrl   <= '1';
    wait for cCLK_PER;
    report "Expect $1 to hold 0xFFFFFFFE";

    -- sw $1, 4($26) # Store $1 into B[1]
    s_rd         <= "00000";
    s_rs         <= "11010";
    s_rt         <= "00001";
    s_w_reg      <= '0';
    s_imm        <= x"0001";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '1';
    s_MemtoReg   <= '0';
    s_MemWrite   <= '1';
    s_ext_ctrl   <= '1';
    wait for cCLK_PER;
    report "Expect mem location 0x00000101 to hold 0xFFFFFFFE";

    -- lw $2, 12($25) # Load A[3] into $2
    s_rd         <= "00010";
    s_rs         <= "11001";
    s_rt         <= "00010";
    s_w_reg      <= '1';
    s_imm        <= x"0003";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '1';
    s_MemtoReg   <= '1';
    s_MemWrite   <= '0';
    s_ext_ctrl   <= '1';
    wait for cCLK_PER;
    report "Expect $2 to hold 0x00000004"; 

    -- add $1, $1, $2 # $1 = $1 + $2
    s_rd         <= "00001";
    s_rs         <= "00001";
    s_rt         <= "00010";
    s_w_reg      <= '1';
    s_imm        <= x"0000";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '0';
    s_MemtoReg   <= '0';
    s_MemWrite   <= '0';
    s_ext_ctrl   <= '1';
    wait for cCLK_PER;
    report "Expect $1 to hold 0x00000002";

    -- sw $1, 8($26) # Store $1 into B[2]
    s_rd         <= "00000";
    s_rs         <= "11010";
    s_rt         <= "00001";
    s_w_reg      <= '0';
    s_imm        <= x"0002";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '1';
    s_MemtoReg   <= '0';
    s_MemWrite   <= '1';
    s_ext_ctrl   <= '1';
    wait for cCLK_PER;
    report "Expect mem location 0x00000102 to hold 0x00000002";

    -- lw $2, 16($25) # Load A[4] into $2
    s_rd         <= "00010";
    s_rs         <= "11001";
    s_rt         <= "00010";
    s_w_reg      <= '1';
    s_imm        <= x"0004";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '1';
    s_MemtoReg   <= '1';
    s_MemWrite   <= '0';
    s_ext_ctrl   <= '1';
    wait for cCLK_PER;
    report "Expect $2 to hold 0x00000005";

    -- add $1, $1, $2 # $1 = $1 + $2
    s_rd         <= "00001";
    s_rs         <= "00001";
    s_rt         <= "00010";
    s_w_reg      <= '1';
    s_imm        <= x"0000";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '0';
    s_MemtoReg   <= '0';
    s_MemWrite   <= '0';
    s_ext_ctrl   <= '1';
    wait for cCLK_PER;
    report "Expect $1 to hold 0x00000007";

    -- sw $1, 12($26) # Store $1 into B[3]
    s_rd         <= "00000";
    s_rs         <= "11010";
    s_rt         <= "00001";
    s_w_reg      <= '0';
    s_imm        <= x"0003";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '1';
    s_MemtoReg   <= '0';
    s_MemWrite   <= '1';
    s_ext_ctrl   <= '1';
    wait for cCLK_PER;
    report "Expect mem location 0x00000103 to hold 0x00000007";

    -- lw $2, 20($25) # Load A[5] into $2
    s_rd         <= "00010";
    s_rs         <= "11001";
    s_rt         <= "00010";
    s_w_reg      <= '1';
    s_imm        <= x"0005";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '1';
    s_MemtoReg   <= '1';
    s_MemWrite   <= '0';
    s_ext_ctrl   <= '1';
    wait for cCLK_PER;
    report "Expect $2 to hold 0x00000006";

    -- add $1, $1, $2 # $1 = $1 + $2
    s_rd         <= "00001";
    s_rs         <= "00001";
    s_rt         <= "00010";
    s_w_reg      <= '1';
    s_imm        <= x"0000";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '0';
    s_MemtoReg   <= '0';
    s_MemWrite   <= '0';
    s_ext_ctrl   <= '1';
    wait for cCLK_PER;
    report "Expect $1 to hold 0x0000000D";

    -- sw $1, 16($26) # Store $1 into B[4]
    s_rd         <= "00000";
    s_rs         <= "11010";
    s_rt         <= "00001";
    s_w_reg      <= '0';
    s_imm        <= x"0004";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '1';
    s_MemtoReg   <= '0';
    s_MemWrite   <= '1';
    s_ext_ctrl   <= '1';
    wait for cCLK_PER;
    report "Expect mem location 0x00000104 to hold 0x0000000D";

    -- lw $2, 24($25) # Load A[6] into $2
    s_rd         <= "00010";
    s_rs         <= "11001";
    s_rt         <= "00010";
    s_w_reg      <= '1';
    s_imm        <= x"0006";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '1';
    s_MemtoReg   <= '1';
    s_MemWrite   <= '0';
    s_ext_ctrl   <= '1';
    wait for cCLK_PER;
    report "Expect $2 to hold 0xFFFFFFF9";

    -- add $1, $1, $2 # $1 = $1 + $2
    s_rd         <= "00001";
    s_rs         <= "00001";
    s_rt         <= "00010";
    s_w_reg      <= '1';
    s_imm        <= x"0000";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '0';
    s_MemtoReg   <= '0';
    s_MemWrite   <= '0';
    s_ext_ctrl   <= '1';
    wait for cCLK_PER;
    report "Expect $1 to hold 0x00000006";

    -- addi $27, $0, 512 # Load &B[64] into $27
    s_rd         <= "11011";
    s_rs         <= "00000";
    s_rt         <= "00000";
    s_w_reg      <= '1';
    s_imm        <= x"0140";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '1';
    s_MemtoReg   <= '0';
    s_MemWrite   <= '0';
    s_ext_ctrl   <= '1';
    wait for cCLK_PER;
    report "Expect $27 to hold 0x00000140";

    -- sw $1, -4($27) # Store $1 into B[63]
    s_rd         <= "00000";
    s_rs         <= "11011";
    s_rt         <= "00001";
    s_w_reg      <= '0';
    s_imm        <= x"FFFF";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '1';
    s_MemtoReg   <= '0';
    s_MemWrite   <= '1';
    s_ext_ctrl   <= '1';
    wait for cCLK_PER;
    report "Expect mem location 0x0000013F to hold 0x00000006"; 

    wait;
  end process;
  
end behavior;