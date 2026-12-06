library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity calculadora is
	PORT(
		clk, rst     : in  std_logic;
		start        : in  std_logic;
		data_valid   : in  std_logic;
		data_in      : in  std_logic_vector(7 downto 0);
		result       : out std_logic_vector(7 downto 0);
		result_valid : out std_logic;
		addr_out     : out std_logic_vector(3 downto 0);
		prog_mode    : out std_logic;
		done         : out std_logic
	);
end calculadora;

architecture Behavioral of calculadora is
	COMPONENT uc_calc is
		PORT(
			clk, reset   : in  std_logic;
			start        : in  std_logic;
			data_valid   : in  std_logic;
			addr_last    : in  std_logic;
			p            : in  std_logic;
			addr_clr     : out std_logic;
			addr_inc     : out std_logic;
			we           : out std_logic;
			ld_rb        : out std_logic;
			start_mss    : out std_logic;
			ld_out       : out std_logic;
			result_valid : out std_logic;
			prog_mode    : out std_logic;
			done         : out std_logic
		);
	END COMPONENT;

	COMPONENT contador_end is
		PORT(
			clk, reset, clear, inc : in std_logic;
			addr : out std_logic_vector(3 downto 0);
			last : out std_logic
		);
	END COMPONENT;

	COMPONENT memoria is
		GENERIC(
			DATA_W : positive := 8;
			ADDR_W : positive := 4
		);
		PORT(
			clk   : in  std_logic;
			reset : in  std_logic;
			we    : in  std_logic;
			addr  : in  std_logic_vector(ADDR_W-1 downto 0);
			din   : in  std_logic_vector(DATA_W-1 downto 0);
			dout  : out std_logic_vector(DATA_W-1 downto 0)
		);
	END COMPONENT;

	COMPONENT reg_dado is
		PORT(
			clk, reset, ld_rb : in std_logic;
			data              : in std_logic_vector(7 downto 0);
			A, B              : out std_logic_vector(7 downto 0)
		);
	END COMPONENT;

	COMPONENT mss_bc is
		PORT(
			clk, reset : in std_logic;
			start      : in std_logic;
			CAR        : in std_logic;
			CBR        : in std_logic;
			LAR, LBR   : out std_logic;
			MB         : out std_logic;
			LACC       : out std_logic;
			ResetAcc   : out std_logic;
			P          : out std_logic
		);
	END COMPONENT;

	COMPONENT mss_bo is
		PORT(
			clk, reset : in std_logic;
			A, B       : in std_logic_vector(7 downto 0);
			LAR, LBR   : in std_logic;
			MB         : in std_logic;
			LACC       : in std_logic;
			ResetAcc   : in std_logic;
			CAR        : out std_logic;
			CBR        : out std_logic;
			R          : out std_logic_vector(7 downto 0)
		);
	END COMPONENT;

	COMPONENT reg8 is
		PORT(
			clk, reset, enable : in std_logic;
			entrada            : in std_logic_vector(7 downto 0);
			saida              : out std_logic_vector(7 downto 0)
		);
	END COMPONENT;

	-- UC -> caminho de dados
	signal addr_clr, addr_inc, we_s	: std_logic;
	signal ld_rb_s, ld_out_s			: std_logic;
	signal start_mss						: std_logic;
	
	-- caminho de dados -> UC
	signal addr_last, p_s				: std_logic;
	
	-- contador, memória e RB
	signal addr								: std_logic_vector(3 downto 0);
	signal dout, opA, opB				: std_logic_vector(7 downto 0);
	
	-- MSS (BC <-> BO)
	signal LAR_s, LBR_s, MB_s			: std_logic;
	signal LACC_s, ResetAcc_s			: std_logic;
	signal CAR_s, CBR_s					: std_logic;
	signal mss_r							: std_logic_vector(7 downto 0);
begin
	uc : uc_calc PORT MAP(
		clk 				=> clk,
		reset 			=> rst,
		start 			=> start,
		data_valid 		=> data_valid,
		addr_last 		=> addr_last,
		p 					=> p_s,
		addr_clr 		=> addr_clr,
		addr_inc 		=> addr_inc,
		we 				=> we_s,
		ld_rb 			=> ld_rb_s,
		start_mss 		=> start_mss,
		ld_out 			=> ld_out_s,
		result_valid 	=> result_valid,
		prog_mode 		=> prog_mode,
		done 				=> done
	);

	contador : contador_end PORT MAP(
		clk 	=> clk,
		reset => rst,
		clear => addr_clr,
		inc 	=> addr_inc,
		addr 	=> addr,
		last 	=> addr_last
	);

	mem : memoria PORT MAP(
		clk 	=> clk,
		reset => rst,
		we 	=> we_s,
		addr 	=> addr,
		din 	=> data_in,
		dout 	=> dout
	);

	rb : reg_dado PORT MAP(
		clk 	=> clk,
		reset => rst,
		ld_rb => ld_rb_s,
		data 	=> dout,
		A 		=> opA,
		B 		=> opB
	);

	bc : mss_bc PORT MAP(
		clk 		=> clk,
		reset 	=> rst,
		start 	=> start_mss,
		CAR 		=> CAR_s,
		CBR 		=> CBR_s,
		LAR 		=> LAR_s,
		LBR 		=> LBR_s,
		MB 		=> MB_s,
		LACC 		=> LACC_s,
		ResetAcc => ResetAcc_s,
		P 			=> p_s
	);

	bo : mss_bo PORT MAP(
		clk 		=> clk,
		reset 	=> rst,
		A 			=> opA,
		B 			=> opB,
		LAR 		=> LAR_s,
		LBR 		=> LBR_s,
		MB 		=> MB_s,
		LACC 		=> LACC_s,
		ResetAcc => ResetAcc_s,
		CAR 		=> CAR_s,
		CBR 		=> CBR_s,
		R 			=> mss_r
	);

	reg_saida : reg8 PORT MAP(
		clk 		=> clk,
		reset 	=> rst,
		enable 	=> ld_out_s,
		entrada 	=> mss_r,
		saida 	=> result
	);

	addr_out <= addr;
end Behavioral;