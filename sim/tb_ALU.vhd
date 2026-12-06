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

ENTITY tb_ALU IS
    --  Port ( );
END tb_ALU;

ARCHITECTURE Behavioral OF tb_ALU IS
    SIGNAL A : unsigned (7 DOWNTO 0) := (OTHERS => '0');
    SIGNAL B : unsigned (7 DOWNTO 0) := (OTHERS => '0');
    SIGNAL R : unsigned (15 DOWNTO 0) := (OTHERS => '0');
    SIGNAL S : unsigned (1 DOWNTO 0) := (OTHERS => '0');
    SIGNAL clk : STD_LOGIC := '0';
    SIGNAL rst : STD_LOGIC := '0';
    SIGNAL en : STD_LOGIC := '0';
BEGIN

    TOP : ENTITY work.top_module
        PORT MAP(
            clk => clk,
            A => A,
            B => B,
            R => R,
            S => S,
            rst => rst,
            en => en
        );

    clk <= NOT clk AFTER 5 ns;

    stim : PROCESS
    BEGIN
        WAIT FOR 103 ns;
        rst <= '0';
        en <= '0';
        WAIT FOR 20 ns;
        rst <= '1';
        en <= '1';
        WAIT FOR 40 ns;
        A <= TO_UNSIGNED (34, A'length);
        B <= TO_UNSIGNED (67, B'length);
        S <= "00";
        WAIT FOR 20 ns;
        A <= TO_UNSIGNED (10, A'length);
        B <= TO_UNSIGNED (11, B'length);
        S <= "01";
        WAIT FOR 20 ns;
        A <= TO_UNSIGNED (120, A'length);
        B <= TO_UNSIGNED (2, B'length);
        S <= "10";
        WAIT FOR 20 ns;
        A <= TO_UNSIGNED (120, A'length);
        B <= TO_UNSIGNED (6, B'length);
        S <= "11";
        WAIT FOR 40 ns;
        std.env.stop;
    END PROCESS;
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
END Behavioral;