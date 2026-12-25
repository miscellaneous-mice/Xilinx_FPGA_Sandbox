----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/25/2026 07:02:24 PM
-- Design Name: 
-- Module Name: DualPortRam - Behavioral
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


library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity DualPortRam is
    generic (
        ADDR_WIDTH: integer := 6;
        DATA_WIDTH: integer := 12
    );

    Port (
        clk     : in std_logic;
        
        -- write ports
        we      : in std_logic;
        waddr   : in std_logic_vector(ADDR_WIDTH - 1 downto 0);
        wdata   : in std_logic_vector(DATA_WIDTH - 1 downto 0);
        
        -- read ports
        re      : in std_logic;
        raddr   : in std_logic_vector(ADDR_WIDTH - 1 downto 0);
        rdata   : out std_logic_vector(DATA_WIDTH - 1 downto 0)
    );
end DualPortRam;

architecture Behavioral of DualPortRam is
    type ram_type is array (0 to (2**ADDR_WIDTH) - 1) of std_logic_vector(DATA_WIDTH-1 downto 0);
    signal mem : ram_type := (others => (others => '0'));
begin
    
    process(clk)
    begin
        if rising_edge(clk) then
            if we = '1' then
                mem(to_integer(unsigned(waddr))) <= wdata;
            end if;
            
            if re = '1' then
                rdata <= mem(to_integer(unsigned(raddr)));
            end if;
        end if;
    
    end process;

end Behavioral;
