----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/05/2026 01:33:08 PM
-- Design Name: 
-- Module Name: ALU_module - Behavioral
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
use ieee.numeric_std.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity ALU_module is
Port ( 
    A : in unsigned  (7 downto 0);
    B : in unsigned (7 downto 0);
    R : out unsigned(15 downto 0);
    S : in unsigned(1 downto 0)
);
end ALU_module;

architecture Behavioral of ALU_module is

begin

with S select
    R <= resize(A, 16) + resize(B, 16) when "00",
    resize(A, 16) - resize(B, 16) when "01",
    A * B when "10",
    resize(A / B, 16) when others;

end Behavioral;
