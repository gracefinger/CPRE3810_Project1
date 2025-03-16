library IEEE;
use IEEE.std_logic_1164.all;

entity tb_barrelShifter is
    generic(gCLK_HPER   : time    := 10 ns);
end tb_barrelShifter;

architecture behavior of tb_barrelShifter is
    constant cCLK_PER  : time := gCLK_HPER * 2;

    component BarrelShifter is
        port(
            i_shamt : in std_logic_vector(4 downto 0); --amount to shift by
            i_nLeftRight : in std_logic; --0 => shift left, 1 => shift i_right
            i_nLogicalArithmetic : in std_logic; -- 0 => logical, 1 => arithmetic
            i_data : in std_logic_vector(31 downto 0); --input data
            o_data : out std_logic_vector(31 downto 0)); --data shifted
    end component;

    signal s_input      : std_logic_vector(31 downto 0);
    signal s_shamt      : std_logic_vector(4 downto 0);
    signal s_sllIN        : std_logic;
    signal s_srlIN        : std_logic;
    signal s_sraIN        : std_logic;
    signal s_output     : std_logic_vector(31 downto 0);
    signal CLK          : std_logic := '0';

begin

    barrelS: BarrelShifter
    port MAP(input => s_input,
             shift_amount => s_shamt,
             sllInput => s_sllIN,
             srlInput => s_srlIN,
             sraInput => s_sraIN,
             shifted_data => s_output);

    P_CLK: process
    begin
      CLK <= '0';
      wait for gCLK_HPER;
      CLK <= '1';
      wait for gCLK_HPER;
    end process;

    P_TB: process
    begin

        s_output <= x"00000000";

        --Test 1
        s_input <= x"00000001";
        s_shamt <= "00001";
        s_sllIN <= '0';
        s_srlIN <= '0';
        s_sraIN <= '0';
        wait for cCLK_PER;
        assert(s_output = x"00000000")
        report "Test 1 failed" severity error;

        --Test 2
        s_input <= x"00000001";
        s_shamt <= "00001";
        s_sllIN <= '0';
        s_srlIN <= '1';
        s_sraIN <= '0';
        wait for cCLK_PER;
        assert(s_output = x"00000000")
        report "Test 2 failed" severity error;

        --Test 3
        s_input <= x"00000001";
        s_shamt <= "00001";
        s_sllIN <= '1';
        s_srlIN <= '0';
        s_sraIN <= '0';
        wait for cCLK_PER;
        assert(s_output = x"00000002")
        report "Test 3 failed" severity error;

        --Test 4
        s_input <= x"00000001";
        s_shamt <= "00001";
        s_sllIN <= '0';
        s_srlIN <= '0';
        s_sraIN <= '1';
        wait for cCLK_PER;
        assert(s_output = x"00000000")
        report "Test 4 failed" severity error;

        --Test 5
        s_input <= x"00000001";
        s_shamt <= "00010";
        s_sllIN <= '1';
        s_srlIN <= '0';
        s_sraIN <= '0';
        wait for cCLK_PER;
        assert(s_output = x"00000003")
        report "Test 5 failed" severity error;

        --Test 6
        s_input <= x"00000001";
        s_shamt <= "00011";
        s_sllIN <= '1';
        s_srlIN <= '0';
        s_sraIN <= '0';
        wait for cCLK_PER;
        assert(s_output = x"00000004")
        report "Test 6 failed" severity error;

        wait;
  end process;
  
end behavior;