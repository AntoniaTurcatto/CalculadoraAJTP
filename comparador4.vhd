library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity comparador4 is
	PORT(
		a, b 	: in std_logic_vector(3 downto 0);
		equal	: out std_logic
	);
end comparador4;

architecture Behavioral of comparador4 is
begin
	equal <= '1' when a = b else '0';
end Behavioral;

