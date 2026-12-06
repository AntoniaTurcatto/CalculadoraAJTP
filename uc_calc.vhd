library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity uc_calc is
	PORT(
		clk, reset  : in  std_logic;

		start       : in  std_logic; -- inicia a programação (S_IDLE) e reinicia (S_FIM)
		data_valid  : in  std_logic; -- dado de entrada válido (S_PROG)
		addr_last   : in  std_logic; -- '1' quando endereço = 15
		p           : in  std_logic; -- MSS pronto

		addr_clr     : out std_logic; -- zera o contador de endereços
		addr_inc     : out std_logic; -- incrementa o contador de endereços
		we           : out std_logic; -- escrita na memória
		ld_rb        : out std_logic; -- carrega dout no registrador RB
		start_mss    : out std_logic; -- pulso de start para o MSS
		ld_out       : out std_logic; -- captura r no registrador de saída
		result_valid : out std_logic; -- pulso: novo resultado disponível
		prog_mode    : out std_logic; -- '1' enquanto aceita dados (S_PROG)
		done         : out std_logic  -- fim das 16 operações
	);
end uc_calc;

architecture Behavioral of uc_calc is
	type estado_t is (
		S_IDLE, 
		S_PROG, 
		S_RD_ADDR, 
		S_RD_WAIT, 
		S_LD_RB, 
		S_START_MSS, 
		S_WAIT_MSS, 
		S_OUT, 
		S_NEXT, 
		S_FIM
	);
	signal estado, prox : estado_t;
begin
	-- consome prox estado
	process(clk, reset)
	begin
		if reset = '1' then
			estado <= S_IDLE;
		elsif rising_edge(clk) then
			estado <= prox;
		end if;
	end process;
	
	process(estado, start, data_valid, addr_last, p)
	begin
		-- valores padrão
		prox         <= estado;
		addr_clr     <= '0';
		addr_inc     <= '0';
		we           <= '0';
		ld_rb        <= '0';
		start_mss    <= '0';
		ld_out       <= '0';
		result_valid <= '0';
		prog_mode    <= '0';
		done         <= '0';

		case estado is
			when S_IDLE =>
				addr_clr <= '1';
				if start = '1' then
					prox <= S_PROG;
				end if;

			when S_PROG =>
				prog_mode <= '1';
				if data_valid = '1' then
					we       <= '1';
					addr_inc <= '1';
					if addr_last = '1' then
						prox <= S_RD_ADDR;
					end if;
				end if;

			when S_RD_ADDR =>
				addr_clr <= '1';
				prox     <= S_RD_WAIT;

			when S_RD_WAIT =>
				prox <= S_LD_RB;

			when S_LD_RB =>
				ld_rb <= '1';
				prox  <= S_START_MSS;

			when S_START_MSS =>
				start_mss <= '1';
				prox      <= S_WAIT_MSS;

			when S_WAIT_MSS =>
				if p = '1' then
					prox <= S_OUT;
				end if;

			when S_OUT =>
				ld_out <= '1';
				prox   <= S_NEXT;

			when S_NEXT =>
				result_valid <= '1'; -- movido para cá para esperar ld_out
				if addr_last = '1' then
					prox <= S_FIM;
				else
					addr_inc <= '1';
					prox     <= S_RD_WAIT;
				end if;

			when S_FIM =>
				done <= '1';
				if start = '1' then
					prox <= S_IDLE;
				end if;
		end case;
	end process;
end Behavioral;