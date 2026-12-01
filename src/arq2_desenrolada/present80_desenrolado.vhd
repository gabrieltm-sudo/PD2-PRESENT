library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity present80_desenrolado is
	port(
		stateEntrada : in  std_logic_vector(63 downto 0);
		keyEntrada   : in  std_logic_vector(79 downto 0);
		rodadaCount  : in  std_logic_vector(4 downto 0);
		state3       : out std_logic_vector(63 downto 0);
		key3         : out std_logic_vector(79 downto 0);
		stateProx    : out std_logic_vector(63 downto 0);
		keyProx      : out std_logic_vector(79 downto 0);
		rodadaProx   : out std_logic_vector(4 downto 0)
	);
end entity;

architecture rtl of present80_desenrolado is
	component present_round is
		port(
			stateEntrada : in  std_logic_vector(63 downto 0);
			keyEntrada   : in  std_logic_vector(79 downto 0);
			rodadaCount  : in  std_logic_vector(4 downto 0);
			stateProx    : out std_logic_vector(63 downto 0);
			keyProx      : out std_logic_vector(79 downto 0)
		);
	end component;

	signal s1, s2, s3_out : std_logic_vector(63 downto 0);
	signal k1, k2, k3_out : std_logic_vector(79 downto 0);
	signal r1, r2, r3, r4 : unsigned(4 downto 0);
begin

	r1 <= unsigned(rodadaCount);
	r2 <= r1 + 1;
	r3 <= r1 + 2;
	r4 <= r1 + 3;

	round1: present_round
		port map(
			stateEntrada => stateEntrada,
			keyEntrada   => keyEntrada,
			rodadaCount  => std_logic_vector(r1),
			stateProx    => s1,
			keyProx      => k1
		);


	round2: present_round
		port map(
			stateEntrada => s1,
			keyEntrada   => k1,
			rodadaCount  => std_logic_vector(r2),
			stateProx    => s2,
			keyProx      => k2
		);

	round3: present_round
		port map(
			stateEntrada => s2,
			keyEntrada   => k2,
			rodadaCount  => std_logic_vector(r3),
			stateProx    => s3_out,
			keyProx      => k3_out
		);

	round4: present_round
		port map(
			stateEntrada => s3_out,
			keyEntrada   => k3_out,
			rodadaCount  => std_logic_vector(r4),
			stateProx    => stateProx,
			keyProx      => keyProx
		);

	state3 <= s3_out;
	key3   <= k3_out;
	rodadaProx <= std_logic_vector(r4 + 1);

end architecture;