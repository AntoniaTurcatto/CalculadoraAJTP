library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity reg_dado is
	PORT(
		data 	 : in std_logic_vector(7 downto 0);
		BR, AR : out std_logic_vector(3 downto 0)
	);
end reg_dado;

architecture Behavioral of reg_dado is
begin
	BR <= data(7 downto 4);
	AR <= data(3 downto 0);
end Behavioral;

