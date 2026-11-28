library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity reg8 is
	PORT(
		clk, reset, enable 	: in std_logic;
		entrada 					: in std_logic_vector(7 downto 0);
		saida 					: out std_logic_vector(7 downto 0)
	); 
end reg8;

architecture Behavioral of reg8 is
	COMPONENT reg4 is
		PORT(
			clk, reset, enable : in std_logic;
			entrada	 			 : in std_logic_vector(3 downto 0);
			saida 	 			 : out std_logic_vector(3 downto 0)
		); 
	END COMPONENT;
begin
	reg7to4 : reg4 PORT MAP(
		clk    => clk,
		reset  => reset,
		enable => enable,
		entrada => entrada(7 downto 4),
		saida   => saida(7 downto 4)
	);

	reg3to0 : reg4 PORT MAP(
		clk    => clk,
		reset  => reset,
		enable => enable,
		entrada => entrada(3 downto 0),
		saida   => saida(3 downto 0)
	);
end Behavioral;

