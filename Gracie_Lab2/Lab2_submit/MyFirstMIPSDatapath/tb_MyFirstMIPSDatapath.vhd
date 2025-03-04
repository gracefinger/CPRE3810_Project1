-------------------------------------------------------------------------
-- Grace Finger
-- CPR E 3810 - Spring 2025
-- Lab 2
-------------------------------------------------------------------------

-- tb_MyFirstMIPSDatapath.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains a testbench for a MIPS datapath.
--
-- NOTES:
-- 02/15/25 - Created
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.mux_bus.all;

entity tb_MyFirstMIPSDatapath is
    generic(gCLK_HPER   : time    := 10 ns;
            DATA_WIDTH  : integer := 32);
end tb_MyFirstMIPSDatapath;

architecture behavior of tb_MyFirstMIPSDatapath is
    -- Calculate the clock period as twice the half-period
  constant cCLK_PER  : time := gCLK_HPER * 2;

  component MyFirstMIPSDatapath
    port(rd         : in std_logic_vector(4 downto 0);
         rs         : in std_logic_vector(4 downto 0);
         rt         : in std_logic_vector(4 downto 0);
         w_en       : in std_logic;
         imm        : in std_logic_vector(31 downto 0);
         nAdd_Sub   : in std_logic;
         ALUSrc     : in std_logic;
         RST        : in std_logic;
         CLK        : in std_logic);
  end component;

  -- signals
  signal CLK, RST   : std_logic := '0';
  signal s_rd         : std_logic_vector(4 downto 0);
  signal s_rs         : std_logic_vector(4 downto 0);
  signal s_rt         : std_logic_vector(4 downto 0);
  signal s_w_en       : std_logic;
  signal s_imm        : std_logic_vector(31 downto 0);
  signal s_nAdd_Sub   : std_logic;
  signal s_ALUSrc     : std_logic;

begin

  DUT: MyFirstMIPSDatapath 
  port map(rd       => s_rd,
           rs       => s_rs,
           rt       => s_rt,
           w_en     => s_w_en,
           imm      => s_imm,
           nAdd_Sub => s_nAdd_Sub,
           ALUSrc   => s_ALUSrc,
           RST      => RST,
           CLK      => CLK);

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

    -- Test Case 1:
    -- addi $1, $0, 1   # place "1" into $1
    s_rd         <= "00001";
    s_rs         <= "00000";
    s_rt         <= "00000";
    s_w_en       <= '1';
    s_imm        <= x"00000001";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '1';
    wait for cCLK_PER;
    -- Expect $1 to hold 0x00000001

    -- Test Case 2:
    -- addi $2, $0, 2   # place "2" into $2
    s_rd         <= "00010";
    s_rs         <= "00000";
    s_rt         <= "00000";
    s_w_en       <= '1';
    s_imm        <= x"00000002";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '1';
    wait for cCLK_PER;
    -- Expect $2 to hold 0x00000002

    -- Test Case 3:
    -- addi $3, $0, 3   # Place “3” in $3
    s_rd         <= "00011";
    s_rs         <= "00000";
    s_rt         <= "00000";
    s_w_en       <= '1';
    s_imm        <= x"00000003";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '1';
    wait for cCLK_PER;
    -- Expect $3 to hold 0x00000003

    -- Test Case 4:
    -- addi $4, $0, 4   # Place “4” in $4
    s_rd         <= "00100";
    s_rs         <= "00000";
    s_rt         <= "00000";
    s_w_en       <= '1';
    s_imm        <= x"00000004";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '1';
    wait for cCLK_PER;
    -- Expect $4 to hold 0x00000004

    -- Test Case 5:
    -- addi $5, $0, 5   # Place “5” in $5
    s_rd         <= "00101";
    s_rs         <= "00000";
    s_rt         <= "00000";
    s_w_en       <= '1';
    s_imm        <= x"00000005";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '1';
    wait for cCLK_PER;
    -- Expect $5 to hold 0x00000005

    -- Test Case 6:
    -- addi $6, $0, 6   # place "6" into $6
    s_rd         <= "00110";
    s_rs         <= "00000";
    s_rt         <= "00000";
    s_w_en       <= '1';
    s_imm        <= x"00000006";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '1';
    wait for cCLK_PER;
    -- Expect $6 to hold 0x00000006

    -- Test Case 7:
    -- addi $7, $0, 7   # place "7" into $7
    s_rd         <= "00111";
    s_rs         <= "00000";
    s_rt         <= "00000";
    s_w_en       <= '1';
    s_imm        <= x"00000007";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '1';
    wait for cCLK_PER;
    -- Expect $7 to hold 0x00000007

    -- Test Case 8:
    -- addi $8, $0, 8   # Place “8” in $8
    s_rd         <= "01000";
    s_rs         <= "00000";
    s_rt         <= "00000";
    s_w_en       <= '1';
    s_imm        <= x"00000008";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '1';
    wait for cCLK_PER;
    -- Expect $8 to hold 0x00000008

    -- Test Case 9:
    -- addi $9, $0, 9   # Place “9” in $9
    s_rd         <= "01001";
    s_rs         <= "00000";
    s_rt         <= "00000";
    s_w_en       <= '1';
    s_imm        <= x"00000009";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '1';
    wait for cCLK_PER;
    -- Expect $9 to hold 0x00000009

    -- Test Case 10:
    -- addi $10, $0, 10   # Place “10” in $10
    s_rd         <= "01010";
    s_rs         <= "00000";
    s_rt         <= "00000";
    s_w_en       <= '1';
    s_imm        <= x"0000000A";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '1';
    wait for cCLK_PER;
    -- Expect $5 to hold 0x0000000A

--------------------------------------------------------------------------------------------------
    
    -- Test Case 11:
    -- add $11, $1, $2  # $11 = $1 + $2
    s_rd         <= "01011";
    s_rs         <= "00001";
    s_rt         <= "00010";
    s_w_en       <= '1';
    s_imm        <= x"00000000";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '0';
    wait for cCLK_PER;
    -- Expect $11 to hold 0x00000003

    -- Test Case 12:
    -- sub $12, $11, $3 # $12 = $11 - $3
    s_rd         <= "01100";
    s_rs         <= "01011";
    s_rt         <= "00011";
    s_w_en       <= '1';
    s_imm        <= x"00000000";
    s_nAdd_Sub   <= '1';
    s_ALUSrc     <= '0';
    wait for cCLK_PER;
    -- Expect $12 to hold 0x00000000

    -- Test Case 13:
    -- add $13, $12, $4 # $13 = $12 + $4
    s_rd         <= "01101";
    s_rs         <= "01100";
    s_rt         <= "00100";
    s_w_en       <= '1';
    s_imm        <= x"00000000";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '0';
    wait for cCLK_PER;
    -- Expect $13 to hold 0x00000004

    -- Test Case 14:
    -- sub $14, $13, $5 # $14 = $13 - $5
    s_rd         <= "01110";
    s_rs         <= "01101";
    s_rt         <= "00101";
    s_w_en       <= '1';
    s_imm        <= x"00000000";
    s_nAdd_Sub   <= '1';
    s_ALUSrc     <= '0';
    wait for cCLK_PER;
    -- Expect $14 to hold 0xFFFFFFFF

    -- Test Case 15:
    -- add $15, $14, $6 # $15 = $14 + $6
    s_rd         <= "01111";
    s_rs         <= "01110";
    s_rt         <= "00110";
    s_w_en       <= '1';
    s_imm        <= x"00000000";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '0';
    wait for cCLK_PER;
    -- Expect $15 to hold 0x00000005

    -- Test Case 16:
    -- sub $16, $15, $7 # $16 = $15 - $7
    s_rd         <= "10000";
    s_rs         <= "01111";
    s_rt         <= "00111";
    s_w_en       <= '1';
    s_imm        <= x"00000000";
    s_nAdd_Sub   <= '1';
    s_ALUSrc     <= '0';
    wait for cCLK_PER;
    -- Expect $16 to hold 0xFFFFFFFE

    -- Test Case 17:
    -- add $17, $16, $8 # $17 = $16 + $8
    s_rd         <= "10001";
    s_rs         <= "10000";
    s_rt         <= "01000";
    s_w_en       <= '1';
    s_imm        <= x"00000000";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '0';
    wait for cCLK_PER;
    -- Expect $17 to hold 0x00000006

    -- Test Case 18:
    -- sub $18, $17, $9 # $18 = $17 - $9
    s_rd         <= "10010";
    s_rs         <= "10001";
    s_rt         <= "01001";
    s_w_en       <= '1';
    s_imm        <= x"00000000";
    s_nAdd_Sub   <= '1';
    s_ALUSrc     <= '0';
    wait for cCLK_PER;
    -- Expect $18 to hold 0xFFFFFFFD

    -- Test Case 19:
    -- add $19, $18, $10 # $19 = $18 + $10
    s_rd         <= "10011";
    s_rs         <= "10010";
    s_rt         <= "01010";
    s_w_en       <= '1';
    s_imm        <= x"00000000";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '0';
    wait for cCLK_PER;
    -- Expect $19 to hold 0x00000007

    -- Test Case 20:
    -- addi $20, $0, -35 # Place “-35” in $20
    s_rd         <= "10100";
    s_rs         <= "00000";
    s_rt         <= "00000";
    s_w_en       <= '1';
    s_imm        <= x"FFFFFFDD";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '1';
    wait for cCLK_PER;
    -- Expect $20 to hold 0xFFFFFFDD

    -- Test Case 21:
    -- add $21, $19, $20 # $21 = $19 + $20
    s_rd         <= "10101";
    s_rs         <= "10011";
    s_rt         <= "10100";
    s_w_en       <= '1';
    s_imm        <= x"00000000";
    s_nAdd_Sub   <= '0';
    s_ALUSrc     <= '0';
    wait for cCLK_PER;
    -- Expect $21 to hold 0xFFFFFFE4

    wait;
  end process;
  
end behavior;