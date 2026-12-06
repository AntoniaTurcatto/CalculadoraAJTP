library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mss_bo is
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
end mss_bo;

architecture Behavioral of mss_bo is
	COMPONENT reg8 is
		PORT(
			clk, reset, enable : in std_logic;
			entrada            : in std_logic_vector(7 downto 0);
			saida              : out std_logic_vector(7 downto 0)
		);
	END COMPONENT;

	COMPONENT adder8 is
		PORT(
			a, b : in  std_logic_vector(7 downto 0);
			cin  : in  std_logic;
			r    : out std_logic_vector(7 downto 0);
			cout : out std_logic
		);
	END COMPONENT;
	
	COMPONENT comp8 is
		PORT(
			a, b : in std_logic_vector(7 downto 0);
			eq   : out std_logic
		);
	END COMPONENT;
	
	COMPONENT sub8 is
		port(
			a, b   : in std_logic_vector(7 downto 0);
			bin    : in std_logic;
			R      : out std_logic_vector(7 downto 0);
			borrow : out std_logic
		);
	END COMPONENT;
	
	signal somadorOut, subOut, accOut	: std_logic_vector(7 downto 0);
	signal resetAccInternal					: std_logic;
	signal ar, br, muxB						: std_logic_vector(7 downto 0);
begin
	regAR : reg8 PORT MAP(
		clk 		=> clk, 
		reset 	=> reset, 
		enable 	=> LAR,
		entrada 	=> A, 
		saida 	=> ar
	);

	muxB <= B when MB = '0' else subOut;

	regBR : reg8 PORT MAP(
		clk 		=> clk, 
		reset 	=> reset, 
		enable 	=> LBR,
		entrada 	=> muxB, 
		saida 	=> br
	);

	compCAR : comp8 PORT MAP(
		a  => ar,
		b  => "00000000",
		eq => CAR
	);
	
	resetAccInternal <= reset or ResetAcc;
	acc : reg8 PORT MAP(
		clk 		=> clk, 
		reset 	=> resetAccInternal, 
		enable 	=> LACC,
		entrada 	=> somadorOut, 
		saida 	=> accOut
	);
	
	somador : adder8 PORT MAP(
		a    => ar, 
		b    => accOut,
		cin  => '0',
		r    => somadorOut,
		cout => open
	);
	
	subB	: sub8 PORT MAP(
		a      => br, 
		b      => "00000001",
		bin    => '0',
		R      => subOut,		
		borrow => open
	);
	
	compCBR : comp8 PORT MAP(
		a  => br,
		b  => "00000000",
		eq => CBR
	);
	
	R <= accOut;
end Behavioral;