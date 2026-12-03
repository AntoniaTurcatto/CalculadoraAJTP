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
	TYPE estado_t is (idle, s1, done);
	signal estado: estado_t;
begin
	-- P <= signal de LBR or LAR
	process(clk)
	begin
		if rising_edge(clk) then
			if estado=idle and start='1' then
				P 	 <= '0';
				LAR <= '1';
				MB  <= '0';
				LBR <= '1';
				ResetAcc <= '1';
				LACC     <= '0';
				
				estado := s1;
			elsif estado=s1 then
				if CAR='0' and CBR='0' then
					LAR      <= '0';
					MB       <= '1';
					ResetAcc <= '0';
					LACC     <= '1';
				else
					LBR  <= '0';
					LACC <= '0';
					P    <= '1';
					estado := done;
				end if;
			else
				estado := idle;
			end if;
		end if;
	end process;

end Behavioral;

