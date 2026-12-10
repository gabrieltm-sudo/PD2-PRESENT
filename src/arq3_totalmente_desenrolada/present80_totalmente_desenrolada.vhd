library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity present80_totalmente_desenrolada is
    port(
        CLK  : in  std_logic;
        DADO : in  std_logic_vector(63 downto 0);
        KEY  : in  std_logic_vector(79 downto 0);
        OUTP : out std_logic_vector(63 downto 0)
    );
end entity;

architecture rtl of present80_totalmente_desenrolada is
    component present_round is
        port(
            stateEntrada : in  std_logic_vector(63 downto 0);
            keyEntrada   : in  std_logic_vector(79 downto 0);
            rodadaCount  : in  std_logic_vector(4 downto 0);
            stateProx    : out std_logic_vector(63 downto 0);
            keyProx      : out std_logic_vector(79 downto 0)
        );
    end component;

    type state_array is array (0 to 31) of std_logic_vector(63 downto 0);
    type key_array   is array (0 to 31) of std_logic_vector(79 downto 0);

    signal R_st        : std_logic_vector(63 downto 0);
    signal R_key       : std_logic_vector(79 downto 0);
    signal state_chain : state_array;
    signal key_chain   : key_array;
    signal xor_final   : std_logic_vector(63 downto 0);
    signal R_out       : std_logic_vector(63 downto 0);

begin

    process(CLK)
    begin
        if rising_edge(CLK) then
            R_st  <= DADO;
            R_key <= KEY;
        end if;
    end process;

    state_chain(0) <= R_st;
    key_chain(0)   <= R_key;

    -- Instanciação das 31 rodadas
    gen_rounds: for r in 1 to 31 generate
        u_round: present_round
            port map(
                stateEntrada => state_chain(r - 1),
                keyEntrada   => key_chain(r - 1),
                rodadaCount  => std_logic_vector(to_unsigned(r, 5)),
                stateProx    => state_chain(r),
                keyProx      => key_chain(r)
            );
    end generate;

    xor_final <= state_chain(31) xor key_chain(31)(79 downto 16);

    process(CLK)
    begin
        if rising_edge(CLK) then
            R_out <= xor_final;
        end if;
    end process;

    OUTP <= R_out;

end architecture;
