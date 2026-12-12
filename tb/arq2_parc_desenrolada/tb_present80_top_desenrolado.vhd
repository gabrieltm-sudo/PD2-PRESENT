library ieee;
use ieee.std_logic_1164.all;

entity tb_present80_top_desenrolado is
end entity;

architecture sim of tb_present80_top_desenrolado is
	component present80_top_desenrolado is
		port(
			CLK   : in  std_logic;
			RST   : in  std_logic;
			Dado  : in  std_logic_vector(63 downto 0);
			Key   : in  std_logic_vector(79 downto 0);
			SAIDA : out std_logic_vector(63 downto 0);
			FIM   : out std_logic
		);
	end component;

	signal s_dado  : std_logic_vector(63 downto 0) := (others => '0');
	signal s_key   : std_logic_vector(79 downto 0) := (others => '0');
	signal s_clk   : std_logic := '0';
	signal s_rst   : std_logic := '1';
	signal s_saida : std_logic_vector(63 downto 0);
	signal s_fim   : std_logic;

begin

	-- Gera o clock (1 ciclo = 20 ns)
	s_clk <= not s_clk after 10 ns;

	DUT: present80_top_desenrolado
		port map(
			CLK   => s_clk,
			RST   => s_rst,
			Dado  => s_dado,
			Key   => s_key,
			SAIDA => s_saida,
			FIM   => s_fim
		);

	process
	begin
		-- Teste 1 (tudo 0)
		s_dado <= (others => '0');
		s_key  <= (others => '0');
		s_rst  <= '1';
		wait for 20 ns;
		s_rst  <= '0';
		wait for 160 ns; -- 8 ciclos (8 * 20 ns)

		assert(s_saida = x"5579C1387B228445")
			report "[ ERRO ] Teste 1 (tudo 0)" severity error;
		if(s_saida = x"5579C1387B228445") then
			report "[ OK ] Teste 1 (tudo 0)";
		end if;

		-- Teste 2 (dado 0, key F)
		s_dado <= (others => '0');
		s_key  <= (others => '1');
		s_rst  <= '1';
		wait for 20 ns;
		s_rst  <= '0';
		wait for 160 ns;

		assert(s_saida = x"E72C46C0F5945049")
			report "[ ERRO ] Teste 2 (key F)" severity error;
		if(s_saida = x"E72C46C0F5945049") then
			report "[ OK ] Teste 2 (key F)";
		end if;

		-- Teste 3 (dado F, key 0)
		s_dado <= (others => '1');
		s_key  <= (others => '0');
		s_rst  <= '1';
		wait for 20 ns;
		s_rst  <= '0';
		wait for 160 ns;

		assert(s_saida = x"A112FFC72F68417B")
			report "[ ERRO ] Teste 3 (dado F)" severity error;
		if(s_saida = x"A112FFC72F68417B") then
			report "[ OK ] Teste 3 (dado F)";
		end if;

		-- Teste 4 (tudo F)
		s_dado <= (others => '1');
		s_key  <= (others => '1');
		s_rst  <= '1';
		wait for 20 ns;
		s_rst  <= '0';
		wait for 160 ns;

		assert(s_saida = x"3333DCD3213210D2")
			report "[ ERRO ] Teste 4 (tudo F)" severity error;
		if(s_saida = x"3333DCD3213210D2") then
			report "[ OK ] Teste 4 (tudo F)";
		end if;

		report "Fim dos testes.";
		wait;
	end process;

end architecture;