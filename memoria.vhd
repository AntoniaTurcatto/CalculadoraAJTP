-- ============================================================
-- memoria.vhd
-- RAM sincrona 16 x 8 bits montada com o registrador reg8:
--   * 16 reg8 (um por posicao), cada um com enable proprio;
--   * decodificador de escrita: en(i) = we AND (addr = i);
--   * multiplexador de leitura 16 para 1 (combinacional);
--   * reg8 de saida (dout): a leitura e registrada na borda de
--     subida, portanto o dado so fica disponivel 1 ciclo apos o
--     endereco ser apresentado.
-- Escrita: quando we = '1', din e gravado em addr na borda de subida.
-- Se houver leitura e escrita no mesmo endereco no mesmo ciclo,
-- dout recebe o dado ANTIGO (read-first).
-- Reset: zera todas as posicoes e o dout (reset assincrono do reg8).
--
-- Obs.: como o reg8 tem 8 bits, DATA_W deve ser 8; ADDR_W define o
-- numero de posicoes (2**ADDR_W).
-- ============================================================
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity memoria is
    generic (
        DATA_W : positive := 8;   -- largura do dado (reg8 => 8)
        ADDR_W : positive := 4    -- largura do endereco
    );
    port (
        clk   : in  std_logic;
        reset : in  std_logic;
        we    : in  std_logic;
        addr  : in  std_logic_vector(ADDR_W-1 downto 0);
        din   : in  std_logic_vector(DATA_W-1 downto 0);
        dout  : out std_logic_vector(DATA_W-1 downto 0)
    );
end memoria;

architecture estrutural of memoria is
	 -- número de posicoes disponiveis no endereco
    constant N_POS : positive := 2**ADDR_W; 
	 
	 -- definicao de array de saidas [0,N_POS] de tipo vetor[DATA_W]
    type palavras_t is array (0 to N_POS-1) of std_logic_vector(DATA_W-1 downto 0); -- 

	 -- todas as saidas dos 16 registradores
    signal palavras : palavras_t;
	 
	 -- vetor de enable, um para cada reg8
    signal en       : std_logic_vector(N_POS-1 downto 0);
	 
	 -- dados para registrador de saida
    signal rd_mux   : std_logic_vector(DATA_W-1 downto 0);
begin
    assert DATA_W = 8
        report "memoria: o reg8 so suporta DATA_W = 8" severity failure;

    -- uma palavra (reg8) por posicao, com decodificador de escrita
    gen_pos : for i in 0 to N_POS-1 generate
        en(i) <= '1' when (we = '1' and
                           addr = std_logic_vector(to_unsigned(i, ADDR_W)))
                 else '0';

        reg_pos : entity work.reg8
            port map (
                clk     => clk,
                reset   => reset,
                enable  => en(i),
                entrada => din,
                saida   => palavras(i));
    end generate;

    -- multiplexador de leitura 16 para 1
    rd_mux <= palavras(to_integer(unsigned(addr)));

    -- registrador de saida: leitura sincrona
    reg_saida : entity work.reg8
        port map (
            clk     => clk,
            reset   => reset,
            enable  => '1',
            entrada => rd_mux,
            saida   => dout);
end estrutural;
