library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity arq_iterativa is
	port(
		dado: in std_logic_vector(63 downto 0);
		key: in std_logic_vector(79 downto 0);
		sel, enb, rst, clk: in std_logic;
		saida: out std_logic_vector(63 downto 0);
		fim: out std_logic
	);
end entity;

architecture rtl of arq_iterativa is
	component present_round is
		port(
			stateEntrada: in std_logic_vector(63 downto 0);
			keyEntrada: in std_logic_vector(79 downto 0);
			rodadaCount: in std_logic_vector(4 downto 0);
			stateProx: out std_logic_vector(63 downto 0);
			keyProx: out std_logic_vector(79 downto 0)
		);
	end component;
	
	signal regState, stateRoundOut: std_logic_vector(63 downto 0); -- Registrador ST e saida final (dado/palavra criptografada)
	signal stateMuxOut: std_logic_vector(63 downto 0); -- saida MUX do ST
	signal regKey, keyRoundOut: std_logic_vector(79 downto 0);	-- Registrador Key e proxima Key
	signal keyMuxOut: std_logic_vector(79 downto 0); -- saida MUX da Key
	signal regRound: std_logic_vector(4 downto 0); -- Registrador rodada
	signal roundMuxOut, roundSumOut: std_logic_vector(4 downto 0); -- saída MUX da rodada e saída somatório
begin
	stateMuxOut <= Dado when sel='0' else
				stateRoundOut;
	keyMuxOut <= Key when sel='0' else
				keyRoundOut;
	roundMuxOut <= (0 => '1', others => '0') when sel='0' else
					roundSumOut;
	roundSumOut <= std_logic_vector(unsigned(regRound)+1);
	fim <= '1' when regRound = "11111" else
			'0';
	
	u_round: present_round
			port map(
				stateEntrada => regState,
				keYEntrada => regKey,
				rodadaCount => regRound,
				stateProx => stateRoundOut,
				keyProx => KeyRoundOut
			);	
	
	process(clk, rst)
	begin
		if(rst = '1') then
			regState <= (others => '0');
			regKey <= (others => '0');
			regRound <= (others => '0');
		elsif(rising_edge(clk)) then
			if(enb='1') then
				regState <= stateMuxOut;
				regKey<= keyMuxOut;
				regRound <= roundMuxOut;
			end if;
		end if;
	end process;
	
	saida <= regState XOR regKey(79 downto 16);
end architecture;