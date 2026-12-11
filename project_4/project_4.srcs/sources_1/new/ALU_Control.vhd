library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ALU_Control is
    Port (
        ALUOp : in  std_logic_vector(1 downto 0);
        Opcode : in  std_logic_vector(10 downto 0);
        ALUControl : out std_logic_vector(3 downto 0)
    );
end ALU_Control;

architecture Behavioral of ALU_Control is
begin
    process(ALUOp, Opcode)
    begin
        case ALUOp is
            when "00" =>
                ALUControl <= "0010"; -- LDUR / STUR (ADD)
            when "01" =>
                ALUControl <= "0111"; -- CBZ (Pass input B)
            when "10" =>
                case Opcode is
                    when "10001011000" => ALUControl <= "0010"; -- ADD
                    when "11001011000" => ALUControl <= "0110"; -- SUB
                    when "10001010000" => ALUControl <= "0000"; -- AND
                    when "10101010000" => ALUControl <= "0001"; -- ORR
                    when others => ALUControl <= "0000";
                end case;
            when others =>
                ALUControl <= "0000";
        end case;
    end process;
end Behavioral;