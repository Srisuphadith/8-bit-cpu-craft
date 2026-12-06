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
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE ieee.numeric_std.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

ENTITY ALU_module IS
    PORT (
        A : IN unsigned (7 DOWNTO 0);
        B : IN unsigned (7 DOWNTO 0);
        R : OUT unsigned(15 DOWNTO 0);
        S : IN unsigned(1 DOWNTO 0)
    );
END ALU_module;

ARCHITECTURE Behavioral OF ALU_module IS

BEGIN

    WITH S SELECT
        R <= resize(A, 16) + resize(B, 16) WHEN "00",
        resize(A, 16) - resize(B, 16) WHEN "01",
        A * B WHEN "10",
        resize(A / B, 16) WHEN OTHERS;

END Behavioral;