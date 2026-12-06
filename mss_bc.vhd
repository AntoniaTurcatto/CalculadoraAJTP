library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mss_bc is
	PORT(
		clk, reset: in std_logic;
		start		: in std_logic; -- inicializa a operação
		CAR		: in std_logic; -- '1' quando A = 0
		CBR		: in std_logic; -- '1' quando B = 0
		LAR, LBR	: out std_logic; -- habilita load nos registradores ar/br os valores a e b
		MB			: out std_logic; -- seleciona se mux retorna B ou BR-1
		LACC		: out std_logic; -- habilita ACC a carregar AC + AR
		ResetAcc	: out std_logic;  -- reset acumulador ACC
		P			: out std_logic	-- estado pronto
	);
end mss_bc;

architecture Behavioral of mss_bc is
	type estado_t is (idle, s1, done);
	signal estado, prox : estado_t;
begin
	process(clk, reset)
	begin
		if reset = '1' then
			estado <= idle;
		elsif rising_edge(clk) then
			estado <= prox;
		end if;
	end process;

	process(estado, start, CAR, CBR)
	begin
		LAR 		<= '0'; 
		LBR 		<= '0'; 
		MB 		<= '0';
		LACC 		<= '0'; 
		ResetAcc <= '0'; 
		P 			<= '0';
		prox <= estado;

		case estado is
			when idle =>
				if start = '1' then
					LAR 		<= '1'; 
					LBR 		<= '1'; 
					MB 		<= '0'; 
					ResetAcc <= '1';
					LACC		<= '0';
					P			<= '0';
					prox <= s1;
				end if;

			when s1 =>
				if CAR = '0' and CBR = '0' then
					LAR 		<= '0'; 
					MB 		<= '1'; 
					LBR 		<= '1';
					ResetAcc <= '0'; 
					LACC 		<= '1'; 
					P 			<= '0';
					prox <= s1;
				else
					LAR 		<= '0'; 
					MB 		<= '1'; 
					LBR 		<= '0';
					ResetAcc <= '0'; 
					LACC 		<= '0'; 
					P 			<= '1';
					prox <= done;
				end if;

			when done =>
				prox <= idle;
		end case;
	end process;
end Behavioral;