
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity BtnDebounceTb is
end BtnDebounceTb;

architecture sim of BtnDebounceTb is

    -- Testbench signals
    signal clk       : STD_LOGIC := '0';
    signal btn       : STD_LOGIC := '0';
    signal btn_pulse : STD_LOGIC;

    -- Clock period = 10 ns (100 MHz)
    constant CLK_PERIOD : time := 10 ns;

begin

    -- DUT instantiation
    DUT : entity work.BtnDebounce
        generic map (
            DEBOUCE_PERIOD => 2,
            CLK_FREQ       => 100_000_000
        )
        port map (
            clk       => clk,
            btn       => btn,
            btn_pulse => btn_pulse
        );

    -- Clock generation
    clk_process : process
    begin
        while true loop
            clk <= '0';
            wait for CLK_PERIOD / 2;
            clk <= '1';
            wait for CLK_PERIOD / 2;
        end loop;
    end process;

    -- Stimulus
    stim_process : process
    begin
    
        -- Initial idle
        btn <= '0';
        wait for 100 ns;
    
        -- TEST 1: Short press (1 ms)
        btn <= '1';
        wait for 1 ms;
    
        btn <= '0';
        wait for 100 ns;
    
        assert btn_pulse = '0'
            report "FAIL: Short press generated pulse"
            severity error;
    
        -- TEST 2: Valid press (3 ms)
        btn <= '1';
        wait for 3 ms;
    
        assert btn_pulse = '0'
            report "Checking pulse timing after completion"
            severity note;
    
        -- TEST 3: Hold button for another 3 ms
        wait for 3 ms;
    
        -- TEST 4: Release
        btn <= '0';
        wait for 100 ns;
    
        -- TEST 5: Press again
        btn <= '1';
        wait for 3 ms;
    
        btn <= '0';
    
        report "Simulation completed" severity note;
    
        wait;
    
    end process;

end sim;
