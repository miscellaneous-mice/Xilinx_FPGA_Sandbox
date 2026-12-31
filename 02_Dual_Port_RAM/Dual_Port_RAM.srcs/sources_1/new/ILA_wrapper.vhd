----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 01/01/2027 03:48:44 AM
-- Design Name: 
-- Module Name: ILA_wrapper - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity ILA_wrapper is
    Port (
        clk : in  STD_LOGIC;
        PORT_0 : in STD_LOGIC_VECTOR (1 downto 0);
        PORT_1 : in STD_LOGIC_VECTOR (3 downto 0);
        PORT_2 : in STD_LOGIC_VECTOR (3 downto 0)
    );
end ILA_wrapper;

architecture Behavioral of ILA_wrapper is
    -- Vivado's ILA probes are always STD_LOGIC_VECTOR, even for 1-bit signals
    signal PROBE_sw  : STD_LOGIC_VECTOR (1 downto 0);
    signal PROBE_btn : STD_LOGIC_VECTOR (3 downto 0);
    signal PROBE_led : STD_LOGIC_VECTOR (3 downto 0);
    
    component ila_0
        port (
            clk    : in STD_LOGIC;
            probe0 : in STD_LOGIC_VECTOR (1 downto 0);
            probe1 : in STD_LOGIC_VECTOR (3 downto 0);
            probe2 : in STD_LOGIC_VECTOR (3 downto 0)
        );
    end component;
    
begin

    PROBE_sw        <= PORT_0;
    PROBE_btn       <= PORT_1;
    PROBE_led       <= PORT_2;

    -- Attach the live logic analyzer
    my_ila : ila_0
        port map (
            clk    => clk,
            probe0 => PROBE_sw,
            probe1 => PROBE_btn,
            probe2 => PROBE_led
        );

end Behavioral;
