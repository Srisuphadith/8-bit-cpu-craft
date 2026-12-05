----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/05/2026 02:13:50 PM
-- Design Name: 
-- Module Name: tb_ALU - Behavioral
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

entity tb_ALU is
--  Port ( );
end tb_ALU;

architecture Behavioral of tb_ALU is
    signal A : unsigned (7 downto  0) := (others => '0');
    signal B : unsigned (7 downto  0) := (others => '0');
    signal R : unsigned (15 downto  0) := (others => '0');
    signal S : unsigned (1 downto  0) := (others => '0');
    signal clk : std_logic := '0';
    signal rst : std_logic := '0';
    signal en : std_logic := '0';
begin

TOP : entity work.top_module
port map (
    clk => clk,
    A => A,
    B => B,
    R => R,
    S => S,
    rst => rst,
    en => en
);

clk <= not clk after 5 ns;

stim : process
begin
wait for 103 ns;
rst <= '0';
en <= '0';
wait for 20 ns;
rst <= '1';
en <= '1';
wait for 40 ns;
A <= TO_UNSIGNED (34,A'length);
B <= TO_UNSIGNED (67,B'length);
S <= "00";
wait for 20 ns;
A <= TO_UNSIGNED (10,A'length);
B <= TO_UNSIGNED (11,B'length);
S <= "01";
wait for 20 ns;
A <= TO_UNSIGNED (120,A'length);
B <= TO_UNSIGNED (2,B'length);
S <= "10";
wait for 20 ns;
A <= TO_UNSIGNED (120,A'length);
B <= TO_UNSIGNED (6,B'length);
S <= "11";
wait for 40 ns;
std.env.stop;
end process;
--    assert R = TO_UNSIGNED (20,R'length)
--        report "ADD wrong answer" & integer'image(TO_INTEGER (R))
--        severity error;
--stim : process
--begin
--    wait  for 100 ns;
--    A <= TO_UNSIGNED (10,A'length);
--    B <= TO_UNSIGNED (10,B'length);
--    S <= "00";
--    wait  for 100 ns;
--    A <= TO_UNSIGNED (10,A'length);
--    B <= TO_UNSIGNED (11,B'length);
--    S <= "01";
    
--    wait  for 100 ns;
--    A <= TO_UNSIGNED (9,A'length);
--    B <= TO_UNSIGNED (5,B'length);
--    S <= "10";
--    wait  for 100 ns;      
--    A <= TO_UNSIGNED (100,A'length);
--    B <= TO_UNSIGNED (20,B'length);  
--    S <= "11";
--    wait  for 100 ns;
            
--    report "end test";
--    std.env.stop;
--end process;
end Behavioral;
