library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sub4 is
	port(
		a, b	: in std_logic_vector(3 downto 0);
		bin	: in std_logic;
		R		: out std_logic_vector(3 downto 0);
		borrow	: out std_logic
	);
end sub4;

architecture Behavioral of sub4 is
	COMPONENT full_subtractor is
		PORT(
			a, b, bin  : in std_logic;
			bout, diff : out std_logic
		);
	END COMPONENT;

	signal borrows: std_logic_vector(4 downto 0);
begin
	borrows(0) <= bin;
	
	gen_sub : for i in 0 to 3 generate
		sub : full_subtractor PORT MAP(
			a 		=> a(i),
			b 		=> b(i), 
			bin 	=> borrows(i),
			bout 	=> borrows(i+1), 
			diff 	=> R(i)
		);
	end generate;

	borrow <= borrows(4);
end Behavioral;

