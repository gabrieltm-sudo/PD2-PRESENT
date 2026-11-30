library ieee;
use ieee.std_logic_1164.all;

entity present_round is
	port(
		stateEntrada: in std_logic_vector(63 downto 0);
		keyEntrada: in std_logic_vector(79 downto 0);
		rodadaCount: in std_logic_vector(4 downto 0);
		stateProx: out std_logic_vector(63 downto 0);
		keyProx: out std_logic_vector(79 downto 0)
	);
end entity;

architecture rtl of present_round is
	component sbox is
		port(
			entrada: in std_logic_vector(3 downto 0);
			saida: out std_logic_vector(3 downto 0)
		);
	end component;
	
	signal xorOut, sboxOut: std_logic_vector(63 downto 0);
	signal keyRot: std_logic_vector(79 downto 0);
	signal keysboxOut: std_logic_vector(3 downto 0);
	signal keyXorOut: std_logic_vector(4 downto 0);
begin
	xorOut <= stateEntrada xor keyEntrada(79 downto 16);
	
	-- sBoxs -> 16 sboxs
	gen_sbox: for i in 0 to 15 generate
		u_sbox: sbox
			port map(
				entrada => xorOut(4*i + 3 downto 4*i),
				saida => sboxOut(4*i + 3 downto 4*i)
			);
	end generate;
	
	-- pLayer -> permutaçao dos fios
	gen_player: for i in 0 to 62 generate
		stateProx((16*i) mod 63) <= sboxOut(i);
	end generate;
	
	stateProx(63) <= sboxOut(63);
	
	-- Parte da CHAVE
	keyRot <= keyEntrada(18 downto 0) & keyEntrada(79 downto 19);
	
	u_key_sbox: sbox
		port map(
			entrada => keyRot(79 downto 76),
			saida   => keysboxOut
		);
	
	keyXorOut <= keyRot(19 downto 15) xor rodadaCount;
	keyProx <= keysboxOut & keyRot(75 downto 20) & keyXorOut & keyRot(14 downto 0);

end architecture;