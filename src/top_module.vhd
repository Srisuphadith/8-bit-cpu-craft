----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/05/2026 01:32:20 PM
-- Design Name: 
-- Module Name: top_module - Behavioral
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
USE IEEE.numeric_std.ALL;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

ENTITY top_module IS
    PORT (
        clk : IN STD_LOGIC;
        A : IN unsigned (7 DOWNTO 0);
        B : IN unsigned (7 DOWNTO 0);
        R : OUT unsigned (15 DOWNTO 0);
        S : IN unsigned (1 DOWNTO 0);
        rst : IN STD_LOGIC;
        en : IN STD_LOGIC
    );
END top_module;

ARCHITECTURE Behavioral OF top_module IS
    SIGNAL A_B : unsigned (7 DOWNTO 0);
    SIGNAL B_B : unsigned (7 DOWNTO 0);
    SIGNAL R_B : unsigned (15 DOWNTO 0);
    SIGNAL S_B : unsigned (1 DOWNTO 0);
BEGIN
    ALU : ENTITY work.ALU_module
        PORT MAP(
            A => A_B,
            B => B_B,
            R => R_B,
            S => S_B
        );

    PROCESS (clk)
    BEGIN
        IF rising_edge (clk) THEN
            IF rst = '0' THEN
                A_B <= (OTHERS => '0');
                B_B <= (OTHERS => '0');
                S_B <= (OTHERS => '0');
            ELSIF en = '1' THEN
                A_B <= A;
                B_B <= B;
                S_B <= S;
            END IF;
        END IF;
    END PROCESS;
    PROCESS (clk)
    BEGIN
        IF rising_edge (clk) THEN
            IF rst = '0' THEN
                R <= (OTHERS => '0');
            ELSIF en = '1' THEN
                R <= R_B;
            END IF;
        END IF;
    END PROCESS;

END Behavioral;