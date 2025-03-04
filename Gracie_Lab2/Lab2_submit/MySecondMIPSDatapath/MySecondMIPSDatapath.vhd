-------------------------------------------------------------------------
-- Grace Finger
-- CPR E 3810 - Spring 2025
-- Lab 2
-------------------------------------------------------------------------

-- MySecondMIPSDatapath.vhd

-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a MIPS datapath
-- that supports arithmetic and memory access instructions. 
--
-- NOTES:
-- 02/18/25 - Created
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use work.mux_bus.all;

entity MySecondMIPSDatapath is 
    port(rd         : in std_logic_vector(4 downto 0);
         rs         : in std_logic_vector(4 downto 0);
         rt         : in std_logic_vector(4 downto 0);
         w_reg      : in std_logic;
         imm        : in std_logic_vector(15 downto 0);
         nAdd_Sub   : in std_logic;
         ALUSrc     : in std_logic;
         MemtoReg   : in std_logic;
         MemWrite   : in std_logic;
         ext_ctrl   : in std_logic;
         RST        : in std_logic;
         CLK        : in std_logic);
end MySecondMIPSDatapath;

architecture mixed of MySecondMIPSDatapath is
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

    -- mem
    component mem is
        generic(DATA_WIDTH : natural := 32;
                ADDR_WIDTH : natural := 10);
        port(clk		: in std_logic;
             addr	    : in std_logic_vector((ADDR_WIDTH-1) downto 0);
             data	    : in std_logic_vector((DATA_WIDTH-1) downto 0);
             we		    : in std_logic;
             q		    : out std_logic_vector((DATA_WIDTH -1) downto 0));
    end component;
    
    -- extender
    component extender_16t32 is 
        port(imm      : in std_logic_vector(15 downto 0);
             ctrl     : in std_logic;
             ext_imm  : out std_logic_vector(31 downto 0));
    end component;

    -- 2t1_32 mux
    component mux2t1_N is
        generic(N : integer := 32); 
        port(i_S          : in std_logic;
             i_D0         : in std_logic_vector(N-1 downto 0);
             i_D1         : in std_logic_vector(N-1 downto 0);
             o_O          : out std_logic_vector(N-1 downto 0));
    end component;

    -- SIGNALS
    -- signal to carry regFile out_1 to ALU A input
    signal s_rs       : std_logic_vector(31 downto 0);

    -- signal to carry regFile out_2 to ALU B input
    signal s_rt       : std_logic_vector(31 downto 0);

    -- signal to carry ALU sum to i_data of regFile
    signal s_sum      : std_logic_vector(31 downto 0);

    --signal to carry ALU carry vector
    signal s_carry    : std_logic_vector(31 downto 0);

    --signal to carry memory q output
    signal s_q        : std_logic_vector(31 downto 0);

    --signal to carry extended immediate value
    signal s_ext_imm  : std_logic_vector(31 downto 0);

    --signal to carry muxed data input to regFile
    signal s_data     : std_logic_vector(31 downto 0);


begin

    reg: regFile
    port MAP(i_data     => s_data,
             rd         => rd,
             rs         => rs,
             rt         => rt,
             w_en       => w_reg,
             RST        => RST,
             CLK        => CLK,
             out_1      => s_rs,
             out_2      => s_rt);

    ext: extender_16t32
    port MAP(imm      => imm,
             ctrl     => ext_ctrl,
             ext_imm  => s_ext_imm);

    op: ALU
    generic MAP(WIDTH => 32)
    port MAP(A          => s_rs,
             B          => s_rt,
             nAdd_Sub   => nAdd_Sub,
             ALUSrc     => ALUSrc,
             imm        => s_ext_imm,
             o_sum      => s_sum,
             o_carry    => s_carry);

    dmem: mem
    generic MAP(DATA_WIDTH => 32,
                ADDR_WIDTH => 10)
    port MAP(clk		=> CLK,
             addr	    => s_sum(9 downto 0),
             data	    => s_rt,
             we		    => MemWrite,
             q		    => s_q);

    mux: mux2t1_N
    generic MAP(N  => 32)
    port MAP(i_S   => MemtoReg,
             i_D0  => s_sum,
             i_D1  => s_q,
             o_O   => s_data);

end mixed;