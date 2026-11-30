library ieee;
use ieee.std_logic_1164.all;

entity present_arq_1 is
	port(
		dado: in std_logic_vector(63 downto 0);
		key: in std_logic_vector(79 downto 0);
		clk, rst: in std_logic;
		saida: out std_logic_vector(63 downto 0)
	);
end entity;

architecture rtl of present_arq_1 is
	component ctrl_iterativa is
		port(
			clk, rst, fim: in std_logic;
			sel, enb: out std_logic
		);
	end component;
	
	component arq_iterativa is
		port(
			dado: in std_logic_vector(63 downto 0);
			key: in std_logic_vector(79 downto 0);
			sel, enb, rst, clk: in std_logic;
			saida: out std_logic_vector(63 downto 0);
			fim: out std_logic
		);
	end component;
	
	signal sigSel, sigEnb, sigFim: std_logic;
begin
	u_ctrl: ctrl_iterativa
		port map(
			clk => clk,
			rst => rst,
			fim => sigFim,
			sel => sigSel,
			enb => sigEnb
		);

	u_datapath: arq_iterativa
		port map(
			dado  => dado,
			key   => key,
			sel   => sigSel,
			enb   => sigEnb,
			rst => rst,
			clk   => clk,
			saida => saida,
			fim   => sigFim
		);

end architecture;