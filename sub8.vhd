library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sub8 is
	port(
		a, b	: in std_logic_vector(7 downto 0);
		bin	: in std_logic;
		R		: out std_logic_vector(7 downto 0);
		borrow	: out std_logic
	);
end sub8;

architecture Behavioral of sub8 is
	COMPONENT sub4 is 
		port(
			a, b	: in std_logic_vector(3 downto 0);
			bin	: in std_logic;
			R		: out std_logic_vector(3 downto 0);
			borrow	: out std_logic
		);
	END COMPONENT;
	
	signal bout0 : std_logic;
begin
	sub0 : sub4 port map(
		a 		=> a(3 downto 0),
		b 		=> b(3 downto 0),
		bin 	=> bin,
		r 		=> r(3 downto 0),
		borrow => bout0
	);
	
	sub1 : sub4 port map(
		a 		=> a(7 downto 4),
		b 		=> b(7 downto 4),
		bin 	=> bout0,
		r 		=> r(7 downto 4),
		borrow => borrow
	);


end Behavioral;

