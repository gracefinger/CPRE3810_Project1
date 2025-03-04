-------------------------------------------------------------------------
-- Grace Finger
-- CPR E 3810 - Spring 2025
-- Lab 1
-------------------------------------------------------------------------
-- ALU.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of an 
-- ALU with operation and source control using structural VHDL.
--
-- NOTES:
-- 02/01/25 - add_sub_control file created
-- 02/15/25 - file updated and renamed to ALU
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

-- Create ALU entity with port mappings
entity ALU is
    generic(WIDTH : integer := 32);
    port(A          : in std_logic_vector(WIDTH-1 downto 0);
         B          : in std_logic_vector(WIDTH-1 downto 0);
         nAdd_Sub   : in std_logic;
         ALUSrc     : in std_logic;
         imm        : in std_logic_vector(WIDTH-1 downto 0);
         o_sum      : out std_logic_vector(WIDTH-1 downto 0);
         o_carry    : out std_logic_vector(WIDTH-1 downto 0));
end ALU;

-- Declare ALU entity architecture components and signals
architecture structure of ALU is

    -- COMPONENTS
    -- N-bit One's Complementer
    component ones_comp is 
        generic(N : integer := 32);
        port(i_n       : in std_logic_vector(N-1 downto 0);
             o_n       : out std_logic_vector(N-1 downto 0));
    end component;

    -- N-bit 2 to 1 Mux
    component mux2t1_N is
        generic(N : integer := 32);
        port(i_S          : in std_logic;
             i_D0         : in std_logic_vector(N-1 downto 0);
             i_D1         : in std_logic_vector(N-1 downto 0);
             o_O          : out std_logic_vector(N-1 downto 0));
    end component;

    -- N-bit Ripple Carry Adder
    component ripple_carry_adder is
        generic(N : integer := 32);
        port(i_A               : in std_logic_vector(N-1 downto 0);
             i_B               : in std_logic_vector(N-1 downto 0);
             C_in              : in std_logic;
             S_out             : out std_logic_vector(N-1 downto 0);
             C_out             : out std_logic_vector(N-1 downto 0));
    end component;

    -- SIGNALS:
    -- Signal to carry muxed B operand vector
    signal s_op2        : std_logic_vector(WIDTH-1 downto 0);

    -- Signal to carry inverted B vector
    signal s_B_inv      : std_logic_vector(WIDTH-1 downto 0);

    -- Signal to carry muxed B given select bit
    signal s_B_ctrl     : std_logic_vector(WIDTH-1 downto 0);

begin

    -- Mux B and immediate value using ALUSrc as select
    muxImm: mux2t1_N
        generic MAP(N => WIDTH)
        port MAP(i_S            => ALUSrc,
                 i_D0           => B,
                 i_D1           => imm,
                 o_O            => s_op2);

    -- Invert muxed input using One's Complementer
    compB: ones_comp
        generic MAP(N => WIDTH)
        port MAP(i_n            => s_op2,
                 o_n            => s_B_inv);

    -- Mux inverted B and regular B using select bit nAdd_Sub
    muxB: mux2t1_N
        generic MAP(N => WIDTH)
        port MAP(i_S            => nAdd_Sub,
                 i_D0           => s_op2,
                 i_D1           => s_B_inv,
                 o_O            => s_B_ctrl);

    -- Sum A and muxed B with nAdd_Sub as the carry-in bit 
    sumAB: ripple_carry_adder
        generic MAP(N => WIDTH)
        port MAP(i_A            => A,
                 i_B            => s_B_ctrl,
                 C_in           => nAdd_Sub,
                 S_out          => o_sum,
                 C_out          => o_carry);

end structure;
