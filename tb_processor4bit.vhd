library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_processor4bit is
end tb_processor4bit;

architecture sim of tb_processor4bit is
    signal clk, reset : STD_LOGIC := '0';
    signal result     : STD_LOGIC_VECTOR(3 downto 0);

    component processor4bit
        Port (
            clk   : in  STD_LOGIC;
            reset : in  STD_LOGIC;
            result: out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

begin
    uut: processor4bit port map(clk, reset, result);

    -- Clock generation
    clk_process : process
    begin
        clk <= '0'; wait for 10 ns;
        clk <= '1'; wait for 10 ns;
    end process;

    -- Stimulus
    stim_proc: process
    begin
        reset <= '1'; wait for 20 ns;
        reset <= '0'; wait for 20 ns;

        wait for 200 ns; -- Run through instructions
        wait;
    end process;
end sim;

