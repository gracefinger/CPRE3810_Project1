library IEEE;
use IEEE.std_logic_1164.all;

entity tb_branchLogic is
    generic(gCLK_HPER   : time    := 10 ns);
end tb_branchLogic;

architecture behavior of tb_branchLogic is
    constant cCLK_PER  : time := gCLK_HPER * 2;

    component branchLogic is
        port(
            i_adderOutput : in std_logic_vector(31 downto 0);
            i_beq : in std_logic;
            i_bne : in std_logic;
            o_branch : out std_logic);
    end component;

    signal s_adder : std_logic_vector(31 downto 0);
    signal s_beq : std_logic;
    signal s_bne : std_logic;
    signal s_branch : std_logic;
    signal CLK : std_logic := '0';

begin

    bLogic: branchLogic
    port map(
        i_adderOutput => s_adder,
        i_beq => s_beq,
        i_bne => s_bne,
        o_branch => s_branch);

    P_CLK: process
    begin
        CLK <= '0';
        wait for gCLK_HPER;
        CLK <= '1';
        wait for gCLK_HPER;
    end process;
      
    P_TB: process
    begin

        s_adder <= x"00000000";
        s_beq <= '1';
        s_bne <= '0';
        wait for cCLK_PER;
        assert(s_branch = '1')
        report "Test 1 failed" severity error;

        s_adder <= x"00000001";
        s_beq <= '1';
        s_bne <= '0';
        wait for cCLK_PER;
        assert(s_branch = '0')
        report "Test 2 failed" severity error;

        s_adder <= x"00000000";
        s_beq <= '0';
        s_bne <= '1';
        wait for cCLK_PER;
        assert(s_branch = '0')
        report "Test 3 failed" severity error;

        s_adder <= x"00000001";
        s_beq <= '0';
        s_bne <= '1';
        wait for cCLK_PER;
        assert(s_branch = '1')
        report "Test 4 failed" severity error;

        s_beq <= '0';
        s_bne <= '0';
        wait for cCLK_PER;
        assert(s_branch = '0')
        report "Test 5 failed" severity error;

    end process;
end behavior;