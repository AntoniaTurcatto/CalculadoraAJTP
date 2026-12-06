library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity adder4 is
	PORT(
		a, b : in  std_logic_vector(3 downto 0);
		cin  : in  std_logic;
		r    : out std_logic_vector(3 downto 0);
		cout : out std_logic
	);
end adder4;

architecture Behavioral of adder4 is
	COMPONENT full_adder is
		PORT(
			a, b, cin : in  std_logic;
			cout, r   : out std_logic
		);
	END COMPONENT;

	signal cout_adder2, cout_adder1, cout_adder0 : std_logic;
begin
	adder0: full_adder PORT MAP(
		a    => a(0),
		b    => b(0),
		cin  => cin,
		cout => cout_adder0,
		r    => r(0)
	);

	adder1: full_adder PORT MAP(
		a    => a(1),
		b    => b(1),
		cin  => cout_adder0,
		cout => cout_adder1,
		r    => r(1)
	);

	adder2: full_adder PORT MAP(
		a    => a(2),
		b    => b(2),
		cin  => cout_adder1,
		cout => cout_adder2,
		r    => r(2)
	);

	adder3: full_adder PORT MAP(
		a    => a(3),
		b    => b(3),
		cin  => cout_adder2,
		cout => cout,
		r    => r(3)
	);
end Behavioral;