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


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.all;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity top_module is
Port (
    clk : in std_logic;
    A : in unsigned (7 downto 0);
    B : in unsigned (7 downto 0);
    R : out unsigned (15 downto 0);
    S : in unsigned (1 downto 0);
    rst : in std_logic ;
    en : in std_logic 
 );
end top_module;

architecture Behavioral of top_module is
    signal A_B : unsigned (7 downto 0);
    signal B_B : unsigned (7 downto 0);
    signal R_B : unsigned (15 downto 0);
    signal S_B : unsigned (1 downto 0);
begin
    ALU : entity work.ALU_module
    port map (
        A => A_B,
        B => B_B,
        R => R_B,
        S => S_B
        );
    
    process (clk)
    begin
        if rising_edge (clk) then
            if rst = '0' then
                A_B <= (others => '0');
                B_B <= (others => '0');
                S_B <= (others => '0');
            elsif en = '1' then
                A_B <= A;
                B_B <= B;
                S_B <= S;
            end if;
        end if;
    end process;


    process (clk)
    begin
        if rising_edge (clk) then
            if rst = '0' then
                R <= (others => '0');
            elsif en = '1' then
                R <= R_B;
            end if;
        end if;
    end process;

end Behavioral;
