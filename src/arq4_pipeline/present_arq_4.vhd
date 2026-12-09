library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity present_arq_4 is
	port(
		dado: in std_logic_vector(63 downto 0);
		key: in std_logic_vector(79 downto 0);
		clk: in std_logic;
		saida: out std_logic_vector(63 downto 0)
	);
end entity;

architecture rtl of present_arq_4 is
	component round_pipe is
		port(
			dado: in std_logic_vector(63 downto 0);
			key: in std_logic_vector(79 downto 0);
			round: in std_logic_vector(4 downto 0);
			clk: in std_logic;
			regOut: out std_logic_vector(143 downto 0)
		);
	end component;
	
	type reg_array is array(0 to 31) of std_logic_vector(143 downto 0);
	signal reg_pipe: reg_array;
begin
	reg_pipe(0) <= dado & key;
	
	gen_round: for i in 1 to 31 generate
		u_round_pipe: round_pipe
		port map(
			dado => reg_pipe(i-1)(143 downto 80),
			key => reg_pipe(i-1)(79 downto 0),
			round => std_logic_vector(to_unsigned(i, 5)),
			clk => clk,
			regOut => reg_pipe(i)
		);
	end generate;
	
	saida <= reg_pipe(31)(143 downto 80) xor reg_pipe(31)(79 downto 16);
end architecture;