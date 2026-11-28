library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_adder is
	PORT(
		a, b, cin : in std_logic;
		cout, r 	 : out std_logic 
	);
end full_adder;

architecture Behavioral of full_adder is
	signal aXorB : std_logic;
begin
	aXorB <= a xor b;
	cout  <= (a and b) or (cin and aXorB);
	r     <= aXorB xor cin;
end Behavioral;

