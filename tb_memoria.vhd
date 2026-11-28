-- ============================================================
-- tb_memoria.vhd
-- Testbench da RAM sincrona 16 x 8 (memoria.vhd).
-- Testes:
--   1) escrita das 16 posicoes
--   2) leitura de todas, conferindo a latencia de 1 ciclo
--   3) we = '0' nao grava, mesmo com din diferente
--   4) reset zera dout (assincrono) e tambem todas as posicoes da RAM
-- ============================================================
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_memoria is
end tb_memoria;

architecture sim of tb_memoria is
    signal clk   : std_logic := '0';
    signal reset : std_logic := '1';
    signal we    : std_logic := '0';
    signal addr  : std_logic_vector(3 downto 0) := (others => '0');
    signal din   : std_logic_vector(7 downto 0) := (others => '0');
    signal dout  : std_logic_vector(7 downto 0);
    signal fim   : boolean := false;

    -- dado de teste da posicao i: nibble alto = i, nibble baixo = not i
    function valor(i : integer) return std_logic_vector is
        variable u : std_logic_vector(3 downto 0);
    begin
        u := std_logic_vector(to_unsigned(i, 4));
        return u & (not u);
    end function;
begin
    uut : entity work.memoria
        generic map (DATA_W => 8, ADDR_W => 4)
        port map (clk => clk, reset => reset, we => we,
                  addr => addr, din => din, dout => dout);

    clk_gen : process
    begin
        while not fim loop
            clk <= '0'; wait for 5 ns;
            clk <= '1'; wait for 5 ns;
        end loop;
        wait;
    end process;

    estimulo : process
        variable erros : integer := 0;
    begin
        reset <= '1'; we <= '0';
        wait for 22 ns;
        wait until falling_edge(clk);
        reset <= '0';

        -- 1) escrita das 16 posicoes
        for i in 0 to 15 loop
            addr <= std_logic_vector(to_unsigned(i, 4));
            din  <= valor(i);
            we   <= '1';
            wait until falling_edge(clk);
        end loop;
        we <= '0';

        -- 2) leitura: dout so muda na borda de subida seguinte
        for i in 0 to 15 loop
            addr <= std_logic_vector(to_unsigned(i, 4));
            if i > 0 then
                if dout /= valor(i-1) then   -- ainda com o dado anterior
                    erros := erros + 1;
                    report "Latencia incorreta antes da borda, posicao " &
                           integer'image(i) severity error;
                end if;
            end if;
            wait until rising_edge(clk);
            wait for 1 ns;
            if dout /= valor(i) then
                erros := erros + 1;
                report "Leitura incorreta na posicao " & integer'image(i)
                       severity error;
            end if;
            wait until falling_edge(clk);
        end loop;

        -- 3) we = '0' nao grava
        addr <= x"5";
        din  <= x"FF";
        we   <= '0';
        wait until falling_edge(clk);
        wait until falling_edge(clk);
        if dout /= valor(5) then
            erros := erros + 1;
            report "Posicao 5 foi alterada com we = 0" severity error;
        end if;

        -- 4) reset zera dout e todas as posicoes (a memoria usa reg8)
        reset <= '1';
        wait for 2 ns;
        if dout /= x"00" then
            erros := erros + 1;
            report "Reset nao zerou dout" severity error;
        end if;
        wait until falling_edge(clk);
        reset <= '0';
        addr  <= x"3";
        wait until rising_edge(clk);
        wait for 1 ns;
        if dout /= x"00" then
            erros := erros + 1;
            report "Posicao 3 nao foi zerada pelo reset" severity error;
        end if;

        if erros = 0 then
            report "TB MEMORIA OK: todos os testes passaram" severity note;
        else
            report "TB MEMORIA COM FALHAS: " & integer'image(erros) &
                   " erro(s)" severity error;
        end if;

        fim <= true;
        wait;
    end process;
end sim;
