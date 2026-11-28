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
	equal <= 
		(a(3) = b(3)) and
		(a(2) = b(2)) and
		(a(1) = b(1)) and
		(a(0) = b(0));
end Behavioral;

