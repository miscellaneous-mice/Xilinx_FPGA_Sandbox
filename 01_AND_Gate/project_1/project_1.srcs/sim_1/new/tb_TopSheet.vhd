library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_TopSheet is
    -- Testbench has no ports
end tb_TopSheet;

architecture Behavioral of tb_TopSheet is

    -- Internal signals to connect to your AND gate
    signal A   : STD_LOGIC := '0';
    signal B   : STD_LOGIC := '0';
    signal LED : STD_LOGIC;

begin

    -- Connect this testbench to your TopSheet module
    UUT: entity work.AND_OP
        port map (
            A_in   => A,
            B_in   => B,
            OP_out => LED
        );

    -- Test all 4 truth table combinations (10 ns each = 40 ns total)
    stim_proc: process
    begin
        -- 0 AND 0 = 0
        A <= '0'; B <= '0';
        wait for 10 ns;

        -- 0 AND 1 = 0
        A <= '0'; B <= '1';
        wait for 10 ns;

        -- 1 AND 0 = 0
        A <= '1'; B <= '0';
        wait for 10 ns;

        -- 1 AND 1 = 1
        A <= '1'; B <= '1';
        wait for 10 ns;

        wait; -- Stop the test here
    end process;

end Behavioral;