library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity reg4 is
	PORT(
		clk, reset, enable: in std_logic;
		entrada: in std_logic_vector(3 downto 0);
		saida: out std_logic_vector(3 downto 0)
	); 
end reg4;

architecture Behavioral of reg4 is
begin
	clk_proc: process(clk, reset) begin
		if reset = '1' then
			saida <= (others => '0');
		elsif clk 'event and clk='1' and enable='1' then
			saida <= entrada;
		end if;
	end process;
end Behavioral;