----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/06/2026 11:13:00 AM
-- Design Name: 
-- Module Name: tb_register_module - Behavioral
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
USE IEEE.numeric_std .ALL;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

ENTITY tb_register_module IS
    --  Port ( );
END tb_register_module;

ARCHITECTURE Behavioral OF tb_register_module IS
    SIGNAL clk : STD_LOGIC := '0';
    SIGNAL we : STD_LOGIC := '0';
    SIGNAL data_in : STD_LOGIC_VECTOR(7 DOWNTO 0) := (OTHERS => '0');
    SIGNAL data_out : STD_LOGIC_VECTOR(7 DOWNTO 0) := (OTHERS => '0');
    SIGNAL addr_w : STD_LOGIC_VECTOR(7 DOWNTO 0) := (OTHERS => '0');
    SIGNAL addr_r : STD_LOGIC_VECTOR(7 DOWNTO 0) := (OTHERS => '0');
BEGIN
    REGI : ENTITY work.register_module
        PORT MAP(
            clk => clk,
            we => we,
            data_in => data_in,
            data_out => data_out,
            addr_w => addr_w,
            addr_r => addr_w
        );

    clk <= NOT clk AFTER 5 ns;

    stim : PROCESS
    BEGIN
        WAIT FOR 103 ns;
        addr_w <= STD_LOGIC_VECTOR(to_unsigned(0, addr_w'length));
        addr_r <= STD_LOGIC_VECTOR(to_unsigned(0, addr_r'length));
        data_in <= STD_LOGIC_VECTOR(to_unsigned(128, data_in'length));
        we <= '1';
        WAIT FOR 10 ns;
        we <= '0';
        WAIT FOR 10 ns;
        addr_w <= STD_LOGIC_VECTOR(to_unsigned(1, addr_w'length));
        addr_r <= STD_LOGIC_VECTOR(to_unsigned(1, addr_r'length));
        data_in <= STD_LOGIC_VECTOR(to_unsigned(64, data_in'length));
        we <= '1';
        WAIT FOR 10 ns;
        we <= '0';
        WAIT FOR 10 ns;
        addr_w <= STD_LOGIC_VECTOR(to_unsigned(2, addr_w'length));
        addr_r <= STD_LOGIC_VECTOR(to_unsigned(2, addr_r'length));
        data_in <= STD_LOGIC_VECTOR(to_unsigned(16, data_in'length));
        we <= '1';
        WAIT FOR 10 ns;
        we <= '0';
        WAIT FOR 10 ns;
        std.env.stop;
    END PROCESS;

END Behavioral;