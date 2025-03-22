library IEEE;
use IEEE.std_logic_1164.all;

entity branchLogic is
    port(
        i_adderOutput : in std_logic_vector(31 downto 0);
        i_beq : in std_logic;
        i_bne : in std_logic;
        o_branch : out std_logic);
end branchLogic;

architecture behavioral of branchLogic is
begin
    process (i_beq, i_bne, i_adderOutput)
    begin

        o_branch <= '0';

        case i_beq or i_bne is
            when '0' =>
                o_branch <= '0';
            when others =>
                case i_beq is
                    when '1' =>
                        case i_adderOutput is
                            when x"00000000" =>
                                o_branch <= '1';
                            when others =>
                                o_branch <= '0';
                        end case;
                    when others =>
                        case i_adderOutput is
                            when x"00000000" =>
                                o_branch <= '0';
                            when others =>
                                o_branch <= '1';
                        end case;
                end case;
        end case; 
    end process;
end behavioral;