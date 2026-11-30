library ieee;
use ieee.std_logic_1164.all;

entity ctrl_iterativa is
	port(
		clk, rst, fim: in std_logic;
		sel, enb: out std_logic
	);
end entity;

architecture rtl of ctrl_iterativa is
	type estado_t is (INI, EXEC, PRONTO);
	signal estado_atual, prox_estado: estado_t;
begin
	process(clk, rst)
	begin
		if rst = '1' then
			estado_atual <= INI;
		elsif rising_edge(clk) then
			estado_atual <= prox_estado;
		end if;
	end process;
	
	process(estado_atual, fim)
	begin
		if estado_atual = INI then
			prox_estado <= EXEC;
		elsif estado_atual = EXEC then
			if fim = '1' then
				prox_estado <= PRONTO;
			else
				prox_estado <= EXEC;
			end if;
		else
			prox_estado <= PRONTO;
		end if;
	end process;
	
	sel <= '0' when estado_atual = INI else
				'1';
	enb <= '0' when estado_atual = PRONTO else
				'1';
end architecture;