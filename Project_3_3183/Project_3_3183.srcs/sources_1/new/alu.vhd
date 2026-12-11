library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity alu is
    Port (
        input_a     : in  STD_LOGIC_VECTOR (63 downto 0);
        input_b     : in  STD_LOGIC_VECTOR (63 downto 0);
        alu_control : in  STD_LOGIC_VECTOR (3 downto 0);
        alu_result  : out STD_LOGIC_VECTOR (63 downto 0);
        zero        : out STD_LOGIC
    );
end alu;

architecture Behavioral of alu is
    signal result : STD_LOGIC_VECTOR (63 downto 0);
begin
    process(input_a, input_b, alu_control)
    begin
        case alu_control is
            when "0000" => -- AND
                result <= input_a and input_b;
            when "0001" => -- OR
                result <= input_a or input_b;
            when "0010" => -- ADD
                result <= std_logic_vector(signed(input_a) + signed(input_b));
            when "0110" => -- SUB
                result <= std_logic_vector(signed(input_a) - signed(input_b));
            when "0111" => -- PASS B (used by CBZ)
                result <= input_b;
            when "1100" => -- NOR
                result <= input_a nor input_b;
            when others =>
                result <= (others => '0');
        end case;
    end process;

    alu_result <= result;
    zero <= '1' when result = X"0000000000000000" else '0';
end Behavioral;