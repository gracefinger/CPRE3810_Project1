library IEEE;
use IEEE.std_logic_1164.all;

entity tb_addSubUnit is
    generic(gCLK_HPER   : time    := 10 ns);
end tb_addSubUnit;

architecture behavior of tb_addSubUnit is
    constant cCLK_PER  : time := gCLK_HPER * 2;

    component addSubUnit is
        port(
            i_inputA : in std_logic_vector(31 downto 0);
            i_inputB : in std_logic_vector(31 downto 0);
            i_S : in std_logic;
            o_output : out std_logic_vector(31 downto 0);
            o_overflow : out std_logic_vector(31 downto 0));
    end component;

    signal s_inputA : std_logic_vector(31 downto 0);
    signal s_inputB : std_logic_vector(31 downto 0);
    signal s_S : std_logic;
    signal s_output : std_logic_vector(31 downto 0);
    signal s_overflow : std_logic_vector(31 downto 0);
    signal CLK : std_logic := '0';

begin

    addSub: addSubUnit
    port map(
        i_inputA => s_inputA,
        i_inputB => s_inputB,
        i_S => s_S,
        o_output => s_output,
        o_overflow => s_overflow);

    P_CLK: process
      begin
        CLK <= '0';
        wait for gCLK_HPER;
        CLK <= '1';
        wait for gCLK_HPER;
      end process;
    
    P_TB: process
    begin
        
        s_inputA <= x"00000001";
        s_inputB <= x"00000000";
        s_S <= '0';
        wait for cCLK_PER;
        assert(s_output = x"00000001")
        report "Test 0 failed" severity error;

        s_inputA <= x"00000001";
        s_inputB <= x"00000001";
        s_S <= '1';
        wait for cCLK_PER;
        assert(s_output = x"00000000")
        report "Test 1 failed" severity error;

        s_inputA <= x"0000000F";
        s_inputB <= x"0000000A";
        s_S <= '1';
        wait for cCLK_PER;
        assert(s_output = x"00000005")
        report "Test 2 failed" severity error;

        s_inputA <= x"00000006";
        s_inputB <= x"00000006";
        s_S <= '0';
        wait for cCLK_PER;
        assert(s_output = x"0000000C")
        report "Test 3 failed" severity error;

        wait;
    end process;
end behavior;