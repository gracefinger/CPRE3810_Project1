library IEEE;
use IEEE.std_logic_1164.all;

entity tb_barrelShifter is
    generic(gCLK_HPER   : time    := 10 ns);
end tb_barrelShifter;

architecture behavior of tb_barrelShifter is
    constant cCLK_PER  : time := gCLK_HPER * 2;

    component BarrelShifter is
        port(input_data : in  STD_LOGIC_VECTOR (31 downto 0);
             shift_amount : in  STD_LOGIC_VECTOR (4 downto 0);
             shift_dir : in  STD_LOGIC;
             shifted_data : out  STD_LOGIC_VECTOR (31 downto 0));
    end component;

    signal s_input      : std_logic_vector(31 downto 0);
    signal s_shamt      : std_logic_vector(4 downto 0);
    signal s_dir        : std_logic;
    signal s_output     : std_logic_vector(31 downto 0);
    signal CLK          : std_logic := '0';

begin

    barrelS: BarrelShifter
    port MAP(input_data => s_input,
             shift_amount => s_shamt,
             shift_dir => s_dir,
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

        --Test 1
        s_input <= x"00000001";
        s_shamt <= "00001";
        s_dir <= '0';
        wait for cCLK_PER;
        assert(s_output = x"00000002")
        report "Test 1 failed" severity error;

        wait;
  end process;
  
end behavior;