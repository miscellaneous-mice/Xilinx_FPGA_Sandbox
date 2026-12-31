
----------------------------------------------------------------------------------
-- Module Name: DualPortRamTb - sim
----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity DualPortRamTb is
end DualPortRamTb;

architecture sim of DualPortRamTb is

    -- Testbench signals
    signal clk   : std_logic := '0';

    signal we    : std_logic := '0';
    signal waddr : std_logic_vector(5 downto 0) := (others => '0');
    signal wdata : std_logic_vector(11 downto 0) := (others => '0');

    signal re    : std_logic := '0';
    signal raddr : std_logic_vector(5 downto 0) := (others => '0');
    signal rdata : std_logic_vector(11 downto 0);

    constant CLK_PERIOD : time := 10 ns;

begin

    -- DUT instantiation
    DUT : entity work.DualPortRam
        generic map (
            ADDR_WIDTH => 6,
            DATA_WIDTH => 12
        )
        port map (
            clk   => clk,
            we    => we,
            waddr => waddr,
            wdata => wdata,
            re    => re,
            raddr => raddr,
            rdata => rdata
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

        -- Test 1: Write data into address 5
        wait until falling_edge(clk);

        we    <= '1';
        waddr <= "000101";
        wdata <= x"ABC";

        wait until falling_edge(clk);
        we <= '0';

        -- Test 2: Read data from address 5
        re    <= '1';
        raddr <= "000101";

        wait until rising_edge(clk);
        wait for 1 ns;

        assert rdata = x"ABC"
            report "TEST 1 FAILED: Incorrect data read from address 5"
            severity error;

        -- Test 3: Write another address
        wait until falling_edge(clk);

        we    <= '1';
        waddr <= "001010";
        wdata <= x"123";

        wait until falling_edge(clk);
        we <= '0';

        -- Test 4: Read from address 10
        raddr <= "001010";

        wait until rising_edge(clk);
        wait for 1 ns;

        assert rdata = x"123"
            report "TEST 2 FAILED: Incorrect data read from address 10"
            severity error;

        -- Test 5: Simultaneous read and write to different addresses
        wait until falling_edge(clk);

        we    <= '1';
        re    <= '1';

        waddr <= "001111"; -- Address 15
        wdata <= x"456";

        raddr <= "000101"; -- Address 5

        wait until rising_edge(clk);
        wait for 1 ns;

        assert rdata = x"ABC"
            report "TEST 3 FAILED: Simultaneous read/write failed"
            severity error;

        -- Test 6: Read newly written data
        wait until falling_edge(clk);

        we <= '0';
        raddr <= "001111";

        wait until rising_edge(clk);
        wait for 1 ns;

        assert rdata = x"456"
            report "TEST 4 FAILED: Newly written data not found"
            severity error;

        -- Test 7: Disable read and verify output holds previous value
        wait until falling_edge(clk);

        re <= '0';
        raddr <= "000000";

        wait until rising_edge(clk);
        wait for 1 ns;

        assert rdata = x"456"
            report "TEST 5 FAILED: Output did not hold previous value"
            severity error;

        report "ALL TESTS PASSED!" severity note;

        wait;

    end process;

end sim;
