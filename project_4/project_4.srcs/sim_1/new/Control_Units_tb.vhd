library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Control_Units_tb is
end Control_Units_tb;

architecture Behavioral of Control_Units_tb is
    signal Opcode : std_logic_vector(10 downto 0) := (others => '0');
    signal Reg2Loc : std_logic;
    signal ALUSrc : std_logic;
    signal MemtoReg : std_logic;
    signal RegWrite : std_logic;
    signal MemRead : std_logic;
    signal MemWrite : std_logic;
    signal Branch : std_logic;
    signal UncondBranch : std_logic;
    signal ALUOp : std_logic_vector(1 downto 0);
    signal ALUControl : std_logic_vector(3 downto 0);
begin
    UUT_Main: entity work.Main_Control
        port map (
            Opcode => Opcode,
            Reg2Loc => Reg2Loc,
            ALUSrc => ALUSrc,
            MemtoReg => MemtoReg,
            RegWrite => RegWrite,
            MemRead => MemRead,
            MemWrite  => MemWrite,
            Branch => Branch,
            UncondBranch => UncondBranch,
            ALUOp => ALUOp
        );

    UUT_ALU: entity work.ALU_Control
        port map (
            ALUOp => ALUOp,
            Opcode => Opcode,
            ALUControl => ALUControl
        );

    stim_proc: process
    begin
        Opcode <= "10001011000"; wait for 10 ns; -- ADD  (expect ALUControl = 0010, RegWrite = 1)
        Opcode <= "11001011000"; wait for 10 ns; -- SUB  (expect ALUControl = 0110, RegWrite = 1)
        Opcode <= "10001010000"; wait for 10 ns; -- AND  (expect ALUControl = 0000, RegWrite = 1)
        Opcode <= "10101010000"; wait for 10 ns; -- ORR  (expect ALUControl = 0001, RegWrite = 1)
        Opcode <= "11111000010"; wait for 10 ns; -- LDUR (expect ALUControl = 0010, MemRead/MemtoReg/ALUSrc/RegWrite = 1)
        Opcode <= "11111000000"; wait for 10 ns; -- STUR (expect ALUControl = 0010, Reg2Loc/ALUSrc/MemWrite = 1)
        Opcode <= "10110100000"; wait for 10 ns; -- CBZ  (expect ALUControl = 0111, Reg2Loc/Branch = 1)
        Opcode <= "00010100000"; wait for 10 ns; -- B    (expect UncondBranch = 1, all writes = 0)
        wait;
    end process;
end Behavioral;