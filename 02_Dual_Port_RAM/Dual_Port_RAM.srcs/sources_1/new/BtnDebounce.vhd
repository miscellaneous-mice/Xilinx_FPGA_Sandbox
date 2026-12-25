library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity BtnDebounce is
    generic (
        DEBOUCE_PERIOD : integer := 40;          -- 40 ms
        CLK_FREQ       : natural := 125_000_000  -- 125 MHz
    );
    Port (
        clk       : in  STD_LOGIC;
        btn       : in  STD_LOGIC;
        btn_pulse : out STD_LOGIC
    );
end BtnDebounce;

architecture Behavioral of BtnDebounce is

    function delay_btn_cnt return natural is
        variable cnt : natural;
    begin
        cnt := (CLK_FREQ / 1000) * DEBOUCE_PERIOD;
        return cnt;
    end function;

    constant DELAY_CNT : natural := delay_btn_cnt;

    signal cnt            : unsigned(22 downto 0) := (others => '0');
    signal stable_pressed : std_logic := '0';
begin

    process(clk)
    begin
        if rising_edge(clk) then
            btn_pulse <= '0';

            if btn = '1' then
                if cnt < DELAY_CNT then
                    cnt <= cnt + 1;
                elsif stable_pressed = '0' then
                    stable_pressed <= '1';
                    btn_pulse      <= '1';
                end if;
            else
                cnt            <= (others => '0');
                stable_pressed <= '0';
            end if;
        end if;
    end process;

end Behavioral;