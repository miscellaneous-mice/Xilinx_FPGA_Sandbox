library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TopSheet is
    Port ( clk : in  STD_LOGIC;   -- 125 MHz Arty Z7 clock (pin H16)
           A   : in  STD_LOGIC;   -- SW0 (M20)
           B   : in  STD_LOGIC;   -- SW1 (M19)
           LED : out STD_LOGIC);  -- LD0 (R14)
end TopSheet;

architecture Behavioral of TopSheet is

    signal led_int : STD_LOGIC;

    -- Vivado's ILA probes are always STD_LOGIC_VECTOR, even for 1-bit signals
    signal probe_A   : STD_LOGIC_VECTOR(0 downto 0);
    signal probe_B   : STD_LOGIC_VECTOR(0 downto 0);
    signal probe_LED : STD_LOGIC_VECTOR(0 downto 0);

    component ila_0
        port (
            clk    : in STD_LOGIC;
            probe0 : in STD_LOGIC_VECTOR(0 downto 0);
            probe1 : in STD_LOGIC_VECTOR(0 downto 0);
            probe2 : in STD_LOGIC_VECTOR(0 downto 0)
        );
    end component;

begin

    AOP : entity work.AND_OP
        port map(
            A_in    => A,
            B_in    => B,
            OP_out  => led_int
        );
    LED     <= led_int;

    probe_A(0)   <= A;
    probe_B(0)   <= B;
    probe_LED(0) <= led_int;

    -- Attach the live logic analyzer
    my_ila : ila_0
        port map (
            clk    => clk,
            probe0 => probe_A,
            probe1 => probe_B,
            probe2 => probe_LED
        );

end Behavioral;