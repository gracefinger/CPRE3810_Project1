-------------------------------------------------------------------------
-- Grace Finger
-- CPR E 3810 - Spring 2025
-- Lab 2
-------------------------------------------------------------------------

-- MyFirstMIPSDatapath.vhd

-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a MIPS datapath
-- consisting of a register file and ALU. 
--
-- NOTES:
-- 02/15/25 - Created
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use work.mux_bus.all;

entity MyFirstMIPSDatapath is 
    port(rd         : in std_logic_vector(4 downto 0);
         rs         : in std_logic_vector(4 downto 0);
         rt         : in std_logic_vector(4 downto 0);
         w_en       : in std_logic;
         imm        : in std_logic_vector(31 downto 0);
         nAdd_Sub   : in std_logic;
         ALUSrc     : in std_logic;
         RST        : in std_logic;
         CLK        : in std_logic);
end MyFirstMIPSDatapath;

architecture mixed of MyFirstMIPSDatapath is
    -- COMPONENTS
    -- regFile
    component regFile is
        port(i_data : in std_logic_vector(31 downto 0);
             rd     : in std_logic_vector(4 downto 0);
             rs     : in std_logic_vector(4 downto 0);
             rt     : in std_logic_vector(4 downto 0);
             w_en   : in std_logic;
             RST    : in std_logic;
             CLK    : in std_logic;
             out_1  : out std_logic_vector(31 downto 0);
             out_2  : out std_logic_vector(31 downto 0));
    end component;

    -- ALU
    component ALU is
        generic(WIDTH : integer := 32);
        port(A          : in std_logic_vector(WIDTH-1 downto 0);
             B          : in std_logic_vector(WIDTH-1 downto 0);
             nAdd_Sub   : in std_logic;
             ALUSrc     : in std_logic;
             imm        : in std_logic_vector(WIDTH-1 downto 0);
             o_sum      : out std_logic_vector(WIDTH-1 downto 0);
             o_carry    : out std_logic_vector(WIDTH-1 downto 0));
    end component;

    -- SIGNALS
    -- signal to carry regFile out_1 to ALU A input
    signal s_rs     : std_logic_vector(31 downto 0);

    -- signal to carry regFile out_2 to ALU B input
    signal s_rt     : std_logic_vector(31 downto 0);

    -- signal to carry ALU sum to i_data of regFile
    signal s_sum    : std_logic_vector(31 downto 0);

    --signal to carry ALU carry vector
    signal s_carry  : std_logic_vector(31 downto 0);

begin

    reg: regFile
    port MAP(i_data     => s_sum,
             rd         => rd,
             rs         => rs,
             rt         => rt,
             w_en       => w_en,
             RST        => RST,
             CLK        => CLK,
             out_1      => s_rs,
             out_2      => s_rt);

    op: ALU
    generic MAP(WIDTH => 32)
    port MAP(A          => s_rs,
             B          => s_rt,
             nAdd_Sub   => nAdd_Sub,
             ALUSrc     => ALUSrc,
             imm        => imm,
             o_sum      => s_sum,
             o_carry    => s_carry);

end mixed;