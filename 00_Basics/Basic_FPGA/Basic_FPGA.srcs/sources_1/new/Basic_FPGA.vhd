library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity logic_gates is
    Port ( 
        sw0  : in  STD_LOGIC;
        sw1  : in  STD_LOGIC;
        led0 : out STD_LOGIC;  -- AND Gate
        led1 : out STD_LOGIC   -- OR Gate
    );
end logic_gates;

architecture Behavioral of logic_gates is
begin
    -- Simple combinational logic:
    led0 <= sw0 and sw1;  -- AND output
    led1 <= sw0 or sw1;   -- OR output
end Behavioral;