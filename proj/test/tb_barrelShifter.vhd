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
    signal s_LR         : std_logic;
    signal s_LA         : std_logic;
    signal s_output     : std_logic_vector(31 downto 0);
    signal CLK          : std_logic := '0';

begin

    barrelS: BarrelShifter
    port MAP(i_data => s_input,
             i_shamt => s_shamt,
             i_nLeftRight => s_LR,
             i_nLogicalArithmetic => s_LA,
             o_data => s_output);

    P_CLK: process
    begin
      CLK <= '0';
      wait for gCLK_HPER;
      CLK <= '1';
      wait for gCLK_HPER;
    end process;

    P_TB: process
    begin

        --Test 0
        s_input <= x"00000001";
        s_shamt <= "00000";
        s_LR <= '0';
        s_LA <= '0';
        wait for cCLK_PER;
        assert(s_output = x"00000001")
        report "Test 0 failed" severity error;

        --Test 1
        s_input <= x"00000001";
        s_shamt <= "00001";
        s_LR <= '0';
        s_LA <= '0';
        wait for cCLK_PER;
        assert(s_output = x"00000002")
        report "Test 1 failed" severity error;

        --Test 2
        s_input <= x"00000001";
        s_shamt <= "00010";
        s_LR <= '0';
        s_LA <= '0';
        wait for cCLK_PER;
        assert(s_output = x"00000004")
        report "Test 2 failed" severity error;

        --Test 3
        s_input <= x"00000001";
        s_shamt <= "00011";
        s_LR <= '0';
        s_LA <= '0';
        wait for cCLK_PER;
        assert(s_output = x"00000008")
        report "Test 3 failed" severity error;

        --Test 4
        s_input <= x"00000001";
        s_shamt <= "00100";
        s_LR <= '0';
        s_LA <= '0';
        wait for cCLK_PER;
        assert(s_output = x"00000010")
        report "Test 4 failed" severity error;

        --Test 5
        s_input <= x"00000001";
        s_shamt <= "00101";
        s_LR <= '0';
        s_LA <= '0';
        wait for cCLK_PER;
        assert(s_output = x"00000020")
        report "Test 5 failed" severity error;

        --Test 6
        s_input <= x"00000001";
        s_shamt <= "00110";
        s_LR <= '0';
        s_LA <= '0';
        wait for cCLK_PER;
        assert(s_output = x"00000040")
        report "Test 6 failed" severity error;

        --Test 7
        s_input <= x"00000001";
        s_shamt <= "00111";
        s_LR <= '0';
        s_LA <= '0';
        wait for cCLK_PER;
        assert(s_output = x"00000080")
        report "Test 7 failed" severity error;

        --Test 8
        s_input <= x"00000001";
        s_shamt <= "01000";
        s_LR <= '0';
        s_LA <= '0';
        wait for cCLK_PER;
        assert(s_output = x"00000100")
        report "Test 8 failed" severity error;



        --SRL tests


        --Test 9
        s_input <= x"10000000";
        s_shamt <= "00001";
        s_LR <= '1';
        s_LA <= '0';
        wait for cCLK_PER;
        assert(s_output = x"08000000")
        report "Test 9 failed" severity error;

        --Test 10
        s_input <= x"10000000";
        s_shamt <= "00010";
        s_LR <= '1';
        s_LA <= '0';
        wait for cCLK_PER;
        assert(s_output = x"04000000")
        report "Test 10 failed" severity error;

        --Test 11
        s_input <= x"10000000";
        s_shamt <= "00011";
        s_LR <= '1';
        s_LA <= '0';
        wait for cCLK_PER;
        assert(s_output = x"02000000")
        report "Test 11 failed" severity error;

        --Test 12
        s_input <= x"10000000";
        s_shamt <= "00100";
        s_LR <= '1';
        s_LA <= '0';
        wait for cCLK_PER;
        assert(s_output = x"01000000")
        report "Test 12 failed" severity error;

        --Test 13
        s_input <= x"10000000";
        s_shamt <= "00101";
        s_LR <= '1';
        s_LA <= '0';
        wait for cCLK_PER;
        assert(s_output = x"00800000")
        report "Test 13 failed" severity error;

        --Test 14
        s_input <= x"10000000";
        s_shamt <= "00110";
        s_LR <= '1';
        s_LA <= '0';
        wait for cCLK_PER;
        assert(s_output = x"00400000")
        report "Test 14 failed" severity error;

        --Test 15
        s_input <= x"10000000";
        s_shamt <= "00111";
        s_LR <= '1';
        s_LA <= '0';
        wait for cCLK_PER;
        assert(s_output = x"00200000")
        report "Test 15 failed" severity error;

        --Test 16
        s_input <= x"10000000";
        s_shamt <= "01000";
        s_LR <= '1';
        s_LA <= '0';
        wait for cCLK_PER;
        assert(s_output = x"00100000")
        report "Test 16 failed" severity error;



        --SRA Tests


        --Test 17
        s_input <= x"80000000";
        s_shamt <= "00001";
        s_LR <= '1';
        s_LA <= '1';
        wait for cCLK_PER;
        assert(s_output = x"C0000000")
        report "Test 17 failed" severity error;

        --Test 18
        s_input <= x"80000000";
        s_shamt <= "00010";
        s_LR <= '1';
        s_LA <= '1';
        wait for cCLK_PER;
        assert(s_output = x"E0000000")
        report "Test 18 failed" severity error;

        --Test 19
        s_input <= x"80000000";
        s_shamt <= "00011";
        s_LR <= '1';
        s_LA <= '1';
        wait for cCLK_PER;
        assert(s_output = x"F0000000")
        report "Test 19 failed" severity error;

        --Test 20
        s_input <= x"80000000";
        s_shamt <= "00100";
        s_LR <= '1';
        s_LA <= '1';
        wait for cCLK_PER;
        assert(s_output = x"F8000000")
        report "Test 20 failed" severity error;

        --Test 21
        s_input <= x"80000000";
        s_shamt <= "00101";
        s_LR <= '1';
        s_LA <= '1';
        wait for cCLK_PER;
        assert(s_output = x"FC000000")
        report "Test 21 failed" severity error;

        --Test 22
        s_input <= x"80000000";
        s_shamt <= "00110";
        s_LR <= '1';
        s_LA <= '1';
        wait for cCLK_PER;
        assert(s_output = x"FE000000")
        report "Test 22 failed" severity error;

        --Test 23
        s_input <= x"80000000";
        s_shamt <= "00111";
        s_LR <= '1';
        s_LA <= '1';
        wait for cCLK_PER;
        assert(s_output = x"FF000000")
        report "Test 23 failed" severity error;

        --Test 24
        s_input <= x"80000000";
        s_shamt <= "01000";
        s_LR <= '1';
        s_LA <= '1';
        wait for cCLK_PER;
        assert(s_output = x"FF800000")
        report "Test 24 failed" severity error;

        --LUI Tests
        s_input <= x"00001001";
        s_shamt <= "10000";
        s_LR <= '0';
        s_LA <= '0';
        wait for cCLK_PER;
        assert(s_output = x"10010000")
        report "Test 25 failed" severity error;

        wait;
  end process;
  
end behavior;