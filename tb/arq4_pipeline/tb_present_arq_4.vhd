library ieee;
use ieee.std_logic_1164.all;

entity tb_present_arq_4 is
end entity;

architecture sim of tb_present_arq_4 is
	component present_arq_4 is
		port(
			dado: in std_logic_vector(63 downto 0);
			key: in std_logic_vector(79 downto 0);
			clk: in std_logic;
			saida: out std_logic_vector(63 downto 0)
		);
	end component;

	signal s_dado: std_logic_vector(63 downto 0) := (others => '0');
	signal s_key: std_logic_vector(79 downto 0) := (others => '0');
	signal s_clk: std_logic := '0';
	signal s_saida: std_logic_vector(63 downto 0);

begin

	-- Gera o clock (1 ciclo = 20 ns)
	s_clk <= not s_clk after 10 ns;

	DUT: present_arq_4
		port map(
			dado => s_dado,
			key => s_key,
			clk => s_clk,
			saida => s_saida
		);

	process
	begin
		-- Entrada dos 4 vetores (1 por ciclo)
		-- Teste 1 (tudo 0)
		s_dado <= (others => '0');
		s_key <= (others => '0');
		wait for 20 ns;

		-- Teste 2 (dado 0, key F)
		s_dado <= (others => '0');
		s_key <= (others => '1');
		wait for 20 ns;

		-- Teste 3 (dado F, key 0)
		s_dado <= (others => '1');
		s_key <= (others => '0');
		wait for 20 ns;

		-- Teste 4 (tudo F)
		s_dado <= (others => '1');
		s_key <= (others => '1');
		wait for 560 ns; -- completa 31 ciclos desde o Teste 1 (620 ns total)

		-- Verificacao das saidas (1 por ciclo)
		assert(s_saida = x"5579C1387B228445")
			report "[ ERRO ] Teste 1 (tudo 0)" severity error;
		if(s_saida = x"5579C1387B228445") then
			report "[ OK ] Teste 1 (tudo 0)";
		end if;

		wait for 20 ns;
		assert(s_saida = x"E72C46C0F5945049")
			report "[ ERRO ] Teste 2 (key F)" severity error;
		if(s_saida = x"E72C46C0F5945049") then
			report "[ OK ] Teste 2 (key F)";
		end if;

		wait for 20 ns;
		assert(s_saida = x"A112FFC72F68417B")
			report "[ ERRO ] Teste 3 (dado F)" severity error;
		if(s_saida = x"A112FFC72F68417B") then
			report "[ OK ] Teste 3 (dado F)";
		end if;

		wait for 20 ns;
		assert(s_saida = x"3333DCD3213210D2")
			report "[ ERRO ] Teste 4 (tudo F)" severity error;
		if(s_saida = x"3333DCD3213210D2") then
			report "[ OK ] Teste 4 (tudo F)";
		end if;

		report "Fim dos testes.";
		wait;
	end process;

end architecture;