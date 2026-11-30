library ieee;
use ieee.std_logic_1164.all;


entity sbox is
	port(
		entrada: in std_logic_vector(3 downto 0);
		saida: out std_logic_vector(3 downto 0)
	);
	
end entity;

architecture rtl of sbox is
begin
	saida <= "1100" when entrada = "0000" else -- 0 -> C
				"0101" when entrada = "0001" else -- 1 -> 5
				"0110" when entrada = "0010" else -- 2 -> 6
				"1011" when entrada = "0011" else -- 3 -> B
				"1001" when entrada = "0100" else -- 4 -> 9
				"0000" when entrada = "0101" else -- 5 -> 0
				"1010" when entrada = "0110" else -- 6 -> A
				"1101" when entrada = "0111" else -- 7 -> D
				"0011" when entrada = "1000" else -- 8 -> 3
				"1110" when entrada = "1001" else -- 9 -> E
				"1111" when entrada = "1010" else -- A -> F
				"1000" when entrada = "1011" else -- B -> 8
				"0100" when entrada = "1100" else -- C -> 4
				"0111" when entrada = "1101" else -- D -> 7
				"0001" when entrada = "1110" else -- E -> 1
				"0010" when entrada = "1111" else -- F -> 2
				"0000";
end architecture;