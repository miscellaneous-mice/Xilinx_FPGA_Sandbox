----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/25/2026 06:53:08 AM
-- Design Name: 
-- Module Name: AND_OP - Behavioral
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

entity AND_OP is
    Port ( A_in : in STD_LOGIC;
           B_in : in STD_LOGIC;
           OP_out : out STD_LOGIC);
end AND_OP;

architecture Behavioral of AND_OP is

begin

    OP_OUT <= A_in and B_in;

end Behavioral;
