library ieee;
use ieee.std_logic_1164.all;

entity round_pipe is
	port(
		dado: in std_logic_vector(63 downto 0);
		key: in std_logic_vector(79 downto 0);
		round: in std_logic_vector(4 downto 0);
		clk: in std_logic;
		regOut: out std_logic_vector(143 downto 0)
	);
end entity;

architecture rtl of round_pipe is
	component present_round is
		port(
			stateEntrada: in std_logic_vector(63 downto 0);
			keyEntrada: in std_logic_vector(79 downto 0);
			rodadaCount: in std_logic_vector(4 downto 0);
			stateProx: out std_logic_vector(63 downto 0);
			keyProx: out std_logic_vector(79 downto 0)
		);
	end component;
	
	signal OutRoundDado: std_logic_vector(63 downto 0);
	signal OutRoundKey: std_logic_vector(79 downto 0);
begin
		u_round: present_round
			port map(
				stateEntrada => dado,
				keyEntrada => key,
				rodadaCount => round,
				stateProx => OutRoundDado,
				keyProx => OutRoundKey
			);
		
		process(clk)
		begin
			if(rising_edge(clk)) then
				regOut <= OutRoundDado & OutRoundKey;
			end if;
		end process;
end architecture;