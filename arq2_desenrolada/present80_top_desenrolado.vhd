library ieee;
use ieee.std_logic_1164.all;

entity present80_top_desenrolado is
	port(
		CLK   : in  std_logic;
		RST   : in  std_logic;
		Dado  : in  std_logic_vector(63 downto 0);
		Key   : in  std_logic_vector(79 downto 0);
		SAIDA : out std_logic_vector(63 downto 0);
		FIM   : out std_logic
	);
end entity;

architecture rtl of present80_top_desenrolado is
	component present80_desenrolado is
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
	end component;

	type tipo_estado is (INI, PROC, DONE_ST);
	signal estado_atual, prox_estado : tipo_estado;

	signal EN, SEL, fim_int : std_logic;

	signal mux_st_out    : std_logic_vector(63 downto 0);
	signal mux_key_out   : std_logic_vector(79 downto 0);
	signal mux_round_out : std_logic_vector(4 downto 0);

	signal R_st  : std_logic_vector(63 downto 0);
	signal R_key : std_logic_vector(79 downto 0);
	signal Round : std_logic_vector(4 downto 0);

	signal s3_out, s4_out : std_logic_vector(63 downto 0);
	signal k3_out, k4_out : std_logic_vector(79 downto 0);
	signal round_next     : std_logic_vector(4 downto 0);

begin
	mux_st_out    <= Dado    when SEL = '0' else s4_out;
	mux_key_out   <= Key     when SEL = '0' else k4_out;
	mux_round_out <= "00001" when SEL = '0' else round_next;

	process(CLK, RST)
	begin
		if RST = '1' then
			R_st  <= (others => '0');
			R_key <= (others => '0');
			Round <= "00001";
		elsif rising_edge(CLK) then
			if EN = '1' then
				R_st  <= mux_st_out;
				R_key <= mux_key_out;
				Round <= mux_round_out;
			end if;
		end if;
	end process;
	u_4rounds: present80_desenrolado
		port map(
			stateEntrada => R_st,
			keyEntrada   => R_key,
			rodadaCount  => Round,
			state3       => s3_out,
			key3         => k3_out,
			stateProx    => s4_out,
			keyProx      => k4_out,
			rodadaProx   => round_next
		);

	fim_int <= '1' when Round = "11101" else '0';
	FIM     <= fim_int;
	SAIDA   <= s3_out xor k3_out(79 downto 16);

	process(CLK, RST)
	begin
		if RST = '1' then
			estado_atual <= INI;
		elsif rising_edge(CLK) then
			estado_atual <= prox_estado;
		end if;
	end process;

	process(estado_atual, fim_int)
	begin
		case estado_atual is
			when INI =>
				EN          <= '1';
				SEL         <= '0';
				prox_estado <= PROC;

			when PROC =>
				EN  <= '1';
				SEL <= '1';
				if fim_int = '1' then
					prox_estado <= DONE_ST;
				else
					prox_estado <= PROC;
				end if;

			when DONE_ST =>
				EN          <= '0';
				SEL         <= '1';
				prox_estado <= DONE_ST;
		end case;
	end process;

end architecture;