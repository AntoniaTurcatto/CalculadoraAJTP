library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity mss_bo is
	PORT(
		clk, reset : in std_logic;
		A, B       : in std_logic_vector(3 downto 0);
		LAR, LBR   : in std_logic;
		MB         : in std_logic;
		LACC       : in std_logic;
		ResetAcc   : in std_logic;
		CAR        : out std_logic;
		CBR        : out std_logic;
		R          : out std_logic_vector(3 downto 0);
		inputMaxExceeded : out std_logic
	);
end mss_bo;

architecture Behavioral of mss_bo is
	COMPONENT reg4 is
		PORT(
			clk, reset, enable : in std_logic;
			entrada            : in std_logic_vector(3 downto 0);
			saida              : out std_logic_vector(3 downto 0)
		);
	END COMPONENT;

	COMPONENT adder4 is
		PORT(
			a, b : in  std_logic_vector(3 downto 0);
			r    : out std_logic_vector(3 downto 0);
			cout : out std_logic
		);
	END COMPONENT;
	
	COMPONENT comparador4 is
		PORT(
			a, b 	: in std_logic_vector(3 downto 0);
			equal	: out std_logic
		);
	END COMPONENT;
	
	COMPONENT sub4 is
		port(
			a, b	: in std_logic_vector(3 downto 0);
			R		: out std_logic_vector(3 downto 0);
			borrow	: out std_logic
		);
	END COMPONENT;
	
	signal somadorOut, subOut, accOut	: std_logic_vector(3 downto 0);
	signal coutSomador						: std_logic;
	signal resetAccInternal					: std_logic;
	signal ar, br, muxB						: std_logic_vector(3 downto 0);
	signal overflowReg 						: std_logic;
	signal inputA, inputB					: std_logic_vector(3 downto 0);
begin
	inputA <= B when unsigned(A) < unsigned(B) else A;
	inputB <= A when unsigned(A) < unsigned(B) else B;

	regAR : reg4 PORT MAP(
		clk 		=> clk, 
		reset 	=> reset, 
		enable 	=> LAR,
		entrada 	=> inputA, 
		saida 	=> ar
	);

	muxB <= inputB when MB = '0' else subOut;

	regBR : reg4 PORT MAP(
		clk 		=> clk, 
		reset 	=> reset, 
		enable 	=> LBR,
		entrada 	=> muxB, 
		saida 	=> br
	);

	compCAR : comparador4 PORT MAP(
		a 	=> ar,
		b 	=> "0000",
		equal	=> CAR
	);
	
	resetAccInternal <= reset or ResetAcc;
	acc : reg4 PORT MAP(
		clk 		=> clk, 
		reset 	=> resetAccInternal, 
		enable 	=> LACC,
		entrada 	=> somadorOut, 
		saida 	=> accOut
	);
	
	somador : adder4 PORT MAP(
		a    => ar, 
		b    => accOut,
		r    => somadorOut,
		cout => coutSomador
	);
	
	subB	: sub4 PORT MAP(
		a => br, 
		b => "0001",
		R => subOut,		
		borrow => open
	);
	
	compCBR : comparador4 PORT MAP(
		a     => br,
		b     => "0000",
		equal => CBR
	);
		
	process(clk, reset, ResetAcc)
	begin
		if reset = '1' or ResetAcc = '1' then
			overflowReg <= '0';
		elsif rising_edge(clk) then
			if LACC = '1' then
				overflowReg <= overflowReg or coutSomador;
			end if;
		end if;
	end process;
	inputMaxExceeded <= overflowReg;
	
	R <= accOut;
end Behavioral;