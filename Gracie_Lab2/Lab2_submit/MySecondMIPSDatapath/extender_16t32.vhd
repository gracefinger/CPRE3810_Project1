-------------------------------------------------------------------------
-- Grace Finger
-- CPR E 3810 - Spring 2025
-- Lab 2
-------------------------------------------------------------------------

-- extender_16t32.vhd

-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a MIPS 16-bit 
-- to 32-bit extender with control for zero or sign extension.
--
-- NOTES:
-- 02/17/25 - Created
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity extender_16t32 is 
    port(imm      : in std_logic_vector(15 downto 0);
         ctrl     : in std_logic;
         ext_imm  : out std_logic_vector(31 downto 0));
end extender_16t32;

architecture mixed of extender_16t32 is

signal s_out    : std_logic_vector(31 downto 0);
signal s_msb    : std_logic;
signal s_ctrl   : std_logic;
 
begin

    s_out(15 downto 0)  <= imm(15 downto 0);
    s_msb  <= imm(15);
    s_ctrl <= ctrl;

    with s_msb AND s_ctrl select
        s_out(31 downto 16) <= x"FFFF" when '1',
                               x"0000" when others;

    ext_imm  <= s_out;

end mixed;