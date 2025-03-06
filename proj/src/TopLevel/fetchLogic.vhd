-----------------------------------------------------------------------
-- Emmett Cortese
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- fetchLogic.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains the strucutural vhdl of the fetch unit
-- 
-- 03/05/2025::Design created.
-------------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity fetch_Logic is
    Port(
         pc_input : in  STD_LOGIC_VECTOR (31 downto 0);   -- INPUT: Output from current PC Register
         --imem_input : in  STD_LOGIC_VECTOR (31 downto 0); -- INPUT: Output from Imem for current PC Register
         --jump_input : in STD_LOGIC;                       -- INPUT: Control signal, 1 means its a jump instruction
         --jumpR_input : in STD_LOGIC;                      -- INPUT: Control signal, 1 means its a jump register instruction
         --jumpAL_input : in STD_LOGIC;                     -- INPUT: Control signal, 1 means its a jump and link instruction
         --branchEQ_input : in STD_LOGIC;                   -- INPUT: Control signal, 1 means its a branch if equal instruction
         --branchNE_input : in STD_LOGIC;                   -- INPUT: Control signal, 1 means its a branch if not equal instruction
         --ALUZero_input : in STD_LOGIC;                    -- INPUT: Output from ALU, ANDed with BEQ and BNE signals for branch instructions
         --pc_output : out STD_LOGIC_VECTOR (31 downto 0);  -- OUTPUT: Whatever needs to be put into PC register next, could be PC+4 or jump destination
         pc4_output : out STD_LOGIC_VECTOR (31 downto 0); -- OUTPUT: Always outputs PC+4 regardless of instruction for JAL needs
    );
end fetch_Logic;

architecture structural of fetch_Logic is

    --signal s_jump : STD_LOGIC;
    --signal s_beq : STD_LOGIC;
    --signal s_bne : STD_LOGIC;
    --signal s_branch : STD_LOGIC;
    --signal s_PCplus4 : STD_LOGIC_VECTOR(31 downto 0);
    signal s_adderCout : STD_LOGIC_VECTOR(31 downto 0);

    /**
    component org2 is
        port(
             i_A : in STD_LOGIC;
             i_B : in STD_LOGIC:
             o_F : out STD_LOGIC);
    end component;

    component andg2 is
        port(
             i_A : in STD_LOGIC;
             i_B : in STD_LOGIC;
             o_F : out STD_LOGIC);
    end component;

    component mux2t1_N is
        port(
             i_S : in STD_LOGIC;
             i_D0 : in STD_LOGIC_VECTOR(31 downto 0);
             i_D1 : in STD_LOGIC_VECTOR(31 downto 0);
             o_O : out STD_LOGIC_VECTOR(31 downto 0));
    end component;**/

    component ripple_carry_adder is 
        port(
             i_A : in STD_LOGIC_VECTOR(31 downto 0);
             i_B : in STD_LOGIC_VECTOR(31 downto 0);
             C_in : in STD_LOGIC;
             S_out : out STD_LOGIC_VECTOR(31 downto 0);
             C_out : out STD_LOGIC_VECTOR(31 downto 0));
    end component;
begin
    
    /**
    orGate: org2 port map(
            i_A => jump_input;
            i_B => jumpAL_input;
            o_F => s_jump);

    andGate1: and2 port map(
            i_A => branchEQ_input;
            i_B => ALUZero_input;
            o_F => s_beq);

    andGate2: and2 port map(
            i_A => branchNE_input;
            i_B => ALUZero_input;
            o_F => s_bne);

    orGate2: org2 port map(
            i_A => s_beq;
            i_B => s_bne;
            o_F => s_branch);**/

    adder: ripple_carry_adder port map(
            i_A => pc_input;
            i_B => "0x00000004";
            C_in => "0";
            S_out => pc4_output;
            C_out => s_adderCout);
    end structural;

    

