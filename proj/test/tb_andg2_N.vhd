library IEEE;
use IEEE.std_logic_1164.all;

entity tb_andg2_N is
    generic(gCLK_HPER : time := 10 ns);
end tb_andg2_N;

architecture behavior of tb_andg2_N is
    constant cCLK_PER : time := gCLK_HPER * 2;

    component andg2_N is
        port(
            i_D0 : in std_logic_vector(31 downto 0);
            i_D1 : in std_logic_vector(31 downto 0);
            o_O : out std_logic_vector(31 downto 0));
    end component;

    signal s_D0 : std_logic_vector(31 downto 0);
    signal s_D1 : std_logic_vector(31 downto 0);
    signal s_O : std_logic_vector(31 downto 0);
    signal CLK : std_logic := '0';

begin
     
    andg: andg2_N
    port MAP(i_D0 => s_D0,
             i_D1 => s_D1,
             o_O => s_O);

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
        s_D0 <= x"00000000";
        s_D1 <= x"00000000";
        wait for cCLK_PER;
        assert(s_O = x"00000000")
        report "Test 0 failed" severity error;

        --Test 1
        s_D0 <= x"01010101";
        s_D1 <= x"00000000";
        wait for cCLK_PER;
        assert(s_O = x"00000000")
        report "Test 0 failed" severity error;

        --Test 2
        s_D0 <= x"01010101";
        s_D1 <= x"01010101";
        wait for cCLK_PER;
        assert(s_O = x"01010101")
        report "Test 0 failed" severity error;

        wait;
    end process;

end behavior;