library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity TopSheet is
    Port (
        clk : in  STD_LOGIC;
        sw  : in  STD_LOGIC_VECTOR (1 downto 0);
        btn : in  STD_LOGIC_VECTOR (3 downto 0);
        led : out STD_LOGIC_VECTOR (3 downto 0)
    );
end TopSheet;

architecture Behavioral of TopSheet is
    signal curr_btn   : STD_LOGIC := '0';
    signal stable_btn : STD_LOGIC := '0';

    signal wdata_v    : STD_LOGIC_VECTOR (0 downto 0) := (others => '0');
    signal rdata_v    : STD_LOGIC_VECTOR (0 downto 0) := (others => '0');

    signal sw_d       : STD_LOGIC_VECTOR (1 downto 0) := (others => '0');
    signal led_reg    : STD_LOGIC_VECTOR (3 downto 0) := (others => '0');
begin

    curr_btn   <= btn(to_integer(unsigned(sw)));
    wdata_v(0) <= not rdata_v(0);
    led        <= led_reg;

    BtnDbnce : entity work.BtnDebounce
        port map (
            clk       => clk,
            btn       => curr_btn,
            btn_pulse => stable_btn
        );

    DPRAM : entity work.DualPortRam
        generic map (
            ADDR_WIDTH => 2,
            DATA_WIDTH => 1
        )
        port map (
            clk   => clk,

            -- write ports
            we    => stable_btn,
            waddr => sw,
            wdata => wdata_v,

            -- read ports
            re    => '1',
            raddr => sw,
            rdata => rdata_v
        );

    ILAWrapper : entity work.ILA_wrapper
        port map (
            clk     => clk,
            PORT_0  => sw,
            PORT_1  => btn,
            PORT_2  => led_reg
        );

    process(clk)
    begin
        if rising_edge(clk) then
            sw_d <= sw;
            led_reg(to_integer(unsigned(sw_d))) <= rdata_v(0);
        end if;
    end process;

end Behavioral;