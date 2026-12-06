library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity adder8 is
	PORT(
		a, b : in  std_logic_vector(7 downto 0);
		cin  : in std_logic;
		r    : out std_logic_vector(7 downto 0);
		cout : out std_logic
	);
end adder8;

architecture Behavioral of adder8 is
	COMPONENT adder4 is
		PORT(
			a, b : in  std_logic_vector(3 downto 0);
			cin  : in std_logic;
			r    : out std_logic_vector(3 downto 0);
			cout : out std_logic
		);
	END COMPONENT;
	
	signal cout0 : std_logic;
begin
	adder0 : adder4 PORT MAP(
		a 		=> a(3 downto 0),
		b 		=> b(3 downto 0),
		cin 	=> cin,
		r 		=> r(3 downto 0),
		cout 	=> cout0
	);
	
	adder1 : adder4 PORT MAP(
		a 		=> a(7 downto 4),
		b 		=> b(7 downto 4),
		cin 	=> cout0,
		r 		=> r(7 downto 4),
		cout 	=> cout
	);
end Behavioral;

