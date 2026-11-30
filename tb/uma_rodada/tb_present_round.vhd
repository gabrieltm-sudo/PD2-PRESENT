library ieee;
use ieee.std_logic_1164.all;

entity tb_present_round is
end entity;

architecture sim of tb_present_round is
	component present_round is
		port(
			stateEntrada: in std_logic_vector(63 downto 0);
			keyEntrada: in std_logic_vector(79 downto 0);
			rodadaCount: in std_logic_vector(4 downto 0);
			stateProx: out std_logic_vector(63 downto 0);
			keyProx: out std_logic_vector(79 downto 0)
		);
	end component;
	
	signal s_stateEntrada: std_logic_vector(63 downto 0) := (others => '0');
	signal s_keyEntrada: std_logic_vector(79 downto 0) := (others => '0');
	signal s_rodadaCount: std_logic_vector(4 downto 0) := "00001";
	signal s_stateProx: std_logic_vector(63 downto 0);
	signal s_keyProx: std_logic_vector(79 downto 0);
	
begin

	DUT: present_round
		port map(
			stateEntrada => s_stateEntrada,
			keyEntrada => s_keyEntrada,
			rodadaCount => s_rodadaCount,
			stateProx => s_stateProx,
			keyProx => s_keyProx
		);
		
	process
	begin
		-- Teste 1 (tudo 0)
		s_stateEntrada <= (others => '0');
		s_keyEntrada <= (others => '0');
		s_rodadaCount <= (0 => '1', others => '0');
		wait for 10ns;
		
		assert(s_stateProx = x"FFFFFFFF00000000" and s_keyProx = x"C0000000000000008000")
			report "[ ERRO ] Teste 1 (tudo 0)" severity error;
		if(s_stateProx = x"FFFFFFFF00000000" and s_keyProx = x"C0000000000000008000") then
			report "[ OK ] Teste 1";
		end if;
		
		-- Teste 2 (key F)
		s_stateEntrada <= (others => '0');
		s_keyEntrada <= (others => '1');
		s_rodadaCount <= (0 => '1', others => '0');
		wait for 10ns;
		
		assert (s_stateProx = x"00000000FFFF0000" and s_keyProx = x"2FFFFFFFFFFFFFFF7FFF")
            report "[ ERRO ] Teste 2 (key F)" severity error;
        if (s_stateProx = x"00000000FFFF0000" and s_keyProx = x"2FFFFFFFFFFFFFFF7FFF") then
            report "[ OK ] Teste 2 (key F)";
        end if;
		  
		 -- Teste 3 (alternado 0/1) -> 01010101...
		 s_stateEntrada <= x"AAAAAAAAAAAAAAAA";
		 s_keyEntrada <= x"55555555555555555555";
		 s_rodadaCount <= (0 => '1', others => '0');
		 wait for 10ns;
		 
		 assert (s_stateProx = x"00000000FFFF0000" and s_keyProx = x"FAAAAAAAAAAAAAAA2AAA")
            report "[ ERRO ] Teste 3 (alternado)" severity error;
        if (s_stateProx = x"00000000FFFF0000" and s_keyProx = x"FAAAAAAAAAAAAAAA2AAA") then
            report "[ OK ] Teste 3 (alternado)";
        end if;
		  
			-- Teste 4 ( aleatorio)
        s_stateEntrada <= x"0123456789ABCDEF";
        s_keyEntrada   <= x"123456789ABCDEF01234";
        s_rodadaCount  <= "00001";
        wait for 10 ns;
		  
        assert (s_stateProx = x"5454BABA4545FEFE" and s_keyProx = x"C24682468ACF13571BDE")
            report "[ ERRO ] Teste 4 (Aleatorio)" severity error;
        if (s_stateProx = x"5454BABA4545FEFE" and s_keyProx = x"C24682468ACF13571BDE") then
            report "[ OK ] Teste 4 (Aleatorio)";
        end if;

        report "Fim Rodada 1.";
        wait;
    end process;

end architecture;