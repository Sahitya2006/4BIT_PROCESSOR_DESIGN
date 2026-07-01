library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity processor4bit is
    Port (
        clk   : in  STD_LOGIC;
        reset : in  STD_LOGIC;
        result: out STD_LOGIC_VECTOR(3 downto 0)
    );
end processor4bit;

architecture Behavioral of processor4bit is
    -- Registers
    signal R0, R1 : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal PC     : integer range 0 to 15 := 0;

    -- Instruction memory (hardcoded program)
    type mem_type is array (0 to 15) of STD_LOGIC_VECTOR(7 downto 0);
    signal IMEM : mem_type := (
        0 => "00000011", -- Load 3 into R0
        1 => "00011010", -- Load 10 into R1
        2 => "00100000", -- ADD R0+R1
        3 => "00110000", -- SUB R0-R1
        4 => "01000000", -- AND R0&R1
        5 => "01010000", -- OR R0|R1
        others => (others => '0')
    );

    signal instr : STD_LOGIC_VECTOR(7 downto 0);
begin
    process(clk, reset)
    begin
        if reset = '1' then
            R0 <= (others => '0');
            R1 <= (others => '0');
            PC <= 0;
            result <= (others => '0');
        elsif rising_edge(clk) then
            instr <= IMEM(PC);

            case instr(7 downto 4) is
                when "0000" => R0 <= instr(3 downto 0); -- Load immediate R0
                when "0001" => R1 <= instr(3 downto 0); -- Load immediate R1
                when "0010" => R0 <= std_logic_vector(unsigned(R0) + unsigned(R1));
                when "0011" => R0 <= std_logic_vector(unsigned(R0) - unsigned(R1));
                when "0100" => R0 <= R0 and R1;
                when "0101" => R0 <= R0 or R1;
                when others => null;
            end case;

            result <= R0;
            if PC < 15 then
                PC <= PC + 1;
            else
                PC <= 0; -- restart program or hold at last instruction
end if;

        end if;
    end process;
end Behavioral;

