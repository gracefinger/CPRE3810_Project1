-------------------------------------------------------------------------
-- Grace Finger
-- CPR E 3810 - Spring 2025
-- Project 1
-------------------------------------------------------------------------

-- controlUnit.vhd

-------------------------------------------------------------------------
-- DESCRIPTION: This file contains the control unit for a single
-- cycle MIPS processor.
--
-- NOTES:
-- 03/05/25 - Created
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity controlUnit is 
    port(i_opcode       : in std_logic_vector(5 downto 0);
         i_funct        : in std_logic_vector(5 downto 0);
         o_ALUControl   : out std_logic_vector(3 downto 0);
         o_ALUSrc       : out std_logic;
         o_MemtoReg     : out std_logic;
         o_DMemWrite    : out std_logic;
         o_DMemRead     : out std_logic;
         o_RegWrite     : out std_logic;
         o_RegDst       : out std_logic;
         o_Overflow     : out std_logic;
         o_ExtImm       : out std_logic;
         o_JumpAndLink  : out std_logic;
         o_Jump         : out std_logic;
         o_JumpReg      : out std_logic;
         o_BEQ          : out std_logic;
         o_BNE          : out std_logic;
         o_Halt         : out std_logic);
end controlUnit;

architecture behavioral of controlUnit is

begin
    process(i_opcode, i_funct)
    begin 
        case i_opcode is        when "000000"  =>  -- R-type
                        case i_funct is 
                            when "100000"  =>  -- add
                            o_ALUControl    <= "0100"; -- ALU should perform add operation
                            o_ALUSrc        <= '0';    -- ALU source B should be from regFile
                            o_MemtoReg      <= '0';    -- ALU result goes to regFile write port
                            o_DMemWrite     <= '0';    -- not writing to dmem
                            o_DMemRead      <= '0';    -- not reading from dmem
                            o_RegWrite      <= '1';    -- writing to a register
                            o_RegDst        <= '1';    -- rd is our dest
                            o_Overflow      <= '1';    -- detects overflow
                            o_ExtImm        <= '0';    -- don't care (zero extended default)
                            o_JumpAndLink   <= '0';    -- not a jal
                            o_Jump          <= '0';    -- not a jump
                            o_JumpReg       <= '0';    -- not a jr
                            o_Halt          <= '0';    -- not halt
                            o_BEQ           <= '0';    -- not a beq
                            o_BNE           <= '0';    -- not a bne

                            when "100001"  =>  -- addu
                            o_ALUControl    <= "0100"; -- ALU should perform add operation
                            o_ALUSrc        <= '0';    -- ALU source B should be from regFile
                            o_MemtoReg      <= '0';    -- ALU result goes to regFile write port
                            o_DMemWrite     <= '0';    -- not writing to dmem
                            o_DMemRead      <= '0';    -- not reading from dmem
                            o_RegWrite      <= '1';    -- writing to a register
                            o_RegDst        <= '1';    -- rd is our dest
                            o_Overflow      <= '0';    -- does not detect overflow
                            o_ExtImm        <= '0';    -- don't care (zero extended default)
                            o_JumpAndLink   <= '0';    -- not a jal
                            o_Jump          <= '0';    -- not a jump
                            o_JumpReg       <= '0';    -- not a jr
                            o_Halt          <= '0';    -- not halt
                            o_BEQ           <= '0';    -- not a beq
                            o_BNE           <= '0';    -- not a bne

                            when "100100"  => -- and
                            o_ALUControl    <= "0000"; -- ALU should perform AND operation
                            o_ALUSrc        <= '0';    -- ALU source B should be from regFile
                            o_MemtoReg      <= '0';    -- ALU result goes to regFile write port
                            o_DMemWrite     <= '0';    -- not writing to dmem
                            o_DMemRead      <= '0';    -- not reading from dmem
                            o_RegWrite      <= '1';    -- writing to a register
                            o_RegDst        <= '1';    -- rd is our dest
                            o_Overflow      <= '0';    -- does not detect overflow
                            o_ExtImm        <= '0';    -- don't care (zero extended default)
                            o_JumpAndLink   <= '0';    -- not a jal
                            o_Jump          <= '0';    -- not a jump
                            o_Halt          <= '0';    -- not halt
                            o_BEQ        <= '0';    -- not a branch

                            when "100111"  => -- nor
                            o_ALUControl    <= "0010"; -- ALU should perform NOR operation
                            o_ALUSrc        <= '0';    -- ALU source B should be from regFile
                            o_MemtoReg      <= '0';    -- ALU result goes to regFile write port
                            o_DMemWrite     <= '0';    -- not writing to dmem
                            o_DMemRead      <= '0';    -- not reading from dmem
                            o_RegWrite      <= '1';    -- writing to a register
                            o_RegDst        <= '1';    -- rd is our dest
                            o_Overflow      <= '0';    -- does not detect overflow
                            o_ExtImm        <= '0';    -- don't care (zero extended default)
                            o_JumpAndLink   <= '0';    -- not a jal
                            o_Jump          <= '0';    -- not a jump
                            o_Halt          <= '0';    -- not halt
                            o_BEQ        <= '0';    -- not a branch

                            when "100110"  => -- xor
                            o_ALUControl    <= "0011"; -- ALU should perform XOR operation
                            o_ALUSrc        <= '0';    -- ALU source B should be from regFile
                            o_MemtoReg      <= '0';    -- ALU result goes to regFile write port
                            o_DMemWrite     <= '0';    -- not writing to dmem
                            o_DMemRead      <= '0';    -- not reading from dmem
                            o_RegWrite      <= '1';    -- writing to a register
                            o_RegDst        <= '1';    -- rd is our dest
                            o_Overflow      <= '0';    -- does not detect overflow
                            o_ExtImm        <= '0';    -- don't care (zero extended default)
                            o_JumpAndLink   <= '0';    -- not a jal
                            o_Jump          <= '0';    -- not a jump
                            o_Halt          <= '0';    -- not halt
                            o_BEQ        <= '0';    -- not a branch

                            when "100101"  => -- or
                            o_ALUControl    <= "0001"; -- ALU should perform OR operation
                            o_ALUSrc        <= '0';    -- ALU source B should be from regFile
                            o_MemtoReg      <= '0';    -- ALU result goes to regFile write port
                            o_DMemWrite     <= '0';    -- not writing to dmem
                            o_DMemRead      <= '0';    -- not reading from dmem
                            o_RegWrite      <= '1';    -- writing to a register
                            o_RegDst        <= '1';    -- rd is our dest
                            o_Overflow      <= '0';    -- does not detect overflow
                            o_ExtImm        <= '0';    -- don't care (zero extended default)
                            o_JumpAndLink   <= '0';    -- not a jal
                            o_Jump          <= '0';    -- not a jump
                            o_Halt          <= '0';    -- not halt
                            o_BEQ        <= '0';    -- not a branch

                            when "101010"  => -- slt
                            o_ALUControl    <= "1001"; -- ALU should perform set on less than operation
                            o_ALUSrc        <= '0';    -- ALU source B should be from regFile
                            o_MemtoReg      <= '0';    -- ALU result goes to regFile write port
                            o_DMemWrite     <= '0';    -- not writing to dmem
                            o_DMemRead      <= '0';    -- not reading from dmem
                            o_RegWrite      <= '1';    -- writing to a register
                            o_RegDst        <= '1';    -- rd is our dest
                            o_Overflow      <= '0';    -- does not detect overflow
                            o_ExtImm        <= '0';    -- don't care (zero extended default)
                            o_JumpAndLink   <= '0';    -- not a jal
                            o_Jump          <= '0';    -- not a jump
                            o_Halt          <= '0';    -- not halt
                            o_BEQ        <= '0';    -- not a branch

                            -- when "000000"  => -- sll

                            -- when "000010"  => -- srl

                            -- when "000011"  => -- sra

                            when "100010"  => -- sub
                            o_ALUControl    <= "0101"; -- ALU should perform subtract operation
                            o_ALUSrc        <= '0';    -- ALU source B should be from regFile
                            o_MemtoReg      <= '0';    -- ALU result goes to regFile write port
                            o_DMemWrite     <= '0';    -- not writing to dmem
                            o_DMemRead      <= '0';    -- not reading from dmem
                            o_RegWrite      <= '1';    -- writing to a register
                            o_RegDst        <= '1';    -- rd is our dest
                            o_Overflow      <= '1';    -- detects overflow
                            o_ExtImm        <= '0';    -- don't care (zero extended default)
                            o_JumpAndLink   <= '0';    -- not a jal
                            o_Jump          <= '0';    -- not a jump
                            o_Halt          <= '0';    -- not halt
                            o_BEQ        <= '0';    -- not a branch

                            when "100011"  => -- subu
                            o_ALUControl    <= "0101"; -- ALU should perform subtract operation
                            o_ALUSrc        <= '0';    -- ALU source B should be from regFile
                            o_MemtoReg      <= '0';    -- ALU result goes to regFile write port
                            o_DMemWrite     <= '0';    -- not writing to dmem
                            o_DMemRead      <= '0';    -- not reading from dmem
                            o_RegWrite      <= '1';    -- writing to a register
                            o_RegDst        <= '1';    -- rd is our dest
                            o_Overflow      <= '0';    -- does not detect overflow
                            o_ExtImm        <= '0';    -- don't care (zero extended default)
                            o_JumpAndLink   <= '0';    -- not a jal
                            o_Jump          <= '0';    -- not a jump
                            o_Halt          <= '0';    -- not halt
                            o_BEQ        <= '0';    -- not a branch

                        end case;

            when "001000"  => -- addi
            o_ALUControl    <= "0100"; -- ALU should perform add operation
            o_ALUSrc        <= '1';    -- ALU source B should be from immediate
            o_MemtoReg      <= '0';    -- ALU result goes to regFile write port
            o_DMemWrite     <= '0';    -- not writing to dmem
            o_DMemRead      <= '0';    -- not reading from dmem
            o_RegWrite      <= '1';    -- writing to a register
            o_RegDst        <= '0';    -- rt is our dest
            o_Overflow      <= '1';    -- detects overflow
            o_ExtImm        <= '1';    -- sign extended immediate
            o_JumpAndLink   <= '0';    -- not a jal
            o_Jump          <= '0';    -- not a jump
            o_Halt          <= '0';    -- not halt
            o_BEQ        <= '0';    -- not a branch

            when "001001"  => -- addiu
            o_ALUControl    <= "0100"; -- ALU should perform add operation
            o_ALUSrc        <= '1';    -- ALU source B should be from immediate
            o_MemtoReg      <= '0';    -- ALU result goes to regFile write port
            o_DMemWrite     <= '0';    -- not writing to dmem
            o_DMemRead      <= '0';    -- not reading from dmem
            o_RegWrite      <= '1';    -- writing to a register
            o_RegDst        <= '0';    -- rt is our dest
            o_Overflow      <= '0';    -- does not detect overflow
            o_ExtImm        <= '1';    -- sign extended immediate
            o_JumpAndLink   <= '0';    -- not a jal
            o_Jump          <= '0';    -- not a jump
            o_Halt          <= '0';    -- not halt
            o_BEQ        <= '0';    -- not a branch

            when "001001"  => -- andi
            o_ALUControl    <= "0000"; -- ALU should perform AND operation
            o_ALUSrc        <= '1';    -- ALU source B should be from immediate
            o_MemtoReg      <= '0';    -- ALU result goes to regFile write port
            o_DMemWrite     <= '0';    -- not writing to dmem
            o_DMemRead      <= '0';    -- not reading from dmem
            o_RegWrite      <= '1';    -- writing to a register
            o_RegDst        <= '0';    -- rt is our dest
            o_Overflow      <= '0';    -- does not detect overflow
            o_ExtImm        <= '0';    -- zero extended immediate
            o_JumpAndLink   <= '0';    -- not a jal
            o_Jump          <= '0';    -- not a jump
            o_Halt          <= '0';    -- not halt
            o_BEQ        <= '0';    -- not a branch

            when "001111"  => -- lui 
            o_ALUControl    <= "1100"; -- ALU should perform lui operation
            o_ALUSrc        <= '1';    -- ALU source B should be from immediate
            o_MemtoReg      <= '0';    -- ALU result goes to regFile write port
            o_DMemWrite     <= '0';    -- not writing to dmem
            o_DMemRead      <= '0';    -- not reading from dmem
            o_RegWrite      <= '1';    -- writing to a register
            o_RegDst        <= '0';    -- rt is our dest
            o_Overflow      <= '0';    -- does not detect overflow
            o_ExtImm        <= '0';    -- zero extended immediate
            o_JumpAndLink   <= '0';    -- not a jal
            o_Jump          <= '0';    -- not a jump
            o_Halt          <= '0';    -- not halt
            o_BEQ        <= '0';    -- not a branch

            when "100011"  => -- lw 
            o_ALUControl    <= "0100"; -- ALU should perform add operation
            o_ALUSrc        <= '1';    -- ALU source B should be from immediate
            o_MemtoReg      <= '0';    -- ALU result goes to regFile write port
            o_DMemWrite     <= '0';    -- not writing to dmem
            o_DMemRead      <= '1';    -- reading from dmem
            o_RegWrite      <= '1';    -- writing to a register
            o_RegDst        <= '0';    -- rt is our dest
            o_Overflow      <= '0';    -- does not detect overflow
            o_ExtImm        <= '1';    -- sign extended immediate
            o_JumpAndLink   <= '0';    -- not a jal
            o_Jump          <= '0';    -- not a jump
            o_Halt          <= '0';    -- not halt
            o_BEQ        <= '0';    -- not a branch

            when "001110"  => -- xori 
            o_ALUControl    <= "0011"; -- ALU should perform XOR operation
            o_ALUSrc        <= '1';    -- ALU source B should be from immediate
            o_MemtoReg      <= '0';    -- ALU result goes to regFile write port
            o_DMemWrite     <= '0';    -- not writing to dmem
            o_DMemRead      <= '0';    -- not reading from dmem
            o_RegWrite      <= '1';    -- writing to a register
            o_RegDst        <= '0';    -- rt is our dest
            o_Overflow      <= '0';    -- does not detect overflow
            o_ExtImm        <= '0';    -- zero extended immediate
            o_JumpAndLink   <= '0';    -- not a jal
            o_Jump          <= '0';    -- not a jump
            o_Halt          <= '0';    -- not halt
            o_BEQ        <= '0';    -- not a branch

            when "001101"  => -- ori 
            o_ALUControl    <= "0001"; -- ALU should perform OR operation
            o_ALUSrc        <= '1';    -- ALU source B should be from immediate
            o_MemtoReg      <= '0';    -- ALU result goes to regFile write port
            o_DMemWrite     <= '0';    -- not writing to dmem
            o_DMemRead      <= '0';    -- not reading from dmem
            o_RegWrite      <= '1';    -- writing to a register
            o_RegDst        <= '0';    -- rt is our dest
            o_Overflow      <= '0';    -- does not detect overflow
            o_ExtImm        <= '0';    -- zero extended immediate
            o_JumpAndLink   <= '0';    -- not a jal
            o_Jump          <= '0';    -- not a jump
            o_Halt          <= '0';    -- not halt
            o_BEQ        <= '0';    -- not a branch

            when "001010"  => -- slti 
            o_ALUControl    <= "1001"; -- ALU should perform set on less than operation
            o_ALUSrc        <= '1';    -- ALU source B should be from immediate
            o_MemtoReg      <= '0';    -- ALU result goes to regFile write port
            o_DMemWrite     <= '0';    -- not writing to dmem
            o_DMemRead      <= '0';    -- not reading from dmem
            o_RegWrite      <= '1';    -- writing to a register
            o_RegDst        <= '0';    -- rt is our dest
            o_Overflow      <= '0';    -- does not detect overflow
            o_ExtImm        <= '1';    -- sign extended immediate
            o_JumpAndLink   <= '0';    -- not a jal
            o_Jump          <= '0';    -- not a jump
            o_Halt          <= '0';    -- not halt
            o_BEQ        <= '0';    -- not a branch

            when "101011"  => -- sw 
            o_ALUControl    <= "0100"; -- ALU should perform add operation
            o_ALUSrc        <= '1';    -- ALU source B should be from immediate
            o_MemtoReg      <= '0';    -- ALU result goes to regFile write port (default)
            o_DMemWrite     <= '1';    -- writing to dmem
            o_DMemRead      <= '0';    -- not reading from dmem
            o_RegWrite      <= '0';    -- not writing to a register
            o_RegDst        <= '0';    -- rt is our dest (default)
            o_Overflow      <= '0';    -- does not detect overflow
            o_ExtImm        <= '1';    -- sign extended immediate
            o_JumpAndLink   <= '0';    -- not a jal
            o_Jump          <= '0';    -- not a jump
            o_Halt          <= '0';    -- not halt
            o_BEQ        <= '0';    -- not a branch

            when "000100"  => -- beq 
            o_ALUControl    <= "1010"; -- ALU should perform beq operation
            o_ALUSrc        <= '1';    -- ALU source B should be from immediate
            o_MemtoReg      <= '0';    -- ALU result goes to regFile write port (default)
            o_DMemWrite     <= '0';    -- not writing to dmem
            o_DMemRead      <= '0';    -- not reading from dmem
            o_RegWrite      <= '0';    -- not writing to a register
            o_RegDst        <= '0';    -- rt is our dest (default)
            o_Overflow      <= '0';    -- does not detect overflow
            o_ExtImm        <= '1';    -- sign extended immediate
            o_JumpAndLink   <= '0';    -- not a jal
            o_Jump          <= '0';    -- not a jump
            o_Halt          <= '0';    -- not halt
            o_BEQ        <= '1';    -- branch

            when "000101"  => -- bne 
            o_ALUControl    <= "1011"; -- ALU should perform beq operation
            o_ALUSrc        <= '1';    -- ALU source B should be from immediate
            o_MemtoReg      <= '0';    -- ALU result goes to regFile write port (default)
            o_DMemWrite     <= '0';    -- not writing to dmem
            o_DMemRead      <= '0';    -- not reading from dmem
            o_RegWrite      <= '0';    -- not writing to a register
            o_RegDst        <= '0';    -- rt is our dest (default)
            o_Overflow      <= '0';    -- does not detect overflow
            o_ExtImm        <= '1';    -- sign extended immediate
            o_JumpAndLink   <= '0';    -- not a jal
            o_Jump          <= '0';    -- not a jump
            o_Halt          <= '0';    -- not halt
            o_BEQ        <= '1';    -- branch

            when "000010"  => -- jump 
            o_ALUControl    <= "1111"; -- default (do nothing)
            o_ALUSrc        <= '1';    -- ALU source B should be from immediate
            o_MemtoReg      <= '0';    -- ALU result goes to regFile write port (default)
            o_DMemWrite     <= '0';    -- not writing to dmem
            o_DMemRead      <= '0';    -- not reading from dmem
            o_RegWrite      <= '0';    -- not writing to a register
            o_RegDst        <= '0';    -- rt is our dest (default)
            o_Overflow      <= '0';    -- does not detect overflow
            o_ExtImm        <= '1';    -- sign extended immediate
            o_JumpAndLink   <= '0';    -- not a jal
            o_Jump          <= '1';    -- jump
            o_Halt          <= '0';    -- not halt
            o_BEQ        <= '0';    -- not a branch

            when "000011"  => -- jal 
            o_ALUControl    <= "1111"; -- default (do nothing)
            o_ALUSrc        <= '1';    -- ALU source B should be from immediate (don't care)
            o_MemtoReg      <= '0';    -- ALU result goes to regFile write port (default)
            o_DMemWrite     <= '0';    -- not writing to dmem
            o_DMemRead      <= '0';    -- not reading from dmem
            o_RegWrite      <= '1';    -- writing to a register
            o_RegDst        <= '0';    -- rt is our dest (default)
            o_Overflow      <= '0';    -- does not detect overflow
            o_ExtImm        <= '0';    -- don't care (zero extended default)
            o_JumpAndLink   <= '1';    -- jal
            o_Jump          <= '0';    -- not a jump
            o_Halt          <= '0';    -- not halt
            o_BEQ        <= '0';    -- not a branch

        end case;


end behavioral;