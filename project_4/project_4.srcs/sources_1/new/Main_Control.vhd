library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Main_Control is
    Port (
        Opcode : in  std_logic_vector(10 downto 0);
        Reg2Loc : out std_logic;
        ALUSrc : out std_logic;
        MemtoReg : out std_logic;
        RegWrite : out std_logic;
        MemRead : out std_logic;
        MemWrite : out std_logic;
        Branch : out std_logic;
        UncondBranch : out std_logic;
        ALUOp : out std_logic_vector(1 downto 0)
    );
end Main_Control;

architecture Behavioral of Main_Control is
begin
    process(Opcode)
    begin
        -- Default all outputs to '0' to prevent latches
        Reg2Loc <= '0';
        ALUSrc <= '0';
        MemtoReg <= '0';
        RegWrite <= '0';
        MemRead <= '0';
        MemWrite <= '0';
        Branch <= '0';
        UncondBranch <= '0';
        ALUOp <= "00";

        if std_match(Opcode, "1--0101-000") then
            -- R-format (ADD, SUB, AND, ORR)
            RegWrite <= '1';
            ALUOp <= "10";

        elsif Opcode = "11111000010" then
            -- LDUR
            ALUSrc <= '1';
            MemtoReg <= '1';
            RegWrite <= '1';
            MemRead <= '1';
            ALUOp <= "00";

        elsif Opcode = "11111000000" then
            -- STUR
            Reg2Loc <= '1';
            ALUSrc <= '1';
            MemWrite <= '1';
            ALUOp <= "00";

        elsif std_match(Opcode, "10110100---") then
            -- CBZ
            Reg2Loc <= '1';
            Branch <= '1';
            ALUOp <= "01";

        elsif std_match(Opcode, "000101-----") then
            -- B (Unconditional Branch)
            UncondBranch <= '1';
        end if;
    end process;
end Behavioral;