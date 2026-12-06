library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity reg_dado is
	PORT(
		clk, reset, ld_rb : in std_logic;
		data              : in std_logic_vector(7 downto 0);
		A, B              : out std_logic_vector(7 downto 0)
	);
end reg_dado;

architecture Behavioral of reg_dado is
	COMPONENT reg8 is
		PORT(
			clk, reset, enable : in std_logic;
			entrada            : in std_logic_vector(7 downto 0);
			saida              : out std_logic_vector(7 downto 0)
		);
	END COMPONENT;

	signal rb : std_logic_vector(7 downto 0);
begin
	regRB : reg8 PORT MAP(
		clk 		=> clk, 
		reset 	=> reset, 
		enable 	=> ld_rb,
		entrada 	=> data, 
		saida 	=> rb
	);

	A <= "0000" & rb(7 downto 4);
	B <= "0000" & rb(3 downto 0);
end Behavioral;