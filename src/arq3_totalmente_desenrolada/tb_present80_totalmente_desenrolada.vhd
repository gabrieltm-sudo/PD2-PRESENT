library ieee;
use ieee.std_logic_1164.all;

entity tb_present80_totalmente_desenrolada is
end entity;

architecture sim of tb_present80_totalmente_desenrolada is
	component present80_totalmente_desenrolada is
		port(
			CLK  : in  std_logic;
			DADO : in  std_logic_vector(63 downto 0);
			KEY  : in  std_logic_vector(79 downto 0);
			OUTP : out std_logic_vector(63 downto 0)
		);
	end component;

	signal s_clk  : std_logic := '0';
	signal s_dado : std_logic_vector(63 downto 0) := (others => '0');
	signal s_key  : std_logic_vector(79 downto 0) := (others => '0');
	signal s_outp : std_logic_vector(63 downto 0);

begin

	-- Gera o clock (1 ciclo = 20 ns)
	s_clk <= not s_clk after 10 ns;

	DUT: present80_totalmente_desenrolada
		port map(
			CLK  => s_clk,
			DADO => s_dado,
			KEY  => s_key,
			OUTP => s_outp
		);

	process
	begin
		-- Teste 1 (tudo 0)
		s_dado <= (others => '0');
		s_key  <= (others => '0');
		wait for 40 ns; -- 2 ciclos (2 * 20 ns)

		assert(s_outp = x"5579C1387B228445")
			report "[ ERRO ] Teste 1 (tudo 0)" severity error;
		if(s_outp = x"5579C1387B228445") then
			report "[ OK ] Teste 1 (tudo 0)";
		end if;

		-- Teste 2 (dado 0, key F)
		s_dado <= (others => '0');
		s_key  <= (others => '1');
		wait for 40 ns;

		assert(s_outp = x"E72C46C0F5945049")
			report "[ ERRO ] Teste 2 (key F)" severity error;
		if(s_outp = x"E72C46C0F5945049") then
			report "[ OK ] Teste 2 (key F)";
		end if;

		-- Teste 3 (dado F, key 0)
		s_dado <= (others => '1');
		s_key  <= (others => '0');
		wait for 40 ns;

		assert(s_outp = x"A112FFC72F68417B")
			report "[ ERRO ] Teste 3 (dado F)" severity error;
		if(s_outp = x"A112FFC72F68417B") then
			report "[ OK ] Teste 3 (dado F)";
		end if;

		-- Teste 4 (tudo F)
		s_dado <= (others => '1');
		s_key  <= (others => '1');
		wait for 40 ns;

		assert(s_outp = x"3333DCD3213210D2")
			report "[ ERRO ] Teste 4 (tudo F)" severity error;
		if(s_outp = x"3333DCD3213210D2") then
			report "[ OK ] Teste 4 (tudo F)";
		end if;

		report "Fim dos testes.";
		wait;
	end process;

end architecture;