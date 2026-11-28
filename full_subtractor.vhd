library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_subtractor is
	PORT(
		a,b, bin		: in std_logic;
		bout, diff	: out std_logic 
	);
end full_subtractor;

architecture Behavioral of full_subtractor is
	COMPONENT half_subtractor is
		PORT(
			a,b			: in std_logic;
			borrow, diff	: out std_logic 
		);
	end COMPONENT;
	
	signal abDiff, abBorrow, borrowFromBorrow	: std_logic;
begin
	halfAB : half_subtractor PORT MAP(
		a => a,
		b => b,			
		borrow 	=> abBorrow,
		diff 		=> abDiff	
	);
	
	halfBorrow : half_subtractor PORT MAP(
		a => abDiff,
		b => bin,			
		borrow 	=> borrowFromBorrow,
		diff 		=> diff	
	);
	
	bout <= abBorrow or borrowFromBorrow;
end Behavioral;

