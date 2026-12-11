library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity alu_tb is
end alu_tb;

architecture Behavioral of alu_tb is

    component alu
        Port (
            input_a     : in  STD_LOGIC_VECTOR (63 downto 0);
            input_b     : in  STD_LOGIC_VECTOR (63 downto 0);
            alu_control : in  STD_LOGIC_VECTOR (3 downto 0);
            alu_result  : out STD_LOGIC_VECTOR (63 downto 0);
            zero        : out STD_LOGIC
        );
    end component;

    signal input_a     : STD_LOGIC_VECTOR (63 downto 0) := (others => '0');
    signal input_b     : STD_LOGIC_VECTOR (63 downto 0) := (others => '0');
    signal alu_control : STD_LOGIC_VECTOR (3 downto 0)  := (others => '0');
    signal alu_result  : STD_LOGIC_VECTOR (63 downto 0);
    signal zero        : STD_LOGIC;

begin

    uut: alu
        port map (
            input_a     => input_a,
            input_b     => input_b,
            alu_control => alu_control,
            alu_result  => alu_result,
            zero        => zero
        );

    stim_proc : process
    begin
        -- Set inputs to 10 (0xA) and 6 (0x6)
        input_a <= X"000000000000000A";
        input_b <= X"0000000000000006";

        alu_control <= "0000"; -- AND -> 0x2
        wait for 20 ns;

        alu_control <= "0001"; -- OR -> 0xE
        wait for 20 ns;

        alu_control <= "0010"; -- ADD -> 0x10 (16)
        wait for 20 ns;

        alu_control <= "0110"; -- SUB -> 0x4
        wait for 20 ns;

        alu_control <= "0111"; -- PASS B -> 0x6
        wait for 20 ns;

        alu_control <= "1100"; -- NOR -> 0xFFFFFFFFFFFFFFF1
        wait for 20 ns;

        -- Zero flag test: 10 - 10 = 0
        input_b     <= X"000000000000000A";
        alu_control <= "0110";
        wait for 20 ns;

        wait;
    end process;

end Behavioral;