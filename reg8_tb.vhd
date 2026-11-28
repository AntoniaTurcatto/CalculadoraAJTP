LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
ENTITY reg8_tb IS
END reg8_tb;
 
ARCHITECTURE behavior OF reg8_tb IS 
 
    COMPONENT reg8
    PORT(
         clk : IN  std_logic;
         reset : IN  std_logic;
         enable : IN  std_logic;
         entrada : IN  std_logic_vector(7 downto 0);
         saida : OUT  std_logic_vector(7 downto 0)
        );
    END COMPONENT;
    

   --Inputs
   signal clk : std_logic := '0';
   signal reset : std_logic := '0';
   signal enable : std_logic := '0';
   signal entrada : std_logic_vector(7 downto 0) := (others => '0');

 	--Outputs
   signal saida : std_logic_vector(7 downto 0);

   -- Clock period definitions
   constant clk_period 		: time := 10 ns;
	constant entrada_period	: time := 24 ns;
	constant reset_period	: time := clk_period * 2 + 4 ns;
	constant enable_tto		: time := reset_period + clk_period/4; -- tto = time to on
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: reg8 PORT MAP (
          clk => clk,
          reset => reset,
          enable => enable,
          entrada => entrada,
          saida => saida
        );

   clk_process :process
   begin
		clk <= '0';
		wait for clk_period/2;
		clk <= '1';
		wait for clk_period/2;
   end process;
   
	reset_process :process
	begin
		reset <= '1';
		wait for reset_period/2; 
		reset <= '0';
		wait for reset_period/2;
	end process;
	
	enable <= '0', '1' after enable_tto;
	
	entrada_process :process
	begin
		entrada <= x"05";
		wait for entrada_period/2;
		entrada <= x"FF";
		wait for entrada_period/2;
	end process;

END;
