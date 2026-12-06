library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity comp8 is
	port(
		a,b : in std_logic_vector(7 downto 0);
		eq	 : out std_logic
	);
end comp8;

architecture Behavioral of comp8 is
begin
	eq <= '1' when a = b else '0';
end Behavioral;

