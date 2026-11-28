library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity half_subtractor is
	PORT(
		a,b			: in std_logic;
		borrow, diff	: out std_logic 
	);
end half_subtractor;

architecture Behavioral of half_subtractor is
begin
	diff <= a xor b;
	borrow <= not a and b;

end Behavioral;

