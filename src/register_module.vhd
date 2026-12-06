----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/06/2026 09:11:47 AM
-- Design Name: 
-- Module Name: register_module - Behavioral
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
USE IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

ENTITY register_module IS
    PORT (
        clk : IN STD_LOGIC;
        we : IN STD_LOGIC;
        data_in : IN STD_LOGIC_VECTOR (7 DOWNTO 0);
        data_out : OUT STD_LOGIC_VECTOR (7 DOWNTO 0);
        addr_w : IN STD_LOGIC_VECTOR (7 DOWNTO 0);
        addr_r : IN STD_LOGIC_VECTOR (7 DOWNTO 0)
    );
END register_module;

ARCHITECTURE Behavioral OF register_module IS
    TYPE mem_t IS ARRAY (0 TO 255) OF STD_LOGIC_VECTOR (7 DOWNTO 0);
    SIGNAL mem : mem_t := (OTHERS => (OTHERS => '0'));
BEGIN
    data_out <= mem(TO_INTEGER(unsigned(addr_r)));
    PROCESS (clk)
    BEGIN
        IF rising_edge(clk) THEN
            IF we = '1' THEN
                mem(TO_INTEGER(unsigned(addr_w))) <= data_in;
            END IF;
        END IF;
    END PROCESS;
END Behavioral;