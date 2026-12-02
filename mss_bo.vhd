library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mss_bo is
	PORT(
		clk		: in std_logic;
		A,B		: in std_logic_vector(3 downto 0);
		LAR, LBR	: in std_logic; -- habilita load nos registradores ar/br os valores a e b
		MB			: in std_logic; -- seleciona se mux retorna B ou BR-1
		LACC		: in std_logic; -- habilita ACC a carregar AC + AR
		RestAcc	: in std_logic; -- reset acumulador ACC
		CAR		: out std_logic; -- '1' quando A = 0
		CBR		: out std_logic; -- '1' quando B = 0
		R			: out std_logic_vector(3 downto 0) -- resultado
	);
end mss_bo;

architecture Behavioral of mss_bo is

begin


end Behavioral;

