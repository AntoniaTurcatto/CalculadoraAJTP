library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mss_bc is
	PORT(
		clk		: in std_logic;
		start		: in std_logic; -- inicializa a operação
		CAR		: in std_logic; -- '1' quando A = 0
		CBR		: in std_logic; -- '1' quando B = 0
		LAR, LBR	: out std_logic; -- habilita load nos registradores ar/br os valores a e b
		MB			: out std_logic; -- seleciona se mux retorna B ou BR-1
		LACC		: out std_logic; -- habilita ACC a carregar AC + AR
		RestAcc	: out std_logic;  -- reset acumulador ACC
		P			: out std_logic	-- estado pronto
	);
end mss_bc;

architecture Behavioral of mss_bc is
	signal idle, s1, done	: std_logic; -- verificar se precisa
begin
	-- P <= signal de LBR or LAR
	process(clk)
	begin
		if rising_edge(clk) then
			if start='1' then
				P 	 <= '0';
				LAR <= '1';
				MB  <= '0';
				LBR <= '1';
				ResetAcc <= '1';
				LACC     <= '0';
			end if;
		end if;
	end process;

end Behavioral;

