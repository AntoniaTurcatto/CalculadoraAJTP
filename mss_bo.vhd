library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mss_bo is
	PORT(
		clk, reset	: in std_logic;
		A,B		: in std_logic_vector(7 downto 0);
		LAR, LBR	: in std_logic; -- habilita load nos registradores ar/br os valores a e b
		MB			: in std_logic; -- seleciona se mux retorna B ou BR-1
		LACC		: in std_logic; -- habilita ACC a carregar AC + AR
		RestAcc	: in std_logic; -- reset acumulador ACC
		CAR		: out std_logic; -- '1' quando A = 0
		CBR		: out std_logic; -- '1' quando B = 0
		R			: out std_logic_vector(7 downto 0) -- resultado
	);
end mss_bo;

architecture Behavioral of mss_bo is
	COMPONENT reg8 is
		PORT(
			clk, reset, enable 	: in std_logic;
			entrada 					: in std_logic_vector(7 downto 0);
			saida 					: out std_logic_vector(7 downto 0)
		);
	END COMPONENT;

	COMPONENT full_adder is
		PORT(
			a, b, cin : in  std_logic;
			cout, r   : out std_logic
		);
	END COMPONENT;

	COMPONENT full_subtractor is
		PORT(
			a,b, bin		: in std_logic;
			bout, diff	: out std_logic
		);
	END COMPONENT;

	constant um	: std_logic_vector(7 downto 0) := "00000001";

	signal ar, br, acc		: std_logic_vector(7 downto 0);
	signal muxB, brMenos1	: std_logic_vector(7 downto 0);
	signal soma, entAcc		: std_logic_vector(7 downto 0);
	signal carry, borrow		: std_logic_vector(8 downto 0);
	signal enAcc				: std_logic;
begin
	-- registrador AR
	regAR : reg8 PORT MAP(
		clk     => clk,
		reset   => reset,
		enable  => LAR,
		entrada => A,
		saida   => ar
	);

	-- mux do BR: MB=0 pega B, MB=1 pega BR-1
	muxB <= B when MB = '0' else brMenos1;

	-- registrador BR
	regBR : reg8 PORT MAP(
		clk     => clk,
		reset   => reset,
		enable  => LBR,
		entrada => muxB,
		saida   => br
	);

	-- subtrator BR - 1
	borrow(0) <= '0';
	sub8 : for i in 0 to 7 generate
		subI : full_subtractor PORT MAP(
			a    => br(i),
			b    => um(i),
			bin  => borrow(i),
			bout => borrow(i+1),
			diff => brMenos1(i)
		);
	end generate;

	-- somador ACC + AR
	carry(0) <= '0';
	soma8 : for i in 0 to 7 generate
		somaI : full_adder PORT MAP(
			a    => acc(i),
			b    => ar(i),
			cin  => carry(i),
			cout => carry(i+1),
			r    => soma(i)
		);
	end generate;

	-- ACC: RestAcc zera, LACC carrega a soma
	entAcc <= (others => '0') when RestAcc = '1' else soma;
	enAcc  <= LACC or RestAcc;

	regACC : reg8 PORT MAP(
		clk     => clk,
		reset   => reset,
		enable  => enAcc,
		entrada => entAcc,
		saida   => acc
	);

	-- comparadores com zero
	CAR <= '1' when ar = "00000000" else '0';
	CBR <= '1' when br = "00000000" else '0';

	R <= acc;
end Behavioral;
