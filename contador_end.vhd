library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity contador_end is
	PORT(
		clk, reset, clear, inc : in std_logic;
		addr : out std_logic_vector(3 downto 0);
		last : out std_logic
	);
end contador_end;

architecture Behavioral of contador_end is
	signal cnt : unsigned(3 downto 0);
begin
	process(clk, reset)
	begin
		if reset='1' then
			cnt <= (others => '0');
		elsif rising_edge(clk) then
			if clear='1' then
				cnt <= (others => '0');
			elsif inc='1' then
				cnt <= cnt + 1;
			end if;
		end if;			
	end process;
	
	addr <= std_logic_vector(cnt);
	last <= '1' when cnt = "1111" else '0';
end Behavioral;

